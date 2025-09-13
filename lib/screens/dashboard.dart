import 'dart:ui';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:fl_chart/fl_chart.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  double _energyLevel = 100.0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startEnergyDecay();
  }

  void _startEnergyDecay() {
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_energyLevel > 0) {
        setState(() {
          _energyLevel -= 1;
        });
      } else {
        _timer?.cancel();
      }
    });
  }

  void _useEnergy() {
    if (_energyLevel > 10) {
      setState(() {
        _energyLevel -= 10;
      });
    } else {
      setState(() {
        _energyLevel = 0;
      });
    }
  }

  void _resetEnergy() {
    setState(() {
      _energyLevel = 100;
    });
    if (_timer != null && !_timer!.isActive) {
      _startEnergyDecay();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // --- THEME CHANGE 1: Main background gradient updated ---
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFE9E3F7), // Very light purple
              Color(0xFFD6CFF0), // Even lighter purple
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // --- Scrollable Content ---
              Padding(
                padding: const EdgeInsets.only(
                  top: 80.0,
                ), // Space for the fixed header
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // --- Sub-heading for Daily Energy Tracker ---
                        const Padding(
                          padding: EdgeInsets.only(
                            left: 8.0,
                            bottom: 24.0,
                            top: 8.0,
                          ),
                          child: Text(
                            'Daily Energy Tracker',
                            style: TextStyle(
                              color: Color(0xFF2E2C4D),
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ),
                        // --- Card for Energy Logo and Buttons ---
                        Center(
                          child: GlassCard(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 32,
                                horizontal: 16,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: <Widget>[
                                  SizedBox(
                                    width: 80 + 1.2 * _energyLevel,
                                    height: 80 + 1.2 * _energyLevel,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.deepPurple
                                                .withOpacity(0.3),
                                            blurRadius: 24,
                                            spreadRadius: 4,
                                            offset: const Offset(0, 8),
                                          ),
                                        ],
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: Image.asset(
                                          'assets/images/energy_icon.png',
                                          fit: BoxFit.contain,
                                          errorBuilder:
                                              (context, error, stackTrace) {
                                                return Icon(
                                                  Icons.bolt,
                                                  size:
                                                      80 +
                                                      1.2 * _energyLevel -
                                                      32,
                                                  color: const Color(
                                                    0xFF755DC1,
                                                  ),
                                                );
                                              },
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  Text(
                                    'Energy Level: ${_energyLevel.toInt()}%',
                                    style: const TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Poppins',
                                      color: Color(
                                        0xFF2E2C4D,
                                      ), // Darker text for readability
                                    ),
                                  ),
                                  const SizedBox(height: 40),
                                  // --- THEME CHANGE 5: Buttons styled to match theme ---
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF755DC1),
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 24,
                                        vertical: 12,
                                      ),
                                      textStyle: const TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 16,
                                      ),
                                    ),
                                    onPressed: _useEnergy,
                                    child: const Text('Simulate Energy Usage'),
                                  ),
                                  const SizedBox(height: 10),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.white.withOpacity(
                                        0.8,
                                      ),
                                      foregroundColor: const Color(0xFF755DC1),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 24,
                                        vertical: 12,
                                      ),
                                      textStyle: const TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 16,
                                      ),
                                    ),
                                    onPressed: _resetEnergy,
                                    child: const Text('Reset for New Day'),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: EdgeInsets.only(
                              left: 8.0,
                              bottom: 8.0,
                              top: 16.0,
                            ),
                            child: Text(
                              'Monthly Energy Usage',
                              style: TextStyle(
                                color: Color(0xFF2E2C4D),
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Poppins',
                              ),
                            ),
                          ),
                        ),
                        // --- Card for Chart ---
                        GlassCard(
                          child: SizedBox(
                            height: 370,
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(
                                16,
                                20,
                                16,
                                12,
                              ),
                              child: EnergyUsageChart(), // Chart is now themed
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 24,
                        ), // Added some padding at the bottom
                      ],
                    ),
                  ),
                ),
              ),
              // --- Fixed Header at the top ---
              Align(
                alignment: Alignment.topLeft,
                child: Container(
                  width: double.infinity,
                  color: const Color(0xFFE9E3F7).withOpacity(
                    0.85,
                  ), // Semi-transparent background for the header
                  padding: const EdgeInsets.only(
                    top: 16.0,
                    bottom: 8.0,
                    left: 32.0,
                  ),
                  child: const Text(
                    'Dashboard',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Poppins',
                      color: Colors.deepPurple,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- THEME CHANGE 2: GlassCard style updated to match CommunityScreen ---
class GlassCard extends StatelessWidget {
  final Widget child;
  const GlassCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.white.withOpacity(0.65), // More opaque white
        boxShadow: [
          BoxShadow(
            color: Colors.deepPurple.withOpacity(0.10), // Softer shadow
            blurRadius: 24,
            spreadRadius: 2,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(color: Colors.white.withOpacity(0.35), width: 1.8),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24), // Increased blur
          child: child,
        ),
      ),
    );
  }
}

// --- THEME CHANGE 4: Chart re-themed for light background ---
class EnergyUsageChart extends StatelessWidget {
  const EnergyUsageChart({super.key});

  LineChartData get _sampleData => LineChartData(
    lineTouchData: LineTouchData(
      handleBuiltInTouches: true,
      touchTooltipData: LineTouchTooltipData(
        // Brighter tooltip for light theme
        tooltipBgColor: Colors.white.withOpacity(0.8),
        getTooltipItems: (List<LineBarSpot> touchedSpots) {
          return touchedSpots.map((LineBarSpot touchedSpot) {
            final textStyle = TextStyle(
              color: touchedSpot.bar.color, // Line color is bright, works well
              fontWeight: FontWeight.bold,
              fontSize: 14,
              fontFamily: 'Poppins',
            );
            return LineTooltipItem(
              '${touchedSpot.y.toStringAsFixed(1)} kWh',
              textStyle,
            );
          }).toList();
        },
      ),
    ),
    gridData: const FlGridData(show: false),
    titlesData: FlTitlesData(
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: 32,
          interval: 1,
          getTitlesWidget: (value, meta) {
            const style = TextStyle(
              // Dark text color
              color: Color(0xFF4C306E),
              fontWeight: FontWeight.bold,
              fontSize: 14,
              fontFamily: 'Poppins',
            );
            String text;
            switch (value.toInt()) {
              case 2:
                text = 'SEPT';
                break;
              case 6:
                text = 'OCT';
                break;
              case 10:
                text = 'NOV';
                break;
              case 14:
                text = 'DEC';
                break;
              default:
                text = '';
                break;
            }
            return SideTitleWidget(
              axisSide: meta.axisSide,
              space: 10,
              child: Text(text, style: style),
            );
          },
        ),
      ),
      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      leftTitles: AxisTitles(
        sideTitles: SideTitles(
          getTitlesWidget: (value, meta) {
            final style = TextStyle(
              color: Colors.grey[700],
              fontWeight: FontWeight.bold,
              fontSize: 12,
              fontFamily: 'Poppins',
            );
            String text;
            switch (value.toInt()) {
              case 1:
                text = '1 KWh';
                break;
              case 3:
                text = '3 KWh';
                break;
              case 5:
                // Only show at the top (maxY)
                if (value == 5.5) {
                  text = '5 KWh';
                } else {
                  return Container();
                }
                break;
              case 6:
                // Prevent showing at 6 (if any)
                return Container();
              default:
                return Container();
            }
            return Text(text, style: style, textAlign: TextAlign.center);
          },
          showTitles: true,
          reservedSize: 40,
          interval: 1,
        ),
      ),
    ),
    borderData: FlBorderData(show: false),
    lineBarsData: [
      _buildLineChartBarData(const Color(0xFFC040CC), const [
        FlSpot(0, 3),
        FlSpot(2.5, 1),
        FlSpot(5, 2.5),
        FlSpot(8, 2),
        FlSpot(10, 3.8),
        FlSpot(12, 4.5),
        FlSpot(15, 3.5),
      ]),
      _buildLineChartBarData(const Color(0xFF4083CC), const [
        FlSpot(0, 2),
        FlSpot(3, 3),
        FlSpot(6, 2),
        FlSpot(9, 3.5),
        FlSpot(12, 2.5),
        FlSpot(15, 5),
      ]),
      _buildLineChartBarData(const Color(0xFF00AA44), const [
        FlSpot(0, 1.5),
        FlSpot(3, 2.5),
        FlSpot(6, 1.5),
        FlSpot(9, 2.8),
        FlSpot(12, 1.8),
        FlSpot(15, 4),
      ]),
    ],
    minX: 0,
    maxX: 15,
    maxY: 5.5, // Make sure this is set so 5.5 is the top
    minY: 0,
  );

  // Helper to reduce code duplication for LineChartBarData
  LineChartBarData _buildLineChartBarData(Color color, List<FlSpot> spots) {
    return LineChartBarData(
      isCurved: true,
      color: color,
      barWidth: 3,
      isStrokeCapRound: true,
      dotData: const FlDotData(show: false),
      belowBarData: BarAreaData(show: false),
      spots: spots,
    );
  }

  @override
  Widget build(BuildContext context) {
    // Removed the dark container that was here, so it inherits the GlassCard's look
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Consumption Trend',
          style: TextStyle(
            color: Color(0xFF2E2C4D), // Dark text color
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontFamily: 'Poppins',
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildLegendItem(const Color(0xFFC040CC), '2025'),
            _buildLegendItem(const Color(0xFF4083CC), '2024'),
            _buildLegendItem(const Color(0xFF00AA44), '2023'),
          ],
        ),
        const SizedBox(height: 20),
        Expanded(
          child: LineChart(
            _sampleData,
            duration: const Duration(milliseconds: 250),
          ),
        ),
      ],
    );
  }

  Widget _buildLegendItem(Color color, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            color: Colors.grey[800], // Dark text color
            fontSize: 14,
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
