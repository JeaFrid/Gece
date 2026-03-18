import 'package:academy/bot/role.dart';
import 'package:nyxx/nyxx.dart';
import 'package:zeytinx/zeytinx.dart';

class Academy {
  final ZeytinX db;
  final NyxxGateway bot;
  Academy({required this.db, required this.bot});
  Future<void> registerOrHello(
    String id,
    String username,
    Snowflake guildID, {
    required Future<void> Function() onAlreadyExist,
    required Future<void> Function(ZeytinXUserModel user) onRegisterComplate,
    required Future<void> Function(String error) onError,
    int? role,
  }) async {
    try {
      var exist = await ZeytinXUser(db).exist("$id@jeafriday.com");
      if (exist) {
        var user = await ZeytinXUser(db).getProfile(userId: id);
        if (user == null) {
          throw Exception("Kullanıcı bulunamadığı için güncelleme durduruldu.");
        }
        await AcademyRole.roleComp(
            bot, role ?? 3, guildID, Snowflake.parse(id));
        await ZeytinXUser(
          db,
        ).updateProfile(user, user.copyWith(role: (role ?? 3).toString()));

        await onAlreadyExist();
      } else {
        var u = await ZeytinXUser(db).create(username, "$id@jeafriday.com", id);
        if (u.isSuccess) {
          ZeytinXUserModel user = ZeytinXUserModel.fromJson(u.data ?? {});
          await AcademyRole.roleComp(
              bot, role ?? 3, guildID, Snowflake.parse(id));
          await ZeytinXUser(
            db,
          ).updateProfile(user, user.copyWith(role: (role ?? 3).toString()));

          await onRegisterComplate(user);
        } else {
          await onError(u.error ?? u.message);
        }
      }
    } catch (e) {
      await onError(e.toString());
    }
  }
}
