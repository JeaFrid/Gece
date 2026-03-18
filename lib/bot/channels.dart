import 'package:nyxx/nyxx.dart';

class AcademyChannelIDs {
  static final welcome = Snowflake.parse("1483716203552964709");
  static final log = Snowflake.parse("1483735712355586189");
  static Future<PartialTextChannel?> getChannel(
    NyxxGateway bot,
    Snowflake id,
  ) async {
    var channel = await bot.channels.fetch(id);
    if (channel is PartialTextChannel) {
      return channel as PartialTextChannel;
    } else {
      return null;
    }
  }
}
