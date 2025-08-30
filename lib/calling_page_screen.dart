import 'dart:math'; // correct import for Random

import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zegocloud_audio_video_app/constant.dart';

class CallingPageScreen extends StatefulWidget {
  const CallingPageScreen({super.key, required this.callId});
  final String callId;

  @override
  State<CallingPageScreen> createState() => _CallingPageScreenState();
}

class _CallingPageScreenState extends State<CallingPageScreen> {
  final int userId = Random().nextInt(1000);

  @override
  Widget build(BuildContext context) {
    return ZegoUIKitPrebuiltCall(
      appID: AppInfo.appId, // from your constant.dart
      appSign: AppInfo.appSign, // from your constant.dart
      userID: userId.toString(),
      userName: 'user_name$userId',
      callID: widget.callId,
      config: ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall(),
    );
  }
}
