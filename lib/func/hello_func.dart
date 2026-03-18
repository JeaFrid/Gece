import 'package:academy/bot/channels.dart';
import 'package:academy/services/academy.dart';
import 'package:academy/utils/msg.dart';
import 'package:nyxx/nyxx.dart';

Future<void> helloFun(
    Academy academy,
    String userID,
    String username,
    NyxxGateway bot,
    InteractionCreateEvent<ApplicationCommandInteraction> event) async {
  final welcomeID = AcademyChannelIDs.welcome;
  final logID = AcademyChannelIDs.log;
  await academy.registerOrHello(
    userID,
    username,
    event.interaction.guildId!,
    onAlreadyExist: () async {
      final channel = await AcademyChannelIDs.getChannel(bot, welcomeID);
      if (channel != null) {
        await Msg.respond(
          event,
          "Tekrar hoş geldin @$username! Zaten bir öğrenci kaydının olduğunu fark ettim. Bu yüzden yeniden kayıt açmıyorum.",
        );
      }
    },
    onRegisterComplate: (user) async {
      final channel = await AcademyChannelIDs.getChannel(bot, welcomeID);
      if (channel != null) {
        await Msg.respond(
          event,
          "Aramıza hoş geldin @$username! Senin için bir öğrenci profili oluşturdum. Eğer farklı bir profile atanmak istiyorsan, lütfen yöneticilerimizle görüş.",
        );
      }
    },
    onError: (e) async {
      final channel = await AcademyChannelIDs.getChannel(bot, logID);
      if (channel != null) {
        await Msg.respond(
          event,
          "$username kullanıcısını kayıt etmeye çalışıyordum ki runtime hatasıyla karşılaştım. Hata detayları aşağıda\n\n$e",
        );
      }
    },
  );
}
