# Pro-gram 1.0.0

A programming environment for Android 9 and newer. It runs Java (JDK 17/21),
Python, PHP and JavaScript (Node.js) on the phone, with git, a C compiler,
Gradle, Maven and editors.

Pro-gram is a rebranded build of the open-source Termux app. JavaFX is not
supported on Android and is not included.

## Files

- `.github/workflows/build.yml` builds the APK on GitHub.
- `scripts/rebrand.sh` sets the name, version and minimum Android version.
- `scripts/pro-gram-setup.sh` installs the languages and tools on the phone.
- `Pro-gram-1.0.0-Guide.pdf` explains requirements and how it works.

## Build the APK (from a phone browser)

1. Create a free account at github.com.
2. Create a new repository named `pro-gram` (public).
3. Upload all files from this folder, keeping the folder layout
   (`.github/workflows/build.yml` and `scripts/...`).
4. Open the Actions tab, choose "Build Pro-gram APK", press "Run workflow".
5. Wait about 15 to 30 minutes. Open the finished run and download the
   `Pro-gram-1.0.0` file under Artifacts. Unzip it to get `Pro-gram-1.0.0.apk`.
6. Open the APK on your phone and allow installing from this source.

## First run on the phone

1. Open Pro-gram and wait for the first start to finish.
2. Download `pro-gram-setup.sh` into the terminal:
   `curl -fsSLO https://raw.githubusercontent.com/YOUR-NAME/pro-gram/main/scripts/pro-gram-setup.sh`
3. Run `bash pro-gram-setup.sh`.
4. Check with `pg check`.

## If the build fails

The workflow downloads the latest Termux source. If Termux changes its build
files, `rebrand.sh` stops with a message saying which line it could not find.
Send that message to Claude and the script can be updated.

## Licence

Termux is GPLv3, so Pro-gram is also GPLv3 and its source must stay available.
Keep the repository public.
