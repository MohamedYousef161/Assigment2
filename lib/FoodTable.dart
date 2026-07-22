import 'package:ass2/Food.dart';
import 'package:ass2/constant.dart';
import 'package:flutter/material.dart';

class FoodTable extends StatelessWidget {
  final Set<Food> selectedSet;
  final Function(Food, bool?) onChanged;
  FoodTable({super.key, required this.selectedSet, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: SizedBox(
        width: double.infinity,
        child: DataTable(
          columns: [
            DataColumn(label: Text("Dessert")),
            DataColumn(label: Text("Calories")),
          ],
          rows: constant.foods.map((food) {
            return DataRow(
              selected: selectedSet.contains(food),
              onSelectChanged: (value) => onChanged(food, value),
              cells: [
                DataCell(Text(food.name)),
                DataCell(Text("${food.calories}")),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
