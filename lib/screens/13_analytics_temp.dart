// lib/screens/13_analytics_temp.dart

import 'package:flutter/material.dart';

class AnalyticsTemperatureScreen extends StatefulWidget {
  const AnalyticsTemperatureScreen({super.key});

  @override
  State<AnalyticsTemperatureScreen> createState() =>
      _AnalyticsTemperatureScreenState();
}

class _AnalyticsTemperatureScreenState
    extends State<AnalyticsTemperatureScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  String selectedRange = "24H";

  final List<String> ranges = [
    "1H",
    "24H",
    "7D",
    "30D"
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
          "Temperature Analytics",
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
                  Icons.file_download_rounded,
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

              // TOP ANALYTICS CARD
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
                          blurRadius: 28,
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
                              "Average Temperature",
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
                                horizontal: 14,
                                vertical: 8,
                              ),

                              decoration:
                                  BoxDecoration(
                                borderRadius:
                                    BorderRadius
                                        .circular(
                                            30),
                                color: Colors
                                    .greenAccent
                                    .withOpacity(
                                        0.12),
                              ),

                              child: const Text(
                                "+4.2%",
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

                        const SizedBox(height: 20),

                        Text(
                          "28.6°C",
                          style: TextStyle(
                            color: isDark
                                ? Colors.white
                                : Colors.black87,
                            fontSize: 42,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          "Compared to last 24 hours",
                          style: TextStyle(
                            color:
                                Colors.grey.shade500,
                            fontSize: 13,
                          ),
                        ),

                        const SizedBox(height: 30),

                        // GRAPH
                        SizedBox(
                          height: 180,
                          child: CustomPaint(
                            painter:
                                AnalyticsChartPainter(),
                            child: Container(),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 28),

              // RANGE SELECTOR
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: ranges.map((range) {
                  final isSelected =
                      selectedRange == range;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedRange = range;
                      });
                    },

                    child: AnimatedContainer(
                      duration:
                          const Duration(
                              milliseconds: 250),

                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 12,
                      ),

                      decoration: BoxDecoration(
                        borderRadius:
                            BorderRadius.circular(
                                18),

                        gradient: isSelected
                            ? const LinearGradient(
                                colors: [
                                  Color(0xFF00E5FF),
                                  Color(0xFF0066FF),
                                ],
                              )
                            : null,

                        color: isSelected
                            ? null
                            : isDark
                                ? const Color(
                                    0xFF141B24)
                                : Colors
                                    .grey.shade200,

                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: Colors
                                      .cyanAccent
                                      .withOpacity(
                                          0.3),
                                  blurRadius: 18,
                                ),
                              ]
                            : [],
                      ),

                      child: Text(
                        range,
                        style: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : Colors.grey
                                  .shade500,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 30),

              // ANALYTICS SUMMARY TITLE
              Text(
                "Analytics Summary",
                style: TextStyle(
                  color: isDark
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
                    child: _summaryCard(
                      context,
                      title: "Highest",
                      value: "32°C",
                      icon:
                          Icons.trending_up_rounded,
                      color: Colors.redAccent,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: _summaryCard(
                      context,
                      title: "Lowest",
                      value: "22°C",
                      icon:
                          Icons.trending_down_rounded,
                      color: Colors.blueAccent,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Row(
                children: [

                  Expanded(
                    child: _summaryCard(
                      context,
                      title: "Average",
                      value: "28°C",
                      icon:
                          Icons.analytics_rounded,
                      color: Colors.cyanAccent,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: _summaryCard(
                      context,
                      title: "Alerts",
                      value: "12",
                      icon:
                          Icons.warning_amber_rounded,
                      color: Colors.orangeAccent,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              
            ],
          ),
        ),
      ),
    );
  }

  // SUMMARY CARD
  Widget _summaryCard(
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

          const SizedBox(height: 18),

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
              color: isDark
                  ? Colors.white
                  : Colors.black87,
              fontWeight: FontWeight.bold,
              fontSize: 26,
            ),
          ),
        ],
      ),
    );
  }

  // INSIGHT TILE
  Widget _insightTile(
    BuildContext context, {
    required String title,
    required String subtitle,
    required Color color,
    required IconData icon,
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
              color: color.withOpacity(0.12),
              borderRadius:
                  BorderRadius.circular(18),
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
        ],
      ),
    );
  }
}

// CUSTOM CHART PAINTER
class AnalyticsChartPainter
    extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = Colors.white.withOpacity(0.04)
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

    final glowPaint = Paint()
      ..color =
          Colors.cyanAccent.withOpacity(0.25)
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(
        BlurStyle.normal,
        12,
      );

    final linePaint = Paint()
      ..color = Colors.cyanAccent
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();

    path.moveTo(0, size.height * 0.75);

    path.cubicTo(
      size.width * 0.15,
      size.height * 0.5,
      size.width * 0.25,
      size.height * 0.85,
      size.width * 0.4,
      size.height * 0.45,
    );

    path.cubicTo(
      size.width * 0.55,
      size.height * 0.1,
      size.width * 0.7,
      size.height * 0.75,
      size.width * 0.85,
      size.height * 0.35,
    );

    path.cubicTo(
      size.width * 0.92,
      size.height * 0.2,
      size.width * 0.96,
      size.height * 0.5,
      size.width,
      size.height * 0.25,
    );

    canvas.drawPath(path, glowPaint);
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(
      covariant CustomPainter oldDelegate) {
    return true;
  }
}