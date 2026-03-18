import 'dart:async';

import 'package:nyxx/nyxx.dart';
import 'package:zeytinx/zeytinx.dart';

StreamSubscription<InteractionCreateEvent<MessageComponentInteraction>>
onButtonClick(
  NyxxGateway bot,
  ZeytinX db,
  Function(
    String username,
    String userID,
    String id,
    InteractionCreateEvent<MessageComponentInteraction> event,
    PartialTextChannel channel,
  )
  onClick,
) {
  return bot.onMessageComponentInteraction.listen((event) {
    final customId = event.interaction.data.customId;
    final user = event.interaction.user ?? event.interaction.member?.user;
    String username = user!.username;
    final channel = event.interaction.channel as PartialTextChannel?;
    if (channel != null) {
      onClick(username, user.id.toString(), customId, event, channel);
    }
  });
}
