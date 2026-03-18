import 'dart:async';
import 'package:academy/bot/channels.dart';
import 'package:academy/bot/on_member_join.dart';
import 'package:academy/services/academy.dart';
import 'package:academy/utils/msg.dart';
import 'package:nyxx/nyxx.dart';
import 'package:zeytinx/zeytinx.dart';

StreamSubscription<GuildMemberAddEvent> onJoin(
  Academy academy,
  NyxxGateway bot,
  ZeytinX db,
  Snowflake welcomeID,
  Snowflake logID,
) {
  return onMemberJoin(bot, db, (username, userID, event) async {
    await academy.registerOrHello(
      userID,
      username,
      event.guildId,
      onAlreadyExist: () async {
        final channel = await AcademyChannelIDs.getChannel(bot, welcomeID);
        if (channel != null) {
          await Msg.sendMessage(
            channel,
            "Tekrar hoş geldin @$username! Zaten bir öğrenci kaydının olduğunu fark ettim. Bu yüzden yeniden kayıt açmıyorum.",
          );
        }
      },
      onRegisterComplate: (user) async {
        final channel = await AcademyChannelIDs.getChannel(bot, welcomeID);
        if (channel != null) {
          await Msg.sendMessage(
            channel,
            "Aramıza hoş geldin @$username! Senin için bir öğrenci profili oluşturdum. Eğer farklı bir profile atanmak istiyorsan, lütfen yöneticilerimizle görüş.",
          );
        }
      },
      onError: (e) async {
        final channel = await AcademyChannelIDs.getChannel(bot, logID);
        if (channel != null) {
          await Msg.sendMessage(
            channel,
            "$username kullanıcısını kayıt etmeye çalışıyordum ki runtime hatasıyla karşılaştım. Hata detayları aşağıda\n\n$e",
          );
        }
      },
    );
  });
}
