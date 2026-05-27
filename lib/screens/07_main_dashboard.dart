import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '16_alerts.dart';
import '19_devices_list.dart';
import '13_analytics_temp.dart';
import '22_settings.dart';

class MainDashboardScreen extends StatefulWidget {
  const MainDashboardScreen({super.key});

  @override
  State<MainDashboardScreen> createState() =>
      _MainDashboardScreenState();
}

class _MainDashboardScreenState
    extends State<MainDashboardScreen>
    with TickerProviderStateMixin {

  // =========================
  // SUPABASE DATA VARIABLES
  // =========================

  String machineId = "--";

  double temperature = 0;

  double humidity = 0;

  String deviceStatus = "Offline";

  String lastSeen = "--";

  int _currentIndex = 0;

  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  // =========================
  // FETCH DATA
  // =========================

  Future<void> fetchMachineData() async {

  try {

    final response = await Supabase.instance.client
        .from('machine_state')
        .select();

    if (response.isNotEmpty) {

      final data = response[0];

      setState(() {

        machineId =
            data['machine_id']?.toString() ?? "--";

        temperature =
            (data['latest_temperature'] ?? 0)
                .toDouble();

        humidity =
            (data['latest_humidity'] ?? 0)
                .toDouble();

        bool isOnline =
            data['status'] ?? false;

        deviceStatus =
            isOnline ? "Online" : "Offline";

        lastSeen =
            data['last_seen']?.toString() ?? "--";
      });
    }

  } catch (e) {

    debugPrint(
      "SUPABASE ERROR: $e",
    );
  }
}

  // =========================
  // INIT STATE
  // =========================

  @override
  void initState() {
    super.initState();

    // FETCH FIRST TIME
    fetchMachineData();

    // AUTO REFRESH EVERY 5 SEC
    Stream.periodic(
      const Duration(seconds: 5),
    ).listen((_) {
      fetchMachineData();
    });

    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _glowAnimation = Tween<double>(
      begin: 0.3,
      end: 0.8,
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
        centerTitle: false,
        title: Text(
          "Dashboard",
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 24,
            color: isDark
                ? Colors.white
                : Colors.black87,
          ),
        ),
        actions: [

          Container(
            margin: const EdgeInsets.only(
              right: 20,
            ),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isDark
                  ? const Color(0xFF161B22)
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

              // =========================
              // DEVICE STATUS CARD
              // =========================

              AnimatedBuilder(
                animation: _glowAnimation,

                builder: (context, child) {

                  return Container(
                    padding:
                        const EdgeInsets.all(18),

                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(
                              24),

                      gradient: LinearGradient(
                        colors: isDark
                            ? [
                                const Color(
                                    0xFF121A24),
                                const Color(
                                    0xFF0E141C),
                              ]
                            : [
                                Colors.white,
                                Colors.grey
                                    .shade100,
                              ],
                      ),

                      border: Border.all(
                        color: Colors.cyanAccent
                            .withOpacity(0.15),
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.cyanAccent
                              .withOpacity(
                                  _glowAnimation
                                          .value *
                                      0.15),

                          blurRadius: 30,
                          spreadRadius: 1,
                        ),
                      ],
                    ),

                    child: Row(
                      children: [

                        // LEFT SIDE

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,

                            children: [

                              Text(
                                "Device Status",
                                style: TextStyle(
                                  color: Colors
                                      .grey
                                      .shade500,
                                  fontSize: 13,
                                ),
                              ),

                              const SizedBox(
                                  height: 8),

                              Row(
                                children: [

                                  Container(
                                    width: 10,
                                    height: 10,

                                    decoration:
                                        BoxDecoration(
                                      shape: BoxShape
                                          .circle,

                                      color:
                                          deviceStatus ==
                                                  "Online"
                                              ? Colors
                                                  .greenAccent
                                              : Colors
                                                  .redAccent,
                                    ),
                                  ),

                                  const SizedBox(
                                      width: 8),

                                  Text(
                                    deviceStatus,

                                    style: TextStyle(
                                      color:
                                          deviceStatus ==
                                                  "Online"
                                              ? Colors
                                                  .greenAccent
                                              : Colors
                                                  .redAccent,

                                      fontSize: 22,
                                      fontWeight:
                                          FontWeight
                                              .bold,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(
                                  height: 8),

                              Text(
                                "Machine ID: $machineId",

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

                        // RIGHT ICON

                        Container(
                          width: 75,
                          height: 75,

                          decoration: BoxDecoration(
                            borderRadius:
                                BorderRadius
                                    .circular(20),

                            gradient:
                                const LinearGradient(
                              colors: [
                                Color(0xFF00E5FF),
                                Color(0xFF0077FF),
                              ],
                            ),

                            boxShadow: [
                              BoxShadow(
                                color:
                                    Colors.cyanAccent
                                        .withOpacity(
                                            0.35),

                                blurRadius: 25,
                                spreadRadius: 2,
                              ),
                            ],
                          ),

                          child: const Icon(
                            Icons.memory_rounded,
                            size: 40,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 24),

              // =========================
              // SENSOR GRID
              // =========================

              GridView.count(
                shrinkWrap: true,

                physics:
                    const NeverScrollableScrollPhysics(),

                crossAxisCount: 2,

                mainAxisSpacing: 18,
                crossAxisSpacing: 18,

                childAspectRatio: 0.92,

                children: [

                  _buildSensorCard(
                    context,

                    icon:
                        Icons.thermostat_rounded,

                    title: "Temperature",

                    value:
                        "${temperature.toStringAsFixed(1)}°C",

                    color: Colors.orangeAccent,

                    subtitle: "Live",
                  ),

                  _buildSensorCard(
                    context,

                    icon:
                        Icons.water_drop_rounded,

                    title: "Humidity",

                    value:
                        "${humidity.toStringAsFixed(1)}%",

                    color: Colors.blueAccent,

                    subtitle: "Live",
                  ),

                  _buildSensorCard(
                    context,

                    icon: Icons.sync_rounded,

                    title: "Last Seen",

                    value: lastSeen == "--"
                        ? "--"
                        : "Updated",

                    color: Colors.cyanAccent,

                    subtitle: lastSeen,
                  ),

                  _buildSensorCard(
                    context,

                    icon: Icons.memory_rounded,

                    title: "Machine",

                    value: machineId,

                    color: Colors.greenAccent,

                    subtitle: deviceStatus,
                  ),
                ],
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),

      // =========================
      // BOTTOM NAVIGATION
      // =========================

      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(14),

        padding:
            const EdgeInsets.symmetric(
          vertical: 10,
        ),

        decoration: BoxDecoration(
          color: isDark
              ? const Color(0xFF11161D)
              : Colors.white,

          borderRadius:
              BorderRadius.circular(22),

          boxShadow: [
            BoxShadow(
              color: Colors.black
                  .withOpacity(0.2),
              blurRadius: 20,
            ),
          ],

          border: Border.all(
            color:
                Colors.white.withOpacity(0.05),
          ),
        ),

        child: BottomNavigationBar(
          currentIndex: _currentIndex,

          onTap: (index) {

            setState(() {
              _currentIndex = index;
            });

            // DEVICES

            if (index == 1) {

              Navigator.push(
                context,

                MaterialPageRoute(
                  builder:
                      (_) =>
                          const DeviceManagementScreen(),
                ),
              );
            }

            // ALERTS

            if (index == 2) {

              Navigator.push(
                context,

                MaterialPageRoute(
                  builder:
                      (_) =>
                          const AlertsScreen(),
                ),
              );
            }

            // ANALYTICS

            if (index == 3) {

              Navigator.push(
                context,

                MaterialPageRoute(
                  builder:
                      (_) =>
                          const AnalyticsTemperatureScreen(),
                ),
              );
            }

            // MORE

            if (index == 4) {

              Navigator.push(
                context,

                MaterialPageRoute(
                  builder:
                      (_) =>
                          const UserProfileScreen(),
                ),
              );
            }
          },

          elevation: 0,

          backgroundColor:
              Colors.transparent,

          type:
              BottomNavigationBarType.fixed,

          selectedItemColor:
              Colors.cyanAccent,

          unselectedItemColor:
              Colors.grey.shade500,

          selectedLabelStyle:
              const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),

          unselectedLabelStyle:
              const TextStyle(
            fontSize: 11,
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
                Icons.warning_amber_rounded,
              ),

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

  // =========================
  // SENSOR CARD
  // =========================

  Widget _buildSensorCard(
    BuildContext context, {

    required IconData icon,
    required String title,
    required String value,
    required Color color,
    required String subtitle,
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
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,

          colors: isDark
              ? [
                  const Color(0xFF141B24),
                  const Color(0xFF0F141B),
                ]
              : [
                  Colors.white,
                  Colors.grey.shade100,
                ],
        ),

        border: Border.all(
          color:
              color.withOpacity(0.15),
        ),

        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.08),
            blurRadius: 18,
            spreadRadius: 1,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Container(
            width: 45,
            height: 45,

            decoration: BoxDecoration(
              color: color.withOpacity(0.15),

              borderRadius:
                  BorderRadius.circular(14),
            ),

            child: Icon(
              icon,
              color: color,
            ),
          ),

          const Spacer(),

          Text(
            title,

            style: TextStyle(
              color: Colors.grey.shade500,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 6),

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

          const SizedBox(height: 6),

          Text(
            subtitle,

            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}