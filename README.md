# Phan Tiến — CV / Portfolio (Flutter Web)

- Sửa nội dung CV: `lib/data/cv_data.dart` (mỗi đoạn viết dạng `Tr('tiếng Việt', 'English')`)
- Sửa chữ trên giao diện (menu, nút, tiêu đề): `lib/data/strings.dart`
- Song ngữ: nút VI | EN trên thanh menu; link `?lang=en` hoặc `?lang=vi` để mở sẵn một ngôn ngữ
- Sửa màu sắc: `lib/theme.dart`
- Mỗi section là 1 widget trong `lib/sections/`

## Chạy local
    flutter pub get
    flutter run -d chrome

## Deploy
Push lên nhánh `main` hoặc `master` → GitHub Actions (`.github/workflows/deploy.yml`) tự build `flutter build web`
và đưa lên GitHub Pages. Nhớ bật Settings → Pages → Source: GitHub Actions.
