import 'dart:async';

import 'package:nyxx/nyxx.dart';
import 'package:zeytinx/zeytinx.dart';

StreamSubscription<MessageCreateEvent> onMessageDetector(
  NyxxGateway bot,
  ZeytinX db,
  Function(
    String username,
    String userID,
    String content,
    MessageCreateEvent event,
    PartialTextChannel channel,
  )
  onMessage,
) {
  return bot.onMessageCreate.listen((event) {
    if (event.message.author.id == bot.user.id) return;
    String username = event.message.author.username;
    String userid = event.message.author.id.toString();
    PartialTextChannel chnl = event.message.channel;
    String content = event.message.content.toLowerCase();
    onMessage(username, userid, content, event, chnl);
  });
}
