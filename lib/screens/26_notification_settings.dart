// lib/screens/26_firmware_update.dart

import 'package:flutter/material.dart';

class FirmwareUpdateScreen extends StatefulWidget {
  const FirmwareUpdateScreen({super.key});

  @override
  State<FirmwareUpdateScreen> createState() =>
      _FirmwareUpdateScreenState();
}

class _FirmwareUpdateScreenState
    extends State<FirmwareUpdateScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  double updateProgress = 0.64;

  final List<Map<String, dynamic>> devices = [
    {
      "name": "ESP32 Main Controller",
      "version": "v2.4.1",
      "latest": "v2.5.0",
      "status": "Update Available",
      "icon": Icons.memory_rounded,
      "color": Colors.orangeAccent,
    },
    {
      "name": "Raspberry Pi Gateway",
      "version": "v4.1.8",
      "latest": "v4.1.8",
      "status": "Up To Date",
      "icon": Icons.router_rounded,
      "color": Colors.greenAccent,
    },
    {
      "name": "GSM Communication Module",
      "version": "v1.8.0",
      "latest": "v2.0.0",
      "status": "Critical Update",
      "icon": Icons.sim_card_rounded,
      "color": Colors.redAccent,
    },
    {
      "name": "SHT35 Sensor Firmware",
      "version": "v3.0.2",
      "latest": "v3.1.0",
      "status": "Update Available",
      "icon": Icons.sensors_rounded,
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
          "Firmware Updates",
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
                  Icons.system_update_alt_rounded,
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

              // HERO CARD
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

                    child: Column(
                      children: [

                        // ICON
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
                                blurRadius: 30,
                              ),
                            ],
                          ),

                          child: const Icon(
                            Icons.system_update_rounded,
                            color: Colors.white,
                            size: 58,
                          ),
                        ),

                        const SizedBox(height: 24),

                        Text(
                          "Firmware Center",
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
                          "Manage OTA firmware updates for all connected IoT hardware modules.",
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

                        // UPDATE PROGRESS
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,
                          children: [

                            Text(
                              "Current Update",
                              style: TextStyle(
                                color: Colors
                                    .grey
                                    .shade500,
                                fontSize: 13,
                              ),
                            ),

                            Text(
                              "64%",
                              style: TextStyle(
                                color: Colors
                                    .cyanAccent,
                                fontWeight:
                                    FontWeight
                                        .bold,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        ClipRRect(
                          borderRadius:
                              BorderRadius.circular(
                                  30),

                          child:
                              LinearProgressIndicator(
                            value:
                                updateProgress,
                            minHeight: 12,

                            backgroundColor:
                                Colors.white
                                    .withOpacity(
                                        0.08),

                            valueColor:
                                const AlwaysStoppedAnimation(
                              Colors.cyanAccent,
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceAround,
                          children: [

                            _heroMetric(
                              title: "Devices",
                              value: "24",
                              color: Colors
                                  .cyanAccent,
                            ),

                            _heroMetric(
                              title: "Updates",
                              value: "03",
                              color: Colors
                                  .orangeAccent,
                            ),

                            _heroMetric(
                              title: "Stable",
                              value: "21",
                              color: Colors
                                  .greenAccent,
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 30),

              // TITLE
              Text(
                "Device Firmware",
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

              // DEVICE LIST
              ...devices.map(
                (device) => Padding(
                  padding:
                      const EdgeInsets.only(
                          bottom: 16),

                  child: _deviceCard(
                    context,
                    name: device["name"],
                    version:
                        device["version"],
                    latest:
                        device["latest"],
                    status:
                        device["status"],
                    icon: device["icon"],
                    color:
                        device["color"],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // UPDATE STATUS
              Text(
                "Update Status",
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

              Row(
                children: [

                  Expanded(
                    child: _statusCard(
                      context,
                      title: "Download",
                      value: "18 MB/s",
                      icon:
                          Icons.download_rounded,
                      color:
                          Colors.greenAccent,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: _statusCard(
                      context,
                      title:
                          "Install State",
                      value: "Stable",
                      icon:
                          Icons.check_circle_rounded,
                      color:
                          Colors.cyanAccent,
                    ),
                  ),
                ],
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
          Icons.system_update_rounded,
        ),

        label: const Text(
          "Update All",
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

  // DEVICE CARD
  Widget _deviceCard(
    BuildContext context, {
    required String name,
    required String version,
    required String latest,
    required String status,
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
        crossAxisAlignment:
            CrossAxisAlignment.start,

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
                  name,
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

                const SizedBox(height: 10),

                Row(
                  children: [

                    Text(
                      "Current: ",
                      style: TextStyle(
                        color: Colors
                            .grey
                            .shade500,
                        fontSize: 12,
                      ),
                    ),

                    Text(
                      version,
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
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                Row(
                  children: [

                    Text(
                      "Latest: ",
                      style: TextStyle(
                        color: Colors
                            .grey
                            .shade500,
                        fontSize: 12,
                      ),
                    ),

                    Text(
                      latest,
                      style: TextStyle(
                        color: color,
                        fontWeight:
                            FontWeight
                                .bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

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
                    status,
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

  // STATUS CARD
  Widget _statusCard(
    BuildContext context, {
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(20),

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

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Container(
            width: 56,
            height: 56,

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

          const SizedBox(height: 20),

          Text(
            title,
            style: TextStyle(
              color:
                  Colors.grey.shade500,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            value,
            style: TextStyle(
              color:
                  isDark
                      ? Colors.white
                      : Colors.black87,
              fontWeight:
                  FontWeight.bold,
              fontSize: 24,
            ),
          ),
        ],
      ),
    );
  }
}