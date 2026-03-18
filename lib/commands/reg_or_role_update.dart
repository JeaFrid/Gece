import 'package:academy/bot/role.dart';
import 'package:academy/services/academy.dart';
import 'package:academy/utils/msg.dart';
import 'package:nyxx/nyxx.dart';

Future<void> regOrRoleUpdate(
  NyxxGateway bot,
  InteractionCreateEvent<ApplicationCommandInteraction> event,
  Academy academy,
  String username,
) async {
  final options = event.interaction.data.options;

  if (options == null) return;

  final roleOption = options.firstWhere((opt) => opt.name == 'role');
  final selectedRole = roleOption.value as int;
  final userOption = options.firstWhere((opt) => opt.name == 'user');
  final targetUserID = Snowflake.parse(userOption.value.toString());
  final user = await bot.users.fetch(targetUserID);
  final executorMember = event.interaction.member;
  if (executorMember == null ||
      !executorMember.roles.any((role) => role.id == AcademyRole.mentor)) {
    await Msg.respond(event,
        "Hey $username, bu komutu kullanabilmek için **Eğitmen** yetkisine sahip olmalısın.");
    return;
  }
  await academy.registerOrHello(
    targetUserID.toString(),
    user.username,
    event.interaction.guildId!,
    onAlreadyExist: () async {
      await Msg.respond(
        event,
        "Tamamdır $username. ${user.username} adlı kullanıcı zaten kayıtlıydı. Rol yükseltmesi yapıldı.",
      );
    },
    onRegisterComplate: (user) async {
      await Msg.respond(
        event,
        "Tamamdır $username. ${user.username} adlı kullanıcı artık akademinin bir üyesi.",
      );
    },
    onError: (error) async {
      await Msg.respond(event, "Wow! Bir sorun oluştu: $error");
    },
    role: selectedRole,
  );
}
