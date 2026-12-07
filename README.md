# Phan Tiến — CV / Portfolio (Flutter Web)

- Sửa nội dung: `lib/data/cv_data.dart`
- Sửa màu sắc: `lib/theme.dart`
- Mỗi section là 1 widget trong `lib/sections/`

## Chạy local
    flutter pub get
    flutter run -d chrome

## Deploy
Push lên nhánh `main` hoặc `master` → GitHub Actions (`.github/workflows/deploy.yml`) tự build `flutter build web`
và đưa lên GitHub Pages. Nhớ bật Settings → Pages → Source: GitHub Actions.
