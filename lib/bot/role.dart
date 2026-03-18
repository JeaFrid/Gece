import 'package:nyxx/nyxx.dart';

class AcademyRole {
  static Snowflake studie = Snowflake.parse("1483750957161648199");
  static Snowflake mentor = Snowflake.parse("1483751563158749294");
  static Snowflake guess = Snowflake.parse("1483752136008269905");
  static Future<void> roleComp(NyxxGateway bot, int selectedRole,
      Snowflake guildID, Snowflake uid) async {
    Snowflake roleIdToAssign;
    if (selectedRole == 1) {
      roleIdToAssign = studie;
    } else if (selectedRole == 2) {
      roleIdToAssign = mentor;
    } else {
      roleIdToAssign = guess;
    }
    var member = await bot.guilds[guildID].members.fetch(uid);
    await member.addRole(roleIdToAssign);
  }
}
