import 'package:zeytinx/zeytinx.dart';

class XPFarmer {
  static Future<void> setXP(
      String uid, ZeytinX db, int count, bool minus) async {
    var user = await ZeytinXUser(db).getProfile(userId: uid);
    if (user != null) {
      Map<String, dynamic> data = Map.from(user.data);
      int xp = int.tryParse(data["xp"].toString()) ?? 0;
      data["xp"] = minus == true ? (xp - count) : (xp + count);
      await ZeytinXUser(db).updateProfile(user, user.copyWith(data: data));
    } else {
      return;
    }
  }
}
