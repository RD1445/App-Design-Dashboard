// lib/screens/27_security_center.dart

import 'package:flutter/material.dart';

class SecurityCenterScreen extends StatefulWidget {
  const SecurityCenterScreen({super.key});

  @override
  State<SecurityCenterScreen> createState() =>
      _SecurityCenterScreenState();
}

class _SecurityCenterScreenState
    extends State<SecurityCenterScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  bool firewallEnabled = true;
  bool biometricAuth = true;
  bool cloudEncryption = true;
  bool remoteAccess = false;

  final List<Map<String, dynamic>> threats = [
    {
      "title": "Unauthorized Login Attempt",
      "time": "2 mins ago",
      "severity": "High",
      "icon": Icons.warning_amber_rounded,
      "color": Colors.redAccent,
    },
    {
      "title": "Cloud Backup Secured",
      "time": "15 mins ago",
      "severity": "Safe",
      "icon": Icons.verified_user_rounded,
      "color": Colors.greenAccent,
    },
    {
      "title": "Firmware Integrity Verified",
      "time": "1 hour ago",
      "severity": "Verified",
      "icon": Icons.security_rounded,
      "color": Colors.cyanAccent,
    },
  ];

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
          "Security Center",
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
                  Icons.shield_rounded,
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

              // SECURITY HERO CARD
              AnimatedBuilder(
                animation: _glowAnimation,
                builder: (context, child) {
                  return Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.all(26),

                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(
                              32),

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
                            .greenAccent
                            .withOpacity(
                                0.12),
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: Colors
                              .greenAccent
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

                    child: Column(
                      children: [

                        // SHIELD ICON
                        Container(
                          width: 110,
                          height: 110,

                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius
                                    .circular(
                                        32),

                            gradient:
                                const LinearGradient(
                              colors: [
                                Color(
                                    0xFF00E676),
                                Color(
                                    0xFF00B248),
                              ],
                            ),

                            boxShadow: [
                              BoxShadow(
                                color: Colors
                                    .greenAccent
                                    .withOpacity(
                                      0.35,
                                    ),
                                blurRadius: 30,
                              ),
                            ],
                          ),

                          child: const Icon(
                            Icons.shield_rounded,
                            color: Colors.white,
                            size: 58,
                          ),
                        ),

                        const SizedBox(height: 24),

                        Text(
                          "System Protected",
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
                            fontSize: 28,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          "Advanced security monitoring and threat protection for your IoT infrastructure.",
                          textAlign:
                              TextAlign.center,
                          style: TextStyle(
                            color: Colors
                                .grey
                                .shade500,
                            fontSize: 13,
                            height: 1.6,
                          ),
                        ),

                        const SizedBox(height: 30),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceAround,
                          children: [

                            _heroMetric(
                              title: "Threats",
                              value: "02",
                              color:
                                  Colors.redAccent,
                            ),

                            _heroMetric(
                              title: "Secured",
                              value: "98%",
                              color: Colors
                                  .greenAccent,
                            ),

                            _heroMetric(
                              title: "Devices",
                              value: "24",
                              color: Colors
                                  .cyanAccent,
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 30),

              // SECURITY SETTINGS
              Text(
                "Security Controls",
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

              _toggleCard(
                context,
                title: "Firewall Protection",
                subtitle:
                    "Monitor incoming network activity",
                value: firewallEnabled,
                icon: Icons.security_rounded,
                color: Colors.greenAccent,
                onChanged: (value) {
                  setState(() {
                    firewallEnabled =
                        value;
                  });
                },
              ),

              const SizedBox(height: 16),

              _toggleCard(
                context,
                title:
                    "Biometric Authentication",
                subtitle:
                    "Enable fingerprint access",
                value: biometricAuth,
                icon:
                    Icons.fingerprint_rounded,
                color: Colors.cyanAccent,
                onChanged: (value) {
                  setState(() {
                    biometricAuth =
                        value;
                  });
                },
              ),

              const SizedBox(height: 16),

              _toggleCard(
                context,
                title: "Cloud Encryption",
                subtitle:
                    "Encrypt all cloud backups",
                value: cloudEncryption,
                icon:
                    Icons.lock_rounded,
                color: Colors.orangeAccent,
                onChanged: (value) {
                  setState(() {
                    cloudEncryption =
                        value;
                  });
                },
              ),

              const SizedBox(height: 16),

              _toggleCard(
                context,
                title: "Remote Access",
                subtitle:
                    "Allow external device access",
                value: remoteAccess,
                icon:
                    Icons.router_rounded,
                color: Colors.redAccent,
                onChanged: (value) {
                  setState(() {
                    remoteAccess =
                        value;
                  });
                },
              ),

              const SizedBox(height: 30),

              // THREAT LOGS
              Text(
                "Threat Monitoring",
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

              ...threats.map(
                (threat) => Padding(
                  padding:
                      const EdgeInsets.only(
                          bottom: 16),

                  child: _threatCard(
                    context,
                    title: threat["title"],
                    time: threat["time"],
                    severity:
                        threat["severity"],
                    icon: threat["icon"],
                    color:
                        threat["color"],
                  ),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),

      floatingActionButton:
          FloatingActionButton.extended(
        backgroundColor:
            const Color(0xFF00D9FF),

        foregroundColor: Colors.black,

        elevation: 16,

        onPressed: () {},

        icon: const Icon(
          Icons.gpp_good_rounded,
        ),

        label: const Text(
          "Run Security Scan",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // HERO METRIC
  Widget _heroMetric({
    required String title,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [

        Text(
          value,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),

        const SizedBox(height: 6),

        Text(
          title,
          style: TextStyle(
            color:
                Colors.grey.shade500,
            fontWeight:
                FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // TOGGLE CARD
  Widget _toggleCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required bool value,
    required IconData icon,
    required Color color,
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

  // THREAT CARD
  Widget _threatCard(
    BuildContext context, {
    required String title,
    required String time,
    required String severity,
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
            width: 60,
            height: 60,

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

                const SizedBox(height: 8),

                Text(
                  time,
                  style: TextStyle(
                    color: Colors
                        .grey
                        .shade500,
                    fontSize: 12,
                  ),
                ),

                const SizedBox(height: 10),

                Container(
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),

                  decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.circular(
                            20),

                    color:
                        color.withOpacity(
                            0.12),
                  ),

                  child: Text(
                    severity,
                    style: TextStyle(
                      color: color,
                      fontWeight:
                          FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Icon(
            Icons.arrow_forward_ios_rounded,
            size: 18,
            color:
                Colors.grey.shade500,
          ),
        ],
      ),
    );
  }
}