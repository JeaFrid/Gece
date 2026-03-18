import 'package:nyxx/nyxx.dart';

Future<void> commandRegister(NyxxGateway bot) async {
  await bot.commands.create(
    ApplicationCommandBuilder(
      name: 'ping',
      description: "Gece'nin uyanık olup olmadığını test eder.",
      type: ApplicationCommandType.chatInput,
    ),
  );
  await bot.commands.create(
    ApplicationCommandBuilder(
      name: 'hello',
      description: "Gece, öğrenci profilinizi tazeler.",
      type: ApplicationCommandType.chatInput,
    ),
  );
  await bot.commands.create(
    ApplicationCommandBuilder(
      name: 'score',
      description: "Gece, sunucudaki skor tablosunu hesaplar.",
      type: ApplicationCommandType.chatInput,
    ),
  );

  await bot.commands.create(
    ApplicationCommandBuilder(
      name: 'register',
      description: "Yeni öğrenci, eğitmen veya misafir kaydı oluşturur.",
      type: ApplicationCommandType.chatInput,
      defaultMemberPermissions: Permissions.manageRoles,
      options: [
        CommandOptionBuilder.integer(
          name: "role",
          description: "1: Öğrenci, 2: Eğitmen, 3: Misafir",
          isRequired: true,
        ),
        CommandOptionBuilder.user(
          name: "user",
          description: "Hangi kullanıcıya atama yapılsın?",
          isRequired: true,
        ),
      ],
    ),
  );
}
