// lib/screens/09_dash_health.dart

import 'package:flutter/material.dart';

class DashboardHealthScreen extends StatefulWidget {
  const DashboardHealthScreen({super.key});

  @override
  State<DashboardHealthScreen> createState() =>
      _DashboardHealthScreenState();
}

class _DashboardHealthScreenState
    extends State<DashboardHealthScreen>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;

  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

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
        Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF070B10) : Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Dashboard",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color:
                isDark ? Colors.white : Colors.black87,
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
                  Icons.search_rounded,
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

              // SYSTEM HEALTH TITLE
              Text(
                "System Health",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: isDark
                      ? Colors.white
                      : Colors.black87,
                ),
              ),

              const SizedBox(height: 20),

              // HEALTH STATUS CARDS
              _healthCard(
                context,
                icon:
                    Icons.memory_rounded,
                title: "ESP32 Module",
                status: "Connected",
                color: Colors.greenAccent,
              ),

              const SizedBox(height: 16),

              _healthCard(
                context,
                icon:
                    Icons.developer_board_rounded,
                title: "Raspberry Pi",
                status: "Healthy",
                color: Colors.cyanAccent,
              ),

              const SizedBox(height: 16),

              _healthCard(
                context,
                icon:
                    Icons.sensors_rounded,
                title: "Sensors",
                status: "3 Active",
                color: Colors.orangeAccent,
              ),

              const SizedBox(height: 16),

              _healthCard(
                context,
                icon:
                    Icons.network_check_rounded,
                title: "GSM Module",
                status: "Online",
                color: Colors.greenAccent,
              ),

              const SizedBox(height: 30),

              // NETWORK TITLE
              Text(
                "Network",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: isDark
                      ? Colors.white
                      : Colors.black87,
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: [

                  Expanded(
                    child: _networkCard(
                      context,
                      title: "Upload Speed",
                      value: "8.42 Mbps",
                      icon:
                          Icons.upload_rounded,
                      color: Colors.cyanAccent,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: _networkCard(
                      context,
                      title: "Download Speed",
                      value: "24.6 Mbps",
                      icon:
                          Icons.download_rounded,
                      color: Colors.greenAccent,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // LIVE PERFORMANCE CARD
              AnimatedBuilder(
                animation: _pulseAnimation,
                builder: (context, child) {
                  return Container(
                    padding:
                        const EdgeInsets.all(22),

                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(26),

                      gradient: LinearGradient(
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
                            .withOpacity(0.15),
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: Colors
                              .cyanAccent
                              .withOpacity(
                                  _pulseAnimation
                                          .value *
                                      0.15),
                          blurRadius: 25,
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
                              "Live Performance",
                              style: TextStyle(
                                color: Colors
                                    .grey.shade500,
                                fontSize: 14,
                              ),
                            ),

                            Container(
                              padding:
                                  const EdgeInsets
                                      .symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration:
                                  BoxDecoration(
                                borderRadius:
                                    BorderRadius
                                        .circular(
                                            20),
                                color: Colors
                                    .greenAccent
                                    .withOpacity(
                                        0.12),
                              ),
                              child: const Text(
                                "Stable",
                                style: TextStyle(
                                  color:
                                      Colors.greenAccent,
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
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,
                          children: [

                            _liveMetric(
                              title: "CPU",
                              value: "32%",
                              color:
                                  Colors.orangeAccent,
                            ),

                            _liveMetric(
                              title: "RAM",
                              value: "68%",
                              color:
                                  Colors.purpleAccent,
                            ),

                            _liveMetric(
                              title: "TEMP",
                              value: "28°C",
                              color:
                                  Colors.cyanAccent,
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 35),
            ],
          ),
        ),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(14),
        padding:
            const EdgeInsets.symmetric(vertical: 10),

        decoration: BoxDecoration(
          color: isDark
              ? const Color(0xFF11161D)
              : Colors.white,

          borderRadius:
              BorderRadius.circular(22),

          border: Border.all(
            color:
                Colors.white.withOpacity(0.05),
          ),

          boxShadow: [
            BoxShadow(
              color:
                  Colors.black.withOpacity(0.25),
              blurRadius: 20,
            ),
          ],
        ),

        child: BottomNavigationBar(
          currentIndex: _currentIndex,

          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });

            if (index == 0) {
              Navigator.pushNamed(
                  context, '/dashboard');
            }

            if (index == 1) {
              Navigator.pushNamed(
                  context, '/devices');
            }

            if (index == 2) {
              Navigator.pushNamed(
                  context, '/alerts');
            }

            if (index == 3) {
              Navigator.pushNamed(
                  context, '/analytics');
            }

            if (index == 4) {
              Navigator.pushNamed(
                  context, '/settings');
            }
          },

          type:
              BottomNavigationBarType.fixed,

          backgroundColor:
              Colors.transparent,

          elevation: 0,

          selectedItemColor:
              Colors.cyanAccent,

          unselectedItemColor:
              Colors.grey.shade500,

          selectedLabelStyle:
              const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),

          items: const [

            BottomNavigationBarItem(
              icon:
                  Icon(Icons.dashboard_rounded),
              label: "Dashboard",
            ),

            BottomNavigationBarItem(
              icon:
                  Icon(Icons.devices_rounded),
              label: "Devices",
            ),

            BottomNavigationBarItem(
              icon: Icon(
                  Icons.warning_amber_rounded),
              label: "Alerts",
            ),

            BottomNavigationBarItem(
              icon:
                  Icon(Icons.analytics_rounded),
              label: "Analytics",
            ),

            BottomNavigationBarItem(
              icon:
                  Icon(Icons.more_horiz_rounded),
              label: "More",
            ),
          ],
        ),
      ),
    );
  }

  // HEALTH CARD
  Widget _healthCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String status,
    required Color color,
  }) {
    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        borderRadius:
            BorderRadius.circular(22),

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
            width: 55,
            height: 55,

            decoration: BoxDecoration(
              borderRadius:
                  BorderRadius.circular(18),
              color: color.withOpacity(0.12),
            ),

            child: Icon(
              icon,
              color: color,
              size: 28,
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
                    fontSize: 16,
                    fontWeight:
                        FontWeight.w600,
                    color: isDark
                        ? Colors.white
                        : Colors.black87,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  "System operational",
                  style: TextStyle(
                    color:
                        Colors.grey.shade500,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          Container(
            padding:
                const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 8,
            ),

            decoration: BoxDecoration(
              borderRadius:
                  BorderRadius.circular(30),
              color: color.withOpacity(0.12),
            ),

            child: Text(
              status,
              style: TextStyle(
                color: color,
                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // NETWORK CARD
  Widget _networkCard(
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
            BorderRadius.circular(22),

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

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [

          Container(
            width: 52,
            height: 52,

            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius:
                  BorderRadius.circular(16),
            ),

            child: Icon(
              icon,
              color: color,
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
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: isDark
                  ? Colors.white
                  : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  // LIVE METRIC
  Widget _liveMetric({
    required String title,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [

        Container(
          width: 70,
          height: 70,

          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withOpacity(0.12),
            border: Border.all(
              color:
                  color.withOpacity(0.25),
            ),
          ),

          child: Center(
            child: Text(
              value,
              style: TextStyle(
                color: color,
                fontWeight:
                    FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),

        Text(
          title,
          style: TextStyle(
            color: Colors.grey.shade500,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}