// lib/screens/20_notifications.dart

import 'package:flutter/material.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState
    extends State<NotificationsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  final List<Map<String, dynamic>> notifications = [
    {
      "title": "Temperature Alert",
      "message":
          "Temperature crossed safe threshold at Device #02.",
      "time": "2 min ago",
      "icon":
          Icons.local_fire_department_rounded,
      "color": Colors.redAccent,
      "unread": true,
    },
    {
      "title": "System Connected",
      "message":
          "ESP32 successfully connected to Raspberry Pi.",
      "time": "15 min ago",
      "icon":
          Icons.wifi_tethering_rounded,
      "color": Colors.greenAccent,
      "unread": true,
    },
    {
      "title": "Analytics Report Ready",
      "message":
          "Your latest analytics report has been generated.",
      "time": "1 hour ago",
      "icon":
          Icons.analytics_rounded,
      "color": Colors.cyanAccent,
      "unread": false,
    },
    {
      "title": "Firmware Updated",
      "message":
          "System firmware updated to v2.4.1 successfully.",
      "time": "Yesterday",
      "icon":
          Icons.system_update_alt_rounded,
      "color": Colors.orangeAccent,
      "unread": false,
    },
    {
      "title": "Battery Warning",
      "message":
          "Battery level dropped below 20%.",
      "time": "Yesterday",
      "icon":
          Icons.battery_alert_rounded,
      "color": Colors.yellowAccent,
      "unread": false,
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

    final unreadCount = notifications
        .where((n) => n["unread"] == true)
        .length;

    return Scaffold(
      backgroundColor:
          isDark
              ? const Color(0xFF070B10)
              : Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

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
          "Notifications",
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
                  Icons.done_all_rounded,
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

              // SUMMARY CARD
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
                              "Unread Notifications",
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

                              child: Text(
                                "$unreadCount NEW",
                                style:
                                    const TextStyle(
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

                        Text(
                          "Stay updated with real-time system activities and alerts.",
                          style: TextStyle(
                            color: Colors
                                .grey
                                .shade500,
                            fontSize: 14,
                            height: 1.6,
                          ),
                        ),

                        const SizedBox(
                            height: 28),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,
                          children: [

                            _summaryStat(
                              title: "Alerts",
                              value: "12",
                              color:
                                  Colors.redAccent,
                            ),

                            _summaryStat(
                              title: "Updates",
                              value: "08",
                              color: Colors
                                  .greenAccent,
                            ),

                            _summaryStat(
                              title: "Reports",
                              value: "05",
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
                "Recent Notifications",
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

              // NOTIFICATION LIST
              ...notifications.map(
                (notification) => Padding(
                  padding:
                      const EdgeInsets.only(
                          bottom: 16),

                  child: _notificationTile(
                    context,
                    title:
                        notification["title"],
                    message:
                        notification["message"],
                    time:
                        notification["time"],
                    icon:
                        notification["icon"],
                    color:
                        notification["color"],
                    unread:
                        notification["unread"],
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

  // SUMMARY STAT
  Widget _summaryStat({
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

  // NOTIFICATION TILE
  Widget _notificationTile(
    BuildContext context, {
    required String title,
    required String message,
    required String time,
    required IconData icon,
    required Color color,
    required bool unread,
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

                    if (unread)
                      Container(
                        width: 10,
                        height: 10,

                        decoration:
                            const BoxDecoration(
                          shape:
                              BoxShape.circle,
                          color:
                              Colors.redAccent,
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