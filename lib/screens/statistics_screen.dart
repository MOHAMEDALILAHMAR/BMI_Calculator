import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../services/storage_service.dart';
import '../model/bmi_history.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  late Future<List<BMIHistory>> _historyFuture;

  @override
  void initState() {
    super.initState();
    _historyFuture = StorageService.getBMIHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text('Statistics'),
      ),
      body: FutureBuilder<List<BMIHistory>>(
        future: _historyFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text(
                'No data available. Calculate your BMI to see statistics!',
              ),
            );
          }

          final histories = snapshot.data!;
          final reversedHistories = histories.reversed.toList();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'BMI Trend',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                _buildBMIChart(reversedHistories),
                const SizedBox(height: 32),
                const Text(
                  'Statistics',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                _buildStatisticCard(
                  'Highest BMI',
                  reversedHistories
                      .reduce((a, b) => a.bmi > b.bmi ? a : b)
                      .bmi
                      .toStringAsFixed(1),
                ),
                _buildStatisticCard(
                  'Lowest BMI',
                  reversedHistories
                      .reduce((a, b) => a.bmi < b.bmi ? a : b)
                      .bmi
                      .toStringAsFixed(1),
                ),
                _buildStatisticCard(
                  'Average BMI',
                  (reversedHistories.fold(0.0, (sum, h) => sum + h.bmi) /
                          reversedHistories.length)
                      .toStringAsFixed(1),
                ),
                _buildStatisticCard(
                  'Total Records',
                  reversedHistories.length.toString(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildBMIChart(List<BMIHistory> histories) {
    List<FlSpot> spots = [];
    for (int i = 0; i < histories.length; i++) {
      spots.add(FlSpot(i.toDouble(), histories[i].bmi));
    }

    return SizedBox(
      height: 300,
      child: LineChart(
        LineChartData(
          gridData: const FlGridData(show: true),
          titlesData: const FlTitlesData(
            leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true)),
            bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true)),
          ),
          borderData: FlBorderData(show: true),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: Colors.deepPurple,
              barWidth: 2,
              isStrokeCapRound: true,
              dotData: const FlDotData(show: true),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatisticCard(String title, String value) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
