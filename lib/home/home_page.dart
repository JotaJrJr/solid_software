import 'package:flutter/material.dart';
import 'package:solid_software/home/home_view_model.dart';

class HomePage extends StatelessWidget {
  final HomeViewModel viewModel;

  const HomePage({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: viewModel.changeToRandomColor,
        child: ValueListenableBuilder(
          valueListenable: viewModel.backgroundColor,
          builder: (_, color, __) {
            return ColoredBox(
              color: color,
              child: const Center(
                  child: Text(
                      'Hello there!',
                      style: TextStyle(fontSize: 24),
                  ),
              ),
            );
          },
        ),
      ),
    );
  }
}
