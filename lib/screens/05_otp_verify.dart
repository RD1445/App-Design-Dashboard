// lib/screens/05_otp_verification.dart

import 'package:flutter/material.dart';
import '06_two_factor.dart';
class OTPVerificationScreen
    extends StatefulWidget {
  const OTPVerificationScreen({
    super.key,
  });

  @override
  State<OTPVerificationScreen>
      createState() =>
          _OTPVerificationScreenState();
}

class _OTPVerificationScreenState
    extends State<
      OTPVerificationScreen
    >
    with SingleTickerProviderStateMixin {
  late AnimationController
      _glowController;

  late Animation<double>
      _glowAnimation;

  final List<TextEditingController>
  otpControllers = List.generate(
    4,
    (index) =>
        TextEditingController(),
  );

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
  }

  @override
  void dispose() {
    _glowController.dispose();

    for (var controller
        in otpControllers) {
      controller.dispose();
    }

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
              width: 260,
              height: 260,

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

          SafeArea(
            child:
                SingleChildScrollView(
                  physics:
                      const BouncingScrollPhysics(),

                  padding:
                      const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 20,
                      ),

                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [

                      const SizedBox(
                        height: 20,
                      ),

                      // BACK BUTTON
                      Container(
                        width: 52,
                        height: 52,

                        decoration:
                            BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(
                                    18,
                                  ),

                              color:
                                  const Color(
                                    0xFF141B22,
                                  ),
                            ),

                        child:
                            IconButton(
                              onPressed: () {
                                Navigator.pop(
                                  context,
                                );
                              },

                              icon:
                                  const Icon(
                                    Icons
                                        .arrow_back_ios_new_rounded,
                                    color:
                                        Colors.white,
                                    size:
                                        20,
                                  ),
                            ),
                      ),

                      const SizedBox(
                        height: 40,
                      ),

                      // TITLE
                      const Text(
                        "OTP Verification",
                        style: TextStyle(
                          color:
                              Colors.white,
                          fontSize: 34,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                        height: 10,
                      ),

                      Text(
                        "Enter the 4-digit verification code sent to your email",
                        style: TextStyle(
                          color: Colors
                              .grey
                              .shade500,
                          fontSize:
                              14,
                          height:
                              1.5,
                        ),
                      ),

                      const SizedBox(
                        height: 50,
                      ),

                      // CARD
                      AnimatedBuilder(
                        animation:
                            _glowAnimation,

                        builder:
                            (
                              context,
                              child,
                            ) {
                              return Container(
                                padding:
                                    const EdgeInsets.all(
                                      26,
                                    ),

                                decoration:
                                    BoxDecoration(
                                      borderRadius:
                                          BorderRadius.circular(
                                            32,
                                          ),

                                      gradient:
                                          const LinearGradient(
                                            begin:
                                                Alignment.topLeft,
                                            end:
                                                Alignment.bottomRight,
                                            colors: [
                                              Color(
                                                0xFF141B24,
                                              ),
                                              Color(
                                                0xFF10161D,
                                              ),
                                            ],
                                          ),

                                      border:
                                          Border.all(
                                            color: Colors
                                                .cyanAccent
                                                .withOpacity(
                                                  0.12,
                                                ),
                                          ),

                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors
                                              .cyanAccent
                                              .withOpacity(
                                                _glowAnimation.value *
                                                    0.20,
                                              ),

                                          blurRadius:
                                              30,
                                          spreadRadius:
                                              2,
                                        ),
                                      ],
                                    ),

                                child: Column(
                                  children: [

                                    // ICON
                                    Container(
                                      width:
                                          110,
                                      height:
                                          110,

                                      decoration:
                                          BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(
                                                  32,
                                                ),

                                            gradient:
                                                const LinearGradient(
                                                  colors: [
                                                    Color(
                                                      0xFF00E5FF,
                                                    ),
                                                    Color(
                                                      0xFF0066FF,
                                                    ),
                                                  ],
                                                ),

                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors
                                                    .cyanAccent
                                                    .withOpacity(
                                                      0.35,
                                                    ),

                                                blurRadius:
                                                    30,
                                              ),
                                            ],
                                          ),

                                      child:
                                          const Icon(
                                            Icons
                                                .verified_user_rounded,
                                            color:
                                                Colors.white,
                                            size:
                                                58,
                                          ),
                                    ),

                                    const SizedBox(
                                      height:
                                          34,
                                    ),

                                    // OTP BOXES
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,

                                      children: List.generate(
                                        4,
                                        (
                                          index,
                                        ) {
                                          return _otpBox(
                                            controller:
                                                otpControllers[index],
                                          );
                                        },
                                      ),
                                    ),

                                    const SizedBox(
                                      height:
                                          32,
                                    ),

                                    // BUTTON
                                    SizedBox(
                                      width:
                                          double.infinity,

                                      height:
                                          58,

                                      child:
                                          ElevatedButton(
                                            onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) =>
          const TwoFactorAuthScreen(),
    ),
  );
},

                                            style:
                                                ElevatedButton.styleFrom(
                                                  backgroundColor:
                                                      const Color(
                                                        0xFF00D9FF,
                                                      ),

                                                  foregroundColor:
                                                      Colors.black,

                                                  elevation:
                                                      18,

                                                  shadowColor:
                                                      Colors
                                                          .cyanAccent
                                                          .withOpacity(
                                                            0.4,
                                                          ),

                                                  shape:
                                                      RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              18,
                                                            ),
                                                      ),
                                                ),

                                            child:
                                                const Text(
                                                  "VERIFY OTP",
                                                  style:
                                                      TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize:
                                                            15,
                                                        letterSpacing:
                                                            1,
                                                      ),
                                                ),
                                          ),
                                    ),

                                    const SizedBox(
                                      height:
                                          24,
                                    ),

                                    // RESEND
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,

                                      children: [

                                        Text(
                                          "Didn't receive the code? ",
                                          style:
                                              TextStyle(
                                                color: Colors
                                                    .grey
                                                    .shade500,
                                                fontSize:
                                                    13,
                                              ),
                                        ),

                                        GestureDetector(
                                          onTap:
                                              () {},

                                          child:
                                              const Text(
                                                "Resend",
                                                style:
                                                    TextStyle(
                                                      color:
                                                          Colors.cyanAccent,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize:
                                                          13,
                                                    ),
                                              ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                      ),

                      const SizedBox(
                        height: 30,
                      ),
                    ],
                  ),
                ),
          ),
        ],
      ),
    );
  }

  // OTP BOX
  Widget _otpBox({
    required TextEditingController
    controller,
  }) {
    return Container(
      width: 65,
      height: 70,

      decoration: BoxDecoration(
        borderRadius:
            BorderRadius.circular(
              20,
            ),

        color:
            const Color(
              0xFF0D131A,
            ),

        border: Border.all(
          color: Colors.white
              .withOpacity(0.05),
        ),
      ),

      child: TextField(
        controller: controller,

        keyboardType:
            TextInputType.number,

        textAlign:
            TextAlign.center,

        maxLength: 1,

        style: const TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight:
              FontWeight.bold,
        ),

        decoration:
            const InputDecoration(
              counterText: "",
              border:
                  InputBorder.none,
            ),
      ),
    );
  }
}