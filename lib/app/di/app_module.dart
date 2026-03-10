import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wayaquick/core/theme/theme_mode_provider.dart';

final themeModeProvider = NotifierProvider(ThemeModeNotifier.new);