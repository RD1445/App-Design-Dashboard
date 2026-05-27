// lib/screens/04_forgot_password.dart

import 'package:flutter/material.dart';

class ForgotPasswordScreen
    extends StatefulWidget {
  const ForgotPasswordScreen({
    super.key,
  });

  @override
  State<ForgotPasswordScreen>
      createState() =>
          _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState
    extends State<
      ForgotPasswordScreen
    >
    with SingleTickerProviderStateMixin {
  late AnimationController
      _glowController;

  late Animation<double>
      _glowAnimation;

  final TextEditingController
      emailController =
      TextEditingController();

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
    emailController.dispose();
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
                        "Forgot Password",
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
                        "Enter your email address and we'll send a reset link",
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

                                    // LOCK ICON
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
                                                .lock_reset_rounded,
                                            color:
                                                Colors.white,
                                            size:
                                                58,
                                          ),
                                    ),

                                    const SizedBox(
                                      height:
                                          30,
                                    ),

                                    // EMAIL FIELD
                                    TextField(
                                      controller:
                                          emailController,

                                      style:
                                          const TextStyle(
                                            color:
                                                Colors.white,
                                          ),

                                      decoration:
                                          InputDecoration(
                                            hintText:
                                                "Email Address",

                                            hintStyle:
                                                TextStyle(
                                                  color: Colors
                                                      .grey
                                                      .shade600,
                                                ),

                                            prefixIcon:
                                                Icon(
                                                  Icons
                                                      .email_rounded,
                                                  color: Colors
                                                      .grey
                                                      .shade500,
                                                ),

                                            filled:
                                                true,

                                            fillColor:
                                                const Color(
                                                  0xFF0D131A,
                                                ),

                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                  vertical:
                                                      22,
                                                ),

                                            border:
                                                OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        18,
                                                      ),

                                                  borderSide:
                                                      BorderSide(
                                                        color: Colors
                                                            .white
                                                            .withOpacity(
                                                              0.05,
                                                            ),
                                                      ),
                                                ),

                                            enabledBorder:
                                                OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        18,
                                                      ),

                                                  borderSide:
                                                      BorderSide(
                                                        color: Colors
                                                            .white
                                                            .withOpacity(
                                                              0.05,
                                                            ),
                                                      ),
                                                ),

                                            focusedBorder:
                                                OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        18,
                                                      ),

                                                  borderSide:
                                                      const BorderSide(
                                                        color:
                                                            Colors.cyanAccent,
                                                      ),
                                                ),
                                          ),
                                    ),

                                    const SizedBox(
                                      height:
                                          30,
                                    ),

                                    // BUTTON
                                    SizedBox(
                                      width:
                                          double.infinity,

                                      height:
                                          58,

                                      child:
                                          ElevatedButton(
                                            onPressed:
                                                () {},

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
                                                  "SEND RESET LINK",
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

                                    Text(
                                      "A password reset link will be sent to your registered email.",
                                      textAlign:
                                          TextAlign.center,

                                      style:
                                          TextStyle(
                                            color: Colors
                                                .grey
                                                .shade600,
                                            fontSize:
                                                12,
                                            height:
                                                1.5,
                                          ),
                                    ),
                                  ],
                                ),
                              );
                            },
                      ),

                      const SizedBox(
                        height: 36,
                      ),

                      // LOGIN
                      Center(
                        child: Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .center,

                          children: [

                            Text(
                              "Remember your password? ",
                              style:
                                  TextStyle(
                                    color: Colors
                                        .grey
                                        .shade500,
                                    fontSize:
                                        14,
                                  ),
                            ),

                            GestureDetector(
                              onTap:
                                  () {},

                              child:
                                  const Text(
                                    "Login",
                                    style:
                                        TextStyle(
                                          color:
                                              Colors.cyanAccent,
                                          fontWeight:
                                              FontWeight.bold,
                                          fontSize:
                                              14,
                                        ),
                                  ),
                            ),
                          ],
                        ),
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
}