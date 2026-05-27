// lib/screens/19_user_profile.dart

import 'package:flutter/material.dart';
import '02_login.dart';
import '23_profile_settings.dart';
import '24_device_settings.dart';
import '25_network_settings.dart';
import '26_notification_settings.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});

  @override
  State<UserProfileScreen> createState() =>
      _UserProfileScreenState();
}

class _UserProfileScreenState
    extends State<UserProfileScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController
      _glowController;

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

    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark
              ? const Color(
                  0xFF070B10,
                )
              : Colors.white,

      appBar: AppBar(
        elevation: 0,
        backgroundColor:
            Colors.transparent,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(
              context,
            );
          },

          icon: Icon(
            Icons
                .arrow_back_ios_new_rounded,

            color:
                isDark
                    ? Colors.white
                    : Colors.black87,
          ),
        ),

        title: Text(
          "Profile",

          style: TextStyle(
            color:
                isDark
                    ? Colors.white
                    : Colors.black87,

            fontWeight:
                FontWeight.bold,

            fontSize: 22,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          physics:
              const BouncingScrollPhysics(),

          padding:
              const EdgeInsets.all(
            20,
          ),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment
                    .start,

            children: [

              // PROFILE CARD
              AnimatedBuilder(
                animation:
                    _glowAnimation,

                builder:
                    (
                      context,
                      child,
                    ) {

                      return Container(
                        width:
                            double.infinity,

                        padding:
                            const EdgeInsets.all(
                          28,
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
                                Alignment
                                    .bottomRight,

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
                                    _glowAnimation
                                            .value *
                                        0.18,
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

                            // AVATAR
                            Container(
                              width: 120,
                              height: 120,

                              decoration:
                                  BoxDecoration(
                                borderRadius:
                                    BorderRadius.circular(
                                  36,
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
                              ),

                              child:
                                  const Icon(
                                Icons
                                    .person_rounded,

                                color:
                                    Colors.white,

                                size:
                                    64,
                              ),
                            ),

                            const SizedBox(
                              height: 24,
                            ),

                            Text(
                              "Raghul Deepan",

                              style:
                                  TextStyle(
                                color:
                                    isDark
                                        ? Colors
                                            .white
                                        : Colors
                                            .black87,

                                fontWeight:
                                    FontWeight
                                        .bold,

                                fontSize:
                                    28,
                              ),
                            ),

                            const SizedBox(
                              height: 8,
                            ),

                            Text(
                              "IoT System Administrator",

                              style:
                                  TextStyle(
                                color: Colors
                                    .grey
                                    .shade500,

                                fontSize:
                                    14,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
              ),

              const SizedBox(
                height: 30,
              ),

              // ACCOUNT OPTIONS
              Text(
                "Account Options",

                style: TextStyle(
                  color:
                      isDark
                          ? Colors.white
                          : Colors.black87,

                  fontWeight:
                      FontWeight.bold,

                  fontSize: 22,
                ),
              ),

              const SizedBox(
                height: 18,
              ),

              // EDIT PROFILE
              

              // SECURITY
              _menuTile(
                context,

                title:
                    "AI Insights",

                subtitle:
                    "Real time insights and monitoring",

                icon:
                    Icons.psychology_rounded,

                color:
                    Colors.redAccent,

                screen:
                    const AIInsightsScreen(),
              ),

              const SizedBox(
                height: 14,
              ),

              // NOTIFICATIONS
              _menuTile(
                context,

                title:
                    "Firmware Updates",

                subtitle:
                    "Keep your devices up to date",

                icon: Icons
                    .notifications_active_rounded,

                color:
                    Colors.greenAccent,

                screen:
                    const FirmwareUpdateScreen(),
              ),

              const SizedBox(
                height: 14,
              ),

              // PRIVACY
              _menuTile(
                context,

                title:
                    "Cloud Backup",

                subtitle:
                    "Manage your cloud backup settings",

                icon:
                    Icons.lock_rounded,

                color:
                    Colors.orangeAccent,

                screen:
                    const CloudBackupScreen(),
              ),

              const SizedBox(
                height: 40,
              ),

              // LOGOUT BUTTON
              SizedBox(
                width:
                    double.infinity,

                child:
                    ElevatedButton(
                  onPressed: () async {

  final shouldLogout =
      await showDialog(
    context: context,

    builder: (context) {

      return AlertDialog(
        backgroundColor:
            const Color(
                0xFF141B24),

        shape:
            RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(
                  24),
        ),

        title: const Text(
          "Logout",
          style: TextStyle(
            color: Colors.white,
            fontWeight:
                FontWeight.bold,
          ),
        ),

        content: const Text(
          "Are you sure you want to logout?",

          style: TextStyle(
            color: Colors.white70,
          ),
        ),

        actions: [

          TextButton(
            onPressed: () {
              Navigator.pop(
                context,
                false,
              );
            },

            child: const Text(
              "Cancel",
              style: TextStyle(
                color: Colors.grey,
              ),
            ),
          ),

          ElevatedButton(
            onPressed: () {
              Navigator.pop(
                context,
                true,
              );
            },

            style:
                ElevatedButton.styleFrom(
              backgroundColor:
                  Colors.redAccent,
            ),

            child: const Text(
              "Logout",
            ),
          ),
        ],
      );
    },
  );

  if (shouldLogout == true) {

    Navigator.pushAndRemoveUntil(
      context,

      MaterialPageRoute(
        builder:
            (_) =>
                const LoginScreen(),
      ),

      (route) => false,
    );
  }
},

                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        Colors.redAccent,

                    foregroundColor:
                        Colors.white,

                    minimumSize:
                        const Size(
                      double.infinity,
                      60,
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
                    "Logout Account",

                    style: TextStyle(
                      fontWeight:
                          FontWeight.bold,

                      fontSize: 16,
                    ),
                  ),
                ),
              ),

              const SizedBox(
                height: 40,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // MENU TILE
  Widget _menuTile(
    BuildContext context, {

    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Widget screen,
  }) {

    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    return GestureDetector(

      onTap: () {

        Navigator.push(
          context,

          MaterialPageRoute(
            builder:
                (_) => screen,
          ),
        );
      },

      child: Container(
        padding:
            const EdgeInsets.all(
          18,
        ),

        decoration:
            BoxDecoration(
          borderRadius:
              BorderRadius.circular(
            24,
          ),

          gradient:
              const LinearGradient(
            colors: [
              Color(
                0xFF141B24,
              ),

              Color(
                0xFF10161D,
              ),
            ],
          ),

          border: Border.all(
            color:
                color.withOpacity(
              0.12,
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

            const SizedBox(
              width: 18,
            ),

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
                        TextStyle(
                      color:
                          isDark
                              ? Colors
                                  .white
                              : Colors
                                  .black87,

                      fontWeight:
                          FontWeight
                              .bold,

                      fontSize:
                          16,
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
                    ),
                  ),
                ],
              ),
            ),

            Icon(
              Icons
                  .arrow_forward_ios_rounded,

              color:
                  Colors.grey.shade500,

              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}