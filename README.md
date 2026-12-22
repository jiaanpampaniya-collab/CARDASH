# CarDash

CarDash includes an iPhone companion web interface and an initial native CarPlay template scene.

## Important CarPlay requirement
The CarPlay scene is only available when Apple grants the app an appropriate CarPlay entitlement for an approved app category. Adding the scene code or building an IPA does not grant that entitlement and does not make the app appear in CarPlay. The current template is a development scaffold, not a claim of approved or working vehicle support.

The current CarPlay template contains a basic CarDash list and trip-tracking placeholder. Browser/video playback is not provided on the CarPlay display.

## Build
The GitHub Actions workflow builds the iOS app. A development build without the required Apple entitlement will not become a usable CarPlay app.
