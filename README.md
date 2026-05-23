# StudySync — Flutter Mobile App

Real-time study session matching app with geolocation, chat, ratings, and moderation.

---

## Folder Structure & Ownership

```
lib/
├── main.dart                      # App entry point (default scaffold)
│
├── core/                          # Shared data layer — used by all members
│   ├── constants/                 #   API endpoints, colors, text styles
│   ├── models/                    #   Dart data classes (User, Session, etc.)
│   ├── services/                  #   API client, auth service, socket service
│   └── providers/                 #   ChangeNotifier state providers
│
├── features/                      # One sub-folder per member
│   ├── auth/                      # 👤  Member 1
│   │   ├── screens/               #     Onboarding, Login, Register, ForgotPassword
│   │   └── widgets/               #     AuthCard, etc.
│   ├── profile/                   # 👤  Member 1
│   │   ├── screens/               #     Profile, ProfileEdit, ProfileSetup, OtherProfile
│   │   └── widgets/               #     ProfileHeader, etc.
│   ├── settings/                  # 👤  Member 1
│   │   ├── screens/               #     Settings, BlockedUsers
│   │   └── widgets/               #     SettingsTile, etc.
│   ├── sessions/                  # 📚  Member 2
│   │   ├── screens/               #     Discover, SessionDetail, CreateSession, MySessions
│   │   └── widgets/               #     SessionCard, SubjectChip, etc.
│   ├── chat/                      # 💬  Member 3
│   │   ├── screens/               #     ChatList, ChatRoom
│   │   └── widgets/               #     ChatBubble, ChatInputBar, etc.
│   ├── map/                       # 🗺️  Member 3
│   │   ├── screens/               #     MapScreen
│   │   └── widgets/               #     MapMarker, etc.
│   ├── ratings/                   # ⭐  Member 4
│   │   ├── screens/               #     RatingScreen
│   │   └── widgets/               #     StarRating, etc.
│   ├── reports/                   # 🛡️  Member 4
│   │   ├── screens/               #     ReportSubmit, MyReports, ModReports, etc.
│   │   └── widgets/               #     ReportCard, etc.
│   └── notifications/            # 🔔  Shared (or whoever picks it up)
│       ├── screens/               #     NotificationsScreen
│       └── widgets/               #     NotificationTile, etc.
│
├── routes/                        # Named route definitions / router config
│
└── shared/                        # Reusable UI components & utilities
    ├── widgets/                   #   AppBar, BottomNav, Avatar, Button, Input, etc.
    └── utils/                     #   Validators, helpers, formatters
```

---

## Rules

1. **Only touch your assigned feature folder(s).** If you need to modify something shared (core, shared, routes), discuss it with the team first.
2. **screens/** — one file per screen/page.
3. **widgets/** — reusable widgets used *only* by that feature. Truly global widgets go in `shared/widgets/`.
4. **models/**, **services/**, **providers/** — owned by everyone, but coordinate changes to avoid breakage.

---

## Getting Started

```bash
flutter pub get
flutter run
```
