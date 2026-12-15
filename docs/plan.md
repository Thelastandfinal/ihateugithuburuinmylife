# DanceMate iterative roadmap: Alpha to 1.0

Last updated Dec 15, 2026. The editable version lives in the [DanceMate roadmap doc](https://claude.ai/artifact/Kct6yadE3JVB4tJDhQkzzF).

DanceMate gets to 1.0 in 22 slices across three milestones. Each slice ends with an app you can install and demo, and each one builds on the slice before it.

## Overview

**Mission.** DanceMate teaches seniors basic waltz steps through gentle guided sessions. Pose estimation gives feedback on each movement as it happens. Content adapts to common conditions: slower sequences and memory cues for dementia, low-impact variants and joint-protective form for arthritis. The goal is regular practice that reduces isolation and improves mobility, balance and mood.

**Milestones**

- **Alpha (slices A1 to A7).** Every screen from the mock exists with working navigation, sample data, lesson video playback, and recording or uploading your own dance video. No pose estimation.
- **Beta (slices B1 to B7).** On-device pose estimation through a Flutter package, a live skeleton overlay, and real-time guidance that helps you dance better. Session results come from real measurements.
- **1.0 (slices R1 to R8).** Firebase Authentication for sign-in and Cloud Firestore for user data, a hardened real-time pose algorithm, record or upload with analysis, and the community features (family circle, dance partners, and tea dances on a live group video call).

**Rules for every slice**

1. It is small enough to finish in about one to two weeks for a small team.
2. It ends with something a senior or a teacher can try on a phone, not only code.
3. It does not break what earlier slices shipped. Mock data is replaced, never left behind as a second path.
4. It meets the senior accessibility baseline in the cross-cutting section (large text, big tap targets, calm pace).
5. It has a short "done when" check you can demo.

**Tech stack**

| Area | Choice | Arrives in |
| --- | --- | --- |
| App | Flutter (Dart), one codebase for iOS and Android | A1 |
| Navigation | go\_router with a 5-tab bottom bar (Home, Learn, Dance, Together, Me) | A1 |
| State | Riverpod (or Provider if the team already knows it) | A1 |
| Local storage | shared\_preferences for settings, a local database such as Hive or Isar for sessions | A3 |
| Video | camera, video\_player, image\_picker | A4 to A6 |
| Pose estimation | google\_mlkit\_pose\_detection (33 body landmarks, on-device) | B1 |
| Voice | flutter\_tts for spoken cues | B5 |
| Accounts and data | Firebase Authentication, Cloud Firestore, Firebase Storage | R1 to R3 |
| Group video calls | [LiveKit Flutter SDK](https://docs.livekit.io/reference/client-sdk-flutter/) (livekit\_client), with call tokens issued by a Firebase Cloud Function. [Agora](https://github.com/AgoraIO/Flutter-SDK) is the fallback if the team prefers a fully hosted service. | R7 |

Note that Firestore stores the data and Firebase Authentication handles sign-in. The two work together through Firestore security rules.

## Screens from the mock UI

All ten mock screens appear in Alpha as working pages, then each one turns real in the slice listed in the last column.

| Screen | What it shows in the mock | First appears | Becomes fully real |
| --- | --- | --- | --- |
| Comfort profile | 3-step onboarding: body conditions (stiff hands, sore knees, memory, balance), seated or standing preference, health disclaimer | A2 | R2 (saved to the account) |
| Home | Greeting, streak, today's lesson card, Mate says tip, minutes / days / step score, Made for your body list | A1 | R5 |
| Comfort check-in | Tap the body map for aches, energy rating, today's lesson adjusted | A7 | B3 (adjusts pose tolerances) |
| Waltz path | Level 1 progress (3 of 8 lessons), Standing / Seated / With partner filter, lesson list with stars | A1 | R5 (unlocks and stars from real results) |
| Box step lesson | Teacher video, foot-pattern diagram with mirror toggle, count-out-loud 1-2-3 at 84 bpm, Try it with my camera | A4 | B4 |
| Live pose feedback | Camera view, skeleton overlay, joint labels, count 1-2-3, On the beat / Frame / Feet chips, spoken tip card, timer | A5 (camera only) | B1 to B5 |
| Session results | Score out of 100, on the beat %, steps right, posture, arm reach, steadiness per box, next-time tip | A7 (sample data) | B6 |
| Memory waltz | Music from the user's past, question cards about the next step, voice answer | B7 | B7 |
| Tea dance (Together) | Live group dance card, dance partners near you, From your circle feed | A1 (sample data) | R6 to R8 |
| Progress and family (Me) | Monthly time, streak calendar, since-you-started gains, badges | A1 (sample data) | R2, R5 |

## Alpha: clickable app with video

Alpha ends with an installable app where every mock screen opens from the bottom bar, lessons play, and a user can record or upload a video of themselves dancing. All data is sample data or stored on the phone. No pose estimation and no accounts.

**A1. App shell and design system**

- Create the Flutter project, folder structure, linting and a CI build for Android and iOS.
- Theme from the mock: rose gradient (#F0657F to #B8285F), cream background (#FBF6F1), Fraunces for headings, Plus Jakarta Sans for body text.
- Shared widgets: large primary button, card, chip, stat tile, progress ring, star rating.
- Bottom bar with Home, Learn, Dance (centre button), Together and Me. Each tab opens a static version of its mock screen filled from a sample-data file.
- Done when: the app installs on a test phone and you can tap through all five tabs.

**A2. Comfort profile onboarding**

- The 3-step flow: welcome, body conditions (stiff hands, sore knees, memory, balance), and seated or standing preference.
- The "gentle exercise, not medical treatment" disclaimer with a Continue button.
- Save answers on the phone (shared\_preferences). Show onboarding only on first launch, with a way to edit it from Me.
- Home's Made for your body list and the Waltz path filter (Standing / Seated) read from the saved profile.
- Done when: picking Seated and Sore knees changes what Home recommends.

**A3. Waltz path and lesson content model**

- Define the lesson data model: id, level, title, teacher, video, foot pattern, counts, tempo, variants (standing, seated, partner), condition notes.
- Write Level 1 as local JSON: Feel the 1-2-3, Forward half-box, Back half-box, The full box, and the rest of the 8 lessons.
- Waltz path lists lessons with locked, current and done states, and the Standing / Seated / With partner filter.
- Mark a lesson done by hand for now, stored on the phone, so the 3/8 ring and stars move.
- Done when: finishing a lesson advances the ring on Waltz path and the lesson card on Home.

**A4. Box step lesson player**

- Teacher video playback (video\_player) with large play and pause, captions, and a Large text toggle.
- The "Where your feet go" diagram as an animated graphic that steps through counts 1 to 6, with a Mirror toggle.
- Count out loud: a metronome click and spoken "1, 2, 3" at the lesson tempo (84 beats a minute for the box step), with a slower option.
- Done when: a tester can follow the full box from the diagram and counts alone.

**A5. Record yourself**

- "Try it with my camera" opens the Dance screen with a front-camera preview (camera package), a body outline to stand inside, and a 3-2-1 countdown.
- Record while the lesson music and counts play, then save the clip on the phone.
- Ask for camera and microphone permission with a plain-language reason screen first.
- Done when: a user records a 30-second clip and plays it back.

**A6. Upload a video and My videos**

- Upload from the photo library (image\_picker) for users who have a family member film them.
- A My videos list on Me with date, lesson, length and delete.
- Side-by-side playback: the user's clip next to the teacher video, started together.
- Done when: an uploaded clip and a recorded clip both appear in My videos and play beside the teacher.

**A7. Comfort check-in, session results and Alpha release**

- Comfort check-in before a session: tap the body map for aches and rate energy. Simple rules adjust today's lesson (for example, a sore knee switches to the seated variant and smaller steps; low energy shortens the session).
- Session results screen after recording: time danced, lesson, and placeholder scores clearly marked as "Coming in Beta".
- Home stats (minutes, days danced) count real sessions stored on the phone.
- Release Alpha to testers through TestFlight and Google Play internal testing. Run 3 to 5 sessions with seniors and note where they get stuck.
- Done when: Alpha is installed by testers and the feedback list is written.

## Beta: real-time pose guidance

Beta ends with an app that watches the user dance through the camera and tells them, gently and in the moment, what to adjust. Everything still runs on the phone, so no video leaves the device.

The pose package is [google\_mlkit\_pose\_detection](https://pub.dev/packages/google_mlkit_pose_detection) (version 1.0.3 as of this plan, Android and iOS). It returns 33 body landmarks per frame with a confidence score each, which is enough for joint angles, posture and foot position.

**B1. Live skeleton overlay**

- Stream frames from the camera package into ML Kit in stream mode, on a background isolate so the UI stays smooth.
- Draw the skeleton over the camera preview with a CustomPainter, matching the teal lines and dots in the mock.
- Show a "Step back so I can see your feet" prompt until hips, knees and ankles are detected with good confidence.
- Measure frames per second on a low-end Android phone and an older iPhone. Target at least 15 per second for analysis.
- Done when: the skeleton follows a tester smoothly while they do the box step.

**B2. Pose on recorded and uploaded videos**

- Run the same detector over frames from a saved clip (from A5 or A6), after recording ends.
- Play the clip back with the skeleton drawn on top, and scrub through it.
- Save the landmark data per clip on the phone so later slices can score it without re-running detection.
- Done when: an uploaded video from a family member's phone plays back with a skeleton.

**B3. Form checks with joint angles**

- Compute angles and positions from landmarks: elbow angle and height for the dance frame, spine tilt for posture, shoulder level, knee bend.
- Compare against target ranges for each lesson step. Joints inside the range turn green; outside turns amber with a label like "Right elbow 12° low".
- Tolerances come from the comfort profile and today's check-in. Stiff hands widen the hand and arm tolerance, sore knees lower the knee-bend target, seated mode skips leg checks.
- Done when: a tester holding a dropped elbow sees the amber label within a second, and it clears when they lift it.

**B4. Steps and beat tracking**

- Track ankle positions to tell which of the 6 box-step positions the user is in, using the foot pattern from the lesson data.
- Line up step changes with the music beat to drive the 1-2-3 counter and the On the beat, Frame and Feet chips at the bottom of the Dance screen.
- Count completed boxes and record per-box timing and steadiness (how much the hips sway).
- Done when: the counter advances in time with a tester's steps and misses are counted.

**B5. Spoken and on-screen coaching**

- Turn the biggest current issue into one short, kind tip, spoken with flutter\_tts and shown in the large tip card ("Lift your right elbow, as if resting it on a partner").
- At most one tip every 6 to 8 seconds, praise when something improves, and silence when everything is fine.
- Safety: if the user leaves the frame suddenly or the hips drop fast, pause the session and ask "Are you okay?" with large Yes and Stop buttons.
- Dementia-friendly mode slows the tempo, repeats cues, and uses the same words every time.
- Done when: testers say the tips help and do not feel like nagging.

**B6. Real session results**

- Replace the placeholder results from A7 with measured values: score out of 100, on the beat %, steps right (for example 42/48), posture %, arm reach in degrees, and the steadiness-by-box bar chart.
- One next-time tip chosen from the session's most common issue.
- Store results on the phone. Waltz path stars and Home's step score now come from real results.
- Done when: two sessions of the same lesson show a believable change in score.

**B7. Memory waltz and Beta release**

- Memory waltz mode: a song from the user's chosen era plays, and a question card asks what step comes next with two large picture answers. Optional voice answer.
- Questions come from the lessons the user has finished, so it reinforces what they practised.
- Release Beta to the same testers plus a care home or senior centre group. Collect accuracy notes on where pose feedback was wrong.
- Done when: Beta is in testers' hands and the list of pose mistakes is written.

## 1.0: accounts, reliable pose, community

1.0 ends with a store release where users sign in, their progress follows them across phones, pose feedback is dependable in real homes, and they can dance with family and other seniors.

**R1. Firebase setup and sign-in**

- Add Firebase to the app (FlutterFire CLI) with separate dev and production projects.
- Firebase Authentication with large, simple options: Sign in with Google, Sign in with Apple, and email with a magic link or password.
- Start every new user as an anonymous account, then link it when they sign up, so nothing done before sign-up is lost.
- Done when: a tester signs up on one phone and signs in on another.

**R2. User data in Firestore**

- Collections: `users/{uid}` (name, photo, comfort profile, settings), `users/{uid}/sessions` (lesson, date, minutes, scores), `users/{uid}/progress` (lesson status, stars, streak), and `lessons` (shared lesson catalogue).
- Security rules so each user can read and write only their own documents. Test the rules with the Firebase emulator.
- Turn on offline persistence so sessions save without internet and sync later.
- One-time migration of local Alpha and Beta data into the account.
- Me now shows real monthly time, streak calendar and since-you-started gains from Firestore.
- Done when: deleting and reinstalling the app, then signing in, restores all progress.

**R3. Video storage and privacy choices**

- Default: videos stay on the phone. Only pose results and scores go to Firestore.
- Optional: the user chooses to back up a clip to Firebase Storage, with its metadata in Firestore, so family or a teacher can watch it.
- Settings to delete one video, all videos, or the whole account and its data.
- Done when: a user can back up, share and fully delete a clip.

**R4. Hardened real-time pose algorithm**

- Smooth landmarks over time (for example a One Euro filter) so labels do not flicker.
- Ignore low-confidence joints instead of guessing, and say "I can't see your feet" instead of giving wrong advice.
- A 10-second calibration at the start of each session: distance from the phone, full body in frame, lighting check, standing or seated.
- Compare the user's movement to the teacher's recorded reference with timing alignment (dynamic time warping) to score steps more fairly for slow dancers.
- Fix the pose mistakes listed during Beta testing, and test on a set of phones from low-end Android to recent iPhone.
- Done when: on the Beta test clips, wrong feedback drops to a level the team agrees is acceptable (set the target after Beta).

**R5. Progress, motivation and levels**

- Streaks with gentle wording (a missed day is not a failure), badges (First box, 10 days, Tea dancer, Turn box), and Mate says weekly messages based on real changes ("Your steps were 20% steadier this week").
- Waltz path unlocks the next lesson from real results, and adds Level 2 content.
- Done when: a week of test sessions produces correct streaks, badges and a weekly message.

**R6. Community part 1: family circle**

- Invite family by link or code. Family members see progress and shared clips, and send cheers that appear on Home and in From your circle.
- Firestore `circles` with membership, and rules so only circle members see each other's shared items.
- Done when: a grandchild on a different phone sees a session and sends a cheer that shows on the senior's Home screen.

**R7. Community part 2: tea dance video calls**

- Tea dance events in Firestore: title, host, lesson, start time, and who has signed up. Reminders 1 day and 15 minutes before.
- A large Join button opens a live group video call with everyone in the session, using the LiveKit Flutter SDK. A Firebase Cloud Function checks the user is signed in and signed up, then issues the call token.
- The host's video is pinned large with the lesson music shared from the host, and dancers appear in a grid below. Big mute, camera and leave buttons, and everyone joins muted.
- During the call the camera is busy with the video, so live pose feedback is switched off. A short personal pose check-up runs after the call instead.
- Done when: a host and at least 6 testers on different phones dance a full tea dance together on one call.

**R8. Community part 3: dance partners, safety and 1.0 release**

- Dance partners near you: opt-in only, shows first name, age and approximate distance, and sends an invite that the other person must accept. Partners can start a private 2-person video call with the same setup as R7.
- Report and block on every person, post and call, a host tool to remove someone from a tea dance, and a review queue for reports.
- Store release: privacy policy, health disclaimer, accessibility audit, App Store and Google Play listings.
- Done when: DanceMate 1.0 is live in both stores.

## Across every slice

**Accessibility for seniors**

- Body text at least 18 pt, respects the phone's text-size setting, and tap targets at least 56 by 56 px.
- One main action per screen, no time limits on reading, and no gestures that need two fingers or a long press.
- High contrast checked against WCAG AA, and every icon has a word next to it.
- Screen reader labels on every button, tested with TalkBack and VoiceOver.

**Safety**

- The not-medical-treatment disclaimer in onboarding, and a reminder to check with a doctor after a fall or surgery.
- A seated variant for every standing lesson, and a reminder to keep a chair within reach.
- Pause and "Are you okay?" check from B5 onward.

**Privacy**

- Camera frames are processed on the phone and never uploaded unless the user backs up a clip (R3).
- Health-related answers (conditions, aches) count as sensitive data: keep them out of analytics and explain them in the privacy policy.
- Community features are opt-in, and location is only ever shown as an approximate distance.

**Testing**

- Widget tests for each screen and unit tests for the angle and step maths from B3 onward.
- A small library of test videos (standing, seated, good form, common mistakes, poor lighting) used to check pose changes in B2 to R4.
- A short session with real seniors at the end of each milestone.

**Main risks**

| Risk | Effect | Plan |
| --- | --- | --- |
| Pose detection is slow on older phones | Laggy or wrong feedback | Measure in B1, lower camera resolution, analyse every other frame |
| Feet are hard to see in small living rooms | Step tracking fails | Calibration in R4, a seated mode that skips feet, clear framing prompts |
| Wrong feedback discourages users | People stop practising | Only speak when confident, praise often, cap tips at one every 6 to 8 seconds |
| Group video calls are costly and hard on weak Wi-Fi | Choppy tea dances, a monthly bill | Lower video quality for dancers, keep the host's stream sharp, cap call size, check LiveKit or Agora pricing before R7 |
| Community features need moderation | Unsafe contact | Opt-in, accept-before-connect, host controls, report and block, review queue (R8) |
| Lesson videos need a real teacher | Content gap | Film Level 1 before A4; sample videos are fine until then |

## Roadmap at a glance

| Milestone | Slices | Exit gate |
| --- | --- | --- |
| Alpha: clickable app with video | A1 App shell and theme · A2 Comfort profile · A3 Waltz path and lessons · A4 Box step lesson player · A5 Record yourself · A6 Upload and My videos · A7 Check-in and release | Seniors record a clip and testers' feedback is listed |
| Beta: real-time pose guidance | B1 Live skeleton overlay · B2 Pose on saved videos · B3 Form checks (angles) · B4 Steps and beat tracking · B5 Spoken coaching · B6 Real session results · B7 Memory waltz, release | Group testing done and pose mistakes are listed |
| 1.0: accounts, pose, community | R1 Firebase sign-in · R2 User data in Firestore · R3 Video storage, privacy · R4 Hardened pose algorithm · R5 Progress and levels · R6 Family circle · R7 Tea dance video calls · R8 Partners and release | Live in the App Store and Google Play |

Slices run top to bottom inside each milestone, and a milestone starts only after the gate under the previous one is met.
