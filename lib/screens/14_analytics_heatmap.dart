// lib/screens/14_analytics_heatmap.dart

import 'package:flutter/material.dart';

class AnalyticsHeatmapScreen extends StatefulWidget {
  const AnalyticsHeatmapScreen({super.key});

  @override
  State<AnalyticsHeatmapScreen> createState() =>
      _AnalyticsHeatmapScreenState();
}

class _AnalyticsHeatmapScreenState
    extends State<AnalyticsHeatmapScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  final List<List<double>> heatmapData = [
    [0.1, 0.2, 0.5, 0.7, 0.4, 0.2],
    [0.3, 0.6, 0.9, 0.8, 0.5, 0.2],
    [0.2, 0.4, 0.8, 1.0, 0.7, 0.3],
    [0.1, 0.3, 0.6, 0.9, 0.5, 0.2],
    [0.2, 0.4, 0.7, 0.8, 0.4, 0.1],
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
        Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF070B10) : Colors.white,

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
                isDark ? Colors.white : Colors.black87,
          ),
        ),

        title: Text(
          "Heatmap Analytics",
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
                  Icons.filter_alt_rounded,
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

              // MAIN HEATMAP CARD
              AnimatedBuilder(
                animation: _pulseAnimation,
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
                                  _pulseAnimation
                                          .value *
                                      0.15),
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
                              "System Activity Heatmap",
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
                                "LIVE",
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

                        const SizedBox(height: 30),

                        // HEATMAP GRID
                        Column(
                          children: heatmapData
                              .map((row) {
                            return Padding(
                              padding:
                                  const EdgeInsets
                                      .only(
                                          bottom:
                                              12),
                              child: Row(
                                children: row
                                    .map((value) {
                                  return Expanded(
                                    child:
                                        Container(
                                      height:
                                          42,

                                      margin:
                                          const EdgeInsets
                                                  .symmetric(
                                              horizontal:
                                                  4),

                                      decoration:
                                          BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(
                                                12),

                                        color:
                                            Colors.cyanAccent.withOpacity(
                                          value,
                                        ),

                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors
                                                .cyanAccent
                                                .withOpacity(
                                                    value *
                                                        0.4),
                                            blurRadius:
                                                12,
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            );
                          }).toList(),
                        ),

                        const SizedBox(height: 28),

                        // LEGEND
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,
                          children: [

                            Text(
                              "Low",
                              style: TextStyle(
                                color: Colors
                                    .grey.shade500,
                                fontSize: 12,
                              ),
                            ),

                            Expanded(
                              child: Container(
                                height: 10,
                                margin:
                                    const EdgeInsets
                                        .symmetric(
                                            horizontal:
                                                14),

                                decoration:
                                    BoxDecoration(
                                  borderRadius:
                                      BorderRadius
                                          .circular(
                                              30),

                                  gradient:
                                      const LinearGradient(
                                    colors: [
                                      Color(
                                          0x2200E5FF),
                                      Color(
                                          0xFF00E5FF),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            Text(
                              "High",
                              style: TextStyle(
                                color: Colors
                                    .grey.shade500,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 30),

              // HEAT ANALYSIS TITLE
              Text(
                "Heat Analysis",
                style: TextStyle(
                  color: isDark
                      ? Colors.white
                      : Colors.black87,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),

              const SizedBox(height: 18),

              _analysisCard(
                context,
                title:
                    "Peak system activity detected",
                subtitle:
                    "Maximum load recorded at 2:30 PM",
                color: Colors.redAccent,
                icon:
                    Icons.local_fire_department_rounded,
              ),

              const SizedBox(height: 14),

              _analysisCard(
                context,
                title:
                    "Cooling performance stable",
                subtitle:
                    "Thermal balance maintained efficiently",
                color: Colors.cyanAccent,
                icon:
                    Icons.ac_unit_rounded,
              ),

              const SizedBox(height: 14),

              _analysisCard(
                context,
                title:
                    "Sensor cluster healthy",
                subtitle:
                    "No anomalies found in hardware activity",
                color: Colors.greenAccent,
                icon:
                    Icons.verified_rounded,
              ),

              const SizedBox(height: 30),

              // DISTRIBUTION TITLE
              Text(
                "Activity Distribution",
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
                    child: _distributionCard(
                      context,
                      title: "CPU",
                      value: "68%",
                      color: Colors.orangeAccent,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: _distributionCard(
                      context,
                      title: "Sensors",
                      value: "52%",
                      color: Colors.cyanAccent,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Row(
                children: [

                  Expanded(
                    child: _distributionCard(
                      context,
                      title: "Network",
                      value: "81%",
                      color: Colors.greenAccent,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: _distributionCard(
                      context,
                      title: "Storage",
                      value: "34%",
                      color: Colors.purpleAccent,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // ANALYSIS CARD
  Widget _analysisCard(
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

  // DISTRIBUTION CARD
  Widget _distributionCard(
    BuildContext context, {
    required String title,
    required String value,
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

          Text(
            title,
            style: TextStyle(
              color:
                  Colors.grey.shade500,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 14),

          Row(
            crossAxisAlignment:
                CrossAxisAlignment.end,
            children: [

              Text(
                value,
                style: TextStyle(
                  color: isDark
                      ? Colors.white
                      : Colors.black87,
                  fontWeight:
                      FontWeight.bold,
                  fontSize: 30,
                ),
              ),

              const Spacer(),

              Container(
                width: 12,
                height: 55,

                decoration: BoxDecoration(
                  borderRadius:
                      BorderRadius.circular(
                          30),

                  gradient:
                      LinearGradient(
                    begin:
                        Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      color.withOpacity(0.15),
                      color,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}