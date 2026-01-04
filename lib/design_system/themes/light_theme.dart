import 'dart:ui';
import '../primitives/colors.dart';

import '../semantics/borders.dart';
import '../semantics/brand.dart';
import '../semantics/surfaces.dart';
import '../semantics/text.dart';

class DSLightSurface implements DSSurface {
  const DSLightSurface();

  @override
  Color get lowest => DSColors.gray50;
  @override
  Color get low => DSColors.gray100;
  @override
  Color get base => DSColors.white;
  @override
  Color get high => DSColors.white;
  @override
  Color get highest => DSColors.white;
  @override
  Color get inverse => DSColors.gray900;
}

class DSLightText implements DSText {
  const DSLightText();

  @override
  Color get primary => DSColors.gray900;
  @override
  Color get secondary => DSColors.gray600;
  @override
  Color get tertiary => DSColors.gray400;
  @override
  Color get disabled => DSColors.gray300;
  @override
  Color get inverse => DSColors.gray50;
  @override
  Color get brand => DSColors.brand600;
}

class DSLightBorder implements DSBorder {
  const DSLightBorder();

  @override
  Color get subtle => DSColors.gray100;
  @override
  Color get default_ => DSColors.gray200;
  @override
  Color get strong => DSColors.gray300;
}

class DSLightPrimary implements DSSemanticColor {
  const DSLightPrimary();

  @override
  Color get solid => DSColors.brand500;
  @override
  Color get solidHover => DSColors.brand600;
  @override
  Color get solidActive => DSColors.brand700;
  @override
  Color get soft => DSColors.brand50;
  @override
  Color get softHover => DSColors.brand100;
  @override
  Color get border => DSColors.brand200;
  @override
  Color get text => DSColors.brand600;
}

class DSLightSuccess implements DSSemanticColor {
  const DSLightSuccess();

  @override
  Color get solid => DSColors.success500;
  @override
  Color get solidHover => DSColors.success600;
  @override
  Color get solidActive => DSColors.success700;
  @override
  Color get soft => DSColors.success50;
  @override
  Color get softHover => DSColors.success50;
  @override
  Color get border => DSColors.success500;
  @override
  Color get text => DSColors.success600;
}

class DSLightWarning implements DSSemanticColor {
  const DSLightWarning();

  @override
  Color get solid => DSColors.warning500;
  @override
  Color get solidHover => DSColors.warning600;
  @override
  Color get solidActive => DSColors.warning700;
  @override
  Color get soft => DSColors.warning50;
  @override
  Color get softHover => DSColors.warning50;
  @override
  Color get border => DSColors.warning500;
  @override
  Color get text => DSColors.warning600;
}

class DSLightCritical implements DSSemanticColor {
  const DSLightCritical();

  @override
  Color get solid => DSColors.critical500;
  @override
  Color get solidHover => DSColors.critical600;
  @override
  Color get solidActive => DSColors.critical700;
  @override
  Color get soft => DSColors.critical50;
  @override
  Color get softHover => DSColors.critical50;
  @override
  Color get border => DSColors.critical500;
  @override
  Color get text => DSColors.critical600;
}
