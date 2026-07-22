import 'package:flutter/material.dart';

import 'Food.dart';

class TotalCalorise extends StatelessWidget {
final Set<Food> selectedSet;
TotalCalorise({super.key , required this.selectedSet});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Container(
          height: 80,
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              Row(
                children: [
                  Text("Selected Items :"),
                  Text("${selectedSet.length}")
                ],
              ),
              Row(
                children: [
                  Text("Total Calories :"),
                  Text(
                    selectedSet
                        .fold(0, (sum , item) => sum + item.calories).toString()
                    ,)
                ],
              )
            ],
          ),
        ),
    );
  }
}
