import 'dart:async';

import 'package:nyxx/nyxx.dart';
import 'package:zeytinx/zeytinx.dart';

StreamSubscription<GuildMemberAddEvent> onMemberJoin(
  NyxxGateway bot,
  ZeytinX db,
  Function(String username, String userID, GuildMemberAddEvent event) onJoin,
) {
  return bot.onGuildMemberAdd.listen((event) {
    final user = event.member.user;
    final username = user?.username ?? 'Bilinmeyen Kullanıcı';
    final userID = event.member.id.toString();
    onJoin(username, userID, event);
  });
}
