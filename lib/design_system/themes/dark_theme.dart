import 'dart:ui';

import '../primitives/colors.dart';
import '../semantics/surfaces.dart';
import '../semantics/text.dart';
import '../semantics/borders.dart';
import '../semantics/brand.dart';

class DSDarkSurface implements DSSurface {
  const DSDarkSurface();

  @override
  Color get lowest => DSColors.gray900;
  @override
  Color get low => DSColors.gray800;
  @override
  Color get base => DSColors.gray700;
  @override
  Color get high => DSColors.gray600;
  @override
  Color get highest => DSColors.gray500;
  @override
  Color get inverse => DSColors.gray100;
}

class DSDarkText implements DSText {
  const DSDarkText();

  @override
  Color get primary => DSColors.gray100;
  @override
  Color get secondary => DSColors.gray300;
  @override
  Color get tertiary => DSColors.gray500;
  @override
  Color get disabled => DSColors.gray600;
  @override
  Color get inverse => DSColors.gray900;
  @override
  Color get brand => DSColors.brand400;
}

class DSDarkBorder implements DSBorder {
  const DSDarkBorder();

  @override
  Color get subtle => DSColors.gray800;
  @override
  Color get default_ => DSColors.gray700;
  @override
  Color get strong => DSColors.gray500;
}

class DSDarkPrimary implements DSSemanticColor {
  const DSDarkPrimary();

  @override
  Color get solid => DSColors.brand400;
  @override
  Color get solidHover => DSColors.brand300;
  @override
  Color get solidActive => DSColors.brand200;
  @override
  Color get soft => DSColors.brand900;
  @override
  Color get softHover => DSColors.brand800;
  @override
  Color get border => DSColors.brand700;
  @override
  Color get text => DSColors.brand400;
}

class DSDarkSuccess implements DSSemanticColor {
  const DSDarkSuccess();

  @override
  Color get solid => DSColors.success500;
  @override
  Color get solidHover => DSColors.success600;
  @override
  Color get solidActive => DSColors.success700;
  @override
  Color get soft => DSColors.success900;
  @override
  Color get softHover => DSColors.success900;
  @override
  Color get border => DSColors.success700;
  @override
  Color get text => DSColors.success500;
}

class DSDarkWarning implements DSSemanticColor {
  const DSDarkWarning();

  @override
  Color get solid => DSColors.warning500;
  @override
  Color get solidHover => DSColors.warning600;
  @override
  Color get solidActive => DSColors.warning700;
  @override
  Color get soft => DSColors.warning900;
  @override
  Color get softHover => DSColors.warning900;
  @override
  Color get border => DSColors.warning700;
  @override
  Color get text => DSColors.warning500;
}

class DSDarkCritical implements DSSemanticColor {
  const DSDarkCritical();

  @override
  Color get solid => DSColors.critical500;
  @override
  Color get solidHover => DSColors.critical600;
  @override
  Color get solidActive => DSColors.critical700;
  @override
  Color get soft => DSColors.critical900;
  @override
  Color get softHover => DSColors.critical900;
  @override
  Color get border => DSColors.critical700;
  @override
  Color get text => DSColors.critical500;
}
