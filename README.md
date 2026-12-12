# Skin Nova AI

Flutter final-year project with a three-class skin photo classifier, a skincare planner and a demo dermatologist directory. The trained model is bundled. You can run the scan without downloading a dataset, training a model or setting up Gemini.

## Quick start on Windows

Install [Git](https://git-scm.com/downloads), [Flutter stable](https://docs.flutter.dev/get-started/install) with Dart 3.11 or newer, and Chrome. For the skincare planner, install Python 3.10+ as well. Run these commands in PowerShell.

```powershell
git clone https://github.com/huzaifa23616-hz/fyp.git
cd fyp
flutter doctor
flutter pub get
flutter run -d chrome
```

Choose **Skip** on the welcome screen. For the demo login, enter a fictional email and any nonempty password. Use **Disease Detection** to review the guidelines, select a photo and run a scan. The first web run needs an internet connection for the runtime. The model always scores acne, psoriasis and nevus. It has no healthy or unknown class. Use this prototype for demonstration only.

## Enable the skincare planner

Open a second PowerShell terminal in the cloned folder. Create your own key in [Google AI Studio](https://aistudio.google.com/apikey). Use a free-tier project if you want to stay within the free quota. The following prompt hides the key while you type. The Python server uses only the standard library.

```powershell
$secret = Read-Host "Gemini API key" -AsSecureString
$env:GEMINI_API_KEY = [System.Net.NetworkCredential]::new("", $secret).Password
try {
    python skincare_api/server.py
} finally {
    Remove-Item Env:GEMINI_API_KEY
}
```

Keep this terminal open. In Flutter, select **Skin Care**, fill in the questionnaire or use notes to populate the fields, review your choices and tap **Generate plan**. The first request generates and caches six generic profiles. Flutter matches the answers locally. The free-tier model receives only the fixed prompt. Keep keys out of Git and Flutter. Stop the server with Ctrl+C.

For an Android emulator, start the emulator and run the following in the app terminal. Choose the Android device if prompted.

```powershell
flutter run --dart-define=SKINCARE_API_ORIGIN=http://10.0.2.2:8765
```

On a physical phone, localhost points to the phone. For Android USB debugging, use `adb reverse tcp:8765 tcp:8765` and the default server URL. For shared deployments use an HTTPS backend. The local server is for development.

## Firebase and demo data

The Firebase client configuration selects the shared project `skin-disease-app-7d647`. **Sign Up creates a real Firebase user and Firestore record** at `users/{uid}`. Use test accounts only. Login currently checks for nonempty fields. Password recovery, doctor availability and bookings are demo features. Scan photos use local Hive storage and the scan list lasts for the app session. Firebase console access requires an invitation from the project owner.

## Where to work

| Path | Purpose |
| --- | --- |
| `lib/main.dart` | Flutter startup, Firebase and Hive |
| `lib/screens/SkinDisease/` | Scan flow, inference, reports and dermatologist directory |
| `lib/screens/skinCare/ai_skincare_plan.dart` | Combined questionnaire, notes and routine |
| `skincare_api/server.py` | Local Gemini backend |
| `assets/models/skin_nova_3class_final.tflite` | Flutter inference model |
| `skin_nova_3class_final.keras/` | Extracted Keras checkpoint with weights and configuration |
| `Colab Notebooks/` | Original training notebooks and experiments |

## Optional model work

For the training notebook, copy `Colab Notebooks/Skin_Nova_AI_Model_Training` to a file ending in `.ipynb` and open it in Colab. Update the original Drive paths for your account. Review the cells before running them because the notebook includes multiple training experiments.

The full photo collection and archive are excluded from this public repository. For training or conversion checks, obtain authorized access through the [Fitzpatrick17k project](https://github.com/mattgroh/fitzpatrick17k) or request the team dataset privately. Place the metadata at `Dataset/fitzpatrick17k.csv` and photos at `Dataset/fitzpatrick17k/data/finalfitz17k/<md5hash>.jpg`.

To recreate the bundled model, use the commands below from the repo root. This replaces the TFLite file after comparing predictions against the Keras checkpoint on nine sample images. Review changes before committing.

```powershell
python -m pip install --target .dart_tool/model-conversion tensorflow==2.22.0
python tools/convert_skin_nova.py
```

## Checks and troubleshooting

- Run `flutter test` and `flutter analyze` from the project root. The SDK may report deprecation notices.
- If the planner fails, open [the local plans endpoint](http://127.0.0.1:8765/skincare/plans). A successful response contains six profiles. Check the server terminal, key and quota if it fails.
- If the model asset is missing, check the file under `assets/models/`, run `flutter pub get` and restart the app fully.
- For Windows plugin symlink errors, enable Developer Mode in Windows Settings. For iOS builds use macOS, Xcode and iOS 15 or newer.
- Before starting a new task, run `git pull --ff-only` and create a branch with `git switch -c feature/your-feature`. Push it with `git push -u origin HEAD` and open a pull request.
