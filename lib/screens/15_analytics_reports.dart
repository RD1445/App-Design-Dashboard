// lib/screens/15_analytics_reports.dart

import 'package:flutter/material.dart';

class AnalyticsReportsScreen extends StatefulWidget {
  const AnalyticsReportsScreen({super.key});

  @override
  State<AnalyticsReportsScreen> createState() =>
      _AnalyticsReportsScreenState();
}

class _AnalyticsReportsScreenState
    extends State<AnalyticsReportsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  final List<Map<String, dynamic>> reports = [
    {
      "title": "Temperature Analysis",
      "date": "Today • 09:45 AM",
      "status": "Generated",
      "icon": Icons.thermostat_rounded,
      "color": Colors.orangeAccent,
    },
    {
      "title": "Network Performance",
      "date": "Yesterday • 11:20 PM",
      "status": "Generated",
      "icon": Icons.network_check_rounded,
      "color": Colors.greenAccent,
    },
    {
      "title": "Power Consumption",
      "date": "Yesterday • 04:15 PM",
      "status": "Pending",
      "icon": Icons.bolt_rounded,
      "color": Colors.yellowAccent,
    },
    {
      "title": "Hardware Health",
      "date": "2 Days Ago",
      "status": "Generated",
      "icon": Icons.memory_rounded,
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
          "Analytics Reports",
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
                  Icons.add_rounded,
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

              // REPORT OVERVIEW CARD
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
                              "Generated Reports",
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
                                "ACTIVE",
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

                        const SizedBox(height: 22),

                        Text(
                          "128",
                          style: TextStyle(
                            color: isDark
                                ? Colors.white
                                : Colors.black87,
                            fontWeight:
                                FontWeight.bold,
                            fontSize: 48,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          "Reports generated this month",
                          style: TextStyle(
                            color:
                                Colors.grey.shade500,
                            fontSize: 13,
                          ),
                        ),

                        const SizedBox(height: 30),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,
                          children: [

                            _overviewMetric(
                              title: "Success",
                              value: "98%",
                              color:
                                  Colors.greenAccent,
                            ),

                            _overviewMetric(
                              title: "Errors",
                              value: "2%",
                              color:
                                  Colors.redAccent,
                            ),

                            _overviewMetric(
                              title: "Storage",
                              value: "2.4GB",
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

              const SizedBox(height: 30),

              // REPORTS TITLE
              Text(
                "Recent Reports",
                style: TextStyle(
                  color: isDark
                      ? Colors.white
                      : Colors.black87,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),

              const SizedBox(height: 18),

              // REPORT LIST
              ...reports.map(
                (report) => Padding(
                  padding:
                      const EdgeInsets.only(
                          bottom: 16),

                  child: _reportCard(
                    context,
                    title: report["title"],
                    date: report["date"],
                    status: report["status"],
                    icon: report["icon"],
                    color: report["color"],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // STORAGE TITLE
              Text(
                "Storage Overview",
                style: TextStyle(
                  color: isDark
                      ? Colors.white
                      : Colors.black87,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),

              const SizedBox(height: 18),

              // STORAGE CARD
              Container(
                padding: const EdgeInsets.all(22),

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
                        .withOpacity(0.12),
                  ),
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,
                      children: [

                        Text(
                          "Cloud Storage",
                          style: TextStyle(
                            color: isDark
                                ? Colors.white
                                : Colors.black87,
                            fontWeight:
                                FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),

                        Text(
                          "72%",
                          style: TextStyle(
                            color:
                                Colors.cyanAccent,
                            fontWeight:
                                FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    ClipRRect(
                      borderRadius:
                          BorderRadius.circular(
                              30),

                      child: LinearProgressIndicator(
                        value: 0.72,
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

                    const SizedBox(height: 18),

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,
                      children: [

                        Text(
                          "Used: 7.2GB",
                          style: TextStyle(
                            color: Colors
                                .grey.shade500,
                          ),
                        ),

                        Text(
                          "Available: 2.8GB",
                          style: TextStyle(
                            color: Colors
                                .grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  ],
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
          Icons.picture_as_pdf_rounded,
        ),

        label: const Text(
          "Generate Report",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // OVERVIEW METRIC
  Widget _overviewMetric({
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
            fontSize: 22,
          ),
        ),

        const SizedBox(height: 6),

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

  // REPORT CARD
  Widget _reportCard(
    BuildContext context, {
    required String title,
    required String date,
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
            width: 60,
            height: 60,

            decoration: BoxDecoration(
              borderRadius:
                  BorderRadius.circular(18),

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
                  date,
                  style: TextStyle(
                    color:
                        Colors.grey.shade500,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          Column(
            crossAxisAlignment:
                CrossAxisAlignment.end,

            children: [

              Container(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),

                decoration: BoxDecoration(
                  borderRadius:
                      BorderRadius.circular(
                          30),

                  color: status ==
                          "Generated"
                      ? Colors.greenAccent
                          .withOpacity(0.12)
                      : Colors.orangeAccent
                          .withOpacity(0.12),
                ),

                child: Text(
                  status,
                  style: TextStyle(
                    color: status ==
                            "Generated"
                        ? Colors.greenAccent
                        : Colors.orangeAccent,
                    fontWeight:
                        FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: Colors.grey.shade500,
              ),
            ],
          ),
        ],
      ),
    );
  }
}