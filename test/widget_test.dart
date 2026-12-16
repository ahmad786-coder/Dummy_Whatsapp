import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:whatsapp/main.dart';

void main() {
  testWidgets('chat list renders with tabs, search and dummy chats',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    // App bar + bottom tabs. (IndexedStack builds every tab, so scope
    // tab-label lookups to the NavigationBar.)
    expect(find.text('WhatsApp'), findsOneWidget);
    for (final String label in <String>[
      'Chats',
      'Updates',
      'Communities',
      'Calls',
      'You',
    ]) {
      expect(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text(label),
        ),
        findsOneWidget,
      );
    }

    // Search field and filter chips.
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('All'), findsOneWidget);
    expect(find.text('Unread'), findsOneWidget);

    // Archived row + pinned dummy chats.
    expect(find.text('Archived'), findsOneWidget);
    // Names also appear on the (offstage) Calls/Updates tabs, so use
    // findsWidgets / .first for chat-list entries.
    expect(find.text('Ammi'), findsWidgets);
    expect(find.text('Ahmed Raza'), findsWidgets);
  });

  testWidgets('search filters the chat list', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Fatima');
    await tester.pumpAndSettle();

    expect(find.text('Fatima Noor'), findsWidgets);
    // Ammi's chat preview is filtered out of the chat list.
    expect(find.text('Beta khana kha liya?'), findsNothing);
  });

  testWidgets('opening a chat shows bubbles and composer',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Ammi').first);
    await tester.pumpAndSettle();

    // Latest existing message is visible (list starts scrolled to bottom).
    expect(find.text('Beta khana kha liya?'), findsOneWidget);

    // Composer with Message hint and mic button (no text yet).
    expect(find.text('Message'), findsOneWidget);
    expect(find.byIcon(Icons.mic), findsOneWidget);
    expect(find.byIcon(Icons.attach_file), findsOneWidget);
    expect(find.byIcon(Icons.emoji_emotions_outlined), findsOneWidget);
  });

  testWidgets('sending a message appends it and triggers an auto-reply',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Ahmed Raza').first);
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextField).last,
      'Assalam o alaikum bhai, kya haal hai?',
    );
    await tester.pump();

    // Send button replaces the mic once there is text.
    expect(find.byIcon(Icons.send), findsOneWidget);
    await tester.tap(find.byIcon(Icons.send));
    await tester.pump();

    expect(
      find.text('Assalam o alaikum bhai, kya haal hai?'),
      findsOneWidget,
    );

    // Let tick progression, typing indicator and auto-reply timers run.
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    // First canned auto-reply from DummyData.autoReplies.
    expect(find.text('Acha theek hai 👍'), findsOneWidget);
  });

  testWidgets('updates, calls and settings tabs render',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.descendant(
      of: find.byType(NavigationBar),
      matching: find.text('Updates'),
    ));
    await tester.pumpAndSettle();
    expect(find.text('My status'), findsOneWidget);
    expect(find.text('Recent updates'), findsOneWidget);

    await tester.tap(find.descendant(
      of: find.byType(NavigationBar),
      matching: find.text('Calls'),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Recent'), findsOneWidget);
    expect(find.text('Create call link'), findsOneWidget);

    await tester.tap(find.descendant(
      of: find.byType(NavigationBar),
      matching: find.text('You'),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Dark mode'), findsOneWidget);
  });

  testWidgets('dark mode toggle switches the theme',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.descendant(
      of: find.byType(NavigationBar),
      matching: find.text('You'),
    ));
    await tester.pumpAndSettle();

    final Finder darkSwitch =
        find.byKey(const ValueKey<String>('darkModeSwitch'));
    expect(darkSwitch, findsOneWidget);
    expect(tester.widget<SwitchListTile>(darkSwitch).value, isFalse);

    await tester.ensureVisible(darkSwitch);
    await tester.pumpAndSettle();
    await tester.tap(darkSwitch);
    await tester.pumpAndSettle();

    expect(tester.widget<SwitchListTile>(darkSwitch).value, isTrue);
    final BuildContext context = tester.element(find.text('Settings'));
    expect(Theme.of(context).brightness, Brightness.dark);
  });
}
