// lib/screens/23_live_monitoring.dart

import 'dart:math';
import 'package:flutter/material.dart';

class LiveMonitoringScreen extends StatefulWidget {
  const LiveMonitoringScreen({super.key});

  @override
  State<LiveMonitoringScreen> createState() =>
      _LiveMonitoringScreenState();
}

class _LiveMonitoringScreenState
    extends State<LiveMonitoringScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _pulseAnimation;

  double temperature = 28.6;
  double humidity = 64;
  double cpuUsage = 72;
  double voltage = 4.1;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(
      begin: 0.2,
      end: 0.7,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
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
          "Live Monitoring",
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
                  Icons.videocam_rounded,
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

              // LIVE STATUS CARD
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
                                _pulseAnimation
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

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,
                          children: [

                            Text(
                              "Live System Status",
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

                              child: const Row(
                                mainAxisSize:
                                    MainAxisSize.min,
                                children: [

                                  Icon(
                                    Icons.circle,
                                    size: 10,
                                    color: Colors
                                        .greenAccent,
                                  ),

                                  SizedBox(
                                      width:
                                          8),

                                  Text(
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
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(
                            height: 28),

                        // LIVE WAVE
                        SizedBox(
                          height: 140,
                          width:
                              double.infinity,

                          child: CustomPaint(
                            painter:
                                LiveWavePainter(),
                          ),
                        ),

                        const SizedBox(
                            height: 20),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceAround,
                          children: [

                            _liveMetric(
                              title: "Devices",
                              value: "24",
                              color: Colors
                                  .cyanAccent,
                            ),

                            _liveMetric(
                              title: "Online",
                              value: "18",
                              color: Colors
                                  .greenAccent,
                            ),

                            _liveMetric(
                              title: "Alerts",
                              value: "02",
                              color: Colors
                                  .orangeAccent,
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 30),

              // SENSOR TITLE
              Text(
                "Sensor Readings",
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
                    child: _sensorCard(
                      context,
                      title: "Temperature",
                      value:
                          "${temperature.toStringAsFixed(1)}°C",
                      icon:
                          Icons.thermostat_rounded,
                      color:
                          Colors.orangeAccent,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: _sensorCard(
                      context,
                      title: "Humidity",
                      value:
                          "${humidity.toInt()}%",
                      icon:
                          Icons.water_drop_rounded,
                      color:
                          Colors.cyanAccent,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Row(
                children: [

                  Expanded(
                    child: _sensorCard(
                      context,
                      title: "CPU Usage",
                      value:
                          "${cpuUsage.toInt()}%",
                      icon:
                          Icons.memory_rounded,
                      color:
                          Colors.greenAccent,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: _sensorCard(
                      context,
                      title: "Voltage",
                      value:
                          "${voltage.toStringAsFixed(1)}V",
                      icon:
                          Icons.bolt_rounded,
                      color:
                          Colors.purpleAccent,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // ACTIVE MODULES
              Text(
                "Active Modules",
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

              _moduleTile(
                context,
                title: "ESP32 Main Controller",
                subtitle:
                    "Connected • Real-time sync active",
                icon:
                    Icons.memory_rounded,
                color: Colors.cyanAccent,
              ),

              const SizedBox(height: 14),

              _moduleTile(
                context,
                title: "Raspberry Pi Gateway",
                subtitle:
                    "Stable • Cloud communication active",
                icon:
                    Icons.router_rounded,
                color: Colors.greenAccent,
              ),

              const SizedBox(height: 14),

              _moduleTile(
                context,
                title: "GSM Communication Module",
                subtitle:
                    "Signal strength medium",
                icon:
                    Icons.sim_card_rounded,
                color:
                    Colors.orangeAccent,
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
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

  // SENSOR CARD
  Widget _sensorCard(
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
              fontSize: 28,
            ),
          ),
        ],
      ),
    );
  }

  // MODULE TILE
  Widget _moduleTile(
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

                const SizedBox(height: 6),

                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors
                        .grey
                        .shade500,
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),

          Container(
            width: 14,
            height: 14,

            decoration:
                BoxDecoration(
              shape: BoxShape.circle,
              color: color,
              boxShadow: [
                BoxShadow(
                  color:
                      color.withOpacity(
                          0.5),
                  blurRadius: 12,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// LIVE WAVE PAINTER
class LiveWavePainter
    extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final glowPaint = Paint()
      ..color =
          Colors.cyanAccent.withOpacity(
              0.25)
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..maskFilter =
          const MaskFilter.blur(
        BlurStyle.normal,
        14,
      );

    final linePaint = Paint()
      ..color = Colors.cyanAccent
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final gridPaint = Paint()
      ..color =
          Colors.white.withOpacity(0.04)
      ..strokeWidth = 1;

    // GRID
    for (double i = 0;
        i < size.width;
        i += 40) {
      canvas.drawLine(
        Offset(i, 0),
        Offset(i, size.height),
        gridPaint,
      );
    }

    for (double i = 0;
        i < size.height;
        i += 40) {
      canvas.drawLine(
        Offset(0, i),
        Offset(size.width, i),
        gridPaint,
      );
    }

    final path = Path();

    for (double x = 0;
        x <= size.width;
        x++) {
      double y =
          size.height / 2 +
              sin(x * 0.04) * 26 +
              sin(x * 0.09) * 12;

      if (x == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    canvas.drawPath(path, glowPaint);
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(
      covariant CustomPainter oldDelegate) {
    return true;
  }
}