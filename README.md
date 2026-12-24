# bcp_app

<<<<<<< Updated upstream
แอป check-in ตามแผนความต่อเนื่องทางธุรกิจ (Business Continuity Plan: BCP) พัฒนาด้วย Flutter สำหรับให้พนักงานแจ้งสถานะเมื่อเกิดเหตุฉุกเฉินว่า **ปลอดภัย** หรือ **ต้องการความช่วยเหลือ**

> **สถานะโครงการ:** ต้นแบบ (demo) สำหรับสาธิตแนวคิดในองค์กร ต่อเนื่องจากการเรียนวิชา IS767 Mobile Application Development ยังไม่พร้อมใช้งานจริง

**English:** A Flutter prototype of a Business Continuity Plan (BCP) check-in app that lets employees report they are safe or request help during an emergency. It is a demo with sample data and no backend, not a production system.
=======
แอป BCP (Business Continuity Plan) check-in ที่พัฒนาด้วย Flutter ให้พนักงานแจ้งสถานะเมื่อเกิดเหตุฉุกเฉินว่า **ปลอดภัย** หรือ **ต้องการความช่วยเหลือ**

> **สถานะ: แอป demo (ต้นแบบ)** ทำเพื่อสาธิตให้องค์กร และเกี่ยวเนื่องกับวิชา IS767 Mobile Application Development ยังไม่ใช่ระบบใช้งานจริง พัฒนาโดย Thitibhada Sukitkanaporn (ทำคนเดียว)

*English: a Flutter demo prototype of an emergency check-in app. Staff report that they are safe or request help. It has no backend and uses sample data.*
>>>>>>> Stashed changes

## Features

- หน้า Home เมนูหลัก (Login, My BCP Check และ Admin Dashboard ซึ่งยังไม่ได้พัฒนา)
- หน้า Log-in พร้อมตรวจสอบข้อมูลในฟอร์ม
- หน้า Status ให้เลือก "I am safe" หรือ "I need help"
- หน้าขอความช่วยเหลือ: ระบุที่อยู่ ประเภทความช่วยเหลือ และรายละเอียด แล้วแสดงหน้ายืนยัน
- จัดการ state ด้วย `provider`

## ข้อจำกัดของต้นแบบ

- ไม่มี backend หรือฐานข้อมูล ข้อมูลอยู่ในหน่วยความจำของแอปเท่านั้น หน้ายืนยันคำขอความช่วยเหลือจึงยังไม่ได้ส่งข้อมูลให้ผู้ใด
- หน้า Log-in ตรวจเพียงว่าช่องไม่ว่าง ยังไม่มีการยืนยันตัวตน
- ชื่อและแผนกของพนักงานเป็นค่าตัวอย่างที่กำหนดไว้ในโค้ด
- ปุ่ม "I am safe" แสดงหน้ายืนยัน แต่ยังไม่บันทึกสถานะ
- ฟังก์ชันเปิดตำแหน่งใน Google Maps มีในโค้ดแต่ยังปิดไว้
- Admin Dashboard ยังไม่ได้พัฒนา

## แนวทางพัฒนาต่อ

- เพิ่ม backend และการยืนยันตัวตน
- บันทึกเวลา check-in และทำ Admin Dashboard สรุปสถานะพนักงาน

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
