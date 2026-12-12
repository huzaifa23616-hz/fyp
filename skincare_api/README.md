# AI skincare demo

Gemini 3.5 Flash-Lite generates a library of generic plans for six fictional
skin types. The server validates the product IDs and caches the library until
restart. Flutter selects a plan locally using the chosen skin type and adjusts
the display for the outdoor preference. No user profile goes to Gemini.

Create a free-tier key in [Google AI Studio](https://aistudio.google.com/apikey).
Set GEMINI_API_KEY in the server's environment and run from the Flutter project:

```powershell
python skincare_api/server.py
```

The server binds to 127.0.0.1:8765 by default. Launch the Flutter app and open
Skin Care → AI Skincare Plan. For the Android emulator, use:

```powershell
flutter run --dart-define=SKINCARE_API_ORIGIN=http://10.0.2.2:8765
```

Windows and a local Flutter web build use localhost by default. The server
is for local demos. A shared deployment needs an HTTPS backend.
