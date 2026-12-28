# Changelog

## 4.5.1 (12/28/2026)
* Introduces a new constant CIS_SDK_OPTION_AUTO_REPORT_ERRORS to turn off the default error reporting behavior of AVPlayer. Pass false with this constant in the createVideoAnalytics: API.

## 4.4.1 (09/17/2026)
* Introduces the Time Behind Live feature (BETA): reporting of live latency (BETA) as a playback metric and an is-at-live-edge flag (BETA) through the existing `reportPlaybackMetric` API. (CWS 2.9)

### Live Latency and Is At Live Edge (CWS 2.9)
* Protocol version raised from 2.8 to 2.9.
* Two new playback metric keys, reported through the existing `reportPlaybackMetric` API. They are independent: neither call requires, orders itself against, or gates the other.

Swift:
```swift
videoAnalytics.reportPlaybackMetric(CIS_SSDK_PLAYBACK_METRIC_LIVE_LATENCY, value: NSNumber(value: 8200))
videoAnalytics.reportPlaybackMetric(CIS_SSDK_PLAYBACK_METRIC_IS_AT_LIVE_EDGE, value: NSNumber(value: true))
```

Objective-C:
```objc
[videoAnalytics reportPlaybackMetric:CIS_SSDK_PLAYBACK_METRIC_LIVE_LATENCY value:@(8200)];
[videoAnalytics reportPlaybackMetric:CIS_SSDK_PLAYBACK_METRIC_IS_AT_LIVE_EDGE value:@(YES)];
```

#### CIS_SSDK_PLAYBACK_METRIC_LIVE_LATENCY - wire key "lat" in HB.
* A single positive integer: milliseconds behind the live edge, computed and pushed by the application as wall clock now minus the programDateTime of the fragment on screen.
* Accepts a positive integer only. Zero, negatives, boolean values (`@(YES)` / `true`), and fractional values (`@(12.5)` / `12.5`) are discarded with a log. Under the expected wall-clock-minus-programDateTime derivation zero latency is not achievable, so a zero indicates a broken derivation rather than a viewer at the edge.
* Carried on a `CwsDataSamplesEvent` inside `evs`. It never appears at heartbeat top level: a sample describes one measured instant, so restating it in a later heartbeat would assert a moment nobody measured. When heartbeats are lost the backend sees a gap rather than a stale value.
* Each accepted call emits exactly one sample. Values are not de-duplicated, because an unchanged value is evidence the viewer is still that far behind, and no value is stored between calls.
* Report it every 5 seconds whenever the number is valid, at the live edge or deep in the DVR window. It is not restricted to live-edge viewing; distinguishing the two is Is At Live Edge's job.
* Reporting stops by not calling. There is no "off" call, no sentinel and no flag.

#### CIS_SSDK_PLAYBACK_METRIC_IS_AT_LIVE_EDGE - wire key "ule"
* A single boolean (`@YES` / `@NO` in Objective-C, `true` / `false` in Swift): whether the viewer is tracking the live edge, by the application's definition, as opposed to having deliberately time-shifted (DVR, start-over, scrub-back). Only boolean values are accepted; anything else (including a numeric `1`/`0`) is discarded with a log rather than coerced.
* Stateful and carried in `new`/`old` on a `CwsStateChangeEvent`, and restated at heartbeat top level once known, so a lost transition event is recoverable.
* Emitted only on a change. Repeating the current value is a successful no-op.
* The default is Unknown, and Unknown is expressed by the absence of `"ule"` rather than by a sentinel. It is not a reportable value, so a session that never calls stays Unknown for its whole life. Report IS_AT_LIVE_EDGE once at the start of every live session and then on every transition.

#### Common to both
* Live content only. On a session known to be VOD the value is rejected and an error is logged once per session, per metric. While the stream type is still unresolved the value is accepted. Switching to VOD mid-session stops new reports and omits beacon `"ule"` until the session is live again (last-known is kept in memory).
* Discarded during a client-side ad break, since the player has left the live stream. Reported normally under server-side ad insertion, where the player never leaves it — so both split across a client-side break and are continuous across a server-side one. A client-side break does not clear the last known IS_AT_LIVE_EDGE flag. A new SSAI ad session copies last-known IS_AT_LIVE_EDGE. After content becomes VOD, live metrics are not mirrored.
* Reporting either key through `reportAdMetric` (the ad analytics object) is a documented no-op.

## 4.3.4 (07/07/2026)
* Internal Improvements.

## 4.3.3 (07/07/2026)
* Internal Improvements.

## 4.3.2 (06/02/2026)
* Modified AdType enum to CISAdType.

## 4.3.1 (01/30/2026)
* Updating SPM Package to use artifacts from Github release CDN.

## 4.3.0 (12/16/2025)
* Added support to report Ad session events to DPI (Attempt, End, etc.).

## 4.2.4 (11/05/2025)
* Handling multiple unbalanced ad start/end or user wait start/end calls gracefully.
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.2.3 (05/23/2025)
* Removed deprecated api's.
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.1.2 (03/31/2025)
* Internal Improvements.
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.1.1 (03/21/2025)
* Minor Improvements.
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.1.0 (02/28/2025)
* Minor Improvements.
* Added support for continuous play state reporting after video recovery from fatal errors. By setting the option {CIS_SDK_OPTION_SHOULD_CONTINUE_ON_VIDEO_FAILURE: @(YES)} while creating using the createVideoAnalytics API, Conviva will continue reporting play state changes even after a video failure and subsequent recovery.
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.58 (01/29/2025)
* Minor Improvements.
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.57 (11/11/2024)
* Minor Improvements.
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.55 (07/24/2024)
* Minor Improvements.
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.53 (05/21/2024)
* Fixed an issue for average bitrate reporting on switching from one content to another.
* Fixes an inconsistent crash on subtitles/audio language change.
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.51 (02/10/2024)
* Supports VisionOS 1.0.
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.49 (01/11/2024)
* Privacy manifest file support is added.
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.47 (09/10/2023)
* Supports iOS/tvOS 17
* Supports Core SDK 4.0.41
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.46 (09/10/2023)
* Supports iOS/tvOS 17
* Supports Core SDK 4.0.40
* Supports Advertising identifier collection.

## 4.0.45 (06/12/2023)
* Supports Core SDK 4.0.39
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.44 (06/12/2023)
* Supports Core SDK 4.0.38
* Supports Advertising identifier collection.

## 4.0.43 (04/04/2023)
* Introduces new keys CIS_SSDK_PLAYBACK_METRIC_AUDIO_LANGUAGE, CIS_SSDK_PLAYBACK_METRIC_SUBTITLES_LANGUAGE, CIS_SSDK_PLAYBACK_METRIC_CLOSED_CAPTIONS_LANGUAGE within reportPlaybackMetric() API for setting audio track changes, subtitle track changes and closed caption track changes respectively.
* Does not collect Advertising Identifier to comply with Apple guide lines.


## 4.0.42 (04/04/2023)
* Introduces new keys CIS_SSDK_PLAYBACK_METRIC_AUDIO_LANGUAGE, CIS_SSDK_PLAYBACK_METRIC_SUBTITLES_LANGUAGE, CIS_SSDK_PLAYBACK_METRIC_CLOSED_CAPTIONS_LANGUAGE within reportPlaybackMetric() API for setting audio track changes, subtitle track changes and closed caption track changes respectively.
* Supports Advertising identifier collection.

## 4.0.41 (01/02/2023)
* Fixed an issue where connection type is not reported properly for mobile netwoek.
* Changes to support latest video events schema(1-0-4) for App Analytics. Use 0.2.6 version of app analytics library for compatability. For non AppAnalytics customers, there is not impact.
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.40 (01/02/2023)
* Fixed an issue where connection type is not reported properly for mobile netwoek.
* Changes to support latest video events schema(1-0-4) for App Analytics. Use 0.2.6 version of app analytics library for compatability. For non AppAnalytics customers, there is not impact.
* Supports Advertising identifier collection.

## 4.0.39 (11/18/2022)

* Fixed an issue for metrics collection when setPlayer is called before having a valid playerItem on AVPlayer.
* Fixed an issue for bitrate reporting on switching from one content to another using AVQueuePlayer.
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.36 (11/18/2022)

* Fixed an issue for metrics collection when setPlayer is called before having a valid playerItem on AVPlayer.
* Fixed an issue for bitrate reporting on switching from one content to another using AVQueuePlayer.
* Supports Advertising identifier collection.

## 4.0.35 (09/21/2022)

* Supports iOS 16.
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.34 (09/21/2022)

* Supports iOS 16.
* Supports Advertising identifier collection.

## 4.0.33 (07/29/2022)

* Supports auto detection of AirPlay start & end events.
* Improved metrics reporting during AirPlay.
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.32 (07/29/2022)

* Supports auto detection of AirPlay start & end events.
* Improved metrics reporting during AirPlay.
* Supports Advertising identifier collection.

## 4.0.31 (07/12/2022)

* Internal improvements.
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.30 (07/12/2022)

* Internal improvements.
* Supports Advertising identifier collection.

## 4.0.29 (05/24/2022)

* Fixed random crash issue on asset change.
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.28 (05/24/2022)

* Fixed random crash issue on asset change.
* Supports Advertising identifier collection.

## 4.0.27 (05/05/2022)

* Enabled mechanism to disable auto collection of framerate.Add "conviva_disable_average_framerate_auto_collection" as a boolean in app's info.plist and set it as true to disable.
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.26 (05/05/2022)

* Enabled mechanism to disable auto collection of framerate.Add "conviva_disable_average_framerate_auto_collection" as a boolean in app's info.plist and set it as true to disable.
* Supports Advertising identifier collection.

## 4.0.25 (03/15/2022)

* Internal improvements
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.24 (03/15/2022)

* Internal improvements
* Supports Advertising identifier collection.

## 4.0.23 (02/14/2022)

* Internal improvements
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.22 (02/14/2022)

* Internal improvements
* Supports Advertising identifier collection.

## 4.0.21 (08/12/2021)

* Marked Legacy integration (2.x) API’s as deprecated.
* Removed support of Legacy integration (3.x) API’s.
* Supports iOS 15.1
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.20 (08/12/2021)

* Marked Legacy integration (2.x) API’s as deprecated.
* Removed support of Legacy integration (3.x) API’s.
* Supports iOS 15.1
* Supports Advertising identifier collection.

## 4.0.19 (30/09/2021)
* Support iOS 15.x.
* Auto collect App version.
* Marked Legacy integration API’s as deprecated.
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.18 (30/09/2021)
* Support iOS 15.x.
* Auto collect App version.
* Marked Legacy integration API’s as deprecated.
* Supports Advertising identifier collection.

## 4.0.17 (02/07/2021)
* Supports iOS 14.5
* Supports Mac Catalyst
* Supports detailed error logging
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.16 (02/07/2021)
* Supports iOS 14.5
* Supports Mac Catalyst
* Supports detailed error logging
* Supports Advertising identifier collection.

## 4.0.15 (23/06/2021)

## 4.0.14 (23/06/2021)

## 4.0.13 (26/04/2021)
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.12 (26/04/2021)
* Supports Advertising identifier collection.

## 4.0.11 (01/03/2021)
* Supports iOS 14.4
* Added XCFramework Support.
* Added Swift Package Manager Support.
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.10 (01/03/2021)
*  Supports iOS 14.4
* Added XCFramework Support.
* Added Swift Package Manager Support.
* Supports Advertising identifier collection.

## 4.0.9 (01/15/2021)
* Fixes an inconsistent crash on switching from one content to other during playback
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.8 (01/15/2021)
* Fixes an inconsistent crash on switching from one content to other during playback
* Supports Advertising identifier collection

## 4.0.7 (10/07/2020)
* Supports iOS 14.
* Support for auto collection of screen resolution.
* Support for collection of dropped frame count.
* Using Network.framework to detect connection type for iOS/tvOS 12 and above.
* Using latest api "serviceCurrentRadioAccessTechnology" from CoreTelephony framework to detect cellular connection type for iOS 13 and above.
* Does not collect Advertising Identifier to comply with Apple guide lines.

## 4.0.6 (10/07/2020)
* Supports iOS 14.
* Support for auto collection of screen resolution.
* Support for collection of dropped frame count.
* Using Network.framework to detect connection type for iOS/tvOS 12 and above.
* Using latest api "serviceCurrentRadioAccessTechnology" from CoreTelephony framework to detect cellular connection type for iOS 13 and above.
* Using "AppTrackingTransparency" to collect Advertising Identifier from iOS 14 and above.
* Supports Advertising identifier collection.


## 4.0.4/4.0.5 (07/15/2020)
* Fixes attachplayer issue when pausemonitor and attachstreamer methods are called back to back for legacy integration

## 4.0.2/4.0.3 (06/25/2020)
* Support for auto detection of connection type (Ethernet) in tvOS.
* Uses 2.143.xx series versioning for older integrations that uses Core SDK version 4.x.x+.
* Bug Fixes.

## 4.0.0/4.0.1 (05/29/2020)
* Introduces a major upgrade to the SDK architecture that simplifies and accelerates Conviva integration.
* Introduces CISAnalytics, CISVideoAnalytics, and CISAdAnalytics to simplify the integration of the SDK.

## 3.1.13 (01/15/2021)
* Fixes an inconsistent crash on switching from one content to other during playback
* Does not collect Advertising Identifier to comply with Apple guide lines

## 3.0.13 (01/15/2021)
* Fixes an inconsistent crash on switching from one content to other during playback
* Supports Advertising identifier collection

## 3.1.12 (10/14/2020)
* Supports iOS 14.
* Using latest api "serviceCurrentRadioAccessTechnology" from CoreTelephony framework to detect cellular connection type for iOS 13 and above.
* Does not collect Advertising Identifier to comply with Apple guide lines

## 3.0.12 (10/14/2020)
* Supports iOS 14.
* Using latest api "serviceCurrentRadioAccessTechnology" from CoreTelephony framework to detect cellular connection type for iOS 13 and above.
* Using "AppTrackingTransparency" to collect Advertising Identifier from iOS/tvOS 14 and above
* Supports Advertising identifier collection

## 3.1.11 (06/25/2020)
* Support for auto detection of connection type (Ethernet) in tvOS.
* Bug Fixes.

## 3.0.11 (06/25/2020)
* Support for auto detection of connection type (Ethernet) in tvOS.
* Bug Fixes.

## 3.1.10 (04/22/2020)
* Fixes an issue where same version is reported for both AdIdentifier enabled and disabled frameworks.
* Fixes meta data reporting issue.

## 3.1.9 (12/13/2019)
* Supports Data collection and Data compliance as per GDPR and CCPA.Advertising identifier support is not available.
* Introduces new API setUserPreferenceForDataCollection() for setting user preferences to opt-out of user data collection.
* Introduces new API setUserPreferenceForDataDeletion() for setting user preferences to delete previously collected user data.

## 3.0.8 (11/11/2019)
* Supports iOS 13.

## 3.0.7 (08/17/2019)
* Supports iOS 12.3.
* Introduces a new API for customers to set CDN Edge Server IP Address.

## 3.0.6 (06/28/2019)
* Includes info.plist files for ConvivaCore and ConvivaAVFoundation frameworks.
* Added fix related to AVPlayer and AVPlayerItem which was causing crash for some users.
* Displays log messages to indicate External Bitrate or Internal Bitrate.
* There are metadata values which need to be updated before first video frame appears (Viewer ID, Stream Type, Player Name, Content Length, Custom Tags).
* If any/all of these metadata values are not reported at the time of session creation, we log a warning for the same metadata value(s) from this release.
* If any/all of these metadata values are not reported before first frame appears, we log an error for the same metadata value(s) from this release.

## 3.0.5 (03/26/2019)
* Fixes a random crash due to multiple deregistration of observers

## 3.0.4 (03/07/2019)
* Fixes a multithreading issue when AVPlayeritem changes due to CDN switch

## 3.0.3 (10/26/2018)
* Validated on iOS 12
* Fixes bug related to AVPlayerItem change when CDN switches
* Fixes buffer length related bug for live content

## 3.0.2 (08/28/2018)
* Fixes incorrect bitrate reporting caused by unreported AVPlayerItem changes

 ## 3.0.1 (06/20/2018)
* Exposes ConvivaAdPlayerState enum to fix the issue with setAdPlayerState API
* Removing xcode warnings

## 3.0.0 (05/31/2018)
* Supports Cocoapods deployment method
* Supports insight into Offline Video Experience
