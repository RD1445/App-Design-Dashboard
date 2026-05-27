// lib/screens/10_dash_location.dart

import 'package:flutter/material.dart';

class DashboardLocationScreen extends StatefulWidget {
  const DashboardLocationScreen({super.key});

  @override
  State<DashboardLocationScreen> createState() =>
      _DashboardLocationScreenState();
}

class _DashboardLocationScreenState
    extends State<DashboardLocationScreen>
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
            color:
                isDark ? Colors.white : Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 24,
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
                  Icons.notifications_none_rounded,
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

              // MAP CARD
              AnimatedBuilder(
                animation: _pulseAnimation,
                builder: (context, child) {
                  return Container(
                    height: 260,

                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(28),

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
                                      0.12),
                          blurRadius: 25,
                          spreadRadius: 2,
                        ),
                      ],
                    ),

                    child: Stack(
                      children: [

                        // MAP BACKGROUND
                        ClipRRect(
                          borderRadius:
                              BorderRadius.circular(
                                  28),
                          child: Container(
                            decoration:
                                BoxDecoration(
                              gradient:
                                  LinearGradient(
                                begin:
                                    Alignment
                                        .topLeft,
                                end:
                                    Alignment
                                        .bottomRight,
                                colors: [
                                  const Color(
                                      0xFF111827),
                                  const Color(
                                      0xFF1F2937),
                                ],
                              ),
                            ),
                            child: CustomPaint(
                              size:
                                  Size.infinite,
                              painter:
                                  MapPainter(),
                            ),
                          ),
                        ),

                        // LOCATION PIN
                        Center(
                          child: Column(
                            mainAxisAlignment:
                                MainAxisAlignment
                                    .center,
                            children: [

                              Container(
                                width: 70,
                                height: 70,

                                decoration:
                                    BoxDecoration(
                                  shape: BoxShape
                                      .circle,
                                  color: Colors
                                      .cyanAccent
                                      .withOpacity(
                                          0.15),
                                ),

                                child: const Icon(
                                  Icons
                                      .location_on_rounded,
                                  color: Colors
                                      .cyanAccent,
                                  size: 40,
                                ),
                              ),

                              const SizedBox(
                                  height: 10),

                              Text(
                                "Main Office",
                                style: TextStyle(
                                  color: isDark
                                      ? Colors
                                          .white
                                      : Colors
                                          .black87,
                                  fontWeight:
                                      FontWeight
                                          .bold,
                                  fontSize: 18,
                                ),
                              ),

                              const SizedBox(
                                  height: 4),

                              Text(
                                "Chennai, India",
                                style: TextStyle(
                                  color: Colors
                                      .grey.shade500,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // TOP LABEL
                        Positioned(
                          top: 18,
                          left: 18,
                          child: Container(
                            padding:
                                const EdgeInsets
                                    .symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),

                            decoration:
                                BoxDecoration(
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                          20),
                              color: Colors
                                  .black
                                  .withOpacity(
                                      0.35),
                            ),

                            child: const Row(
                              children: [

                                Icon(
                                  Icons
                                      .gps_fixed_rounded,
                                  color: Colors
                                      .greenAccent,
                                  size: 18,
                                ),

                                SizedBox(
                                    width: 8),

                                Text(
                                  "Live Tracking",
                                  style:
                                      TextStyle(
                                    color: Colors
                                        .white,
                                    fontWeight:
                                        FontWeight
                                            .bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 30),

              // ACTIVE ALERTS TITLE
              Text(
                "Active Alerts",
                style: TextStyle(
                  color: isDark
                      ? Colors.white
                      : Colors.black87,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),

              const SizedBox(height: 20),

              // ALERT CARDS
              _alertCard(
                context,
                icon:
                    Icons.warning_amber_rounded,
                title:
                    "High Temperature Warning",
                subtitle:
                    "28.6°C is above threshold",
                time: "2m ago",
                color: Colors.redAccent,
              ),

              const SizedBox(height: 16),

              _alertCard(
                context,
                icon:
                    Icons.signal_cellular_alt_rounded,
                title: "GSM Signal Weak",
                subtitle:
                    "Signal strength below -90dBm",
                time: "10m ago",
                color: Colors.orangeAccent,
              ),

              const SizedBox(height: 16),

              _alertCard(
                context,
                icon:
                    Icons.battery_alert_rounded,
                title: "Low Battery",
                subtitle:
                    "Battery level below 20%",
                time: "1h ago",
                color: Colors.yellowAccent,
              ),

              const SizedBox(height: 30),

              // VIEW ALL BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(
                        context,
                        '/alerts');
                  },

                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(
                            0xFF00D9FF),

                    foregroundColor:
                        Colors.black,

                    minimumSize:
                        const Size(
                            double.infinity,
                            58),

                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius
                              .circular(
                                  18),
                    ),

                    elevation: 12,
                    shadowColor:
                        Colors.cyanAccent
                            .withOpacity(0.4),
                  ),

                  child: const Text(
                    "View All Alerts",
                    style: TextStyle(
                      fontWeight:
                          FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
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

  // ALERT CARD
  Widget _alertCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required String time,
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

          const SizedBox(width: 16),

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
                    fontSize: 15,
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

          Text(
            time,
            style: TextStyle(
              color: Colors.grey.shade500,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

// CUSTOM MAP PAINTER
class MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = Colors.white.withOpacity(0.04)
      ..strokeWidth = 1;

    // VERTICAL LINES
    for (double i = 0; i < size.width; i += 40) {
      canvas.drawLine(
        Offset(i, 0),
        Offset(i, size.height),
        gridPaint,
      );
    }

    // HORIZONTAL LINES
    for (double i = 0; i < size.height; i += 40) {
      canvas.drawLine(
        Offset(0, i),
        Offset(size.width, i),
        gridPaint,
      );
    }

    final roadPaint = Paint()
      ..color = Colors.cyanAccent.withOpacity(0.12)
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;

    final path = Path();

    path.moveTo(20, size.height * 0.8);

    path.cubicTo(
      size.width * 0.2,
      size.height * 0.5,
      size.width * 0.3,
      size.height * 0.9,
      size.width * 0.5,
      size.height * 0.4,
    );

    path.cubicTo(
      size.width * 0.7,
      size.height * 0.1,
      size.width * 0.8,
      size.height * 0.6,
      size.width,
      size.height * 0.3,
    );

    canvas.drawPath(path, roadPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}