// 系统数字助理（电源键 / 长按 Home）把 App 叫起来之后，是先打开小屋并开始听写，
// 还是直接开一通语音通话：说完停一下就发出去，她的回答边写边读。
//
// The Android assistant entry (power key / long-press Home) opens her room and
// starts dictation today. This flag makes the same entry place a voice call
// instead: what the person says is sent as soon as they stop, and the reply is
// read as it arrives. Stored on this phone only — the assistant services never
// need to know about it.

import 'package:shared_preferences/shared_preferences.dart';

/// 助理键进来后直接开语音通话。
const companionAssistantCallKey = 'companion_assistant_call';

/// 没设过就是关闭：保持原来的「打开小屋 + 听写」。
Future<bool> companionAssistantCallsOnWake() async =>
    (await SharedPreferences.getInstance()).getBool(companionAssistantCallKey) ?? false;

Future<void> setCompanionAssistantCallsOnWake(bool value) async {
  await (await SharedPreferences.getInstance()).setBool(companionAssistantCallKey, value);
}
