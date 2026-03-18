import 'dart:async';
import 'package:academy/bot/channels.dart';
import 'package:academy/bot/command_reg.dart';
import 'package:academy/bot/on_member_leave.dart';
import 'package:academy/bot/on_message.dart';
import 'package:academy/bot/on_slash_command.dart';
import 'package:academy/commands/reg_or_role_update.dart';
import 'package:academy/func/hello_func.dart';
import 'package:academy/func/join_func.dart';
import 'package:academy/func/score.dart';
import 'package:academy/services/academy.dart';
import 'package:academy/services/xp.dart';
import 'package:academy/utils/msg.dart';
import 'package:nyxx/nyxx.dart';
import 'package:zeytinx/zeytinx.dart';

class Hello {
  final NyxxGateway bot;
  final ZeytinX db;
  Hello({required this.bot, required this.db});
  final welcomeID = AcademyChannelIDs.welcome;
  final logID = AcademyChannelIDs.log;
  void listener() async {
    await commandRegister(bot);

    var academy = Academy(db: db, bot: bot);
    _slashCommand(academy);
    _onMsg(academy);
    onJoin(academy, bot, db, welcomeID, logID);
    onMemberLeave(bot, db, (username, userID, event) async {
      var welcome = await AcademyChannelIDs.getChannel(bot, welcomeID);
      if (welcome != null) {
        await Msg.sendMessage(welcome, "$username akademiyi terk etti.");
      }
    });
  }

  StreamSubscription<InteractionCreateEvent<ApplicationCommandInteraction>>
      _slashCommand(Academy academy) {
    return onSlashCommand(bot, db, (
      commandName,
      username,
      userID,
      event,
    ) async {
      switch (commandName) {
        case "ping":
          await Msg.respond(event, "Pong! Merhaba $username!");
          break;
        case "register":
          await regOrRoleUpdate(bot, event, academy, username);
          break;
        case "hello":
          await helloFun(academy, userID, username, bot, event);

          break;
        case "score":
          String scoreBoard = await scoreFunc(db);
          await Msg.respond(event, scoreBoard);
          break;
        default:
      }
    });
  }

  StreamSubscription<MessageCreateEvent> _onMsg(Academy academy) {
    return onMessageDetector(
      bot,
      db,
      (username, userID, content, event, channel) async {
        await XPFarmer.setXP(userID, db, 10, false);
      },
    );
  }
}
