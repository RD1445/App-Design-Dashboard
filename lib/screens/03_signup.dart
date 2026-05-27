// lib/screens/03_signup.dart

import 'package:flutter/material.dart';
import '05_otp_verify.dart';
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() =>
      _SignupScreenState();
}

class _SignupScreenState
    extends State<SignupScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  bool obscurePassword = true;
  bool obscureConfirmPassword =
      true;

  bool agreeTerms = true;

  final TextEditingController
      nameController =
      TextEditingController();

  final TextEditingController
      emailController =
      TextEditingController();

  final TextEditingController
      passwordController =
      TextEditingController();

  final TextEditingController
      confirmPasswordController =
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

    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController
        .dispose();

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

                  // BACK BUTTON
                  Container(
                    width: 52,
                    height: 52,

                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(
                              18),

                      color: const Color(
                        0xFF141B22,
                      ),
                    ),

                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(
                            context);
                      },

                      icon: const Icon(
                        Icons
                            .arrow_back_ios_new_rounded,
                        color:
                            Colors.white,
                        size: 20,
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // TITLE
                  const Text(
                    "Create Account",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Sign up to manage your IoT devices",
                    style: TextStyle(
                      color:
                          Colors.grey.shade500,
                      fontSize: 14,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // SIGNUP CARD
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

                            // FULL NAME
                            _buildTextField(
                              controller:
                                  nameController,
                              hint:
                                  "Full Name",
                              icon:
                                  Icons.person_rounded,
                              obscure: false,
                            ),

                            const SizedBox(
                                height: 20),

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

                              suffix:
                                  IconButton(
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
                                height: 20),

                            // CONFIRM PASSWORD
                            _buildTextField(
                              controller:
                                  confirmPasswordController,
                              hint:
                                  "Confirm Password",
                              icon:
                                  Icons
                                      .lock_outline_rounded,
                              obscure:
                                  obscureConfirmPassword,

                              suffix:
                                  IconButton(
                                onPressed: () {
                                  setState(() {
                                    obscureConfirmPassword =
                                        !obscureConfirmPassword;
                                  });
                                },

                                icon: Icon(
                                  obscureConfirmPassword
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

                            // TERMS
                            Row(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .center,

                              children: [

                                Checkbox(
                                  value:
                                      agreeTerms,

                                  activeColor:
                                      Colors
                                          .cyanAccent,

                                  onChanged:
                                      (
                                        value,
                                      ) {
                                    setState(() {
                                      agreeTerms =
                                          value!;
                                    });
                                  },
                                ),

                                Expanded(
                                  child: RichText(
                                    text:
                                        TextSpan(
                                      children: [

                                        TextSpan(
                                          text:
                                              "I agree to the ",
                                          style:
                                              TextStyle(
                                            color: Colors
                                                .grey
                                                .shade500,
                                            fontSize:
                                                13,
                                          ),
                                        ),

                                        const TextSpan(
                                          text:
                                              "Terms & Conditions",
                                          style:
                                              TextStyle(
                                            color: Colors
                                                .cyanAccent,
                                            fontWeight:
                                                FontWeight.bold,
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

                            const SizedBox(
                                height: 28),

                            // SIGNUP BUTTON
                            SizedBox(
                              width:
                                  double.infinity,

                              height: 58,

                              child:
                                  ElevatedButton(
                                onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) =>
          const OTPVerificationScreen(),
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
                                  "CREATE ACCOUNT",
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

                  const SizedBox(height: 36),

                  // LOGIN
                  Center(
                    child: Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .center,

                      children: [

                        Text(
                          "Already have an account? ",
                          style: TextStyle(
                            color: Colors
                                .grey
                                .shade500,
                            fontSize: 14,
                          ),
                        ),

                        GestureDetector(
                          onTap: () {},

                          child: const Text(
                            "Login",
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

  // TEXTFIELD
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
}