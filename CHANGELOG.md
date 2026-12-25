# Changelog

All notable changes to Frost are documented here. The format follows [Keep a Changelog](https://keepachangelog.com/),
and versions follow [Semantic Versioning](https://semver.org/). Each version's section is used verbatim as the
release notes on GitHub and in the in-app update window.

## [Unreleased]

## [0.4.9] - 2026-12-25

### Fixed
- On macOS 27, when Accessibility cannot read any other apps' menu bar icons (for example, under macOS 27.3's
  **System & App Protection Override** with **Choose Apps** and no menu bar apps selected), Settings → Layout and the
  Frost Bar now explain why and offer a direct **Open System Settings** button instead of showing empty sections
  (#6).
- Updated onboarding, Settings, and the Frost Bar on macOS 27.3+ to direct users to **System Settings → Privacy &
  Security → System & App Protection Override**, explaining both **Choose Apps** (narrower per-app access) and
  **Bypass System Protections** (all menu bar icons) as well as macOS's broad Accessibility API warning.

## [0.4.8] - 2026-12-21

### Fixed
- Reduced memory growth on macOS 26: the collapsed separator now matches the widest connected display instead of the
  5016 pt maximum, and the Always Hidden separator stays compact while the Hidden separator already pushes it off
  screen.
- Lowered launch and idle memory footprint: Frost Bar and ScreenCaptureKit now initialize on first use instead of at
  launch, and unused heap pages are returned to macOS after panels and caches close.

## [0.4.7] - 2026-12-14

### Fixed
- Fixed a memory leak during Frost Bar live refresh and background captures: freeze-frame overlay windows are now
  reused instead of creating a new window on every round, preventing QuartzCore / WindowServer backing stores from
  accumulating over time.
- Reduced idle memory usage: the hidden Frost Bar panel no longer follows live icon changes while closed, cached
  `SCShareableContent` snapshots expire after 30 s of inactivity, item capture comparison uses compact SHA-256
  fingerprints instead of raw pixel buffers, Settings stops permission polling reliably on close, and the one-time
  onboarding window is released when closed.

## [0.4.6] - 2026-11-10

### Fixed
- Reduced memory growth after using Settings → Layout: the hidden editor no longer follows live icon changes, and
  removed icons no longer leave their tile geometry behind.
- Expired image-cache write records are discarded instead of accumulating for the lifetime of Frost.

## [0.4.5] - 2026-10-28

### Fixed
- An icon moved to another section in Settings → Layout could return to its old section later (when Frost or the
  icon's app relaunched) if Settings was closed or the tab switched right after the drop; the new section is now
  always remembered.

## [0.4.4] - 2026-10-26

### Fixed
- On some built-in displays in a scaled display mode, the Frost Bar always showed "Can't Read Menu Bar Icons";
  it now finds the menu bar icons (thanks @RyanKim17920).

## [0.4.3] - 2026-10-21

### Fixed
- On macOS 27, a new app's icon that macOS puts in Always Hidden, where it was neither drawn nor listed in the Frost
  Bar, now goes to Hidden, as on macOS 26. Icons present when you update count as seen and stay where they are.

## [0.4.2] - 2026-10-21

### Added
- **Rehide when you're done** (Settings → Behavior, on by default): icons revealed in the menu bar hide again shortly
  (about 2 s) after a menu or popover you opened from them closes, or after you switch to another app; moving the
  pointer back into the menu bar keeps them shown. The rehide delay stays as the fallback.
- On macOS 27, right-click and Control-click on an icon in the Frost Bar open its secondary menu, as on macOS 26.
  An ⌥-click arrives as a plain click there, because macOS 27 delivers menu bar clicks without modifier keys.
- On macOS 27, when an app relaunches and its icon lands outside the section you set in Layout, Frost moves it back
  (Settings → Behavior → Keep icons in their sections). This briefly reveals the menu bar.

### Fixed
- The snowflake no longer ignores clicks on the desktop where the Settings window is open on the Layout tab behind
  other windows. The layout editor now gives the menu bar back until you return to Settings.
- Clicking inside a popover opened from a revealed icon no longer hides the icons from under it.

## [0.4.1] - 2026-10-11

### Fixed
- On macOS 27, section dividers now hide the configured icons within their bounded capacity, and the Frost Bar
  shows the icons assigned to Hidden (and Always Hidden with Option-click).
- Clicking a hidden icon in the macOS 27 Frost Bar now moves it beside the snowflake, leaves the pointer on it and
  opens its native menu. After the menu closes and the pointer leaves, the icon returns to its original slot.
- Clicking the snowflake again on macOS 27 closes the Frost Bar instead of immediately reopening it.

### Changed
- Reduced the time spent rearranging the macOS 27 menu bar during click forwarding. Its temporary expansion is
  still visible; macOS 26 keeps its existing behavior.
- Updated the macOS 27 demo to show a single snowflake click followed by opening an icon's menu and returning it.

## [0.4.0] - 2026-10-10

### Added
- macOS 27 support using the same Frost Bar and Settings interface as macOS 26. Open icons through Accessibility
  and drag them in Layout to change their real menu bar order and remembered sections.
- Optional Screen Recording adds real icon images on macOS 27. Images refresh when the Frost Bar opens and while
  editing; icons that cannot be captured keep their app icon.

### Changed
- On macOS 27, the Frost Bar lists menu bar icons without claiming a hidden-item count. Layout remembers the
  sections you arrange; macOS decides which icons fit in the menu bar. Secondary and Option-click forwarding,
  continuous Frost Bar image refresh and automatic placement of relaunched icons remain macOS 26 features.
- macOS 26 keeps its existing behavior. macOS 28 and later remain notice-only.

## [0.3.5] - 2026-10-09

### Changed
- On macOS 27, which Frost doesn't support yet, Frost now leaves the menu bar alone and says so: it only adds the
  snowflake, whose menu explains that this version of macOS isn't supported yet, and Settings shows the same notice.
  Frost no longer adds its separators there, which macOS 27 drops from the menu bar and which could put your icons
  in a different order when they came back. Updates keep working, so a version that supports macOS 27 can arrive
  automatically.

### Fixed
- The onboarding window fits its content, so its buttons are no longer cut off (as they were on macOS 27).
- After you ask for Screen Recording in onboarding, the card waits while the system prompt is up instead of asking you
  to relaunch underneath it.

## [0.3.4] - 2026-10-07

### Fixed
- An icon opened from the Frost Bar goes back to its exact slot even when you click the menu bar just as it moves
  back, and a menu you open at that moment stays open instead of closing again.
- An icon Frost had moved out to capture its image when it quit goes back to its exact slot on the next launch, not
  to the edge of its section.
- The first switch to the Layout tab after launching no longer stutters during the animation.
- "Check for Updates…" in the snowflake's menu opens Settings → About first, so you see when Frost last checked.
- The "Last checked" date in About is in the language Frost is shown in, also when it differs from your region's.
- After you ask for Screen Recording in About, the row waits while the system prompt is up instead of asking you to
  relaunch underneath it.
- Settings opens where you left it, with its top edge in place, instead of centering again after a relaunch.

## [0.3.3] - 2026-10-07

### Changed
- Redesigned Settings in the style of System Settings: grouped sections on a standard window background, shorter
  descriptions, neutral colors, and a window that fits each tab, animating when you switch.
- Update settings moved from Behavior to About, which now shows the app icon and when Frost last checked for updates
  next to **Check for Updates…**.
- The Layout tab no longer leaves a blank gap above its footer, and the note about off-screen icons no longer flickers
  when an app's icon blinks.

## [0.3.2] - 2026-10-06

### Fixed
- Frost 0.3.1 could crash at launch after updating from 0.3.0 while moving cached icon images over to their new names.
  Relaunching got a bit further each time. 0.3.2 starts normally and keeps your layout.

## [0.3.1] - 2026-10-06

### Changed
- Granting permissions takes fewer steps. Grant Access (Settings → About, the layout editor, the Behavior tab, the
  Frost Bar) asks for the permission right away instead of opening the welcome window first.
- After you turn on Screen Recording, **Relaunch** appears right where you granted it, next to **Open System
  Settings** in case you closed or denied the system prompt. After relaunching, Frost reopens the window you were in,
  also after System Settings' "Quit & Reopen".
- An icon opened from the Frost Bar goes back about 0.75 s after the pointer leaves it (it used to wait while the
  pointer was anywhere on the menu bar), so the snowflake is back where you expect it. It stays out while its menu is
  open or the pointer rests on it.
- Settings reopens on the tab you used last, and no longer expands the menu bar while Accessibility is missing.
- Without Screen Recording, short text icons (a counter, a percentage) show in full. Rows in the layout editor that
  don't fit show edge fades and paging arrows.
- The Screen Recording description mentions the purple dot macOS shows while Frost captures icons.

### Added
- While Accessibility is missing, the snowflake's menu offers **Grant Access…**.

### Fixed
- The system permission prompt no longer lingers behind System Settings and reappears after you granted access.
- Clicking the snowflake right after granting Accessibility opens the Frost Bar instead of expanding the menu bar.
- Icons with live numbers, such as fan speeds or temperatures in their tooltip, keep their section reliably instead of
  being treated as a different icon every few seconds.
- An icon its app hides and shows again (for example one that blinks for unread messages) goes back to its section
  within a few seconds instead of staying in Always Hidden.
- The Frost Bar no longer closes, and Frost no longer rescans the menu bar, when only the Dock changes size.

## [0.3.0] - 2026-10-05

### Added
- Icons hidden behind the notch now get real images: while you aren't using the menu bar, Frost briefly moves one
  such icon out under a still image of the menu bar, captures it and puts it straight back (needs Screen Recording).

### Changed
- When you open an icon from the Frost Bar, the pointer moves to it once and stays there, instead of jumping to the
  menu bar and back. The pointer is hidden while Frost moves icons in the background.
- Screen Recording is now optional: with Accessibility alone, the Frost Bar, the layout editor, moving icons and
  keeping them in their sections all work, and icons are shown as their app's icon (or a system symbol) with a short
  label where it helps. Grant Screen Recording to see real images of the icons; a small hint offers it.
- Icons are identified by their Accessibility attributes instead of their window titles. Remembered sections, known
  icons and cached images are moved over automatically.

### Fixed
- An icon moved out for a background capture is always put back, also when you hold the mouse button for a long
  time or quit Frost meanwhile; the still image of the menu bar stays up until it's back.
- Images captured before a Light/Dark Mode switch are refreshed, and failed captures are retried later.

## [0.2.0] - 2026-10-05

Frost is now signed with a Developer ID and notarized by Apple: it opens without the "Open Anyway" step.

**After updating from 0.1.x, grant Accessibility and Screen Recording once more** (System Settings → Privacy &
Security). The signing certificate changed, so macOS treats Frost as a new app this one time; later updates keep the
permissions.

### Added
- Right-click (or Control-click) an icon in the Frost Bar to open its secondary menu; ⌥-click forwards the Option
  key.

### Changed
- An icon opened from the Frost Bar stays in the menu bar while you keep using it (pointer on the menu bar, or a
  second click — e.g. a right click for its other menu) and goes back 2.5 s after the pointer leaves.

### Fixed
- Clicking the snowflake while an opened icon is still in the menu bar opens the Frost Bar on the first click.
- Right clicks on Frost Bar tiles were forwarded as left clicks.

## [0.1.2] - 2026-10-02

### Added
- **Keep icons in their sections**: when an app relaunches and macOS puts its icon in another section (usually
  Always Hidden), Frost moves it back. Icons you move yourself stay where you put them. Turn it off in
  Settings → Behavior.

### Changed
- Clicking an icon in the Frost Bar opens its menu about three times faster.
- Settings is a little taller so every tab fits without scrolling.
- About shows just the version.
- Frost now runs with the Hardened Runtime.

### Fixed
- Dragging icons in the layout editor no longer fails with "Couldn't move…" or lands an icon one slot away from
  where you dropped it.
- Settings content no longer scrolls under the toolbar.

## [0.1.1] - 2026-10-02

A polish release: smoother animations, fewer glitches on notched and multi-display setups, and safer icon moves.

### Changed
- **Settings** uses standard toolbar tabs (Layout, Behavior, About) with a quick cross-fade between them.
- **Frost Bar**: the first open after launch is as fast as later ones; tiles keep their width while the panel is
  open; ⌥-click toggles the Always Hidden section; a plain click always closes the panel.
- Every item in the snowflake menu has an icon, and VoiceOver reads each menu bar icon's own description.
- Scheduled update checks no longer pop up over your work: a dot on the snowflake and an "Update Available…" menu
  item appear instead.
- Frost pauses while the displays sleep, the screen is locked or another user is active.

### Fixed
- The menu bar no longer flickers while the Frost Bar refreshes hidden icons, including over a window right below
  the menu bar.
- The Frost Bar no longer jumps for a frame when its size changes, and items whose width keeps changing (such as
  network speed) no longer make it resize over and over.
- Layout editor: icons no longer jump between sections when it opens on a notched Mac, no "doesn't fit" badges
  flash, tiles show their images from the first frame, and the drag image no longer lingers after a drop.
- Fast drags in the layout editor can no longer carry an icon off the menu bar.
- Quitting Frost never interrupts an icon move, and a forwarded menu's icon always returns to its place.
- Clicking the snowflake on another display works on the first click, also right after connecting it.
- Popovers opened through the Frost Bar close reliably when you click elsewhere, without interrupting your drags
  or menus.
- "Settings…" always brings the window to the front, and Hide Frost (⌘H) works.
- Less disk and CPU work: cached icon images are written at most once a minute, and the menu bar is polled more
  cheaply.

## [0.1.0] - 2026-10-01

First public release.

- **Hide menu bar items** in three sections: Visible, Hidden and Always Hidden. Click the snowflake to show the
  hidden items, ⌥-click to show the always-hidden ones too, with optional auto-rehide.
- **Frost Bar**: a Liquid Glass panel below the menu bar that shows hidden items in a grid and forwards clicks to
  them, with live-updating item images. Used by default on Macs with a notch.
- **Layout editor**: drag items between the three sections using live images of the real menu bar.
- Permission onboarding for Accessibility and Screen Recording, launch at login, multi-display support.
- Automatic updates via Sparkle (can be turned off in Settings → Behavior).
- Available in English and Simplified Chinese.
