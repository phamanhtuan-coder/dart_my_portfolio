# Flutter Portfolio

A responsive personal portfolio built with Flutter and Dart. It presents my background and skills with dedicated mobile and desktop layouts using a dark Material theme.

![Desktop preview of the Flutter portfolio](docs/desktop-preview.jpg)

## What to look at

- [Home page](lib/pages/home_page.dart): the page composition and responsive layout.
- [Widgets](lib/widgets): separate mobile and desktop components for the header, hero, about, and skills sections.
- [App entry point](lib/main.dart): the Material app and theme.

## Run locally

Use a Flutter SDK with Dart 3.5.1 or newer, as specified in [pubspec.yaml](pubspec.yaml), and Chrome for the web target.

```sh
flutter pub get
flutter run -d chrome
```

Open the app at desktop and narrow viewport widths to see the alternate layouts.

This is a personal UI project, not a production customer app. For my mobile and backend focus, see my [GitHub profile](https://github.com/phamanhtuan-coder) or [LinkedIn](https://www.linkedin.com/in/iamphamanhtuan).
