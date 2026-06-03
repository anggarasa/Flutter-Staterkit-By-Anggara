# 🚀 Flutter Architecture Starterkit (M3 & BLoC)

Starterkit arsitektur Flutter premium yang dirancang sebagai blueprint pengembangan aplikasi skala menengah-besar berdasarkan cetak biru produksi legacy (**pos-mobile**). Starterkit ini mengadopsi arsitektur hibrida: **Feature-First** di lapisan presentasi (UI & State) guna menjaga kohesi fitur tetap tinggi, dikombinasikan dengan **Layer-First** di lapisan data (Services & API Client) untuk konsistensi integrasi HTTP.

Pola kode ini mengutamakan keamanan penyimpanan kredensial (Secure Storage), penanganan error terpusat (Result/Either pattern), responsivitas UI dengan `sizer`, log HTTP yang bersih di debug console, serta integrasi visual network inspector (`chucker_flutter`).

---

## 📌 Prasyarat (Prerequisites)

Sebelum memulai, pastikan lingkungan pengembangan Anda memenuhi persyaratan berikut:
*   **Flutter SDK**: `>= 3.10.4`
*   **Dart SDK**: `>= 3.0.0`
*   **IDE**: VS Code (direkomendasikan dengan extension *Bloc*, *Dart*, dan *Flutter*) atau Android Studio.
*   **Linter**: Aturan lints diatur secara ketat melalui `analysis_options.yaml` guna menjaga kerapian kode.

---

## 🛠️ Panduan Penggunaan Langkah demi Langkah

Ikuti langkah-langkah di bawah ini untuk memulai proyek baru menggunakan starterkit ini:

### 1. Salin Starterkit
Salin atau klon repositori starterkit ini ke folder proyek baru Anda.

### 2. Ubah Nama Package Aplikasi (Android/iOS)
Ganti nama package aplikasi bawaan (`com.example.app_starterkit` atau `app_starterkit`) menjadi ID aplikasi perusahaan/proyek Anda menggunakan package utility yang sudah terpasang:
```bash
# Ubah Application ID / Package Name (Android/iOS)
dart run change_app_package_name:main com.domain.nama_proyek

# Ubah Nama Tampilan Aplikasi (App Display Name)
dart run rename_app:main --targets ios,android --name "Nama Aplikasi Baru"
```

### 3. Instalasi Dependensi
Ambil seluruh library Dart dari pubspec:
```bash
flutter pub get
```

### 4. Konfigurasi Environment Variable
Salin berkas template `.env` ke root folder, kemudian sesuaikan parameter API server Anda:
```env
BASE_URL=https://api.domainproyek.com
GOOGLE_MAPS_API_KEY=YOUR_GOOGLE_MAPS_API_KEY_HERE
```
*Catatan: Pastikan `.env` telah masuk dalam daftar `.gitignore` agar kredensial sensitif tidak bocor ke Git repository.*

### 5. Jalankan Kode Generator
Generate source code pendukung untuk model Freezed, JSON serialization, dan aset builder:
```bash
dart run build_runner build --delete-conflicting-outputs
```

### 6. Jalankan Aplikasi
```bash
flutter run
```

---

## 📂 Penjelasan Struktur Folder

Berikut adalah hierarki struktur folder proyek yang diterapkan di starterkit ini:

```text
lib/
├── app.dart                    # Widget Root (MaterialApp.router, Sizer, EasyLocalization)
├── main.dart                   # Entry point aplikasi (Inisialisasi SharedPreferences, Env, EasyLocalization)
├── configs/                    # Konfigurasi Global Aplikasi
│   ├── bloc/                   # [Baru] BLoC / Cubit global (misal: Keranjang Belanja, Profile Pengguna)
│   ├── route/                  # Sistem Navigasi GoRouter (routes.dart, route_name.dart)
│   ├── theme/                  # Desain Sistem & Tema (app_colors.dart, app_theme.dart, app_text_styles.dart)
│   └── navigator_keys.dart     # Navigator key global (akses navigasi tanpa BuildContext)
├── features/                   # Modul Presentasi Terorganisir per Fitur (Feature-First)
│   ├── auth_login/             # Fitur Autentikasi Login (Contoh Pola Standard)
│   │   ├── bloc/               # State Management Fitur (login_bloc, login_event, login_state)
│   │   └── view/               # Halaman UI Utama (login_page.dart)
│   ├── home/                   # Fitur Halaman Beranda Utama (HomePage)
│   └── splash/                 # Splash Screen dengan auto-redirect logic
├── gen/                        # File Auto-generated (Dihasilkan oleh flutter_gen & build_runner)
│   ├── assets.gen.dart         # Aset gambar & icon bertipe kuat (strongly-typed)
│   └── fonts.gen.dart          # [Baru] Aset font family (PlusJakartaSans)
├── services/                   # Lapisan Data & Integrasi Eksternal (Layer-First)
│   ├── local/                  # Service Penyimpanan Lokal
│   │   ├── model/              # [Baru] Model data lokal / Offline entities / Enums
│   │   ├── secure_storage/     # Enkripsi Penyimpanan Token / Kredensial (SecureStorageService)
│   │   └── shared_preference/  # Cache / Konfigurasi non-sensitif (SharedPreferencesService)
│   └── remote/                 # Service Integrasi API Jaringan
│       ├── configs/            # HTTP Client (DioHelper, ErrorHandler, ApiResponse, NetworkExceptions)
│       ├── implementations/    # Implementasi concrete HTTP services
│       ├── interfaces/         # Kontrak / Abstraksi API (Service Interfaces)
│       └── model/              # Data Transfer Object (DTO) Response API (Freezed)
├── utils/                      # Fungsi pembantu dan konstanta global
│   ├── constants.dart          # Konstanta nama-nama kunci (.env keys, Dio extra options)
│   └── helper.dart             # Helper formatting uang, validasi, konversi base64
└── widgets/                    # Reusable Widgets Global (Tombol, Input, Dialog, dll.)
    ├── buttons/                # Custom button premium (AppFilledButton, AppOutlinedButton)
    ├── failed_page/            # [Baru] Halaman error fallback jika internet terputus
    ├── forms/                  # LabeledTextField dengan visual kustom & validasi error
    ├── overlay/                # Global loading spinner overlay & Dialog kustom
    ├── snack_bar/              # Custom SnackBar bergaya minimalis kustom
    └── state/                  # [Baru] Reusable empty/loading state placeholders
```

---

## 🎨 Ringkasan Konvensi Kode (Coding Conventions)

Patuhilah konvensi penamaan berikut agar kualitas basis kode tetap seragam di seluruh tim:

| Elemen Kode | Aturan Penamaan | Contoh |
| :--- | :--- | :--- |
| **Class / Interface** | `PascalCase` | `LoginBloc`, `AuthServiceInterface`, `AppFilledButton` |
| **Method / Function** | `camelCase` | `refreshToken()`, `createDio()`, `convertToCurrency()` |
| **Variable** | `camelCase` | `dio`, `_secureStorageService`, `userContact` |
| **Nama File (.dart)** | `snake_case` | `login_bloc.dart`, `auth_service.dart`, `app_colors.dart` |
| **Nama Folder** | `snake_case` | `auth_login`, `shared_preference`, `secure_storage` |
| **Nama Route** | `camelCase` | `splash`, `login`, `home`, `forgotPasswordOtp` |

*   **Absolute Package Imports**: Selalu gunakan absolute path package (`package:app_starterkit/...`) daripada relative path (`../../configs/...`) untuk meminimalkan error linting saat pemindahan file atau refactoring.
*   **Hindari Overuse Barrel Files**: Impor langsung komponen dari file asalnya untuk mempercepat analisis statis compiler dan mencegah dependensi melingkar (*circular dependency*).

---

## 🛠️ Panduan Menambah Fitur Baru

Untuk menambahkan fitur baru (misal: fitur **Profile**), ikuti 5 langkah terstruktur berikut:

### Langkah 1: Buat Direktori Fitur Presentasi
Buat struktur folder baru di bawah `lib/features/`:
```text
lib/features/profile/
├── bloc/
│   ├── profile_bloc.dart
│   ├── profile_event.dart
│   └── profile_state.dart
├── view/
│   └── profile_page.dart
└── widget/
    └── profile_avatar.dart
```

### Langkah 2: Buat Data Model Response API (DTO)
Definisikan berkas data transfer model di bawah `lib/services/remote/model/profile/profile_response_model.dart`:
```dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_response_model.freezed.dart';
part 'profile_response_model.g.dart';

@freezed
class ProfileResponseModel with _$ProfileResponseModel {
  const factory ProfileResponseModel({
    @JsonKey(name: "id") required String id,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "email") required String email,
  }) = _ProfileResponseModel;

  factory ProfileResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileResponseModelFromJson(json);
}
```

### Langkah 3: Definisikan Service Kontrak & Implementasi Jaringan
Buat file interface kontrak pada `lib/services/remote/interfaces/profile_service_interface.dart`:
```dart
import 'package:app_starterkit/services/remote/configs/api_response.dart';
import 'package:app_starterkit/services/remote/model/profile/profile_response_model.dart';

abstract class ProfileServiceInterface {
  Future<ApiResponse<ProfileResponseModel>> fetchProfile();
}
```

Buat implementasinya di `lib/services/remote/implementations/profile_service.dart`:
```dart
import 'package:dio/dio.dart';
import 'package:app_starterkit/services/remote/configs/api_response.dart';
import 'package:app_starterkit/services/remote/configs/dio_helper.dart';
import 'package:app_starterkit/services/remote/configs/error_handler.dart';
import 'package:app_starterkit/services/remote/configs/network_exceptions.dart';
import 'package:app_starterkit/services/remote/interfaces/profile_service_interface.dart';
import 'package:app_starterkit/services/remote/model/profile/profile_response_model.dart';
import 'package:app_starterkit/utils/constants.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ProfileService implements ProfileServiceInterface {
  final Dio dio;
  ProfileService() : dio = DioHelper.createDio("${dotenv.env[EnvConst.baseUrl]}");

  @override
  Future<ApiResponse<ProfileResponseModel>> fetchProfile() async {
    try {
      Response response = await dio.get("/v1/api/profile");
      final data = ProfileResponseModel.fromJson(response.data);
      return ApiResponse.success(data);
    } catch (e) {
      if (e is DioException) {
        return ErrorHandler.handleException(e);
      }
      return ApiResponse.error(
        NetworkExceptions.defaultError(message: e.toString()),
      );
    }
  }
}
```

### Langkah 4: Hubungkan ke BLoC (State Management)
Definisikan event, state, dan bloc handler Anda:

*profile_event.dart:*
```dart
part of 'profile_bloc.dart';

@freezed
abstract class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.getProfile() = _GetProfile;
}
```

*profile_state.dart:*
```dart
part of 'profile_bloc.dart';

@freezed
class ProfileState with _$ProfileState {
  const factory ProfileState.initial() = _Initial;
  const factory ProfileState.loading() = _Loading;
  const factory ProfileState.success(ProfileResponseModel data) = _Success;
  const factory ProfileState.failed(NetworkExceptions error) = _Failed;
}
```

*profile_bloc.dart:*
```dart
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:app_starterkit/services/remote/configs/api_response.dart';
import 'package:app_starterkit/services/remote/configs/network_exceptions.dart';
import 'package:app_starterkit/services/remote/implementations/profile_service.dart';
import 'package:app_starterkit/services/remote/model/profile/profile_response_model.dart';

part 'profile_event.dart';
part 'profile_state.dart';
part 'profile_bloc.freezed.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileService _profileService = ProfileService();

  ProfileBloc() : super(const ProfileState.initial()) {
    on<ProfileEvent>((event, emit) async {
      await event.when(
        getProfile: () async {
          emit(const ProfileState.loading());
          final response = await _profileService.fetchProfile();
          response.when(
            success: (data) => emit(ProfileState.success(data)),
            error: (error) => emit(ProfileState.failed(error)),
          );
        },
      );
    });
  }
}
```

### Langkah 5: Registrasikan Rute Navigasi (GoRouter)
Tambahkan nama halaman di `lib/configs/route/route_name.dart`:
```dart
class RouteName {
  static const String profile = "profile";
}
```
Lalu tambahkan GoRoute di dalam `lib/configs/route/routes.dart`:
```dart
GoRoute(
  path: "profile",
  name: RouteName.profile,
  builder: (context, state) => const ProfilePage(),
)
```
*Catatan: Terakhir, jalankan `dart run build_runner build --delete-conflicting-outputs` untuk men-generate file pendukung Freezed.*

---

## 📦 Daftar Package Utama & Fungsinya

*   **`flutter_bloc` & `bloc`**: Mengelola state aplikasi secara reactive dan unidirectional (UDF).
*   **`go_router`**: Sistem navigasi berbasis URL/Route Name yang rapi, modular, dan mendukung deep link.
*   **`dio`**: HTTP client performa tinggi dengan fitur interceptors (sangat berguna untuk token refresh/logging otomatis).
*   **`chucker_flutter`**: HTTP inspector visual (seperti Network tab di Chrome DevTools) di dalam aplikasi untuk mempermudah QA/Debugging.
*   **`pretty_dio_logger`**: Format logs HTTP client yang rapi di konsol log debug Anda.
*   **`flutter_secure_storage`**: Enkripsi lokal (Keychain di iOS & Keystore di Android) untuk menyimpan token sensitif.
*   **`shared_preferences`**: Menyimpan pengaturan non-sensitif (seperti preferensi tema, locale bahasa).
*   **`easy_localization`**: Pengaturan lokalisasi multi-bahasa berbasis file JSON di asset lokal.
*   **`sizer`**: Konfigurasi layout & ukuran font adaptif terhadap berbagai resolusi gadget target.
*   **`freezed` & `freezed_annotation`**: Mempercepat penulisan DTO Immutable, Data State, dan fungsional mapping pattern.
*   **`flutter_gen_runner`**: Generator aset gambar, font, dan SVG bertipe kuat (strongly-typed).

---

## 🔍 Troubleshooting Umum

#### 1. Masalah: Error saat menjalankan `flutter test` di Windows (Out of Memory / Thread Worker Error)
*   **Penyebab**: Batasan limitasi alokasi thread di beberapa virtualisasi Windows/container environment oleh Dart CLI VM.
*   **Solusi**:
    *   Matikan isolasi multithread test: jalankan dengan flag `--concurrency=1` (misal: `flutter test --concurrency=1`).
    *   Pastikan Windows OS virtual memory paging file dikonfigurasi dengan kapasitas yang cukup.

#### 2. Masalah: Peringatan Linter Mengenai `<` dan `>` (HTML tags) di dalam Dokumentasi Komentar
*   **Penyebab**: Dart linter mendeteksi karakter bracket `<` dan `>` di komentar dokumentasi sebagai format HTML XML yang tidak valid.
*   **Solusi**: Bungkus teks yang menggunakan karakter bracket dengan simbol backticks (contoh: `\`<nama_fitur>\``) agar dideteksi sebagai kode monospaced Markdown yang valid.

#### 3. Masalah: Berkas `.freezed.dart` / `.g.dart` Rusak atau Tidak Terupdate
*   **Penyebab**: Konflik cache internal build runner.
*   **Solusi**: Jalankan perintah pembersihan dan build ulang dengan bendera override:
    ```bash
    flutter pub run build_runner clean
    flutter pub run build_runner build --delete-conflicting-outputs
    ```
