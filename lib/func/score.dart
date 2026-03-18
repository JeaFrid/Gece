import 'package:zeytinx/zeytinx.dart';

Future<String> scoreFunc(ZeytinX db) async {
  var users = await ZeytinXUser(db).getAllProfile();

  users.sort((a, b) {
    Map<String, dynamic> dataB = Map.from(b.data);
    int xpB = (int.tryParse(dataB["xp"].toString()) ?? 0);

    Map<String, dynamic> dataA = Map.from(a.data);
    int xpA = (int.tryParse(dataA["xp"].toString()) ?? 0);
    return xpB.compareTo(xpA);
  });

  String table = "🏆 **JeaFriday Akademi Skor Tablosu**\n\n";
  int limit = users.length > 10 ? 10 : users.length;

  for (var i = 0; i < limit; i++) {
    var u = users[i];
    Map<String, dynamic> data = Map.from(u.data);
    int xp = (int.tryParse(data["xp"].toString()) ?? 0);
    table += "**${i + 1}.** ${u.username} - `$xp XP`\n";
  }

  if (users.isEmpty) {
    table += "Henüz kimse XP kazanmamış. İlk mesajı atan sen ol!";
  }

  return table;
}
