import 'dart:async';

import 'package:nyxx/nyxx.dart';
import 'package:zeytinx/zeytinx.dart';

StreamSubscription<InteractionCreateEvent<ApplicationCommandInteraction>>
onSlashCommand(
  NyxxGateway bot,
  ZeytinX db,
  Function(
    String commandName,
    String username,
    String userID,
    InteractionCreateEvent<ApplicationCommandInteraction> event,
  )
  onCommand,
) {
  return bot.onApplicationCommandInteraction.listen((event) {
    final commandName = event.interaction.data.name;
    final user = event.interaction.user ?? event.interaction.member?.user;
    final username = user?.username ?? 'Bilinmeyen Kullanıcı';
    final userID = user?.id.toString() ?? '';
    onCommand(commandName, username, userID, event);
  });
}

