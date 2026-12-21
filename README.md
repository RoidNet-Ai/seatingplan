> **Superseded by Teacher Kit.** This tool is one of the five tabs in
> Teacher Kit: Plan, Seat, Mark (`com.roidnet.attendance`,
> https://github.com/RoidNet-Ai/attendance), which landed on 2026-12-19.
> The repo is kept as the record of the work, not as an app to build.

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
