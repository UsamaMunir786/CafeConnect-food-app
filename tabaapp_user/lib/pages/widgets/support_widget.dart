import 'dart:ui';

import 'package:flutter/material.dart';

class AppWidget {
  static TextStyle HeadingStyle() {
    return TextStyle(
      color: Colors.black,
      fontSize: 30,
      fontWeight: FontWeight.bold,
    );
  }

  static TextStyle SimpleStyle() {
    return TextStyle(color: Colors.black, fontSize: 18);
  }

  static TextStyle WhiteStyle() {
    return TextStyle(
      color: Colors.white,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    );
  }

  static TextStyle BoldStyle() {
    return TextStyle(
      color: Colors.black,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    );
  }

  static TextStyle PriceStyle() {
    return TextStyle(
      color: Colors.black,
      fontSize: 19,
      // fontWeight: FontWeight.bold,
    );
  }
}
