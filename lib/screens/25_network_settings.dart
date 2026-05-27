// lib/screens/25_cloud_backup.dart

import 'package:flutter/material.dart';

class CloudBackupScreen extends StatefulWidget {
  const CloudBackupScreen({super.key});

  @override
  State<CloudBackupScreen> createState() =>
      _CloudBackupScreenState();
}

class _CloudBackupScreenState
    extends State<CloudBackupScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _glowController;
  late Animation<double> _glowAnimation;

  double backupProgress = 0.72;

  final List<Map<String, dynamic>> backups = [
    {
      "title": "Full System Backup",
      "date": "Today • 09:42 AM",
      "size": "2.4 GB",
      "status": "Completed",
      "icon": Icons.cloud_done_rounded,
      "color": Colors.greenAccent,
    },
    {
      "title": "Analytics Database",
      "date": "Yesterday • 11:10 PM",
      "size": "860 MB",
      "status": "Completed",
      "icon": Icons.analytics_rounded,
      "color": Colors.cyanAccent,
    },
    {
      "title": "Device Configuration",
      "date": "Yesterday • 06:22 PM",
      "size": "320 MB",
      "status": "Uploading",
      "icon": Icons.settings_rounded,
      "color": Colors.orangeAccent,
    },
    {
      "title": "Sensor Logs Archive",
      "date": "2 Days Ago",
      "size": "1.1 GB",
      "status": "Completed",
      "icon": Icons.storage_rounded,
      "color": Colors.purpleAccent,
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
          "Cloud Backup",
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
                  Icons.sync_rounded,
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

              // HERO CARD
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

                        // CLOUD ICON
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
                            Icons.cloud_upload_rounded,
                            color: Colors.white,
                            size: 58,
                          ),
                        ),

                        const SizedBox(height: 24),

                        Text(
                          "Secure Cloud Sync",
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
                          "Backup and restore your IoT infrastructure data securely in real-time.",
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

                        // STORAGE PROGRESS
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,
                          children: [

                            Text(
                              "Storage Usage",
                              style: TextStyle(
                                color: Colors
                                    .grey
                                    .shade500,
                                fontSize: 13,
                              ),
                            ),

                            Text(
                              "72%",
                              style: TextStyle(
                                color: Colors
                                    .cyanAccent,
                                fontWeight:
                                    FontWeight
                                        .bold,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        ClipRRect(
                          borderRadius:
                              BorderRadius.circular(
                                  30),

                          child:
                              LinearProgressIndicator(
                            value:
                                backupProgress,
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

                            _heroMetric(
                              title: "Files",
                              value: "128",
                              color: Colors
                                  .cyanAccent,
                            ),

                            _heroMetric(
                              title: "Backups",
                              value: "24",
                              color: Colors
                                  .greenAccent,
                            ),

                            _heroMetric(
                              title: "Storage",
                              value: "7.2GB",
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
                "Backup History",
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

              // BACKUP LIST
              ...backups.map(
                (backup) => Padding(
                  padding:
                      const EdgeInsets.only(
                          bottom: 16),

                  child: _backupCard(
                    context,
                    title: backup["title"],
                    date: backup["date"],
                    size: backup["size"],
                    status: backup["status"],
                    icon: backup["icon"],
                    color: backup["color"],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // STORAGE ANALYTICS
              Text(
                "Storage Analytics",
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
                    child: _analyticsCard(
                      context,
                      title: "Upload Speed",
                      value: "18 MB/s",
                      icon:
                          Icons.upload_rounded,
                      color:
                          Colors.greenAccent,
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: _analyticsCard(
                      context,
                      title: "Cloud Health",
                      value: "Stable",
                      icon:
                          Icons.cloud_done_rounded,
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
          Icons.backup_rounded,
        ),

        label: const Text(
          "Backup Now",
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

  // BACKUP CARD
  Widget _backupCard(
    BuildContext context, {
    required String title,
    required String date,
    required String size,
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

                const SizedBox(height: 8),

                Text(
                  date,
                  style: TextStyle(
                    color: Colors
                        .grey
                        .shade500,
                    fontSize: 12,
                  ),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [

                    Container(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal:
                            12,
                        vertical: 7,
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
                        status,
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

                    const SizedBox(width: 10),

                    Text(
                      size,
                      style: TextStyle(
                        color: Colors
                            .grey
                            .shade500,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Icon(
            Icons.arrow_forward_ios_rounded,
            size: 18,
            color:
                Colors.grey.shade500,
          ),
        ],
      ),
    );
  }

  // ANALYTICS CARD
  Widget _analyticsCard(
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