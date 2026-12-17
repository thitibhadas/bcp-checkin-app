# bcp_app

แอป BCP (Business Continuity Plan) check-in ที่พัฒนาด้วย Flutter สำหรับวิชา IS767 Mobile Application Development
ให้พนักงานยืนยันสถานะเมื่อเกิดเหตุฉุกเฉิน ว่า **ปลอดภัย** หรือ **ต้องการความช่วยเหลือ**

## Features

- หน้า Home เมนูหลัก (Login, My BCP Check และ Admin Dashboard ซึ่งยังไม่ได้พัฒนา)
- หน้า Log-in พร้อมตรวจสอบข้อมูลในฟอร์ม
- หน้า Status ให้เลือก "I am safe" หรือ "I need help"
- หน้าขอความช่วยเหลือ: ระบุที่อยู่ ประเภทความช่วยเหลือ และรายละเอียด แล้วแสดงหน้ายืนยัน
- จัดการ state ด้วย `provider`

## Screenshots

![BCP check-in app overview](docs/screenshots/showcase.png)

| Home | Log-in | Status |
|:---:|:---:|:---:|
| <img src="docs/screenshots/home.png" width="220"> | <img src="docs/screenshots/login.png" width="220"> | <img src="docs/screenshots/status.png" width="220"> |
| **Safe confirmation** | **Need help form** | **Help request confirmation** |
| <img src="docs/screenshots/safe_confirmation.png" width="220"> | <img src="docs/screenshots/need_help.png" width="220"> | <img src="docs/screenshots/help_confirmation.png" width="220"> |

> ข้อมูลในภาพเป็นข้อมูลสมมติทั้งหมด

## Tech stack

- Flutter (Dart SDK ^3.8.1)
- provider, url_launcher, flutter_launcher_icons

## Getting started

```bash
flutter pub get
flutter run
```

รันเทสต์:

```bash
flutter test
```

สร้างไอคอนแอปใหม่ (ถ้าเปลี่ยน `assets/images/icon.png`):

```bash
dart run flutter_launcher_icons
```

## Project structure

```
lib/
  main.dart      # entry point, routes และ providers
  models/        # SafeConfirmModel, NeedHelpModel
  pages/         # หน้าจอต่างๆ
assets/images/   # โลโก้และไอคอน
test/            # widget tests
```
