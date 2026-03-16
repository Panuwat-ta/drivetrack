# การเปลี่ยน Package Name - DriveTrack

## ข้อมูลการเปลี่ยนแปลง

### Package Name เดิม
```
com.example.drivetrack
```

### Package Name ใหม่
```
com.panuwat.drivetrack
```

## ไฟล์ที่แก้ไข

### 1. android/app/build.gradle.kts
```kotlin
android {
    namespace = "com.panuwat.drivetrack"  // เปลี่ยนจาก com.example.drivetrack
    // ...
    defaultConfig {
        applicationId = "com.panuwat.drivetrack"  // เปลี่ยนจาก com.example.drivetrack
        // ...
    }
}
```

### 2. android/app/src/main/AndroidManifest.xml
```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    package="com.panuwat.drivetrack">  <!-- เปลี่ยนจาก com.example.drivetrack -->
```

### 3. MainActivity.kt
**ตำแหน่งเดิม:**
```
android/app/src/main/kotlin/com/example/drivetrack/MainActivity.kt
```

**ตำแหน่งใหม่:**
```
android/app/src/main/kotlin/com/panuwat/drivetrack/MainActivity.kt
```

**เนื้อหาไฟล์:**
```kotlin
package com.panuwat.drivetrack  // เปลี่ยนจาก com.example.drivetrack

import io.flutter.embedding.android.FlutterActivity

class MainActivity : FlutterActivity()
```

## ขั้นตอนการเปลี่ยนแปลง

### 1. อัพเดท Configuration Files
- ✅ แก้ไข `namespace` ใน build.gradle.kts
- ✅ แก้ไข `applicationId` ใน build.gradle.kts  
- ✅ แก้ไข `package` ใน AndroidManifest.xml

### 2. ย้าย MainActivity
- ✅ สร้างโฟลเดอร์ใหม่: `com/panuwat/drivetrack/`
- ✅ สร้าง MainActivity.kt ใหม่ด้วย package ที่ถูกต้อง
- ✅ ลบโฟลเดอร์เก่า: `com/example/`

### 3. Clean และ Rebuild
- ✅ รัน `flutter clean`
- ✅ รัน `flutter pub get`

## การตรวจสอบ

### ตรวจสอบ Package Name ตรงกันทุกที่:
- ✅ `build.gradle.kts` → `namespace = "com.panuwat.drivetrack"`
- ✅ `build.gradle.kts` → `applicationId = "com.panuwat.drivetrack"`
- ✅ `AndroidManifest.xml` → `package="com.panuwat.drivetrack"`
- ✅ `MainActivity.kt` → `package com.panuwat.drivetrack`
- ✅ โฟลเดอร์ → `kotlin/com/panuwat/drivetrack/`


### 📱 APK Information
- **Package Name:** com.panuwat.drivetrack
- **App Name:** DriveTrack
- **Version:** 1.0.0+1

## คำสั่งทดสอบ

```bash
# ทดสอบการ build
flutter build apk --debug

# ทดสอบการรัน
flutter run

# ตรวจสอบ package name ใน APK
aapt dump badging build/app/outputs/flutter-apk/app-debug.apk | grep package
```
