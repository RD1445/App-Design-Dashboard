// lib/screens/17_remote_control.dart

import 'package:flutter/material.dart';

class RemoteControlScreen extends StatefulWidget {
  const RemoteControlScreen({super.key});

  @override
  State<RemoteControlScreen> createState() =>
      _RemoteControlScreenState();
}

class _RemoteControlScreenState
    extends State<RemoteControlScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  bool coolingFan = true;
  bool smartMode = true;
  bool emergencyShutdown = false;

  double brightness = 68;
  double fanSpeed = 72;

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
          "Remote Control",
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
                  Icons.settings_remote_rounded,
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

              // MAIN CONTROL CARD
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
                      children: [

                        // DEVICE ICON
                        Container(
                          width: 110,
                          height: 110,

                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius
                                    .circular(
                                        30),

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
                                blurRadius: 28,
                              ),
                            ],
                          ),

                          child: const Icon(
                            Icons
                                .power_settings_new_rounded,
                            color: Colors.white,
                            size: 54,
                          ),
                        ),

                        const SizedBox(height: 24),

                        Text(
                          "Main Device Control",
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
                            fontSize: 24,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          "Manage all connected hardware remotely",
                          textAlign:
                              TextAlign.center,
                          style: TextStyle(
                            color: Colors
                                .grey
                                .shade500,
                            fontSize: 13,
                            height: 1.5,
                          ),
                        ),

                        const SizedBox(height: 28),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceAround,
                          children: [

                            _controlMetric(
                              title: "Devices",
                              value: "12",
                              color: Colors
                                  .cyanAccent,
                            ),

                            _controlMetric(
                              title: "Online",
                              value: "10",
                              color: Colors
                                  .greenAccent,
                            ),

                            _controlMetric(
                              title: "Offline",
                              value: "2",
                              color: Colors
                                  .redAccent,
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 30),

              // QUICK TOGGLES TITLE
              Text(
                "Quick Controls",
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

              _toggleCard(
                context,
                title: "Cooling Fan",
                subtitle:
                    "Control hardware cooling system",
                value: coolingFan,
                icon: Icons.air_rounded,
                color: Colors.cyanAccent,
                onChanged: (value) {
                  setState(() {
                    coolingFan = value;
                  });
                },
              ),

              const SizedBox(height: 16),

              _toggleCard(
                context,
                title: "Smart Automation",
                subtitle:
                    "Enable AI based smart control",
                value: smartMode,
                icon:
                    Icons.auto_mode_rounded,
                color: Colors.greenAccent,
                onChanged: (value) {
                  setState(() {
                    smartMode = value;
                  });
                },
              ),

              const SizedBox(height: 16),

              _toggleCard(
                context,
                title:
                    "Emergency Shutdown",
                subtitle:
                    "Immediately disable all systems",
                value: emergencyShutdown,
                icon:
                    Icons.warning_amber_rounded,
                color: Colors.redAccent,
                onChanged: (value) {
                  setState(() {
                    emergencyShutdown =
                        value;
                  });
                },
              ),

              const SizedBox(height: 30),

              // SLIDER CONTROLS TITLE
              Text(
                "Advanced Controls",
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

              _sliderCard(
                context,
                title: "Display Brightness",
                value: brightness,
                icon:
                    Icons.brightness_6_rounded,
                color: Colors.orangeAccent,
                onChanged: (value) {
                  setState(() {
                    brightness = value;
                  });
                },
              ),

              const SizedBox(height: 18),

              _sliderCard(
                context,
                title: "Cooling Fan Speed",
                value: fanSpeed,
                icon:
                    Icons.speed_rounded,
                color: Colors.cyanAccent,
                onChanged: (value) {
                  setState(() {
                    fanSpeed = value;
                  });
                },
              ),

              const SizedBox(height: 40),

              // APPLY BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},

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
                            60),

                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(
                              18),
                    ),

                    elevation: 16,

                    shadowColor:
                        Colors.cyanAccent
                            .withOpacity(
                                0.4),
                  ),

                  child: const Text(
                    "Apply Changes",
                    style: TextStyle(
                      fontWeight:
                          FontWeight.bold,
                      fontSize: 16,
                    ),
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

  // METRIC
  Widget _controlMetric({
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
            fontSize: 26,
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

  // TOGGLE CARD
  Widget _toggleCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required bool value,
    required IconData icon,
    required Color color,
    required Function(bool) onChanged,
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
            width: 58,
            height: 58,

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
                  ),
                ),
              ],
            ),
          ),

          Switch(
            value: value,
            activeColor:
                Colors.cyanAccent,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  // SLIDER CARD
  Widget _sliderCard(
    BuildContext context, {
    required String title,
    required double value,
    required IconData icon,
    required Color color,
    required Function(double)
    onChanged,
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
        children: [

          Row(
            children: [

              Container(
                width: 52,
                height: 52,

                decoration: BoxDecoration(
                  borderRadius:
                      BorderRadius.circular(
                          16),

                  color:
                      color.withOpacity(
                          0.12),
                ),

                child: Icon(
                  icon,
                  color: color,
                ),
              ),

              const SizedBox(width: 16),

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
                            FontWeight
                                .bold,
                        fontSize:
                            16,
                      ),
                    ),

                    const SizedBox(
                        height: 4),

                    Text(
                      "${value.toInt()}%",
                      style: TextStyle(
                        color: color,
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

          const SizedBox(height: 20),

          SliderTheme(
            data: SliderTheme.of(
              context,
            ).copyWith(
              activeTrackColor:
                  color,
              inactiveTrackColor:
                  color.withOpacity(
                      0.12),
              thumbColor: color,
              overlayColor:
                  color.withOpacity(
                      0.2),
            ),

            child: Slider(
              value: value,
              min: 0,
              max: 100,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}