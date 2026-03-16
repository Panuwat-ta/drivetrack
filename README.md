# DriveTrack - แอปบันทึกการใช้รถ

## Download
**android (แนะนำ)**
- [📦 ดาวน์โหลด DriveTrack.apk ](https://github.com/Panuwat-ta/drivetrack/releases/download/v1.0.0.0/app-release.apk)

**หรือดาวน์โหลดจาก [Releases](https://github.com/Panuwat-ta/drivetrack/releases/tag/v1.0.0.0)**

## ข้อมูลโปรเจค
- **ชื่อโจทย์:** แอปบันทึกการใช้รถ (โจทย์ที่ 12)
- **ชื่อผู้จัดทำ:** ภานุวัฒน์ ต๋าคำ
- **Package Name:** com.panuwat.drivetrack
- **เทคโนโลยี:** Flutter, Provider, SQLite

## รายละเอียดฟังก์ชัน

### ฟังก์ชันหลัก (CRUD)
- ✅ **เพิ่มข้อมูล:** เพิ่มการเดินทางใหม่พร้อมข้อมูลครบถ้วน
- ✅ **อ่านข้อมูล:** แสดงรายการการเดินทางทั้งหมด
- ✅ **แก้ไขข้อมูล:** แก้ไขข้อมูลการเดินทางที่มีอยู่
- ✅ **ลบข้อมูล:** ลบข้อมูลการเดินทาง (พร้อม confirmation dialog)

### ฟังก์ชันค้นหาและกรอง
- ✅ **ค้นหา:** ค้นหาตามวัตถุประสงค์การเดินทาง
- ✅ **กรองตามประเภทรถ:** กรองข้อมูลตามประเภทรถที่เลือก
- ✅ **เคลียร์ฟิลเตอร์:** ล้างการค้นหาและกรองทั้งหมด

### Dashboard และสถิติ
- ✅ **จำนวนเที่ยวทั้งหมด**
- ✅ **ระยะทางรวม**
- ✅ **ค่าใช้จ่ายรวม**
- ✅ **ค่าเฉลี่ยต่อเที่ยว**
- ✅ **สถิติตามประเภทรถ**

### ฟีเจอร์เพิ่มเติม
- ✅ **Date Picker:** เลือกวันที่การเดินทาง
- ✅ **Dropdown/Choice Chips:** เลือกประเภทรถ
- ✅ **Dismissible:** รูดเพื่อลบข้อมูล
- ✅ **Dialog ยืนยัน:** ยืนยันก่อนลบข้อมูล
- ✅ **Validation:** ตรวจสอบข้อมูลในฟอร์ม
- ✅ **SnackBar:** แจ้งเตือนเมื่อดำเนินการสำเร็จ
- ✅ **ธีมสว่างและธีมมืด:** รองรับธีมตามระบบอัตโนมัติ

## โครงสร้างฐานข้อมูล

### ตาราง vehicle_types
```sql
CREATE TABLE vehicle_types (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  icon TEXT NOT NULL
);
```

### ตาราง trip_records
```sql
CREATE TABLE trip_records (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  date INTEGER NOT NULL,
  distance REAL NOT NULL,
  purpose TEXT NOT NULL,
  expense REAL NOT NULL,
  vehicle_type_id INTEGER NOT NULL,
  notes TEXT,
  created_at INTEGER NOT NULL,
  FOREIGN KEY (vehicle_type_id) REFERENCES vehicle_types (id)
);
```

### ER Diagram (แบบง่าย)
```
vehicle_types (1) ----< (M) trip_records
- id                    - id
- name                  - date
- icon                  - distance
                        - purpose
                        - expense
                        - vehicle_type_id (FK)
                        - notes
                        - created_at
```

## Packages ที่ใช้

### Dependencies
- `provider: ^6.1.2` - State management
- `sqflite: ^2.3.3+1` - Local database
- `path: ^1.9.0` - Path utilities
- `intl: ^0.19.0` - Date formatting
- `flutter_launcher_icons: ^0.13.1` - App icon management

### Dev Dependencies
- `flutter_lints: ^6.0.0` - Code linting

## โครงสร้างโปรเจค

```
lib/
├── main.dart                    # Entry point
├── models/                      # Data models
│   ├── trip_record.dart
│   └── vehicle_type.dart
├── providers/                   # State management
│   └── trip_provider.dart
├── services/                    # Business logic
│   ├── database_service.dart
│   └── sample_data_service.dart
└── screens/                     # UI screens
    ├── dashboard_screen.dart
    ├── trip_list_screen.dart
    ├── add_edit_trip_screen.dart
    └── trip_detail_screen.dart
```

## วิธีรันโปรเจกต์

### ข้อกำหนดเบื้องต้น
- Flutter SDK (เวอร์ชัน 3.11.0 หรือใหม่กว่า)
- Android Studio หรือ VS Code
- Android Emulator หรือ iOS Simulator

### ขั้นตอนการรัน

1. **Clone repository**
   ```bash
   git clone git@github.com:Panuwat-ta/drivetrack.git
   cd drivetrack
   ```

2. **ติดตั้ง dependencies**
   ```bash
   flutter pub get
   ```

3. **รันแอป**
   ```bash
   flutter run
   ```

### การ Build APK
```bash
flutter build apk --release
```
ไฟล์ APK จะอยู่ที่ `build/app/outputs/flutter-apk/app-release.apk`

## ข้อมูลตัวอย่าง

แอปจะสร้างข้อมูลตัวอย่าง 12 รายการโดยอัตโนมัติเมื่อเปิดใช้งานครั้งแรก ประกอบด้วย:
- การเดินทางด้วยรถยนต์, รถจักรยานยนต์, และรถตู้
- วัตถุประสงค์หลากหลาย เช่น ไปทำงาน, ซื้อของ, พบแพทย์
- ระยะทางและค่าใช้จ่ายที่หลากหลาย

## Screenshots

| หน้าจอ | รูปภาพ | คำอธิบาย |
|--------|--------|----------|
| **Dashboard** | <img src="./assets/screenshot/home.png" width="200"> | หน้าแรกแสดงสถิติการเดินทาง และเมนูหลัก |
| **เพิ่มการเดินทาง** | <img src="./assets/screenshot/add.png" width="200"> | ฟอร์มเพิ่มข้อมูลการเดินทางใหม่ |
| **รายการการเดินทาง** | <img src="./assets/screenshot/list.png" width="200"> | แสดงรายการการเดินทางทั้งหมด |
| **กรองข้อมูล** | <img src="./assets/screenshot/filter.png" width="200"> | ฟีเจอร์ค้นหาและกรองข้อมูล |

## รายละเอียดหน้าจอ

### 1. Dashboard Screen
- **สถิติหลัก**: จำนวนเที่ยว, ระยะทางรวม, ค่าใช้จ่ายรวม, ค่าเฉลี่ยต่อเที่ยว
- **สถิติตามประเภทรถ**: แสดงจำนวนเที่ยวของแต่ละประเภทรถ
- **เมนูหลัก**: ปุ่มเพิ่มการเดินทางและดูรายการทั้งหมด
- **การออกแบบ**: ใช้ Cards และ Icons เพื่อความสวยงาม

### 2. Add Trip Screen  
- **Date Picker**: เลือกวันที่การเดินทาง
- **Vehicle Selection**: เลือกประเภทรถด้วย ChoiceChips
- **Form Fields**: วัตถุประสงค์, ระยะทาง, ค่าใช้จ่าย, หมายเหตุ
- **Validation**: ตรวจสอบข้อมูลก่อนบันทึก
- **Save Button**: บันทึกข้อมูลและแสดง SnackBar

### 3. Trip List Screen
- **List View**: แสดงรายการการเดินทางแบบ scrollable
- **Trip Cards**: แต่ละรายการแสดงในรูปแบบ Card
- **Dismissible**: รูดซ้ายเพื่อลบพร้อม confirmation dialog
- **Navigation**: กดเพื่อดูรายละเอียดหรือแก้ไข

### 4. Search & Filter
- **Search Bar**: ค้นหาตามวัตถุประสงค์การเดินทาง
- **Filter Chips**: กรองตามประเภทรถ (ทั้งหมด, รถยนต์, รถจักรยานยนต์, ฯลฯ)
- **Clear Filters**: ปุ่มล้างการค้นหาและกรอง
- **Real-time Update**: ผลลัพธ์อัพเดททันทีเมื่อเปลี่ยนแปลง

## UI/UX Features

### Material Design
- ใช้ Material Design Components
- Color scheme สีน้ำเงินเป็นหลัก
- Cards และ Elevation สำหรับ depth
- Icons และ Typography ที่สอดคล้อง

### User Experience
- Navigation ที่เข้าใจง่าย
- Feedback ทันทีด้วย SnackBar
- Loading states ขณะประมวลผล
- Confirmation dialogs สำหรับการลบ

### Responsive Design
- Layout ปรับตามขนาดหน้าจอ
- Touch targets ขนาดเหมาะสม
- Scrollable content สำหรับข้อมูลเยอะ

---

## การใช้งาน

1. เปิดแอปจะเห็น Dashboard พร้อมสถิติ
2. กดปุ่ม "เพิ่มการเดินทาง" เพื่อเพิ่มข้อมูลใหม่
3. กดปุ่ม "ดูรายการทั้งหมด" เพื่อดูและจัดการข้อมูล

