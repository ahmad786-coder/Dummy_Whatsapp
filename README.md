# WhatsApp UI Clone (Flutter)

A complete, polished **WhatsApp-style UI clone** built with Flutter — chats,
status/updates, communities, calls and settings — using only local dummy
data.

> **Disclaimer:** This is a **UI clone for learning purposes only**. It is
> **not affiliated with, endorsed by, or connected to WhatsApp LLC or Meta
> Platforms, Inc.** It does not connect to WhatsApp servers, cannot send or
> receive real messages, and uses no WhatsApp logos or copyrighted images.
> All names, phone numbers, chats, statuses and calls are fictional dummy
> data. Avatars are coloured initials only.

## Features

### Chats
- WhatsApp-style light theme (teal/green) **and full dark mode** with a
  toggle in Settings (defaults to system theme)
- Bottom tabs: **Chats · Updates · Communities · Calls · You**, with unread
  and missed-call badges
- Chat list with avatar initials, online dots, last message, time, unread
  badges, read ticks, muted/pinned icons and a **typing…** indicator
- **Archived** row + archived view, pinned chats first
- Live **search** by name or message, plus filter chips
  (All / Unread / Favourites / Groups)
- Long-press a chat: pin/unpin, mute, archive, mark as read, favourite
- New-chat sheet with contact list

### Conversation screen
- Sent/received bubbles with tails, time and **sent → delivered → read**
  tick progression
- Date divider, encryption notice, doodle-style chat background
- Send messages locally; a **typing indicator** appears and the other
  person **auto-replies** after a short delay
- **Emoji panel** (inserts into the composer), **attach sheet**
  (document / camera / gallery / audio / location / contact — each inserts
  a dummy message), voice-note button
- Voice-note bubbles with waveform bars and play/pause toggle, photo,
  document and location bubbles
- Long-press a message to add an **emoji reaction**
- Voice/video call buttons open a fake in-call screen with timer,
  mute/speaker/camera toggles and end-call
- Tap the header for contact/group info (about, participants, mute,
  block/report rows); overflow menu with mute + clear chat

### Updates (Status)
- My status with add button, **recent/viewed** sections with green/grey
  status rings
- Full-screen **status viewer**: segmented progress bars, tap left/right
  to navigate, like button and reply field
- Channels suggestions with working Follow/Following buttons

### Communities
- Community cards with announcements; **create community** dialog adds a
  new community locally

### Calls
- Favourites row, create-call-link row, recent history with
  incoming/outgoing/**missed** icons, voice/video icons and durations
- New-call sheet; tapping any call opens the in-call screen

### Settings (You)
- Profile card with edit-profile dialog and QR button
- Account, Privacy, Chats, Storage sections with working local toggles
- Notifications switch, **dark mode switch**, about dialog with the
  not-affiliated disclaimer

### Dummy data
Rich fictional data with Pakistani names and realistic Roman Urdu/English
messages, group chats, statuses, call history and communities — all in
`lib/contents/dummy_data.dart`.

## How to run

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install)
(3.22 or newer, Dart 3.3+).

```bash
git clone https://github.com/ahmad786-coder/Dummy_Whatsapp.git
cd Dummy_Whatsapp
flutter pub get
flutter run
```

Run the widget tests:

```bash
flutter test
```

No extra packages are required beyond Flutter itself and
`cupertino_icons` — there is no backend, no network access and no
real messaging.

## Project structure

```
lib/
  main.dart                     App entry, theme mode state
  theme/
    app_theme.dart              WhatsApp colours, light/dark themes
  models/
    chat.dart                   Chat, Message, StatusUpdate, CallEntry,
                                Community, ChannelSuggestion models
  contents/
    dummy_data.dart             All fictional chats/statuses/calls/etc.
  widgets/
    avatar.dart                 Initials avatar, online dot, ticks
    message_bubble.dart         Text/voice/photo/document/location bubbles
  screens/
    home_screen.dart            Bottom-tab shell with badges
    chats_screen.dart           Chat list, search, filters, archived
    chat_screen.dart            Conversation, composer, emoji, attach
    status_screen.dart          Updates tab + status viewer
    communities_screen.dart     Communities tab + create dialog
    calls_screen.dart           Calls tab, history, new-call sheet
    call_screen.dart            Fake in-call screen
    contact_info_screen.dart    Contact/group info
    settings_screen.dart        Profile + settings (dark mode toggle)
test/
  widget_test.dart              Widget tests: list, search, open chat,
                                send + auto-reply, tabs, dark mode
```

## Notes

- State is intentionally simple (plain `setState` + a shared dummy-data
  store) so the UI code stays easy to read and learn from.
- Sending a message, reactions, pinning, archiving, following channels
  and creating communities all work — but only in memory; restarting the
  app resets everything to the dummy data.
