import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // --- THEME CHANGE: Match dashboard gradient ---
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Fixed heading (does not scroll)
              const SizedBox(height: 40),
              const Padding(
                padding: EdgeInsets.only(
                  left: 8.0,
                  bottom: 24.0,
                ), // Removed top padding
                child: Text(
                  'Insights',
                  style: TextStyle(
                    color: Colors.deepPurple,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
              // Scrollable content
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Existing heading
                        const Padding(
                          padding: EdgeInsets.only(left: 8.0, bottom: 24.0),
                          child: Text(
                            'Energy Consumption by Appliance',
                            style: TextStyle(
                              color: Color(0xFF2E2C4D),
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ),
                        GlassCard(
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Themed heading
                                const Text(
                                  'Appliance Breakdown',
                                  style: TextStyle(
                                    color: Color(0xFF2E2C4D),
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'Poppins',
                                  ),
                                ),
                                const SizedBox(
                                  height: 24,
                                ), // More spacing before pie chart
                                AspectRatio(
                                  aspectRatio: 1.3,
                                  child: PieChart(
                                    PieChartData(
                                      sections: _getPieChartSections(),
                                      sectionsSpace: 4,
                                      centerSpaceRadius: 40,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 24),
                                ..._buildLegend(),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        GlassCard(
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  'How You Can Save More Energy',
                                  style: TextStyle(
                                    color: Color(0xFF2E2C4D),
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'Poppins',
                                  ),
                                ),
                                SizedBox(height: 16),
                                Text(
                                  '• HVAC is your biggest energy consumer. Set your thermostat a few degrees higher in summer and lower in winter, and use fans to circulate air.',
                                  style: TextStyle(
                                    color: Color(0xFF2E2C4D),
                                    fontSize: 16,
                                    fontFamily: 'Poppins',
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  '• Switch to LED lighting and always turn off lights when leaving a room.',
                                  style: TextStyle(
                                    color: Color(0xFF2E2C4D),
                                    fontSize: 16,
                                    fontFamily: 'Poppins',
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  '• Keep your refrigerator full but not overcrowded, and make sure the door seals are tight.',
                                  style: TextStyle(
                                    color: Color(0xFF2E2C4D),
                                    fontSize: 16,
                                    fontFamily: 'Poppins',
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  '• Run your washer/dryer with full loads and use cold water cycles when possible.',
                                  style: TextStyle(
                                    color: Color(0xFF2E2C4D),
                                    fontSize: 16,
                                    fontFamily: 'Poppins',
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  '• Unplug devices and chargers when not in use to avoid phantom loads.',
                                  style: TextStyle(
                                    color: Color(0xFF2E2C4D),
                                    fontSize: 16,
                                    fontFamily: 'Poppins',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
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

  List<PieChartSectionData> _getPieChartSections() {
    return [
      PieChartSectionData(
        color: const Color(0xFFC040CC),
        value: 35,
        title: '35%',
        radius: 100,
        titleStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Color(0xff000000),
        ),
      ),
      PieChartSectionData(
        color: const Color(0xFF4083CC),
        value: 25,
        title: '25%',
        radius: 100,
        titleStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Color(0xff000000),
        ),
      ),
      PieChartSectionData(
        color: const Color(0xFF00AA44),
        value: 15,
        title: '15%',
        radius: 100,
        titleStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Color(0xff000000),
        ),
      ),
      PieChartSectionData(
        color: const Color(0xFFFFA500),
        value: 10,
        title: '10%',
        radius: 100,
        titleStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Color(0xff000000),
        ),
      ),
      PieChartSectionData(
        color: const Color(0xFF8A2BE2),
        value: 15,
        title: '15%',
        radius: 100,
        titleStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Color(0xff000000),
        ),
      ),
    ];
  }

  List<Widget> _buildLegend() {
    return [
      _buildLegendItem(const Color(0xFFC040CC), 'HVAC'),
      _buildLegendItem(const Color(0xFF4083CC), 'Lighting'),
      _buildLegendItem(const Color(0xFF00AA44), 'Refrigerator'),
      _buildLegendItem(const Color(0xFFFFA500), 'Washer/Dryer'),
      _buildLegendItem(const Color(0xFF8A2BE2), 'Other'),
    ];
  }

  Widget _buildLegendItem(Color color, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: Colors.grey[700],
                fontSize: 16,
                fontFamily: 'Poppins',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- THEME CHANGE: GlassCard matches dashboard ---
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

// --- THEME CHANGE: Chart card for insights, similar to dashboard ---
class EnergyUsageChart extends StatelessWidget {
  const EnergyUsageChart({super.key});

  LineChartData get _sampleData => LineChartData(
    lineTouchData: LineTouchData(
      handleBuiltInTouches: true,
      touchTooltipData: LineTouchTooltipData(
        tooltipBgColor: Colors.white.withOpacity(0.8),
        getTooltipItems: (List<LineBarSpot> touchedSpots) {
          return touchedSpots.map((LineBarSpot touchedSpot) {
            final textStyle = TextStyle(
              color: touchedSpot.bar.color,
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
                text = '5 KWh';
                break;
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
    maxY: 5.5,
    minY: 0,
  );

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
    return LineChart(_sampleData, duration: const Duration(milliseconds: 250));
  }
}
