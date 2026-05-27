// lib/screens/22_device_management.dart

import 'package:flutter/material.dart';

class DeviceManagementScreen extends StatefulWidget {
  const DeviceManagementScreen({super.key});

  @override
  State<DeviceManagementScreen> createState() =>
      _DeviceManagementScreenState();
}

class _DeviceManagementScreenState
    extends State<DeviceManagementScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  final List<Map<String, dynamic>> devices = [
    {
      "name": "ESP32 Controller",
      "status": "Online",
      "location": "Lab 01",
      "icon": Icons.memory_rounded,
      "color": Colors.cyanAccent,
      "active": true,
    },
    {
      "name": "Raspberry Pi 3",
      "status": "Online",
      "location": "Server Rack",
      "icon": Icons.developer_board_rounded,
      "color": Colors.greenAccent,
      "active": true,
    },
    {
      "name": "SHT35 Sensor",
      "status": "Connected",
      "location": "Cooling Unit",
      "icon": Icons.sensors_rounded,
      "color": Colors.orangeAccent,
      "active": true,
    },
    {
      "name": "GSM Module",
      "status": "Weak Signal",
      "location": "Gateway Room",
      "icon": Icons.sim_card_rounded,
      "color": Colors.redAccent,
      "active": false,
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
          "Device Management",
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

              // OVERVIEW CARD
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
                              "Connected Devices",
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

                              child: const Text(
                                "ONLINE",
                                style:
                                    TextStyle(
                                  color: Colors
                                      .greenAccent,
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
                          "24",
                          style: TextStyle(
                            color:
                                isDark
                                    ? Colors
                                        .white
                                    : Colors
                                        .black87,
                            fontWeight:
                                FontWeight.bold,
                            fontSize: 48,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          "Total IoT devices connected",
                          style: TextStyle(
                            color: Colors
                                .grey
                                .shade500,
                            fontSize: 13,
                          ),
                        ),

                        const SizedBox(
                            height: 28),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,
                          children: [

                            _overviewStat(
                              title: "Online",
                              value: "18",
                              color: Colors
                                  .greenAccent,
                            ),

                            _overviewStat(
                              title: "Offline",
                              value: "4",
                              color: Colors
                                  .redAccent,
                            ),

                            _overviewStat(
                              title: "Alerts",
                              value: "2",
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

              // DEVICES TITLE
              Text(
                "Registered Devices",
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

              // DEVICE LIST
              ...devices.asMap().entries.map(
                (entry) {
                  int index = entry.key;
                  Map<String, dynamic> device =
                      entry.value;

                  return Padding(
                    padding:
                        const EdgeInsets.only(
                            bottom: 16),

                    child: _deviceCard(
                      context,
                      index: index,
                      name: device["name"],
                      status: device["status"],
                      location:
                          device["location"],
                      icon: device["icon"],
                      color:
                          device["color"],
                      active:
                          device["active"],
                    ),
                  );
                },
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),

      
    );
  }

  // OVERVIEW STAT
  Widget _overviewStat({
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

  // DEVICE CARD
  Widget _deviceCard(
    BuildContext context, {
    required int index,
    required String name,
    required String status,
    required String location,
    required IconData icon,
    required Color color,
    required bool active,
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

          // ICON
          Container(
            width: 62,
            height: 62,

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
              size: 32,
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

                Text(
                  name,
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

                const SizedBox(height: 8),

                Row(
                  children: [

                    Icon(
                      Icons.location_on_rounded,
                      size: 16,
                      color: Colors
                          .grey
                          .shade500,
                    ),

                    const SizedBox(
                        width: 4),

                    Text(
                      location,
                      style: TextStyle(
                        color: Colors
                            .grey
                            .shade500,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Container(
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),

                  decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.circular(
                            20),

                    color:
                        color.withOpacity(
                            0.12),
                  ),

                  child: Text(
                    status,
                    style: TextStyle(
                      color: color,
                      fontWeight:
                          FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // SWITCH
          Switch(
            value: active,
            activeColor:
                Colors.cyanAccent,
            onChanged: (value) {
              setState(() {
                devices[index]["active"] =
                    value;
              });
            },
          ),
        ],
      ),
    );
  }
}