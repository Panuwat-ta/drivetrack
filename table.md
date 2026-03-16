# Database Schema - DriveTrack

## ER Diagram

```mermaid
erDiagram
    VEHICLE_TYPES {
        int id PK "Primary Key, Auto Increment"
        string name "ชื่อประเภทรถ"
        string icon "ไอคอน emoji"
    }
    
    TRIP_RECORDS {
        int id PK "Primary Key, Auto Increment"
        int date "วันที่เดินทาง (timestamp)"
        real distance "ระยะทาง (กิโลเมตร)"
        string purpose "วัตถุประสงค์การเดินทาง"
        real expense "ค่าใช้จ่าย (บาท)"
        int vehicle_type_id FK "Foreign Key to VEHICLE_TYPES"
        string notes "หมายเหตุ (optional)"
        int created_at "วันที่สร้างข้อมูล (timestamp)"
    }
    
    VEHICLE_TYPES ||--o{ TRIP_RECORDS : "has many"
```

## Table Structures

### 1. VEHICLE_TYPES Table
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | INTEGER | PRIMARY KEY, AUTOINCREMENT | รหัสประเภทรถ |
| name | TEXT | NOT NULL | ชื่อประเภทรถ (เช่น รถยนต์, รถจักรยานยนต์) |
| icon | TEXT | NOT NULL | ไอคอน emoji สำหรับแสดงผล |

**ข้อมูลเริ่มต้น:**
- รถยนต์ 🚗
- รถจักรยานยนต์ 🏍️
- รถบรรทุก 🚚
- รถตู้ 🚐

### 2. TRIP_RECORDS Table
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | INTEGER | PRIMARY KEY, AUTOINCREMENT | รหัสการเดินทาง |
| date | INTEGER | NOT NULL | วันที่เดินทาง (millisecondsSinceEpoch) |
| distance | REAL | NOT NULL | ระยะทาง (กิโลเมตร) |
| purpose | TEXT | NOT NULL | วัตถุประสงค์การเดินทาง |
| expense | REAL | NOT NULL | ค่าใช้จ่าย (บาท) |
| vehicle_type_id | INTEGER | NOT NULL, FK | รหัสประเภทรถ (อ้างอิง VEHICLE_TYPES.id) |
| notes | TEXT | NULL | หมายเหตุเพิ่มเติม |
| created_at | INTEGER | NOT NULL | วันที่สร้างข้อมูล (millisecondsSinceEpoch) |

## Relationships

### One-to-Many Relationship
- **VEHICLE_TYPES (1) → TRIP_RECORDS (M)**
  - หนึ่งประเภทรถสามารถมีหลายการเดินทาง
  - การเดินทางแต่ละครั้งต้องระบุประเภทรถเพียงหนึ่งประเภท
  - Foreign Key: `trip_records.vehicle_type_id` → `vehicle_types.id`

## SQL Create Statements

```sql
-- สร้างตาราง vehicle_types
CREATE TABLE vehicle_types (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    icon TEXT NOT NULL
);

-- สร้างตาราง trip_records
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

-- เพิ่มข้อมูลประเภทรถเริ่มต้น
INSERT INTO vehicle_types (name, icon) VALUES 
    ('รถยนต์', '🚗'),
    ('รถจักรยานยนต์', '🏍️'),
    ('รถบรรทุก', '🚚'),
    ('รถตู้', '🚐');
```

## Sample Data

### VEHICLE_TYPES
| id | name | icon |
|----|------|------|
| 1 | รถยนต์ | 🚗 |
| 2 | รถจักรยานยนต์ | 🏍️ |
| 3 | รถบรรทุก | 🚚 |
| 4 | รถตู้ | 🚐 |

### TRIP_RECORDS (ตัวอย่าง)
| id | date | distance | purpose | expense | vehicle_type_id | notes |
|----|------|----------|---------|---------|-----------------|-------|
| 1 | 2026-03-15 | 25.5 | ไปทำงาน | 120.0 | 1 | เส้นทางปกติ |
| 2 | 2026-03-14 | 15.2 | ไปซื้อของ | 80.0 | 2 | ไปตลาดสดเช้า |
| 3 | 2026-03-13 | 45.0 | ไปพบแพทย์ | 200.0 | 1 | ตรวจสุขภาพประจำปี |

## Database Queries Examples

### ดึงข้อมูลการเดินทางพร้อมประเภทรถ
```sql
SELECT 
    tr.id,
    tr.date,
    tr.distance,
    tr.purpose,
    tr.expense,
    tr.notes,
    vt.name as vehicle_name,
    vt.icon as vehicle_icon
FROM trip_records tr
JOIN vehicle_types vt ON tr.vehicle_type_id = vt.id
ORDER BY tr.date DESC;
```

### สถิติตามประเภทรถ
```sql
SELECT 
    vt.name,
    vt.icon,
    COUNT(tr.id) as trip_count,
    SUM(tr.distance) as total_distance,
    SUM(tr.expense) as total_expense
FROM vehicle_types vt
LEFT JOIN trip_records tr ON vt.id = tr.vehicle_type_id
GROUP BY vt.id, vt.name, vt.icon;
```

### ค้นหาการเดินทาง
```sql
SELECT * FROM trip_records 
WHERE purpose LIKE '%ทำงาน%'
AND vehicle_type_id = 1
ORDER BY date DESC;
```

---

**หมายเหตุ:** ฐานข้อมูลใช้ SQLite ซึ่งเก็บวันที่เป็น INTEGER (millisecondsSinceEpoch) เพื่อความสะดวกในการจัดการวันที่ใน Flutter