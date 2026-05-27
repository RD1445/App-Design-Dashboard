// lib/screens/24_ai_insights.dart

import 'package:flutter/material.dart';

class AIInsightsScreen extends StatefulWidget {
  const AIInsightsScreen({super.key});

  @override
  State<AIInsightsScreen> createState() =>
      _AIInsightsScreenState();
}

class _AIInsightsScreenState
    extends State<AIInsightsScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  final List<Map<String, dynamic>> insights = [
    {
      "title": "Temperature Spike Prediction",
      "description":
          "AI predicts a possible temperature increase in the next 2 hours.",
      "icon":
          Icons.auto_graph_rounded,
      "color": Colors.orangeAccent,
      "confidence": "94%",
    },
    {
      "title": "Cooling System Efficiency",
      "description":
          "Cooling performance improved by 12% compared to yesterday.",
      "icon":
          Icons.ac_unit_rounded,
      "color": Colors.cyanAccent,
      "confidence": "89%",
    },
    {
      "title": "Network Stability",
      "description":
          "System network latency expected to remain stable.",
      "icon":
          Icons.network_check_rounded,
      "color": Colors.greenAccent,
      "confidence": "97%",
    },
    {
      "title": "Battery Drain Alert",
      "description":
          "Battery usage pattern indicates faster discharge tonight.",
      "icon":
          Icons.battery_alert_rounded,
      "color": Colors.redAccent,
      "confidence": "91%",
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
          "AI Insights",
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
                  Icons.psychology_rounded,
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

              // AI HERO CARD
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
                            Icons
                                .psychology_alt_rounded,
                            color: Colors.white,
                            size: 58,
                          ),
                        ),

                        const SizedBox(height: 24),

                        Text(
                          "AI Monitoring Engine",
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
                          "Real-time intelligent predictions and anomaly detection for your IoT infrastructure.",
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

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceAround,
                          children: [

                            _heroMetric(
                              title: "Predictions",
                              value: "128",
                              color: Colors
                                  .cyanAccent,
                            ),

                            _heroMetric(
                              title: "Accuracy",
                              value: "96%",
                              color: Colors
                                  .greenAccent,
                            ),

                            _heroMetric(
                              title: "Alerts",
                              value: "04",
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

              // TITLE
              Text(
                "AI Generated Insights",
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

              // INSIGHT LIST
              ...insights.map(
                (insight) => Padding(
                  padding:
                      const EdgeInsets.only(
                          bottom: 16),

                  child: _insightCard(
                    context,
                    title:
                        insight["title"],
                    description:
                        insight[
                            "description"],
                    icon:
                        insight["icon"],
                    color:
                        insight["color"],
                    confidence:
                        insight[
                            "confidence"],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // AI STATUS TITLE
              Text(
                "AI Engine Status",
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
                      title:
                          "Model Health",
                      value: "Optimal",
                      icon:
                          Icons.check_circle_rounded,
                      color:
                          Colors.greenAccent,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: _statusCard(
                      context,
                      title:
                          "Learning Rate",
                      value: "87%",
                      icon:
                          Icons.auto_awesome_rounded,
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
          Icons.smart_toy_rounded,
        ),

        label: const Text(
          "Run AI Scan",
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

  // INSIGHT CARD
  Widget _insightCard(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required String confidence,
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
                        confidence,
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

                const SizedBox(height: 10),

                Text(
                  description,
                  style: TextStyle(
                    color: Colors
                        .grey
                        .shade500,
                    fontSize: 13,
                    height: 1.6,
                  ),
                ),
              ],
            ),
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