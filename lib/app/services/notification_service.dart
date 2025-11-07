import 'package:flutter/material.dart';
import 'package:person_finances/app/widgets/custom_notification.dart';

class NotificationService {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static OverlayEntry? _overlayEntry;

  static void showNotification({
    required String message,
    required NotificationType type,
    Duration duration = const Duration(seconds: 3),
  }) {
    if (_overlayEntry != null) {
      _overlayEntry!.remove();
      _overlayEntry = null;
    }

    _overlayEntry = OverlayEntry(
      builder: (context) => CustomNotification(
        message: message,
        type: type,
        duration: duration,
        onDismiss: () {
          if (_overlayEntry != null) {
            _overlayEntry!.remove();
            _overlayEntry = null;
          }
        },
      ),
    );

    navigatorKey.currentState?.overlay?.insert(_overlayEntry!);
  }
}
