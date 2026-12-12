# Skin Nova AI

**Start here on Windows.** The trained model and Firebase settings are already included. To try a photo scan, follow steps 1–3. For the AI skincare planner, also follow step 4.

## 1. Install these once

- [Git for Windows](https://git-scm.com/download/win) downloads the project.
- [Flutter](https://docs.flutter.dev/get-started/install) runs the app. Choose the latest stable version and follow the Windows instructions to add Flutter to **Path**. Flutter includes Dart.
- [Google Chrome](https://www.google.com/chrome/) displays the app.

Close any open terminals. Click **Start**, type **PowerShell**, and open **Windows PowerShell**. Run these commands one line at a time.

```powershell
git --version
flutter --version
flutter devices
```

You should see Git and Flutter version numbers and **Chrome** in the device list. If a command fails, see [Quick fixes](#quick-fixes).

## 2. Download the project once

In the same PowerShell window, run each line. Wait for each command to finish.

```powershell
cd $HOME
git clone https://github.com/huzaifa23616-hz/fyp.git
cd fyp
flutter pub get
```

The last command installs the Flutter packages. Look for **Got dependencies!**

Already downloaded the ZIP from GitHub? Extract it first. Open the folder containing **pubspec.yaml**, type `powershell` in the File Explorer address bar and press Enter. Run only `flutter pub get`, then continue below.

## 3. Start the app

```powershell
flutter run -d chrome
```

Keep PowerShell open. Chrome should open automatically. The first run can take a few minutes and needs internet access.

1. Click **Skip** on the welcome screen.
2. For demo login, enter `demo@example.com` and any made-up password. Click **Login**. **Sign Up** creates a real account in the shared Firebase project.
3. Open **Disease Detection**, follow the prompts and choose a test photo from the gallery.

The demo compares photos with acne, psoriasis and nevus. It always chooses among those three, even for unrelated photos. Results are for demonstration only.

## 4. Enable the AI skincare planner

Leave the app running. Open a **second PowerShell window** for the planner.

1. Install [Python 3.10 or newer](https://www.python.org/downloads/windows/) if needed. Reopen the second window after installation.
2. Create your own Gemini key in [Google AI Studio](https://aistudio.google.com/apikey). Choose a free-tier project. Keep the key private.
3. Run these lines in the second window. If you used a ZIP, open PowerShell in the folder containing **pubspec.yaml** and skip the first line.

```powershell
cd "$HOME\fyp"
python --version
python -c "import getpass,os,runpy; os.environ['GEMINI_API_KEY']=getpass.getpass('Paste Gemini key and press Enter: '); runpy.run_path('skincare_api/server.py',run_name='__main__')"
```

Paste the key when prompted and press Enter. The key stays hidden. Wait for **Skincare demo API running on 127.0.0.1:8765**. Keep both windows open.

In the app, choose **Skin Care**, answer the questions and click **Generate plan**. The first request can take a few seconds. Gemini generates six example plans. The app matches your answers locally.

## Next time you open the project

Open PowerShell and run these commands. If you used a ZIP, start in your extracted project folder and skip the first line.

```powershell
cd "$HOME\fyp"
flutter pub get
flutter run -d chrome
```

For skincare, repeat the commands in step 4 in a second window. Reuse your existing key. To stop, press **q** in the Flutter window and **Ctrl+C** in the Python window.

## Which files are missing from GitHub?

| Left out | Why | What you should do |
| --- | --- | --- |
| Gemini API key | Private credential | Enter your own key in step 4 for the planner. |
| `Dataset/` and `Dataset.zip` | Large collection of clinical photos with separate sharing permissions | Skip for normal use. The trained model is included. |
| `.dart_tool/`, `.flutter-plugins-dependencies`, `build/` | Generated dependencies and build files | Steps 2 and 3 recreate what the app needs. |
| `.idea/` and `*.iml` | Personal editor settings | Your editor creates them if needed. |
| Android `local.properties`, `gradlew`, `gradlew.bat`, `gradle-wrapper.jar` | Local SDK paths and build tools | Flutter prepares these when building for Android. |
| Android and iOS `GeneratedPluginRegistrant.*`, iOS `Generated.xcconfig` and `flutter_export_environment.sh`, iOS and Windows `ephemeral/` folders | Platform-specific generated files | Flutter creates them when you build for that platform. |

**Already included** — Flutter source, Python server, Firebase client settings, training notebooks, Keras weights and the ready-to-run model in `assets/models/skin_nova_3class_final.tflite`. You can skip TensorFlow installation for the app.

## Quick fixes

| Problem | Fix |
| --- | --- |
| A command is “not recognized” | Reopen PowerShell. Check that the program is installed and on Path. If `py --version` works, use `py` in place of `python`. |
| Flutter cannot find pubspec.yaml | Open the folder containing `pubspec.yaml` in File Explorer. Type `powershell` in the address bar and press Enter. |
| Chrome is missing | Install Chrome, reopen PowerShell and run `flutter devices`. |
| Flutter asks for symlink support | Enable **Developer Mode** in Windows Settings and retry `flutter pub get`. |
| Flutter is waiting for a startup lock | Let other Flutter commands finish. Close unused Flutter terminals and retry. |
| The planner fails | Open [the local planner check](http://127.0.0.1:8765/skincare/plans). A working server shows six profiles. If the page cannot open, restart step 4. If it shows a key or quota error, check Google AI Studio. |

<details>
<summary>Optional Android setup</summary>

Install Android Studio and its Android SDK, then run `flutter doctor`. Start an emulator. Keep the Python server from step 4 running and use this command instead of the Chrome command.

```powershell
flutter run --dart-define=SKINCARE_API_ORIGIN=http://10.0.2.2:8765
```

For a USB-connected Android phone with debugging enabled, run `adb reverse tcp:8765 tcp:8765` and then `flutter run`. Choose the phone when prompted.

</details>

<details>
<summary>Optional training files and model conversion</summary>

Ask the team for authorized access to the [Fitzpatrick17k dataset](https://github.com/mattgroh/fitzpatrick17k). Extract the team ZIP so the following paths exist beside `pubspec.yaml`.

```text
fyp/
  pubspec.yaml
  Dataset/
    fitzpatrick17k.csv
    fitzpatrick17k/data/finalfitz17k/
      <image-hash>.jpg
```

Copy `Colab Notebooks/Skin_Nova_AI_Model_Training` to a file ending in `.ipynb` and open it in Colab. Update the Drive paths for your account. The notebook contains several experiments.

To rebuild the Flutter model from the included Keras checkpoint, run the commands below from the project folder. The script checks nine photos before replacing the bundled model.

```powershell
python -m pip install --target .dart_tool/model-conversion tensorflow==2.22.0
python tools/convert_skin_nova.py
```

</details>
