import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class BalanceDetailScreen extends StatelessWidget {
  const BalanceDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Balance Details"),
        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _balanceCard(),
            const SizedBox(height: 20),
            _categoryBreakdown(),
            const SizedBox(height: 20),
            const Text(
              "Balance Trend",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _balanceTrendChart(),
          ],
        ),
      ),
    );
  }

  Widget _balanceCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [Colors.blueAccent, Colors.pinkAccent],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Total Balance",
            style: TextStyle(color: Colors.white, fontSize: 16),
          ),
          SizedBox(height: 5),
          Text(
            "\$4800.00",
            style: TextStyle(
                color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Income: €2500", style: TextStyle(color: Colors.white)),
              Text("Expenses: €800", style: TextStyle(color: Colors.white)),
            ],
          )
        ],
      ),
    );
  }

  Widget _categoryBreakdown() {
    final categories = [
      {"name": "Food", "amount": "₹600"},
      {"name": "Travel", "amount": "₹400"},
      {"name": "Shopping", "amount": "₹300"},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Category Breakdown",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        ...categories.map(
          (c) => ListTile(
            leading: const Icon(Icons.label_outline),
            title: Text(c["name"]!),
            trailing: Text(c["amount"]!),
          ),
        )
      ],
    );
  }

  Widget _balanceTrendChart() {
    return SizedBox(
      height: 200,
      child: LineChart(
        LineChartData(
          lineBarsData: [
            LineChartBarData(
              isCurved: true,
              color: Colors.purple,
              barWidth: 3,
              spots: const [
                FlSpot(0, 2000),
                FlSpot(1, 2500),
                FlSpot(2, 3000),
                FlSpot(3, 4000),
                FlSpot(4, 4800),
              ],
            )
          ],
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, _) {
                  const months = ["Mar", "Apr", "May", "Jun", "Jul"];
                  return Text(months[value.toInt()]);
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: true),
            ),
          ),
        ),
      ),
    );
  }
}
