import 'package:flutter/material.dart';
import 'package:ass2/Food.dart';
import 'package:ass2/FoodTable.dart';
import 'package:ass2/Total.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Set<Food> selectedSet = {};

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          leading: const Icon(Icons.arrow_back),
          title: const Text("Data tables"),
          backgroundColor: Colors.blue,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Nutrition",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),

              Expanded(
                child: FoodTable(
                  selectedSet: selectedSet,
                  onChanged: (food, value) {
                    setState(() {
                      if (value == true) {
                        selectedSet.add(food);
                      } else {
                        selectedSet.remove(food);
                      }
                    });
                  },
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: TotalCalorise(
          selectedSet: selectedSet,
        ),
      ),
    );
  }
}