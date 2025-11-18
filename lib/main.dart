import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ContainerConfigModel(),
      child: const MyApp(),
    ),
  );
}

class ContainerConfigModel extends ChangeNotifier {
  double _width = 200.0;
  double _height = 200.0;
  double _topRightRadius = 20.0;

  double get width => _width;
  double get height => _height;
  double get topRightRadius => _topRightRadius;

  void setWidth(double value) {
    _width = value;
    notifyListeners();
  }

  void setHeight(double value) {
    _height = value;
    notifyListeners();
  }

  void setRadius(double value) {
    _topRightRadius = value;
    notifyListeners();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Container Configurator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFFFFFFF),
      ),
      home: const ConfigScreen(),
    );
  }
}

class ConfigScreen extends StatelessWidget {
  const ConfigScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Demo Home Page'),
        centerTitle: true,
      ),
      body: Column(
        children: const [
          SlidersSection(),
          Expanded(child: RedContainerSection()),
        ],
      ),
    );
  }
}

class SlidersSection extends StatelessWidget {
  const SlidersSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final config = context.watch<ContainerConfigModel>();

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(0)),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSliderRow(
            label: "Width",
            value: config.width,
            min: 50,
            max: 350,
            onChanged: (val) => config.setWidth(val),
          ),
          _buildSliderRow(
            label: "Height",
            value: config.height,
            min: 50,
            max: 350,
            onChanged: (val) => config.setHeight(val),
          ),
          _buildSliderRow(
            label: "Top-Right Radius",
            value: config.topRightRadius,
            min: 0,
            max: 175,
            onChanged: (val) => config.setRadius(val),
          ),
        ],
      ),
    );
  }

  Widget _buildSliderRow({
    required String label,
    required double value,
    required double min,
    required double max,
    required Function(double) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(value.toStringAsFixed(0)),
          ],
        ),
        Slider(
          value: value,
          min: min,
          max: max,
          activeColor: Colors.deepPurple,
          inactiveColor: Colors.deepPurple.withAlpha(50),
          onChanged: onChanged,
        ),
      ],
    );
  }
}

class RedContainerSection extends StatelessWidget {
  const RedContainerSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ContainerConfigModel>(
      builder: (context, config, child) {
        return Center(
          child: Container(
            width: config.width,
            height: config.height,
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(config.topRightRadius),
              ),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(0, 5),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}