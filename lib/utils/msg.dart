import 'package:nyxx/nyxx.dart';

class Msg {
  static ActionRowBuilder createRow(
    List<ComponentBuilder<Component>> components,
  ) {
    return ActionRowBuilder(components: components);
  }

  static ButtonBuilder createButton(String id, String text, {bool? isDisable}) {
    return ButtonBuilder.secondary(
      customId: id,
      label: text,
      isDisabled: isDisable,
    );
  }

  static ButtonBuilder createButtonLink(
    String text,
    String link, {
    bool? isDisable,
  }) {
    return ButtonBuilder.link(
      url: Uri.parse(link),
      label: text,
      isDisabled: isDisable,
    );
  }

  static Future<Message> sendMessage(
    PartialTextChannel channel,
    String content, {
    List<ComponentBuilder<Component>>? components,
  }) async {
    return await channel.sendMessage(
      MessageBuilder(content: content, components: components),
    );
  }

  static Future<InteractionCallbackResponse?> respond(
    InteractionCreateEvent<ApplicationCommandInteraction> event,
    String content,
  ) async {
    return await event.interaction.respond(MessageBuilder(content: content));
  }

  static Future<void> deleteRespondOrigin(
    InteractionCreateEvent<ApplicationCommandInteraction> event,
  ) async {
    await event.interaction.deleteOriginalResponse();
  }
}
