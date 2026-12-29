# Reading List (SwiftUI)

A small iOS app that keeps track of the books you're reading. It's an example project: ordinary SwiftUI, with no
packages to install.

- a list with sections, and a toggle that hides finished books
- a screen for each book, with its progress, a notes field and a remove button that asks first
- a sheet with text fields and a stepper for adding a book
- one `@Observable` model, shared through the environment

Books are kept in memory, so the list starts over with the app.

## Run it

Open `ReadingList.xcodeproj` in Xcode 16 or later, pick a simulator and press Run. It needs iOS 18. To run it on your
own iPhone, choose your team under Signing & Capabilities.

From a terminal:

```sh
xcodebuild -project ReadingList.xcodeproj -scheme ReadingList \
  -destination 'generic/platform=iOS Simulator' build
```

## Where things are

| | |
| --- | --- |
| `ReadingList/ReadingListApp.swift` | Starts the app |
| `ReadingList/Models` | A book, and the library that holds them |
| `ReadingList/Views` | The list, a row, a book's screen and the sheet |

The same app in Jetpack Compose is
[compose-reading-list](https://github.com/jerrickhakim/compose-reading-list). Both are examples for
[Runtime](https://github.com/jerrickhakim/runtime), which opens them in a browser.

## Licence

[MIT](LICENSE)
