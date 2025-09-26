package com.katara.foodapp.security;

import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.web.authentication.WebAuthenticationDetailsSource;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;

@Component
@RequiredArgsConstructor
public class JwtAuthFilter extends OncePerRequestFilter {
    private final JwtService jwt;
    private final UserDetailsService uds;

    @Override
    protected boolean shouldNotFilter(HttpServletRequest request) {
        String path = request.getRequestURI();
        String method = request.getMethod();
        // لا نفلتر هذه المسارات/الطرق
        if ("OPTIONS".equalsIgnoreCase(method)) return true; // CORS preflight
        if (path.startsWith("/api/auth/")) return true;      // تسجيل/دخول
        if ("GET".equalsIgnoreCase(method) && path.startsWith("/api/restaurants")) return true; // عام
        return false;
    }

    @Override
    protected void doFilterInternal(HttpServletRequest req, HttpServletResponse res, FilterChain chain)
            throws ServletException, IOException {

        // لو فيه مصادقة مسبقاً، كمل السلسلة
        if (SecurityContextHolder.getContext().getAuthentication() != null) {
            chain.doFilter(req, res);
            return;
        }

        String header = req.getHeader("Authorization");
        if (header != null && header.startsWith("Bearer ")) {
            String token = header.substring(7).trim();

            // تحقّق سريع من صحة التوكِن
            if (jwt.isValid(token)) {
                try {
                    String subject = jwt.getSubject(token); // الإيميل هو subject
                    var user = uds.loadUserByUsername(subject);

                    var auth = new UsernamePasswordAuthenticationToken(
                            user, null, user.getAuthorities());
                    auth.setDetails(new WebAuthenticationDetailsSource().buildDetails(req));

                    SecurityContextHolder.getContext().setAuthentication(auth);
                } catch (Exception e) {
                    // لو حصل خطأ، لا نرمي استثناء هنا حتى لا نكسر السلسلة — سيُعاد 401/403 فقط عند الطلبات المحمية.
                    SecurityContextHolder.clearContext();
                }
            } else {
                SecurityContextHolder.clearContext();
            }
        }

        chain.doFilter(req, res);
    }
}
