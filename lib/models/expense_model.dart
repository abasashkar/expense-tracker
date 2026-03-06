import 'package:flutter/material.dart';

class ExpenseModel {
  final String name;
  final String color;
  final String amount;
  final String date;
  final Widget icon;

  ExpenseModel({
    required this.name,
    required this.color,
    required this.amount,
    required this.date,
    required this.icon,
  });
}
