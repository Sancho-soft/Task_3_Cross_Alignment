import 'package:flutter/material.dart';

class MainAxisDemo extends StatelessWidget {
  const MainAxisDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(8.0),
      children: [
        _buildMainAxisSection(
          'MainAxisAlignment.start',
          MainAxisAlignment.start,
        ),
        _buildMainAxisSection(
          'MainAxisAlignment.center',
          MainAxisAlignment.center,
        ),
        _buildMainAxisSection('MainAxisAlignment.end', MainAxisAlignment.end),
        _buildMainAxisSection(
          'MainAxisAlignment.spaceAround',
          MainAxisAlignment.spaceAround,
        ),
        _buildMainAxisSection(
          'MainAxisAlignment.spaceBetween',
          MainAxisAlignment.spaceBetween,
        ),
        _buildMainAxisSection(
          'MainAxisAlignment.spaceEvenly',
          MainAxisAlignment.spaceEvenly,
        ),
      ],
    );
  }

  Widget _buildMainAxisSection(String title, MainAxisAlignment alignment) {
    return Card(
      child: Column(
        children: [
          Padding(padding: const EdgeInsets.all(8.0), child: Text(title)),
          Container(
            height: 100,
            color: Colors.grey[200],
            child: Row(
              mainAxisAlignment: alignment,
              children: [
                Container(width: 50, height: 50, color: Colors.red),
                Container(width: 50, height: 50, color: Colors.green),
                Container(width: 50, height: 50, color: Colors.blue),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CrossAxisDemo extends StatelessWidget {
  const CrossAxisDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(8.0),
      children: [
        _buildCrossAxisSection(
          'CrossAxisAlignment.start',
          CrossAxisAlignment.start,
        ),
        _buildCrossAxisSection(
          'CrossAxisAlignment.center',
          CrossAxisAlignment.center,
        ),
        _buildCrossAxisSection(
          'CrossAxisAlignment.end',
          CrossAxisAlignment.end,
        ),
        _buildCrossAxisSection(
          'CrossAxisAlignment.stretch',
          CrossAxisAlignment.stretch,
        ),
        _buildCrossAxisSection(
          'CrossAxisAlignment.baseline',
          CrossAxisAlignment.baseline,
        ),
      ],
    );
  }

  Widget _buildCrossAxisSection(String title, CrossAxisAlignment alignment) {
    return Card(
      child: Column(
        children: [
          Padding(padding: const EdgeInsets.all(8.0), child: Text(title)),
          Container(
            height: 120,
            color: Colors.grey[200],
            child: Row(
              crossAxisAlignment: alignment == CrossAxisAlignment.baseline
                  ? CrossAxisAlignment
                        .start // Baseline not supported in Row
                  : alignment,
              children: [
                Container(width: 50, height: 50, color: Colors.red),
                Container(width: 50, height: 75, color: Colors.green),
                Container(width: 50, height: 100, color: Colors.blue),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
