// lib/screens/08_dash_temp.dart

import 'package:flutter/material.dart';

class DashboardTemperatureScreen extends StatefulWidget {
  const DashboardTemperatureScreen({super.key});

  @override
  State<DashboardTemperatureScreen> createState() =>
      _DashboardTemperatureScreenState();
}

class _DashboardTemperatureScreenState
    extends State<DashboardTemperatureScreen>
    with TickerProviderStateMixin {
  int _currentIndex = 0;

  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _animationController.dispose();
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
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color:
                isDark ? Colors.white : Colors.black87,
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

              // LIVE TEMPERATURE CARD
              _buildChartCard(
                context,
                title: "Live Temperature",
                value: "28.6°C",
                percentage: "+2.4°C from yesterday",
                color: Colors.cyanAccent,
                chartColor: const Color(0xFF00E5FF),
              ),

              const SizedBox(height: 22),

              // LIVE HUMIDITY CARD
              _buildChartCard(
                context,
                title: "Live Humidity",
                value: "56.2%",
                percentage: "-3.2% from yesterday",
                color: Colors.blueAccent,
                chartColor: Colors.blueAccent,
              ),

              const SizedBox(height: 26),

              // SYSTEM STATUS TITLE
              Text(
                "System Overview",
                style: TextStyle(
                  color: isDark
                      ? Colors.white
                      : Colors.black87,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 18),

              // OVERVIEW CARDS
              Row(
                children: [

                  Expanded(
                    child: _miniStatusCard(
                      context,
                      icon:
                          Icons.speed_rounded,
                      title: "CPU Usage",
                      value: "32%",
                      color: Colors.orangeAccent,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: _miniStatusCard(
                      context,
                      icon:
                          Icons.storage_rounded,
                      title: "Memory",
                      value: "68%",
                      color: Colors.purpleAccent,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Row(
                children: [

                  Expanded(
                    child: _miniStatusCard(
                      context,
                      icon:
                          Icons.network_check_rounded,
                      title: "Network",
                      value: "24 Mbps",
                      color: Colors.greenAccent,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: _miniStatusCard(
                      context,
                      icon:
                          Icons.battery_full_rounded,
                      title: "Battery",
                      value: "87%",
                      color: Colors.yellowAccent,
                    ),
                  ),
                ],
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
              color: Colors.black.withOpacity(0.25),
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

          backgroundColor: Colors.transparent,
          elevation: 0,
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

  // MAIN CHART CARD
  Widget _buildChartCard(
    BuildContext context, {
    required String title,
    required String value,
    required String percentage,
    required Color color,
    required Color chartColor,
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
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  const Color(0xFF141B24),
                  const Color(0xFF0E141C),
                ]
              : [
                  Colors.white,
                  Colors.grey.shade100,
                ],
        ),

        border: Border.all(
          color:
              chartColor.withOpacity(0.15),
        ),

        boxShadow: [
          BoxShadow(
            color:
                chartColor.withOpacity(0.08),
            blurRadius: 25,
            spreadRadius: 2,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [

          Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
            children: [

              Text(
                title,
                style: TextStyle(
                  color:
                      Colors.grey.shade500,
                  fontSize: 14,
                ),
              ),

              Text(
                "30D",
                style: TextStyle(
                  color: chartColor,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Text(
            value,
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: isDark
                  ? Colors.white
                  : Colors.black87,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            percentage,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 24),

          // GRAPH AREA
          SizedBox(
            height: 140,
            child: CustomPaint(
              painter: LineChartPainter(
                lineColor: chartColor,
              ),
              child: Container(),
            ),
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
            children: [
              _timeText("1H"),
              _timeText("6H"),
              _timeText("24H"),
              _timeText("7D"),
              _timeText("30D"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _timeText(String text) {
    return Text(
      text,
      style: TextStyle(
        color: Colors.grey.shade600,
        fontSize: 12,
      ),
    );
  }

  // MINI STATUS CARD
  Widget _miniStatusCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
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
          color: color.withOpacity(0.15),
        ),
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [

          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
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

// CUSTOM CHART PAINTER
class LineChartPainter extends CustomPainter {
  final Color lineColor;

  LineChartPainter({
    required this.lineColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = lineColor
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final glowPaint = Paint()
      ..color = lineColor.withOpacity(0.25)
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke
      ..maskFilter =
          const MaskFilter.blur(BlurStyle.normal, 10);

    final path = Path();

    path.moveTo(0, size.height * 0.7);

    path.cubicTo(
      size.width * 0.15,
      size.height * 0.5,
      size.width * 0.2,
      size.height * 0.8,
      size.width * 0.35,
      size.height * 0.4,
    );

    path.cubicTo(
      size.width * 0.5,
      size.height * 0.1,
      size.width * 0.6,
      size.height * 0.9,
      size.width * 0.75,
      size.height * 0.5,
    );

    path.cubicTo(
      size.width * 0.85,
      size.height * 0.3,
      size.width * 0.92,
      size.height * 0.6,
      size.width,
      size.height * 0.25,
    );

    canvas.drawPath(path, glowPaint);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}