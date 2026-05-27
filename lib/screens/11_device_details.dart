// lib/screens/11_device_details.dart

import 'package:flutter/material.dart';

class DeviceDetailsScreen extends StatefulWidget {
  const DeviceDetailsScreen({super.key});

  @override
  State<DeviceDetailsScreen> createState() =>
      _DeviceDetailsScreenState();
}

class _DeviceDetailsScreenState
    extends State<DeviceDetailsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  bool devicePower = true;
  bool autoMode = true;

  @override
  void initState() {
    super.initState();

    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _glowAnimation = Tween<double>(
      begin: 0.25,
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
        Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF070B10) : Colors.white,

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
                isDark ? Colors.white : Colors.black87,
          ),
        ),

        title: Text(
          "Device Details",
          style: TextStyle(
            color:
                isDark ? Colors.white : Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 18),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDark
                    ? const Color(0xFF141B22)
                    : Colors.grey.shade200,
              ),
              child: IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.settings_rounded,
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

              // DEVICE HERO CARD
              AnimatedBuilder(
                animation: _glowAnimation,
                builder: (context, child) {
                  return Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.all(24),

                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(30),

                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end:
                            Alignment.bottomRight,
                        colors: isDark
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
                        color: Colors.cyanAccent
                            .withOpacity(0.12),
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: Colors
                              .cyanAccent
                              .withOpacity(
                                  _glowAnimation
                                          .value *
                                      0.18),
                          blurRadius: 30,
                          spreadRadius: 2,
                        ),
                      ],
                    ),

                    child: Column(
                      children: [

                        // DEVICE ICON
                        Container(
                          width: 95,
                          height: 95,

                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius
                                    .circular(28),

                            gradient:
                                const LinearGradient(
                              colors: [
                                Color(0xFF00E5FF),
                                Color(0xFF0066FF),
                              ],
                            ),

                            boxShadow: [
                              BoxShadow(
                                color: Colors
                                    .cyanAccent
                                    .withOpacity(
                                        0.35),
                                blurRadius: 25,
                              ),
                            ],
                          ),

                          child: const Icon(
                            Icons.memory_rounded,
                            color: Colors.white,
                            size: 48,
                          ),
                        ),

                        const SizedBox(height: 22),

                        Text(
                          "ESP32 Main Controller",
                          style: TextStyle(
                            color: isDark
                                ? Colors.white
                                : Colors.black87,
                            fontSize: 24,
                            fontWeight:
                                FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 10),

                        Container(
                          padding:
                              const EdgeInsets
                                  .symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),

                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius
                                    .circular(30),
                            color: Colors
                                .greenAccent
                                .withOpacity(0.12),
                          ),

                          child: const Row(
                            mainAxisSize:
                                MainAxisSize.min,
                            children: [

                              Icon(
                                Icons.circle,
                                size: 10,
                                color:
                                    Colors.greenAccent,
                              ),

                              SizedBox(width: 8),

                              Text(
                                "ONLINE",
                                style: TextStyle(
                                  color:
                                      Colors.greenAccent,
                                  fontWeight:
                                      FontWeight.bold,
                                  letterSpacing: 1,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 22),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceAround,
                          children: [

                            _heroStat(
                              title: "TEMP",
                              value: "28°C",
                              color:
                                  Colors.orangeAccent,
                            ),

                            _heroStat(
                              title: "HUMID",
                              value: "56%",
                              color:
                                  Colors.blueAccent,
                            ),

                            _heroStat(
                              title: "SIGNAL",
                              value: "-85",
                              color:
                                  Colors.greenAccent,
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 30),

              // QUICK CONTROLS TITLE
              Text(
                "Quick Controls",
                style: TextStyle(
                  color: isDark
                      ? Colors.white
                      : Colors.black87,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 18),

              // POWER SWITCH
              _switchCard(
                context,
                title: "Device Power",
                subtitle:
                    "Turn the main controller on/off",
                icon:
                    Icons.power_settings_new_rounded,
                color: Colors.redAccent,
                value: devicePower,
                onChanged: (value) {
                  setState(() {
                    devicePower = value;
                  });
                },
              ),

              const SizedBox(height: 16),

              // AUTO MODE
              _switchCard(
                context,
                title: "Automation Mode",
                subtitle:
                    "Enable automatic smart control",
                icon:
                    Icons.auto_mode_rounded,
                color: Colors.cyanAccent,
                value: autoMode,
                onChanged: (value) {
                  setState(() {
                    autoMode = value;
                  });
                },
              ),

              const SizedBox(height: 30),

              // DEVICE INFORMATION
              Text(
                "Device Information",
                style: TextStyle(
                  color: isDark
                      ? Colors.white
                      : Colors.black87,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),

              const SizedBox(height: 18),

              _infoTile(
                context,
                label: "Device ID",
                value: "NX-ESP32-2026",
              ),

              _infoTile(
                context,
                label: "Firmware Version",
                value: "v2.4.1 Stable",
              ),

              _infoTile(
                context,
                label: "MAC Address",
                value: "AC:67:B2:98:12:FE",
              ),

              _infoTile(
                context,
                label: "IP Address",
                value: "192.168.1.104",
              ),

              _infoTile(
                context,
                label: "Last Updated",
                value: "2 minutes ago",
              ),

              const SizedBox(height: 35),

              // OPEN HARDWARE PAGE BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      '/hardware',
                    );
                  },

                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(0xFF00D9FF),

                    foregroundColor:
                        Colors.black,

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
                        Colors.cyanAccent
                            .withOpacity(0.4),
                  ),

                  child: const Text(
                    "View Hardware Details",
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

  // HERO STATS
  Widget _heroStat({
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
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 6),

        Text(
          title,
          style: TextStyle(
            color: Colors.grey.shade500,
            fontWeight: FontWeight.w600,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }

  // SWITCH CARD
  Widget _switchCard(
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
          colors: isDark
              ? [
                  const Color(0xFF141B24),
                  const Color(0xFF10161D),
                ]
              : [
                  Colors.white,
                  Colors.grey.shade100,
                ],
        ),

        border: Border.all(
          color: color.withOpacity(0.12),
        ),
      ),

      child: Row(
        children: [

          Container(
            width: 58,
            height: 58,

            decoration: BoxDecoration(
              borderRadius:
                  BorderRadius.circular(18),
              color: color.withOpacity(0.12),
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
                  CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: TextStyle(
                    color: isDark
                        ? Colors.white
                        : Colors.black87,
                    fontWeight:
                        FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  subtitle,
                  style: TextStyle(
                    color:
                        Colors.grey.shade500,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          Switch(
            value: value,
            onChanged: onChanged,
            activeColor:
                Colors.cyanAccent,
          ),
        ],
      ),
    );
  }

  // INFO TILE
  Widget _infoTile(
    BuildContext context, {
    required String label,
    required String value,
  }) {
    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    return Container(
      margin:
          const EdgeInsets.only(bottom: 14),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        borderRadius:
            BorderRadius.circular(20),

        color: isDark
            ? const Color(0xFF141B24)
            : Colors.grey.shade100,

        border: Border.all(
          color:
              Colors.white.withOpacity(0.04),
        ),
      ),

      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

        children: [

          Text(
            label,
            style: TextStyle(
              color: Colors.grey.shade500,
              fontSize: 14,
            ),
          ),

          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                color: isDark
                    ? Colors.white
                    : Colors.black87,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}