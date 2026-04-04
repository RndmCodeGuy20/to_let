import 'package:flutter/material.dart';

class AppRadius {
  AppRadius._();

  static const sm   = Radius.circular(6);
  static const md   = Radius.circular(10);
  static const lg   = Radius.circular(14);
  static const xl   = Radius.circular(18);
  static const xxl  = Radius.circular(24);
  static const pill = Radius.circular(999);

  static const borderSm   = BorderRadius.all(sm);
  static const borderMd   = BorderRadius.all(md);
  static const borderLg   = BorderRadius.all(lg);
  static const borderXl   = BorderRadius.all(xl);
  static const borderPill = BorderRadius.all(pill);
}
