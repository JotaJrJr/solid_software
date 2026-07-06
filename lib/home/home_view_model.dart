import 'dart:math';
import 'package:flutter/material.dart';

class HomeViewModel {
  final ValueNotifier<Color> backgroundColor;

  HomeViewModel({Color initialColor = Colors.white})
      : backgroundColor = ValueNotifier(initialColor);

  final int colorValue = 256;

  void changeToRandomColor() {
    final random = Random();
    backgroundColor.value = Color.fromRGBO(
      random.nextInt(colorValue), // R
      random.nextInt(colorValue), // G
      random.nextInt(colorValue), // B
      1.0,
    );
  }
}