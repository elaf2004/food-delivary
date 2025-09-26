// storage/LocalStorageService.java
package com.katara.foodapp.storage;

import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;
import java.io.IOException;
import java.nio.file.*;
import java.util.UUID;

@Service
public class LocalStorageService {
    private final Path root = Paths.get("uploads");

    public LocalStorageService() throws IOException {
        if (!Files.exists(root)) Files.createDirectories(root);
    }

    public String save(MultipartFile file) throws IOException {
        String ext = getExt(file.getOriginalFilename());
        String name = UUID.randomUUID() + (ext.isEmpty() ? "" : "." + ext);
        Path target = root.resolve(name);
        Files.copy(file.getInputStream(), target, StandardCopyOption.REPLACE_EXISTING);
        return "/files/" + name; // will be served by resource handler below
    }

    private static String getExt(String filename) {
        if (filename == null) return "";
        int i = filename.lastIndexOf('.');
        return (i >= 0) ? filename.substring(i + 1) : "";
    }
}
