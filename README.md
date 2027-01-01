# Chhuon Veasna - Portfolio

Live site: https://veasna0401.github.io/MY_CV/

## Local development

```sh
flutter pub get
flutter run -d chrome
```

## Build

```sh
flutter build web --release --base-href "/MY_CV/"
```

The deployable output is written to `build/web`.

## GitHub Pages deployment

The `.github/workflows/deploy.yml` workflow builds and deploys the app whenever changes are pushed to `main`, or when it is started manually from the Actions tab.

Repository Pages settings should use **GitHub Actions** as the source.
