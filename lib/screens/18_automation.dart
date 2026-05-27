// lib/screens/18_settings.dart

import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() =>
      _SettingsScreenState();
}

class _SettingsScreenState
    extends State<SettingsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  bool darkMode = true;
  bool notifications = true;
  bool autoSync = true;
  bool biometricLock = false;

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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark
              ? const Color(0xFF070B10)
              : Colors.white,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color:
                isDark
                    ? Colors.white
                    : Colors.black87,
          ),
        ),

        title: Text(
          "Settings",
          style: TextStyle(
            color:
                isDark
                    ? Colors.white
                    : Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),

        actions: [
          Padding(
            padding:
                const EdgeInsets.only(right: 18),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color:
                    isDark
                        ? const Color(
                            0xFF141B22)
                        : Colors.grey.shade200,
              ),
              child: IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.tune_rounded,
                  color: Colors.cyanAccent,
                ),
              ),
            ),
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          physics:
              const BouncingScrollPhysics(),

          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              // PROFILE CARD
              AnimatedBuilder(
                animation: _glowAnimation,
                builder: (context, child) {
                  return Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.all(24),

                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(
                              30),

                      gradient: LinearGradient(
                        begin:
                            Alignment.topLeft,
                        end: Alignment
                            .bottomRight,
                        colors:
                            isDark
                                ? [
                                  const Color(
                                      0xFF141B24),
                                  const Color(
                                      0xFF10161D),
                                ]
                                : [
                                  Colors.white,
                                  Colors
                                      .grey
                                      .shade100,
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
                                    0.18,
                              ),
                          blurRadius: 30,
                          spreadRadius: 2,
                        ),
                      ],
                    ),

                    child: Row(
                      children: [

                        // PROFILE IMAGE
                        Container(
                          width: 82,
                          height: 82,

                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius
                                    .circular(
                                        26),

                            gradient:
                                const LinearGradient(
                              colors: [
                                Color(
                                    0xFF00E5FF),
                                Color(
                                    0xFF0066FF),
                              ],
                            ),

                            boxShadow: [
                              BoxShadow(
                                color: Colors
                                    .cyanAccent
                                    .withOpacity(
                                      0.35,
                                    ),
                                blurRadius: 24,
                              ),
                            ],
                          ),

                          child: const Icon(
                            Icons.person_rounded,
                            color: Colors.white,
                            size: 42,
                          ),
                        ),

                        const SizedBox(width: 20),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,

                            children: [

                              Text(
                                "Raghul Deepan",
                                style: TextStyle(
                                  color:
                                      isDark
                                          ? Colors
                                              .white
                                          : Colors
                                              .black87,
                                  fontWeight:
                                      FontWeight
                                          .bold,
                                  fontSize: 22,
                                ),
                              ),

                              const SizedBox(
                                  height: 6),

                              Text(
                                "IoT System Administrator",
                                style: TextStyle(
                                  color: Colors
                                      .grey
                                      .shade500,
                                  fontSize: 13,
                                ),
                              ),

                              const SizedBox(
                                  height: 14),

                              Container(
                                padding:
                                    const EdgeInsets.symmetric(
                                  horizontal:
                                      14,
                                  vertical: 8,
                                ),

                                decoration:
                                    BoxDecoration(
                                  borderRadius:
                                      BorderRadius.circular(
                                          30),

                                  color: Colors
                                      .greenAccent
                                      .withOpacity(
                                          0.12),
                                ),

                                child: const Text(
                                  "ONLINE",
                                  style:
                                      TextStyle(
                                    color: Colors
                                        .greenAccent,
                                    fontWeight:
                                        FontWeight
                                            .bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 30),

              // GENERAL SETTINGS
              Text(
                "General Settings",
                style: TextStyle(
                  color:
                      isDark
                          ? Colors.white
                          : Colors.black87,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),

              const SizedBox(height: 18),

              _switchTile(
                context,
                title: "Dark Mode",
                subtitle:
                    "Enable dark themed interface",
                icon:
                    Icons.dark_mode_rounded,
                color: Colors.purpleAccent,
                value: darkMode,
                onChanged: (value) {
                  setState(() {
                    darkMode = value;
                  });
                },
              ),

              const SizedBox(height: 16),

              _switchTile(
                context,
                title: "Push Notifications",
                subtitle:
                    "Receive system alert notifications",
                icon:
                    Icons.notifications_active_rounded,
                color: Colors.cyanAccent,
                value: notifications,
                onChanged: (value) {
                  setState(() {
                    notifications = value;
                  });
                },
              ),

              const SizedBox(height: 16),

              _switchTile(
                context,
                title: "Automatic Sync",
                subtitle:
                    "Sync hardware data automatically",
                icon:
                    Icons.sync_rounded,
                color: Colors.greenAccent,
                value: autoSync,
                onChanged: (value) {
                  setState(() {
                    autoSync = value;
                  });
                },
              ),

              const SizedBox(height: 16),

              _switchTile(
                context,
                title: "Biometric Lock",
                subtitle:
                    "Secure app using fingerprint",
                icon:
                    Icons.fingerprint_rounded,
                color: Colors.orangeAccent,
                value: biometricLock,
                onChanged: (value) {
                  setState(() {
                    biometricLock = value;
                  });
                },
              ),

              const SizedBox(height: 30),

              // SYSTEM OPTIONS
              Text(
                "System Options",
                style: TextStyle(
                  color:
                      isDark
                          ? Colors.white
                          : Colors.black87,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),

              const SizedBox(height: 18),

              _menuTile(
                context,
                title: "Connected Devices",
                subtitle:
                    "Manage linked IoT devices",
                icon:
                    Icons.devices_rounded,
                color: Colors.cyanAccent,
              ),

              const SizedBox(height: 14),

              _menuTile(
                context,
                title: "Cloud Backup",
                subtitle:
                    "Backup analytics and reports",
                icon:
                    Icons.cloud_upload_rounded,
                color: Colors.greenAccent,
              ),

              const SizedBox(height: 14),

              _menuTile(
                context,
                title: "Firmware Update",
                subtitle:
                    "Update ESP32 and Raspberry Pi",
                icon:
                    Icons.system_update_rounded,
                color: Colors.orangeAccent,
              ),

              const SizedBox(height: 14),

              _menuTile(
                context,
                title: "Privacy & Security",
                subtitle:
                    "Manage app security settings",
                icon:
                    Icons.security_rounded,
                color: Colors.redAccent,
              ),

              const SizedBox(height: 40),

              // LOGOUT BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},

                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        Colors.redAccent,

                    foregroundColor:
                        Colors.white,

                    minimumSize:
                        const Size(
                            double.infinity,
                            60),

                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(
                              18),
                    ),

                    elevation: 14,

                    shadowColor:
                        Colors.redAccent
                            .withOpacity(
                                0.35),
                  ),

                  child: const Text(
                    "Logout",
                    style: TextStyle(
                      fontWeight:
                          FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // SWITCH TILE
  Widget _switchTile(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required bool value,
    required Function(bool) onChanged,
  }) {
    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        borderRadius:
            BorderRadius.circular(24),

        gradient: LinearGradient(
          colors:
              isDark
                  ? [
                    const Color(
                        0xFF141B24),
                    const Color(
                        0xFF10161D),
                  ]
                  : [
                    Colors.white,
                    Colors.grey.shade100,
                  ],
        ),

        border: Border.all(
          color:
              color.withOpacity(0.12),
        ),
      ),

      child: Row(
        children: [

          Container(
            width: 58,
            height: 58,

            decoration: BoxDecoration(
              borderRadius:
                  BorderRadius.circular(
                      18),

              color:
                  color.withOpacity(
                      0.12),
            ),

            child: Icon(
              icon,
              color: color,
              size: 30,
            ),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

              children: [

                Text(
                  title,
                  style: TextStyle(
                    color:
                        isDark
                            ? Colors
                                .white
                            : Colors
                                .black87,
                    fontWeight:
                        FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors
                        .grey
                        .shade500,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          Switch(
            value: value,
            activeColor:
                Colors.cyanAccent,
            onChanged: onChanged,
          ),
        ],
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
  }) {
    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        borderRadius:
            BorderRadius.circular(24),

        gradient: LinearGradient(
          colors:
              isDark
                  ? [
                    const Color(
                        0xFF141B24),
                    const Color(
                        0xFF10161D),
                  ]
                  : [
                    Colors.white,
                    Colors.grey.shade100,
                  ],
        ),

        border: Border.all(
          color:
              color.withOpacity(0.12),
        ),
      ),

      child: Row(
        children: [

          Container(
            width: 58,
            height: 58,

            decoration: BoxDecoration(
              borderRadius:
                  BorderRadius.circular(
                      18),

              color:
                  color.withOpacity(
                      0.12),
            ),

            child: Icon(
              icon,
              color: color,
              size: 30,
            ),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

              children: [

                Text(
                  title,
                  style: TextStyle(
                    color:
                        isDark
                            ? Colors
                                .white
                            : Colors
                                .black87,
                    fontWeight:
                        FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors
                        .grey
                        .shade500,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          Icon(
            Icons.arrow_forward_ios_rounded,
            color:
                Colors.grey.shade500,
            size: 18,
          ),
        ],
      ),
    );
  }
}