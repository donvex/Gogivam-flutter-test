import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'swipe_gesture_provider.g.dart';

enum MenuState {
  closed,
  leftMenuOpen,
  rightMenuOpen,
}

@riverpod
class SwipeGesture extends _$SwipeGesture {
  @override
  MenuState build() {
    return MenuState.closed;
  }

  void openLeftMenu() {
    state = MenuState.leftMenuOpen;
  }

  void openRightMenu() {
    state = MenuState.rightMenuOpen;
  }

  void closeMenus() {
    state = MenuState.closed;
  }

  void toggleLeftMenu() {
    state = state == MenuState.leftMenuOpen
        ? MenuState.closed
        : MenuState.leftMenuOpen;
  }

  void toggleRightMenu() {
    state = state == MenuState.rightMenuOpen
        ? MenuState.closed
        : MenuState.rightMenuOpen;
  }
}
