import 'package:flutter/material.dart';

class AppShadows {
  AppShadows._();

  /// Main Card Shadow
  static const BoxShadow card = BoxShadow(
    color: Color(0x14000000),
    blurRadius: 18,
    spreadRadius: 0,
    offset: Offset(0, 8),
  );

  /// Floating Widgets
  static const BoxShadow floating = BoxShadow(
    color: Color(0x22000000),
    blurRadius: 25,
    spreadRadius: 0,
    offset: Offset(0, 12),
  );

  /// Purple Glow
  static const BoxShadow purpleGlow = BoxShadow(
    color: Color(0x447B4DFF),
    blurRadius: 35,
    spreadRadius: 2,
    offset: Offset(0, 0),
  );

  /// Blue Glow
  static const BoxShadow blueGlow = BoxShadow(
    color: Color(0x334D7CFF),
    blurRadius: 30,
    spreadRadius: 1,
    offset: Offset(0, 0),
  );

  /// Button Shadow
  static const BoxShadow button = BoxShadow(
    color: Color(0x337B4DFF),
    blurRadius: 18,
    spreadRadius: 0,
    offset: Offset(0, 8),
  );

  /// Soft Shadow
  static const BoxShadow soft = BoxShadow(
    color: Color(0x12000000),
    blurRadius: 10,
    spreadRadius: 0,
    offset: Offset(0, 4),
  );
}