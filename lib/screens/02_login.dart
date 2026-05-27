// lib/screens/02_login.dart

import 'package:flutter/material.dart';
import '07_main_dashboard.dart';
import '03_signup.dart';
import '04_forgot_password.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  bool obscurePassword = true;
  bool rememberMe = true;

  final TextEditingController
      emailController =
      TextEditingController();

  final TextEditingController
      passwordController =
      TextEditingController();

  @override
  void initState() {
    super.initState();

    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _glowAnimation = Tween<double>(
      begin: 0.2,
      end: 0.7,
    ).animate(
      CurvedAnimation(
        parent: _glowController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _glowController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          const Color(0xFF070B10),

      body: Stack(
        children: [

          // TOP GLOW
          Positioned(
            top: -120,
            left: -120,
            child: Container(
              width: 260,
              height: 260,

              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.cyanAccent
                    .withOpacity(0.08),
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

              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blueAccent
                    .withOpacity(0.06),
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              physics:
                  const BouncingScrollPhysics(),

              padding:
                  const EdgeInsets.symmetric(
                horizontal: 28,
                vertical: 20,
              ),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  const SizedBox(height: 20),


                  const SizedBox(height: 40),

                  // TITLE
                  const Text(
                    "Welcome Back",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Login to your IoT dashboard account",
                    style: TextStyle(
                      color:
                          Colors.grey.shade500,
                      fontSize: 14,
                    ),
                  ),

                  const SizedBox(height: 50),

                  // LOGIN CARD
                  AnimatedBuilder(
                    animation:
                        _glowAnimation,

                    builder:
                        (context, child) {
                      return Container(
                        padding:
                            const EdgeInsets.all(
                                26),

                        decoration:
                            BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(
                                  32),

                          gradient:
                              const LinearGradient(
                            begin:
                                Alignment
                                    .topLeft,
                            end:
                                Alignment
                                    .bottomRight,
                            colors: [
                              Color(
                                  0xFF141B24),
                              Color(
                                  0xFF10161D),
                            ],
                          ),

                          border: Border.all(
                            color: Colors
                                .cyanAccent
                                .withOpacity(
                                    0.12),
                          ),

                          boxShadow: [
                            BoxShadow(
                              color: Colors
                                  .cyanAccent
                                  .withOpacity(
                                _glowAnimation
                                        .value *
                                    0.20,
                              ),
                              blurRadius: 30,
                              spreadRadius: 2,
                            ),
                          ],
                        ),

                        child: Column(
                          children: [

                            // EMAIL
                            _buildTextField(
                              controller:
                                  emailController,
                              hint:
                                  "Email Address",
                              icon:
                                  Icons.email_rounded,
                              obscure: false,
                            ),

                            const SizedBox(
                                height: 20),

                            // PASSWORD
                            _buildTextField(
                              controller:
                                  passwordController,
                              hint:
                                  "Password",
                              icon:
                                  Icons.lock_rounded,
                              obscure:
                                  obscurePassword,
                              suffix: IconButton(
                                onPressed: () {
                                  setState(() {
                                    obscurePassword =
                                        !obscurePassword;
                                  });
                                },
                                icon: Icon(
                                  obscurePassword
                                      ? Icons
                                          .visibility_off_rounded
                                      : Icons
                                          .visibility_rounded,
                                  color: Colors
                                      .grey
                                      .shade500,
                                ),
                              ),
                            ),

                            const SizedBox(
                                height: 18),

                            // REMEMBER + FORGOT
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment
                                      .spaceBetween,

                              children: [

                                Row(
                                  children: [

                                    Checkbox(
                                      value:
                                          rememberMe,
                                      activeColor:
                                          Colors
                                              .cyanAccent,

                                      onChanged:
                                          (
                                            value,
                                          ) {
                                        setState(() {
                                          rememberMe =
                                              value!;
                                        });
                                      },
                                    ),

                                    Text(
                                      "Remember me",
                                      style:
                                          TextStyle(
                                        color: Colors
                                            .grey
                                            .shade400,
                                        fontSize:
                                            13,
                                      ),
                                    ),
                                  ],
                                ),

                                TextButton(
                                  onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) =>
          const ForgotPasswordScreen(),
    ),
  );
},

                                  child:
                                      const Text(
                                    "Forgot Password?",
                                    style:
                                        TextStyle(
                                      color: Colors
                                          .cyanAccent,
                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(
                                height: 28),

                            // LOGIN BUTTON
                            SizedBox(
                              width:
                                  double.infinity,

                              height: 58,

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
                                      Colors
                                          .black,

                                  elevation:
                                      18,

                                  shadowColor:
                                      Colors
                                          .cyanAccent
                                          .withOpacity(
                                              0.4),

                                  shape:
                                      RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(
                                            18),
                                  ),
                                ),

                                child:
                                    const Text(
                                  "LOGIN",
                                  style:
                                      TextStyle(
                                    fontWeight:
                                        FontWeight.bold,
                                    fontSize:
                                        16,
                                    letterSpacing:
                                        1,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(
                                height: 30),

                            Row(
                              children: [

                                Expanded(
                                  child:
                                      Divider(
                                    color: Colors
                                        .white
                                        .withOpacity(
                                            0.08),
                                  ),
                                ),

                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(
                                    horizontal:
                                        12,
                                  ),

                                  child: Text(
                                    "OR CONTINUE WITH",
                                    style:
                                        TextStyle(
                                      color: Colors
                                          .grey
                                          .shade600,
                                      fontSize:
                                          11,
                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),
                                ),

                                Expanded(
                                  child:
                                      Divider(
                                    color: Colors
                                        .white
                                        .withOpacity(
                                            0.08),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(
                                height: 24),

                            // SOCIAL LOGIN
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment
                                      .spaceBetween,

                              children: [

                                _socialButton(
                                  icon:
                                      Icons.g_mobiledata_rounded,
                                  color:
                                      Colors.redAccent,
                                ),

                                _socialButton(
                                  icon:
                                      Icons.apple_rounded,
                                  color:
                                      Colors.white,
                                ),

                                _socialButton(
                                  icon:
                                      Icons
                                          .facebook_rounded,
                                  color:
                                      Colors.blueAccent,
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 36),

                  // SIGNUP
                  Center(
                    child: Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .center,

                      children: [

                        Text(
                          "Don't have an account? ",
                          style: TextStyle(
                            color: Colors
                                .grey
                                .shade500,
                            fontSize: 14,
                          ),
                        ),

                        GestureDetector(
                          onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) =>
          const SignupScreen(),
    ),
  );
},

                          child: const Text(
                            "Sign Up",
                            style: TextStyle(
                              color:
                                  Colors
                                      .cyanAccent,
                              fontWeight:
                                  FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // TEXT FIELD
  Widget _buildTextField({
    required TextEditingController
        controller,
    required String hint,
    required IconData icon,
    required bool obscure,
    Widget? suffix,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,

      style:
          const TextStyle(
        color: Colors.white,
      ),

      decoration: InputDecoration(
        hintText: hint,

        hintStyle: TextStyle(
          color:
              Colors.grey.shade600,
        ),

        prefixIcon: Icon(
          icon,
          color:
              Colors.grey.shade500,
        ),

        suffixIcon: suffix,

        filled: true,
        fillColor:
            const Color(0xFF0D131A),

        contentPadding:
            const EdgeInsets.symmetric(
          vertical: 22,
        ),

        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(
                  18),

          borderSide: BorderSide(
            color: Colors.white
                .withOpacity(0.05),
          ),
        ),

        enabledBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(
                  18),

          borderSide: BorderSide(
            color: Colors.white
                .withOpacity(0.05),
          ),
        ),

        focusedBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(
                  18),

          borderSide:
              const BorderSide(
            color:
                Colors.cyanAccent,
          ),
        ),
      ),
    );
  }

  // SOCIAL BUTTON
  Widget _socialButton({
    required IconData icon,
    required Color color,
  }) {
    return Container(
      width: 78,
      height: 60,

      decoration: BoxDecoration(
        borderRadius:
            BorderRadius.circular(18),

        color:
            const Color(0xFF141B22),

        border: Border.all(
          color:
              Colors.white.withOpacity(
                  0.05),
        ),
      ),

      child: Icon(
        icon,
        color: color,
        size: 34,
      ),
    );
  }
}