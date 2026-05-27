// lib/screens/12_hardware.dart

import 'package:flutter/material.dart';

class HardwareScreen extends StatefulWidget {
  const HardwareScreen({super.key});

  @override
  State<HardwareScreen> createState() =>
      _HardwareScreenState();
}

class _HardwareScreenState
    extends State<HardwareScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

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
          "Hardware Details",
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
                  Icons.more_vert_rounded,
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

              // MAIN DEVICE CARD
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
                      children: [

                        // CHIP ICON
                        Container(
                          width: 110,
                          height: 110,

                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius
                                    .circular(30),

                            gradient:
                                const LinearGradient(
                              colors: [
                                Color(0xFF00E5FF),
                                Color(0xFF0066FF),
                              ],
                            ),

                            boxShadow: [
                              BoxShadow(
                                color: Colors
                                    .cyanAccent
                                    .withOpacity(
                                        0.4),
                                blurRadius: 30,
                              ),
                            ],
                          ),

                          child: const Icon(
                            Icons.memory_rounded,
                            color: Colors.white,
                            size: 55,
                          ),
                        ),

                        const SizedBox(height: 22),

                        Text(
                          "ESP32 + Raspberry Pi",
                          style: TextStyle(
                            color: isDark
                                ? Colors.white
                                : Colors.black87,
                            fontWeight:
                                FontWeight.bold,
                            fontSize: 24,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 10),

                        Text(
                          "IoT Monitoring Hardware Stack",
                          style: TextStyle(
                            color:
                                Colors.grey.shade500,
                            fontSize: 14,
                          ),
                        ),

                        const SizedBox(height: 26),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceAround,
                          children: [

                            _heroMetric(
                              title: "CPU",
                              value: "2.4GHz",
                              color:
                                  Colors.orangeAccent,
                            ),

                            _heroMetric(
                              title: "RAM",
                              value: "4GB",
                              color:
                                  Colors.purpleAccent,
                            ),

                            _heroMetric(
                              title: "TEMP",
                              value: "39°C",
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

              // CONNECTED MODULES
              Text(
                "Connected Modules",
                style: TextStyle(
                  color: isDark
                      ? Colors.white
                      : Colors.black87,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),

              const SizedBox(height: 18),

              _hardwareCard(
                context,
                icon:
                    Icons.sensors_rounded,
                title: "SHT35 Sensor",
                subtitle:
                    "Temperature & Humidity Sensor",
                status: "Connected",
                color: Colors.orangeAccent,
              ),

              const SizedBox(height: 16),

              _hardwareCard(
                context,
                icon:
                    Icons.sim_card_rounded,
                title: "GSM SIM Module",
                subtitle:
                    "4G Communication Module",
                status: "Online",
                color: Colors.greenAccent,
              ),

              const SizedBox(height: 16),

              _hardwareCard(
                context,
                icon:
                    Icons.wifi_tethering_rounded,
                title: "WiFi Module",
                subtitle:
                    "Wireless Connectivity Active",
                status: "Strong",
                color: Colors.cyanAccent,
              ),

              const SizedBox(height: 16),

              _hardwareCard(
                context,
                icon:
                    Icons.battery_charging_full_rounded,
                title: "Battery System",
                subtitle:
                    "Power Management Controller",
                status: "87%",
                color: Colors.yellowAccent,
              ),

              const SizedBox(height: 30),

              // HARDWARE STATS
              Text(
                "Hardware Statistics",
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
                    child: _statsCard(
                      context,
                      title: "Voltage",
                      value: "4.12V",
                      icon:
                          Icons.bolt_rounded,
                      color: Colors.yellowAccent,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: _statsCard(
                      context,
                      title: "Current",
                      value: "1.8A",
                      icon:
                          Icons.flash_on_rounded,
                      color: Colors.cyanAccent,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Row(
                children: [

                  Expanded(
                    child: _statsCard(
                      context,
                      title: "Storage",
                      value: "64GB",
                      icon:
                          Icons.sd_storage_rounded,
                      color: Colors.greenAccent,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: _statsCard(
                      context,
                      title: "Uptime",
                      value: "12 Days",
                      icon:
                          Icons.timer_rounded,
                      color: Colors.purpleAccent,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 35),

              // ANALYTICS BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      '/analytics_temp',
                    );
                  },

                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(0xFF00D9FF),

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

                    elevation: 14,

                    shadowColor:
                        Colors.cyanAccent
                            .withOpacity(0.4),
                  ),

                  child: const Text(
                    "Open Analytics",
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

  // HERO METRICS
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
            color: Colors.grey.shade500,
            fontWeight: FontWeight.w600,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }

  // HARDWARE CARD
  Widget _hardwareCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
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
                    fontSize: 16,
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

  // STATS CARD
  Widget _statsCard(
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
              fontSize: 24,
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
}