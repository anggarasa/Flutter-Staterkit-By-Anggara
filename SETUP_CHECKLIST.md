# ✅ Setup Checklist — Flutter Starterkit

Checklist yang harus dilakukan developer saat membuat proyek baru dari starterkit ini.

## 1. Konfigurasi Dasar

- [ ] **Ganti nama package** di `pubspec.yaml` (`name: app_starterkit` → `name: nama_proyek_anda`)
- [ ] **Ganti package name Android/iOS**:
  ```bash
  dart run change_app_package_name:main com.yourcompany.yourapp
  ```
- [ ] **Ganti nama aplikasi** (yang tampil di launcher):
  ```bash
  dart run rename_app:main all="Nama Aplikasi Anda"
  ```
- [ ] **Update semua import** dari `package:app_starterkit/` ke `package:nama_proyek_anda/`
  > Gunakan Find & Replace di seluruh proyek

## 2. Environment & Secrets

- [ ] Salin `.env` dan isi `BASE_URL` dengan URL API server Anda
- [ ] Tambahkan API keys lain yang diperlukan (Google Maps, dll.)
- [ ] Pastikan `.env` sudah ada di `.gitignore` (sudah otomatis)

## 3. Assets

- [ ] Letakkan file font (`.ttf`) di `assets/fonts/` jika menggunakan font lokal
- [ ] Uncomment section `fonts:` di `pubspec.yaml` jika menggunakan font lokal
- [ ] Letakkan ikon aplikasi di folder yang sesuai
- [ ] Letakkan gambar dan icon SVG di `assets/images/` dan `assets/icons/`
- [ ] Update `flutter_launcher_icons.yaml` untuk icon launcher
- [ ] Buat file terjemahan di `assets/translations/` untuk setiap locale yang didukung

## 4. Code Generation

- [ ] Jalankan `flutter pub get` untuk install semua dependencies
- [ ] Jalankan `dart run build_runner build --delete-conflicting-outputs` untuk generate:
  - File `.freezed.dart` (union classes)
  - File `.g.dart` (JSON serialization)
  - File `lib/gen/` (flutter_gen assets)

## 5. Tema & Branding

- [ ] Sesuaikan warna di `lib/configs/theme/app_colors.dart` dengan brand guidelines
- [ ] Sesuaikan text styles di `lib/configs/theme/app_text_styles.dart`
- [ ] Update `lib/configs/theme/app_theme.dart` jika perlu dark mode
- [ ] Ganti logo/icon di `SplashPage`

## 6. Network & API

- [ ] Sesuaikan endpoint di `AuthService` dan service lain
- [ ] Implementasikan refresh token logic di `DioHelper` (buka comment TODO)
- [ ] Buat service baru untuk setiap domain API

## 7. State Management

- [ ] Buat BLoC/Cubit untuk setiap fitur baru
- [ ] Tambahkan global BLoC di `MultiBlocProvider` di `app.dart` jika diperlukan

## 8. Routing

- [ ] Tambahkan route baru di `lib/configs/route/route_name.dart`
- [ ] Tambahkan GoRoute di `lib/configs/route/routes.dart`
- [ ] Implementasikan pengecekan autentikasi di `SplashPage`

## 9. Fitur yang Perlu Diimplementasikan

- [ ] Halaman Register
- [ ] Halaman Forgot Password
- [ ] Bottom Navigation (jika multi-tab)
- [ ] Profil User
- [ ] Logout flow (clear storage + redirect)

## 10. Testing & QA

- [ ] Pastikan `flutter analyze` tidak mengeluarkan error
- [ ] Pastikan `flutter build apk` berhasil untuk Android
- [ ] Pastikan `flutter build ios` berhasil untuk iOS
- [ ] Tes login flow end-to-end
- [ ] Tes token refresh & auto-logout

## 11. Pre-Release

- [ ] Update `version` di `pubspec.yaml`
- [ ] Update app icon dengan `flutter_launcher_icons`
- [ ] Hapus kode contoh/placeholder yang tidak terpakai
- [ ] Review semua TODO comments di codebase
