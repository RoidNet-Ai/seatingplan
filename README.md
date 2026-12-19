> **Superseded.** This app's screens now live in **Teacher Kit: Plan, Seat, Mark**
> in the `attendance` repo (`RoidNet-Ai/attendance`, package `com.roidnet.attendance`):
> the plan, the seating grid and the marking grid are parts of that one app, over
> one roster. This repo is kept exactly as it was and nothing here is published.

# Seating Plan: Classroom

Drag desks, keep two students apart, see the warnings before you print

Build the room once, then seat the class. The grid warns you when a keep-apart pair ends up side by side or a student who needs the front is put at the back, and exports the plan as CSV or PDF. No account, no server, no analytics.

- Package: `com.roidnet.seatingplan`
- Repo: `seatingplan`
- Ads and purchases are wired but inert until their ids exist: an empty id
  means no ad is requested and billing stays unconfigured.

## Build

```
flutter pub get
flutter analyze
flutter test
```
