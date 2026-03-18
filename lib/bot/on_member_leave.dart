import 'dart:async';

import 'package:nyxx/nyxx.dart';
import 'package:zeytinx/zeytinx.dart';

StreamSubscription<GuildMemberRemoveEvent> onMemberLeave(
  NyxxGateway bot,
  ZeytinX db,
  Function(String username, String userID, GuildMemberRemoveEvent event)
  onLeave,
) {
  return bot.onGuildMemberRemove.listen((event) {
    final user = event.user;
    final username = user.username;
    final userID = user.id.toString();

    onLeave(username, userID, event);
  });
}
