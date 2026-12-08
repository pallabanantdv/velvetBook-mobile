import 'package:flutter/material.dart';

abstract final class AppShadows {
  static const card = [
    BoxShadow(color: Color(0x123d1c4d), offset: Offset(0, 4), blurRadius: 24),
  ];
  static const search = [
    BoxShadow(color: Color(0x0f3d1c4d), offset: Offset(0, 4), blurRadius: 16),
  ];
}
