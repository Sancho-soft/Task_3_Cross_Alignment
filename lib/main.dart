import 'package:flutter/material.dart';
import 'cross_alignment.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Reyes_Cross_Alignment'),
            bottom: const TabBar(
              tabs: [
                Tab(text: 'MainAxisAlignment'),
                Tab(text: 'CrossAxisAlignment'),
              ],
            ),
          ),
          body: TabBarView(children: [MainAxisDemo(), CrossAxisDemo()]),
        ),
      ),
    );
  }
}
