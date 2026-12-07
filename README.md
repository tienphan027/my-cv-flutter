# Phan Tiến — CV / Portfolio (Flutter Web)

- Sửa nội dung CV: `lib/data/cv_data.dart` (mỗi đoạn viết dạng `Tr('tiếng Việt', 'English')`)
- Sửa chữ trên giao diện (menu, nút, tiêu đề): `lib/data/strings.dart`
- Song ngữ: trang mở đầu cho người xem chọn Tiếng Việt / English (`lib/language_page.dart`); trong trang CV vẫn đổi được bằng nút VI | EN.
  Link có `?lang=en` hoặc `?lang=vi` sẽ bỏ qua trang chọn và mở thẳng CV.
- Sửa màu sắc: `lib/theme.dart` (`AppPalette.dark` = giao diện tối, `AppPalette.light` = giao diện sáng)
- Mỗi section là 1 widget trong `lib/sections/`

## Chạy local
    flutter pub get
    flutter run -d chrome

## Deploy
Push lên nhánh `main` hoặc `master` → GitHub Actions (`.github/workflows/deploy.yml`) tự build `flutter build web`
và đưa lên GitHub Pages. Nhớ bật Settings → Pages → Source: GitHub Actions.
