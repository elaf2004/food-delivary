import 'package:flutter/material.dart';

class OnBoarding2 extends StatelessWidget {
  const OnBoarding2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/image39.png',
            fit: BoxFit.fitHeight,
          ),
          Center(
            child: Container(
              padding: const EdgeInsets.all(20), // مسافة داخلية
              decoration: BoxDecoration(
                color: const Color.fromARGB(201, 254, 140, 0),
                borderRadius: BorderRadius.circular(30),
              ),
              width: 300,
              height: 350,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'We serve \n incomparable \n delicacies',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'waiting for you, they can’t wait for your order!!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.white70),
                  ),
                  const SizedBox(height: 20),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.circle, size: 15, color: Colors.grey),
                      SizedBox(
                        width: 10,
                      ),
                      Icon(Icons.circle, size: 15, color: Colors.white),
                      SizedBox(
                        width: 10,
                      ),
                      Icon(Icons.circle, size: 15, color: Colors.grey),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton.icon(
                        icon: const Icon(Icons.skip_next, color: Colors.white),
                        onPressed: () {},
                        label: const Text(
                          'Skip',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      TextButton.icon(
                        icon: const Icon(
                          Icons.arrow_forward,
                          color: Colors.white,
                        ),
                        onPressed: () {
                          Navigator.pushNamed(context, '/onboarding3');
                        },
                        label: const Text(
                          'Next',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
