import 'package:flutter_overlay_window/flutter_overlay_window.dart';
import '../constants/app_constants.dart';

class OverlayService {
  Future<void> showBlock(String packageName) async {
    // Check permission
    if (!await FlutterOverlayWindow.isPermissionGranted()) {
      await FlutterOverlayWindow.requestPermission();
      return;
    }

    // Show overlay
    await FlutterOverlayWindow.showOverlay(
      enableDrag: false,
      overlayTitle: AppConstants.overlayTitle,
      height: AppConstants.overlayHeight,
      width: AppConstants.overlayWidth,
      alignment: OverlayAlignment.center,
      flag: OverlayFlag.clickThrough, // prevents interaction with app below
      overlayContent: '''
        {"type":"block","package":"$packageName"}
      ''',
    );
  }

  Future<void> closeOverlay() async {
    await FlutterOverlayWindow.closeOverlay();
  }
}
