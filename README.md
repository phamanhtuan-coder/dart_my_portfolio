# Phạm Anh Tuấn · Flutter Portfolio

[Open the live portfolio](https://phamanhtuan-coder.github.io/dart_my_portfolio/)

A bilingual personal portfolio built with Flutter. Browse an editorial project index with short contribution summaries, a stack, and links that distinguish public demos and landing pages from sign-in only projects and case studies. The layout adapts to mobile and desktop and includes light and dark themes. The interactive engineering notes cover mobile reliability, tenant isolation and role-based web workflows.

![Desktop preview of the refreshed Flutter portfolio](docs/desktop-preview.jpg)

## Run and verify

Use Flutter 3.41 or newer (Dart 3.11 or newer).

```sh
flutter pub get
flutter run -d chrome
flutter analyze
flutter test
```

## Structure

- [Portfolio content](lib/portfolio_data.dart): curated project summaries and public contact links.
- [Portfolio page](lib/pages/home_page.dart): responsive layout, filters, project detail, and contact actions.
- [App theme](lib/main.dart): shared light/dark color scheme and language state.

This repo contains the portfolio site and summaries, not source code or assets from internal projects. The site does not collect form submissions.

## GitHub Pages

```sh
flutter build web --release --base-href /dart_my_portfolio/
```

The existing Pages site serves the generated contents from the root of the `gh-pages` branch. Keep `.nojekyll` there; keep Flutter source on `main`.
