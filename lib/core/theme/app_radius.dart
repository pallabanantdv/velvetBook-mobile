import 'package:flutter/material.dart';

// Provisional geometry; source radii have not been measured.
abstract final class AppRadius {
  static const card = BorderRadius.all(Radius.circular(12));
  static const control = BorderRadius.all(Radius.circular(8));
  static const pill = BorderRadius.all(Radius.circular(100));
}
