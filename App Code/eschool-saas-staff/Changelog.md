**13/06/26**
# Changelog

## Bug fix: Announcements showing for wrong subject

**Problem:** When a teacher added an announcement under one subject (e.g. English), it was also showing up under other subjects (Hindi, Maths) for the same class.

**Root cause:** The backend API (`/teacher/get-announcement`) was not filtering announcements by `class_subject_id`, even though the parameter was being sent correctly from the app. It returned all announcements for the class section regardless of subject.

**Fix:** Added a temporary workaround in the app to filter announcements on the client side, by subject, since each announcement does contain its subject info in the response.

**Note:** Backend still needs a proper fix to filter by subject. This is a stopgap.

### Files changed

- `lib/cubits/announcement/announcementsCubit.dart`
  Added a subject filter option to `getAnnouncements()` and `fetchMore()`. Also fixed a missing `hasMore()` function that was accidentally commented out.

- `lib/data/repositories/announcementRepository.dart`
  Added support for filtering announcements by subject, and for sending the subject ID when creating a new announcement.

- `lib/cubits/announcement/sendGeneralAnnouncementCubit.dart`
  Removed a broken debug line that was causing a build error.

- `lib/data/models/teacherAnnouncement.dart`
  Added code to read subject information from the API response.

- `lib/data/repositories/teacherAnnouncementRepository.dart`
  Main fix. Added logic to filter the announcement list by subject on the app side, since the backend doesn't do this.

---

## UI fix: Onboarding screen showing 4 logos

**Problem:** After login, the onboarding screen showed a grid of 4 school images instead of a single school logo.

**Fix:** Removed the 4-image grid. Now shows a single school logo centered on the screen (both horizontally and vertically), with the school name and tagline below it.

### Files changed

- `lib/ui/screens/onbordingScreen.dart`
  Removed the 4-image grid and scroll view. Logo, school name, and tagline are now centered together on the screen.

---

## Build environment fixes

**Problem:** Windows build was failing with a Kotlin version mismatch and a CMake compatibility error from the Firebase SDK.

**Fix:**

- `pubspec.yaml`
  Updated `firebase_core`, `firebase_auth`, and `firebase_messaging` to newer versions compatible with the current Flutter version.

- `android/settings.gradle` and `android/settings.gradle.kts`
  Updated the Kotlin Gradle plugin version to `2.3.0` to match what Firebase's libraries require.

**Additional notes for anyone building on Windows:**

- If you see a CMake error about `firebase_cpp_sdk`, run this in the terminal before building:
  ```
  $env:CMAKE_POLICY_VERSION_MINIMUM="3.5"
  flutter run -d windows
  ```
- After changing Kotlin/Gradle versions, run a full clean before rebuilding:
  ```
  flutter clean
  cd android
  .\gradlew clean
  cd ..
  flutter pub get
  flutter run
  ``` 
**End**