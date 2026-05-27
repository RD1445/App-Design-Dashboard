// lib/screens/16_alerts.dart

import 'package:flutter/material.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() =>
      _AlertsScreenState();
}

class _AlertsScreenState
    extends State<AlertsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  final List<Map<String, dynamic>> alerts = [
    {
      "title": "High Temperature Warning",
      "description":
          "Temperature exceeded safe threshold.",
      "time": "2 min ago",
      "priority": "Critical",
      "icon":
          Icons.local_fire_department_rounded,
      "color": Colors.redAccent,
    },
    {
      "title": "Weak GSM Signal",
      "description":
          "Signal dropped below -90 dBm.",
      "time": "12 min ago",
      "priority": "Medium",
      "icon":
          Icons.signal_cellular_connected_no_internet_4_bar_rounded,
      "color": Colors.orangeAccent,
    },
    {
      "title": "Low Battery Detected",
      "description":
          "Battery level reached 18%.",
      "time": "25 min ago",
      "priority": "High",
      "icon":
          Icons.battery_alert_rounded,
      "color": Colors.yellowAccent,
    },
    {
      "title": "Sensor Timeout",
      "description":
          "Humidity sensor stopped responding.",
      "time": "1 hour ago",
      "priority": "Critical",
      "icon":
          Icons.sensors_off_rounded,
      "color": Colors.redAccent,
    },
    {
      "title": "Network Reconnected",
      "description":
          "Device internet restored successfully.",
      "time": "2 hours ago",
      "priority": "Info",
      "icon":
          Icons.wifi_tethering_rounded,
      "color": Colors.cyanAccent,
    },
  ];

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(
      begin: 0.2,
      end: 0.7,
    ).animate(
      CurvedAnimation(
        parent: _pulseController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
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
          "System Alerts",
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
                  Icons.notifications_active_rounded,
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

              // ALERT SUMMARY CARD
              AnimatedBuilder(
                animation: _pulseAnimation,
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
                        color: Colors.redAccent
                            .withOpacity(0.12),
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: Colors
                              .redAccent
                              .withOpacity(
                                _pulseAnimation
                                        .value *
                                    0.16,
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
                              "Critical Alerts",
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
                                    .redAccent
                                    .withOpacity(
                                      0.12,
                                    ),
                              ),

                              child: const Text(
                                "ACTIVE",
                                style:
                                    TextStyle(
                                  color: Colors
                                      .redAccent,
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

                        Row(
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .end,
                          children: [

                            Text(
                              "12",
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
                                    54,
                              ),
                            ),

                            const SizedBox(
                                width: 12),

                            Padding(
                              padding:
                                  const EdgeInsets.only(
                                bottom:
                                    10,
                              ),
                              child: Text(
                                "alerts detected",
                                style:
                                    TextStyle(
                                  color: Colors
                                      .grey
                                      .shade500,
                                  fontSize:
                                      14,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(
                            height: 28),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,
                          children: [

                            _summaryMetric(
                              title:
                                  "Critical",
                              value: "4",
                              color: Colors
                                  .redAccent,
                            ),

                            _summaryMetric(
                              title:
                                  "Medium",
                              value: "5",
                              color: Colors
                                  .orangeAccent,
                            ),

                            _summaryMetric(
                              title:
                                  "Info",
                              value: "3",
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

              // ALERT LIST TITLE
              Text(
                "Recent Alerts",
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

              // ALERT LIST
              ...alerts.map(
                (alert) => Padding(
                  padding:
                      const EdgeInsets.only(
                          bottom: 16),

                  child: _alertCard(
                    context,
                    title: alert["title"],
                    description:
                        alert["description"],
                    time: alert["time"],
                    priority:
                        alert["priority"],
                    icon: alert["icon"],
                    color: alert["color"],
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
          Icons.done_all_rounded,
        ),

        label: const Text(
          "Mark All Read",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // SUMMARY METRIC
  Widget _summaryMetric({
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
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // ALERT CARD
  Widget _alertCard(
    BuildContext context, {
    required String title,
    required String description,
    required String time,
    required String priority,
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
                  color.withOpacity(0.12),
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
                        priority,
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
                  description,
                  style: TextStyle(
                    color:
                        Colors.grey
                            .shade500,
                    fontSize: 13,
                    height: 1.4,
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