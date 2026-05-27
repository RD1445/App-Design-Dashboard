// lib/screens/01_splash.dart

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:akvo_main/screens/02_login.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState
    extends State<SplashScreen>
    with TickerProviderStateMixin {

  late AnimationController
      _glowController;

  late AnimationController
      _rotationController;

  late Animation<double>
      _glowAnimation;

  @override
  void initState() {
    super.initState();

    _glowController =
        AnimationController(
      vsync: this,
      duration: const Duration(
        seconds: 2,
      ),
    )..repeat(reverse: true);

    _rotationController =
        AnimationController(
      vsync: this,
      duration: const Duration(
        seconds: 8,
      ),
    )..repeat();

    _glowAnimation =
        Tween<double>(
          begin: 0.2,
          end: 0.7,
        ).animate(
          CurvedAnimation(
            parent: _glowController,
            curve:
                Curves.easeInOut,
          ),
        );

    // NAVIGATE TO LOGIN
    Timer(
      const Duration(seconds: 3),
      () {
        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => LoginScreen(),
            ),
          );
        }
      },
    );
  }

  @override
  void dispose() {
    _glowController.dispose();
    _rotationController.dispose();

    super.dispose();
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      backgroundColor:
          const Color(
            0xFF070B10,
          ),

      body: Stack(
        children: [

          // TOP GLOW
          Positioned(
            top: -120,
            left: -120,

            child: Container(
              width: 280,
              height: 280,

              decoration:
                  BoxDecoration(
                shape:
                    BoxShape.circle,

                color: Colors
                    .cyanAccent
                    .withOpacity(
                      0.08,
                    ),
              ),
            ),
          ),

          // BOTTOM GLOW
          Positioned(
            bottom: -150,
            right: -150,

            child: Container(
              width: 320,
              height: 320,

              decoration:
                  BoxDecoration(
                shape:
                    BoxShape.circle,

                color: Colors
                    .blueAccent
                    .withOpacity(
                      0.06,
                    ),
              ),
            ),
          ),

          // MAIN CONTENT
          SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment
                        .center,

                children: [

                  // LOGO
                  // LOGO
// LOGO
// LOGO
Image.asset(
  'assets/images/logo.png',

  width: 300,
  height: 300,

  fit: BoxFit.contain,
),                  const SizedBox(
                    height: 50,
                  ),

                  // TITLE
                  const Text(
                    "",

                    style: TextStyle(
                      color:
                          Colors.white,

                      fontSize:
                          42,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 12,
                  ),

                  // SUBTITLE
                  Text(
                    "",

                    style: TextStyle(
                      color: Colors
                          .grey
                          .shade500,

                      fontSize:
                          16,

                      letterSpacing:
                          1.2,
                    ),
                  ),

                  const SizedBox(
                    height: 60,
                  ),

                  // LOADING BAR
                  Container(
                    width: 220,
                    height: 8,

                    decoration:
                        BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(
                            30,
                          ),

                      color: Colors
                          .white
                          .withOpacity(
                            0.06,
                          ),
                    ),

                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.circular(
                            30,
                          ),

                      child:
                          const LinearProgressIndicator(
                        backgroundColor:
                            Colors.transparent,

                        valueColor:
                            AlwaysStoppedAnimation(
                          Colors.cyanAccent,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  Text(
                    "",

                    style: TextStyle(
                      color: Colors
                          .grey
                          .shade600,

                      fontSize:
                          13,
                    ),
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