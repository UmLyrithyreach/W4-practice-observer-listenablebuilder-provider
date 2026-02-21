import 'package:flutter/material.dart';

enum CardType {
  // generate an enhanced enumeration so we can used it without touching other code when update a color
  RED_CARD(Colors.red, 'Red'),
  BLUE_CARD(Colors.blue, 'Blue');

  final Color color;
  final String colorName;

  const CardType(this.color, this.colorName);
}

class ColorService extends ChangeNotifier {

  // Ai help me with this
  // Loop a map of card type
  Map<CardType, int> tapCount = {
    for (CardType type in CardType.values) type: 0,
  };

  void incrementTapCount(CardType type) {
    tapCount[type] = (tapCount[type] ?? 0) + 1;

    notifyListeners();
  }

  void reset() {
    tapCount.forEach((key, value) => tapCount[key] = 0);
    notifyListeners();
  }
}
