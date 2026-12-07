# Prayer & Qibla

CS 442 Mobile Application Development, Fall 2026.
Group: Hussain Abdur Rehman, Abu Bakr, Hamza Awan.

## Screens

(Screenshot of each screen next to the hand sketch.)

### Feature map

| Screen                    | Feature that plugs in                       | When                            |
| ------------------------- | ------------------------------------------- | ------------------------------- |
| Language                  | Localization, Urdu RTL                      | Later lab                       |
| Location Permission       | geolocator (GPS), notification permission   | Hardware session                |
| Home                      | Aladhan REST API, GPS, countdown            | Data lab (home)                 |
| Qibla                     | flutter_compass, bearing calculation        | Hardware session                |
| Monthly Timetable         | Aladhan calendar endpoint                   | Data lab (home)                 |
| Reminders / Edit Reminder | Drift database, flutter_local_notifications | Drift done, notifications later |
| Settings / Method         | shared_preferences                          | Storage lab                     |

## Events

Screens read data with `ref.watch` and change it with `ref.read` inside event handlers.

### Event Map

| Screen        | User does                                 | App does                                          | Done                          |
| ------------- | ----------------------------------------- | ------------------------------------------------- | ----------------------------- |
| Reminders     | Taps a row                                | Opens Edit Reminder for that reminder (by id)     | ✅                            |
| Reminders     | Flips a switch                            | Toggles it in the database, row colour changes    | ✅                            |
| Reminders     | Taps +                                    | Opens Add Reminder                                | ✅                            |
| Reminders     | Types in search                           | Filters the list; "No reminders match" if none    | ✅                            |
| Reminders     | Swipes own reminder left                  | Deletes it, SnackBar with Undo                    | ✅                            |
| Reminders     | Taps Undo                                 | Restores the reminder in the same position        | ✅                            |
| Reminders     | Resizes window                            | 1, 2 or 3 columns (under 600, to 900, above 900)  | ✅                            |
| Add Reminder  | Saves with empty name                     | "Please enter a name", stays                      | ✅                            |
| Add Reminder  | Saves a duplicate name                    | "You already have this reminder"                  | ✅                            |
| Add Reminder  | Saves a valid name                        | Saved to database, "Saved", back, appears in list | ✅                            |
| Add Reminder  | Save fails                                | "Could not save", form stays open                 | ✅                            |
| Edit Reminder | Taps Save                                 | Updates the database, "Saved", back               | ✅                            |
| Edit Reminder | Taps Sound                                | Opens sound chooser dialog                        | ✅                            |
| Edit Reminder | Taps delete (custom only)                 | Confirmation dialog, then removes and goes back   | ✅                            |
| Edit Reminder | Opens an unknown id                       | "Reminder not found"                              | ✅                            |
| Home (empty)  | Taps Turn on location                     | Loading 1 s, then times                           | ✅                            |
| Home (empty)  | Taps Choose city                          | Dialog, header shows chosen city                  | ✅                            |
| Home (error)  | Taps Retry                                | Loading, then times                               | ✅                            |
| Home (error)  | Taps Show saved times                     | Data view and "Showing saved times"               | ✅                            |
| Home          | Taps the method note                      | Opens Calculation Method                          | ✅                            |
| Method        | Taps a method, then Apply                 | Tick moves, then goes back                        | ✅                            |
| Settings      | Taps Location                             | Dialog, value updates                             | ✅                            |
| Settings      | Taps 12h / 24h                            | Toggle moves                                      | ✅                            |
| Settings      | Flips Notifications                       | Switch changes                                    | ✅                            |
| Settings      | Flips Dark mode                           | App theme switches                                | ✅ (some screens in progress) |
| Settings      | Taps About                                | About dialog                                      | ✅                            |
| Settings      | Taps Language, then Continue              | Returns to Settings                               | ✅                            |
| Language      | Taps English / Urdu                       | Selection moves                                   | ✅                            |
| Permission    | Taps Allow location / Enter city manually | Opens Home                                        | ✅                            |
| Bottom bar    | Taps a tab                                | Switches screen                                   | ✅                            |

## Data

**Path A: Drift (local database)** for reminders. Prayer times (Aladhan API, path C) are the planned second source.

Screens never call Drift directly. They use `RemindersRepository` (the contract).
Only `drift_reminders_repository.dart` knows Drift. To change the data source,
change one line in `lib/data/reminders_provider.dart`.

### Data Map

| Screen            | Data it shows or changes                     | Source      | Read, Add, Update, Delete |
| ----------------- | -------------------------------------------- | ----------- | ------------------------- |
| Reminders         | List of reminders, on/off switch             | Drift       | Read, Update              |
| Reminders (swipe) | Delete and Undo                              | Drift       | Delete, Add (restore)     |
| Add Reminder      | New reminder (name, timing)                  | Drift       | Add                       |
| Edit Reminder     | One reminder: timing, sound, vibrate, repeat | Drift       | Read, Update, Delete      |
| Home              | Today's prayer times                         | Aladhan API | Read (home)               |
| Monthly Timetable | Month of prayer times                        | Aladhan API | Read (home)               |
| Settings, Method  | Language, method, time format, dark mode     | none yet    | home                      |

### States

- Loading: progress indicator while the database opens.
- Error: "Could not load" with a Retry button (tested by renaming `sqlite3.wasm`).
- Empty: the 5 prayer reminders cannot be deleted, so the list is never empty. A search with no match shows "No reminders match".
- Write failed: SnackBar "Could not save", and the form stays open.

### How to run

Chrome is used because Windows desktop needs Visual Studio. Put `sqlite3.wasm`
and `drift_worker.js` in `web/` (already in the repo). Then:

```
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run -d chrome --web-port 5000
```

Always use the same port: the browser stores the database per address.

### Not done yet (home to-do list)

- Home and Monthly Timetable: real data from the Aladhan API (REST repository, loading, error, Retry).
- Settings values (method, time format, language) saved with shared_preferences.
- Dark mode on every screen (Home, Qibla, Timetable, Method, Language, Permission, bottom bar).
- GPS, compass and local notifications.

## Layout

Checked on Reminders, Add Reminder, Edit Reminder and Settings at 360, 600 and 1000 px.
No overflow stripes. Content is centred with a maximum width, and forms scroll.

The wireframe-matched screens use proportional sizes (screen width / 215) to keep the
design's proportions on any phone. Forms use the `Gap` spacing (8, 16, 24).

| Screen       | 360 px       | 1000 px      |
| ------------ | ------------ | ------------ |
| Reminders    | (screenshot) | (screenshot) |
| Add Reminder | (screenshot) | (screenshot) |
