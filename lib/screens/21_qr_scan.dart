// lib/screens/21_system_logs.dart

import 'package:flutter/material.dart';

class SystemLogsScreen extends StatefulWidget {
  const SystemLogsScreen({super.key});

  @override
  State<SystemLogsScreen> createState() =>
      _SystemLogsScreenState();
}

class _SystemLogsScreenState
    extends State<SystemLogsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  final List<Map<String, dynamic>> logs = [
    {
      "title": "ESP32 Connected",
      "message":
          "Connection established successfully.",
      "time": "09:42 AM",
      "type": "INFO",
      "icon":
          Icons.check_circle_rounded,
      "color": Colors.greenAccent,
    },
    {
      "title": "Temperature Threshold Exceeded",
      "message":
          "Sensor detected 34°C on Module #03.",
      "time": "09:28 AM",
      "type": "WARNING",
      "icon":
          Icons.warning_amber_rounded,
      "color": Colors.orangeAccent,
    },
    {
      "title": "Cloud Sync Completed",
      "message":
          "Analytics data uploaded to server.",
      "time": "08:56 AM",
      "type": "SYNC",
      "icon":
          Icons.cloud_done_rounded,
      "color": Colors.cyanAccent,
    },
    {
      "title": "Device Restarted",
      "message":
          "Raspberry Pi reboot completed.",
      "time": "Yesterday",
      "type": "SYSTEM",
      "icon":
          Icons.restart_alt_rounded,
      "color": Colors.purpleAccent,
    },
    {
      "title": "Battery Level Low",
      "message":
          "Power dropped below 18%.",
      "time": "Yesterday",
      "type": "CRITICAL",
      "icon":
          Icons.battery_alert_rounded,
      "color": Colors.redAccent,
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
          "System Logs",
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
                  Icons.download_rounded,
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

              // OVERVIEW CARD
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

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,
                          children: [

                            Text(
                              "System Activity",
                              style: TextStyle(
                                color: Colors
                                    .grey
                                    .shade500,
                                fontSize: 14,
                              ),
                            ),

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
                                      30,
                                    ),
                                color: Colors
                                    .greenAccent
                                    .withOpacity(
                                      0.12,
                                    ),
                              ),

                              child: const Text(
                                "LIVE",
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

                        const SizedBox(
                            height: 24),

                        Text(
                          "1,248",
                          style: TextStyle(
                            color:
                                isDark
                                    ? Colors
                                        .white
                                    : Colors
                                        .black87,
                            fontWeight:
                                FontWeight.bold,
                            fontSize: 48,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          "Total system logs recorded",
                          style: TextStyle(
                            color: Colors
                                .grey
                                .shade500,
                            fontSize: 13,
                          ),
                        ),

                        const SizedBox(
                            height: 28),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,
                          children: [

                            _statItem(
                              title: "Errors",
                              value: "14",
                              color:
                                  Colors.redAccent,
                            ),

                            _statItem(
                              title:
                                  "Warnings",
                              value: "42",
                              color: Colors
                                  .orangeAccent,
                            ),

                            _statItem(
                              title: "Info",
                              value: "1192",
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

              // TITLE
              Text(
                "Recent Logs",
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

              // LOG LIST
              ...logs.map(
                (log) => Padding(
                  padding:
                      const EdgeInsets.only(
                          bottom: 16),

                  child: _logTile(
                    context,
                    title: log["title"],
                    message: log["message"],
                    time: log["time"],
                    type: log["type"],
                    icon: log["icon"],
                    color: log["color"],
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
          Icons.delete_sweep_rounded,
        ),

        label: const Text(
          "Clear Logs",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // STAT ITEM
  Widget _statItem({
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

  // LOG TILE
  Widget _logTile(
    BuildContext context, {
    required String title,
    required String message,
    required String time,
    required String type,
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

          // ICON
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

          // CONTENT
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,

              children: [

                Row(
                  children: [

                    Expanded(
                      child: Text(
                        title,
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
                          fontSize:
                              16,
                        ),
                      ),
                    ),

                    Container(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal:
                            10,
                        vertical: 6,
                      ),

                      decoration:
                          BoxDecoration(
                        borderRadius:
                            BorderRadius.circular(
                                20),

                        color:
                            color.withOpacity(
                                0.12),
                      ),

                      child: Text(
                        type,
                        style:
                            TextStyle(
                          color: color,
                          fontWeight:
                              FontWeight
                                  .bold,
                          fontSize:
                              11,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                Text(
                  message,
                  style: TextStyle(
                    color: Colors
                        .grey
                        .shade500,
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 14),

                Row(
                  children: [

                    Icon(
                      Icons.access_time_rounded,
                      size: 16,
                      color: Colors
                          .grey
                          .shade500,
                    ),

                    const SizedBox(
                        width: 6),

                    Text(
                      time,
                      style: TextStyle(
                        color: Colors
                            .grey
                            .shade500,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}