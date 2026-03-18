import 'dart:io';
import 'package:academy/services/hello.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'package:shelf_router/shelf_router.dart';
import 'package:nyxx/nyxx.dart' hide Request;
import 'package:dotenv/dotenv.dart';
import 'package:zeytinx/zeytinx.dart';

void main() async {
  var env = DotEnv(includePlatformEnvironment: true)..load();
  final token = env['DISCORD_TOKEN'];
  final db = ZeytinX("gece", "gece_db");
  db.initialize("./db");
  if (token == null || token.isEmpty) {
    print('Err: ENV Not Found.');
    exit(1);
  }
  if (!db.isInitialized) {
    print("Err: Zeytin DB Not Found.");
    exit(1);
  }
  final bot = await Nyxx.connectGateway(
    token,
    GatewayIntents.allUnprivileged |
        GatewayIntents.messageContent |
        GatewayIntents.guildMembers,
  );
  Hello(bot: bot, db: db).listener();
  final router = Router();
  router.get('/health', (Request request) {
    return Response.ok('Oki Doki!\n');
  });

  final handler =
      const Pipeline().addMiddleware(logRequests()).addHandler(router.call);

  final port = int.parse(Platform.environment['PORT'] ?? '8080');
  final server = await io.serve(handler, InternetAddress.anyIPv4, port);

  print('Hello World! :${server.port}');
}
