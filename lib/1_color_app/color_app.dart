import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/1_color_app/color_service.dart';

void main() {
  runApp(
    DevicePreview(
      builder: (context) => MaterialApp(
        useInheritedMediaQuery: true,
        debugShowCheckedModeBanner: false,
        home: Scaffold(body: Home()),
      ),
      enabled: !kReleaseMode,
    ),
  );
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _currentIndex = 0;

  final colorService = ColorService();

  void navigating(index) => setState(() {
    _currentIndex = index;
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _currentIndex == 0
          ? ColorTapsScreen(colorService: colorService)
          : StatisticsScreen(colorService: colorService),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: navigating,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.tap_and_play),
            label: "Taps",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: "Statistics",
          ),
        ],
      ),
    );
  }
}

class ColorTapsScreen extends StatelessWidget {
  const ColorTapsScreen({super.key, required this.colorService});
  final ColorService colorService;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Color Taps')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: CardType.values.length,
              itemBuilder: (BuildContext context, int index) {
                final type = CardType.values[index];
                return ColorTap(type: type, colorService: colorService);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ColorTap extends StatelessWidget {
  final CardType type;
  final ColorService colorService;
  const ColorTap({super.key, required this.type, required this.colorService});

  Color get backgroundColor => type.color;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: colorService,
      builder: (context, child) {
        return GestureDetector(
          onTap: () => colorService.incrementTapCount(type),
          child: Container(
            width: double.infinity,
            height: 100,
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                "Taps: ${colorService.tapCount[type] ?? 0}",
                style: TextStyle(fontSize: 24, color: Colors.white),
              ),
            ),
          ),
        );
      },
    );
  }
}

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key, required this.colorService});
  final ColorService colorService;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Statistics')),
      body: ListenableBuilder(
        listenable: colorService,
        builder: (BuildContext context, Widget? child) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              //  AI help me with this
              Expanded(
                child: ListView.builder(
                  itemCount: colorService.tapCount.length,
                  itemBuilder: (BuildContext context, int index) {
                    final cardType = CardType.values[index];
                    return Center(
                      child: Text(
                        '${cardType.colorName} Taps: ${colorService.tapCount[cardType]}',
                        style: TextStyle(fontSize: 24),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
