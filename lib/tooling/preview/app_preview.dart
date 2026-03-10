import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wayaquick/core/theme/dark_theme.dart';
import 'package:wayaquick/core/theme/light_theme.dart';

final class AppPreview extends Preview {
  const AppPreview({
    super.name,
    super.group,
    super.size,
    super.textScaleFactor,
    super.brightness,
    super.localizations,
  }) : super(
    theme: AppPreview.themeBuilder,
    wrapper: AppPreview.mainWrapper,
  );

  static PreviewThemeData themeBuilder() {
    return PreviewThemeData(
      materialLight: lightTheme,
      materialDark: darkTheme,
    );
  }

  static Widget mainWrapper(Widget child) {
    return ProviderScope(
        child: Builder(
          builder: (context) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: lightTheme,
              darkTheme: darkTheme,
              home: Scaffold(body: Padding(padding: EdgeInsets.all(3), child: child)),
            );
          }
        )
    );
  }
}

