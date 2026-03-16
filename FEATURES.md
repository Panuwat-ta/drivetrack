# DriveTrack - รายการฟีเจอร์ที่สมบูรณ์

## ✅ ฟีเจอร์บังคับตามข้อกำหนด

### 1. CRUD Operations
- ✅ **Create**: เพิ่มข้อมูลการเดินทางใหม่
- ✅ **Read**: แสดงรายการการเดินทางทั้งหมด
- ✅ **Update**: แก้ไขข้อมูลการเดินทางที่มีอยู่
- ✅ **Delete**: ลบข้อมูลการเดินทาง

### 2. ค้นหาและกรอง
- ✅ **ค้นหา**: ค้นหาตามวัตถุประสงค์การเดินทาง
- ✅ **กรองตามประเภทรถ**: กรองข้อมูลตามประเภทรถที่เลือก

### 3. Dashboard (สรุปผล)
- ✅ **จำนวนเที่ยวทั้งหมด**
- ✅ **ระยะทางรวม**
- ✅ **ค่าใช้จ่ายรวม**
- ✅ **ค่าเฉลี่ยต่อเที่ยว**
- ✅ **สถิติตามประเภทรถ**

### 4. เทคโนโลยีที่ใช้
- ✅ **Flutter**: Framework หลัก
- ✅ **Provider**: State management
- ✅ **SQLite (sqflite)**: Local database
- ✅ **โครงสร้างโปรเจคแยกชัดเจน**: models, providers, services, screens

### 5. ความสามารถขั้นต่ำ
- ✅ **แสดงรายการข้อมูล**: หน้า Trip List
- ✅ **เพิ่มข้อมูล**: หน้า Add Trip
- ✅ **แก้ไขข้อมูล**: หน้า Edit Trip
- ✅ **ลบข้อมูล**: Dismissible + Dialog ยืนยัน
- ✅ **ค้นหา/กรอง**: Search bar + Filter chips
- ✅ **หน้าสรุปผล**: Dashboard
- ✅ **Provider integration**: เชื่อมต่อ UI กับ Database
- ✅ **Local Database**: SQLite พร้อม 2 ตาราง
- ✅ **Form validation**: ตรวจสอบข้อมูลในฟอร์ม
- ✅ **UI ใช้งานได้จริง**: Material Design

### 6. หน้าจอตามข้อกำหนด (อย่างน้อย 4 หน้า)
1. ✅ **Dashboard Screen**: Home/Dashboard
2. ✅ **Trip List Screen**: List Screen
3. ✅ **Add/Edit Trip Screen**: Add/Edit Form Screen
4. ✅ **Trip Detail Screen**: Detail Screen

## ✅ ฟีเจอร์เสริม (+คะแนน)

### 1. UI/UX Enhancements
- ✅ **DatePicker**: เลือกวันที่การเดินทาง
- ✅ **Choice Chips**: เลือกประเภทรถ
- ✅ **Dismissible**: รูดเพื่อลบข้อมูล
- ✅ **Dialog ยืนยัน**: ยืนยันก่อนลบข้อมูล
- ✅ **ธีมสว่างและธีมมืด**: รองรับธีมตามระบบอัตโนมัติ

### 2. Data Management
- ✅ **ข้อมูลตัวอย่าง**: 12+ รายการ
- ✅ **Validation**: ตรวจสอบข้อมูลครบถ้วน
- ✅ **SnackBar**: แจ้งเตือนเมื่อดำเนินการสำเร็จ

### 3. Database Design
- ✅ **2 ตาราง**: vehicle_types และ trip_records
- ✅ **Foreign Key**: เชื่อมโยงตาราง
- ✅ **Default Data**: ประเภทรถเริ่มต้น

## 📊 ข้อมูลที่เก็บ (ตามโจทย์)

### ข้อมูลหลัก
- ✅ **วันที่**: DateTime picker
- ✅ **ระยะทาง**: Double (กิโลเมตร)
- ✅ **วัตถุประสงค์การเดินทาง**: String
- ✅ **ค่าใช้จ่าย**: Double (บาท)
- ✅ **ประเภทรถ**: Foreign key to vehicle_types
- ✅ **หมายเหตุ**: String (optional)

### ข้อมูลเพิ่มเติม
- ✅ **วันที่สร้าง**: Timestamp
- ✅ **ค่าใช้จ่ายต่อกิโลเมตร**: คำนวณอัตโนมัติ

## 🚀 วิธีการรัน

```bash
# ติดตั้ง dependencies
flutter pub get

# รันแอป
flutter run

# สร้าง APK
flutter build apk --release
```

## 📱 ภาพหน้าจอ

| หน้าจอ | รูปภาพ | คำอธิบาย |
|--------|--------|----------|
| **Dashboard** | <img src="./assets/screenshot/home.png" width="200"> | หน้าแรกแสดงสถิติการเดินทาง และเมนูหลัก |
| **เพิ่มการเดินทาง** | <img src="./assets/screenshot/add.png" width="200"> | ฟอร์มเพิ่มข้อมูลการเดินทางใหม่ |
| **รายการการเดินทาง** | <img src="./assets/screenshot/list.png" width="200"> | แสดงรายการการเดินทางทั้งหมด |
| **กรองข้อมูล** | <img src="./assets/screenshot/filter.png" width="200"> | ฟีเจอร์ค้นหาและกรองข้อมูล |

แอปประกอบด้วย 4 หน้าจอหลัก:
1. **Dashboard**: แสดงสถิติและเมนูหลัก
2. **Trip List**: รายการการเดินทางพร้อมค้นหาและกรอง
3. **Add/Edit Trip**: ฟอร์มเพิ่ม/แก้ไขข้อมูล
4. **Trip Detail**: รายละเอียดการเดินทาง

---
