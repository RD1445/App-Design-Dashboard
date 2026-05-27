// lib/screens/06_two_factor_auth.dart

import 'package:flutter/material.dart';
import '07_main_dashboard.dart';

class TwoFactorAuthScreen
    extends StatefulWidget {
  const TwoFactorAuthScreen({
    super.key,
  });

  @override
  State<TwoFactorAuthScreen>
      createState() =>
          _TwoFactorAuthScreenState();
}

class _TwoFactorAuthScreenState
    extends State<
      TwoFactorAuthScreen
    >
    with SingleTickerProviderStateMixin {
  late AnimationController
      _glowController;

  late Animation<double>
      _glowAnimation;

  bool smsVerification = true;
  bool emailVerification = true;
  bool biometricLogin = false;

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
                        "Two-Factor Authentication",
                        style: TextStyle(
                          color:
                              Colors.white,
                          fontSize: 32,
                          fontWeight:
                              FontWeight.bold,
                          height:
                              1.2,
                        ),
                      ),

                      const SizedBox(
                        height: 12,
                      ),

                      Text(
                        "Enhance your account security with multi-layer authentication.",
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
                        height: 45,
                      ),

                      // MAIN CARD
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
                                                .security_rounded,
                                            color:
                                                Colors.white,
                                            size:
                                                58,
                                          ),
                                    ),

                                    const SizedBox(
                                      height:
                                          32,
                                    ),

                                    // SMS
                                    _securityTile(
                                      title:
                                          "SMS Verification",
                                      subtitle:
                                          "Receive verification codes via mobile number",
                                      icon:
                                          Icons.sms_rounded,
                                      color:
                                          Colors.cyanAccent,
                                      value:
                                          smsVerification,

                                      onChanged:
                                          (
                                            value,
                                          ) {
                                        setState(() {
                                          smsVerification =
                                              value;
                                        });
                                      },
                                    ),

                                    const SizedBox(
                                      height:
                                          18,
                                    ),

                                    // EMAIL
                                    _securityTile(
                                      title:
                                          "Email Verification",
                                      subtitle:
                                          "Receive secure email verification codes",
                                      icon:
                                          Icons.email_rounded,
                                      color:
                                          Colors.orangeAccent,
                                      value:
                                          emailVerification,

                                      onChanged:
                                          (
                                            value,
                                          ) {
                                        setState(() {
                                          emailVerification =
                                              value;
                                        });
                                      },
                                    ),

                                    const SizedBox(
                                      height:
                                          18,
                                    ),

                                    // BIOMETRIC
                                    _securityTile(
                                      title:
                                          "Biometric Login",
                                      subtitle:
                                          "Enable fingerprint authentication",
                                      icon:
                                          Icons.fingerprint_rounded,
                                      color:
                                          Colors.greenAccent,
                                      value:
                                          biometricLogin,

                                      onChanged:
                                          (
                                            value,
                                          ) {
                                        setState(() {
                                          biometricLogin =
                                              value;
                                        });
                                      },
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
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (_) =>
          const MainDashboardScreen(),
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
                                                  "ENABLE SECURITY",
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
                                  ],
                                ),
                              );
                            },
                      ),

                      const SizedBox(
                        height: 40,
                      ),
                    ],
                  ),
                ),
          ),
        ],
      ),
    );
  }

  // SECURITY TILE
  Widget _securityTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required bool value,
    required Function(bool)
    onChanged,
  }) {
    return Container(
      padding:
          const EdgeInsets.all(18),

      decoration: BoxDecoration(
        borderRadius:
            BorderRadius.circular(
              22,
            ),

        color:
            const Color(
              0xFF0D131A,
            ),

        border: Border.all(
          color:
              color.withOpacity(
                0.10,
              ),
        ),
      ),

      child: Row(
        children: [

          // ICON
          Container(
            width: 58,
            height: 58,

            decoration:
                BoxDecoration(
                  borderRadius:
                      BorderRadius.circular(
                        18,
                      ),

                  color:
                      color.withOpacity(
                        0.12,
                      ),
                ),

            child: Icon(
              icon,
              color: color,
              size: 30,
            ),
          ),

          const SizedBox(width: 18),

          // TEXT
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

              children: [

                Text(
                  title,
                  style:
                      const TextStyle(
                        color:
                            Colors.white,
                        fontWeight:
                            FontWeight.bold,
                        fontSize:
                            15,
                      ),
                ),

                const SizedBox(
                  height: 6,
                ),

                Text(
                  subtitle,
                  style:
                      TextStyle(
                        color: Colors
                            .grey
                            .shade500,
                        fontSize:
                            12,
                        height:
                            1.4,
                      ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          // SWITCH
          Switch(
            value: value,

            activeColor:
                Colors.cyanAccent,

            onChanged:
                onChanged,
          ),
        ],
      ),
    );
  }
}