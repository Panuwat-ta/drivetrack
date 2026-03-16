# DriveTrack - คำอธิบายการออกแบบและพัฒนาแอป

## ภาพรวมโปรเจค

**DriveTrack** เป็นแอปพลิเคชันมือถือสำหรับบันทึกการใช้รถ พัฒนาด้วย Flutter โดยใช้ Provider สำหรับ State Management และ SQLite สำหรับจัดเก็บข้อมูลภายในเครื่อง

---

## 1. Relational Schema Diagram

### 1.1 ER Diagram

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

### 1.2 Relational Schema

#### Table: VEHICLE_TYPES
```sql
CREATE TABLE vehicle_types (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    icon TEXT NOT NULL
);
```

#### Table: TRIP_RECORDS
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

### 1.3 ความสัมพันธ์ (Relationships)

- **One-to-Many**: `VEHICLE_TYPES (1) → TRIP_RECORDS (M)`
  - หนึ่งประเภทรถสามารถมีหลายการเดินทาง
  - การเดินทางแต่ละครั้งต้องระบุประเภทรถเพียงหนึ่งประเภท
  - **Foreign Key**: `trip_records.vehicle_type_id` → `vehicle_types.id`

### 1.4 Data Integrity Rules

- **Primary Keys**: ทุกตารางมี `id` เป็น Primary Key แบบ Auto Increment
- **Foreign Key Constraint**: `vehicle_type_id` ต้องอ้างอิงไปยัง `vehicle_types.id` ที่มีอยู่จริง
- **NOT NULL Constraints**: ฟิลด์สำคัญไม่สามารถเป็น NULL ได้
- **Data Types**: ใช้ INTEGER สำหรับ timestamp, REAL สำหรับตัวเลขทศนิยม

---

## 2. การออกแบบ Architecture

### 2.1 Project Structure

```
lib/
├── main.dart                    # Entry point
├── models/                      # Data Models (Entity Layer)
│   ├── trip_record.dart        # Trip Record Entity
│   └── vehicle_type.dart       # Vehicle Type Entity
├── providers/                   # State Management (Business Logic Layer)
│   └── trip_provider.dart      # Trip Provider (ChangeNotifier)
├── services/                    # Data Access Layer
│   ├── database_service.dart   # SQLite Database Operations
│   └── sample_data_service.dart # Sample Data Generation
└── screens/                     # Presentation Layer (UI)
    ├── dashboard_screen.dart    # Dashboard/Home Screen
    ├── trip_list_screen.dart    # Trip List Screen
    ├── add_edit_trip_screen.dart # Add/Edit Form Screen
    └── trip_detail_screen.dart  # Trip Detail Screen
```

### 2.2 Architecture Pattern: MVVM + Repository

```mermaid
graph TB
    A[UI Layer - Screens] --> B[Business Logic - Provider]
    B --> C[Data Access - Services]
    C --> D[Data Storage - SQLite]
    
    A1[Dashboard Screen] --> B
    A2[List Screen] --> B
    A3[Form Screen] --> B
    A4[Detail Screen] --> B
    
    B --> C1[Database Service]
    B --> C2[Sample Data Service]
    
    C1 --> D1[vehicle_types table]
    C1 --> D2[trip_records table]
```

### 2.3 State Management Flow

```mermaid
sequenceDiagram
    participant UI as UI Screen
    participant P as TripProvider
    participant DB as DatabaseService
    participant SQLite as SQLite DB
    
    UI->>P: User Action (e.g., Add Trip)
    P->>P: Update Loading State
    P->>UI: notifyListeners()
    P->>DB: Database Operation
    DB->>SQLite: SQL Query
    SQLite-->>DB: Result
    DB-->>P: Data/Success
    P->>P: Update State
    P->>UI: notifyListeners()
    UI->>UI: Rebuild UI
```

---

## 3. การออกแบบ UI/UX

### 3.1 Design System

#### Color Scheme
- **Primary Color**: Blue[600] (#1976D2)
- **Secondary Colors**: Green, Orange, Purple (สำหรับสถิติ)
- **Background**: White, Grey[100] (สำหรับ sections)
- **Text**: Black, Grey[600] (สำหรับ secondary text)

#### Typography
- **Headers**: FontWeight.bold, Size 18-20
- **Body Text**: FontWeight.normal, Size 14-16
- **Captions**: FontWeight.normal, Size 12, Grey[600]

#### Components
- **Cards**: Material Design Cards with elevation
- **Buttons**: ElevatedButton with rounded corners
- **Forms**: OutlineInputBorder with validation
- **Icons**: Material Icons + Emoji for vehicle types

### 3.2 Screen Layout Design

#### 3.2.1 Dashboard Screen Layout

```
┌─────────────────────────────────┐
│          App Bar                │
│      "DriveTrack Dashboard"     │
├─────────────────────────────────┤
│  ┌─────────┐  ┌─────────────┐   │
│  │จำนวนเที่ยว│  │ระยะทางรวม   │   │
│  │   [N]   │  │  [N] กม.   │   │
│  └─────────┘  └─────────────┘   │
│  ┌─────────┐  ┌─────────────┐   │
│  │ค่าใช้จ่าย│  │ค่าเฉลี่ย/เที่ยว│   │
│  │ ฿[N]    │  │   ฿[N]     │   │
│  └─────────┘  └─────────────┘   │
├─────────────────────────────────┤
│        สถิติตามประเภทรถ          │
│  🚗 รถยนต์        [N] เที่ยว    │
│  🏍️ รถจักรยานยนต์  [N] เที่ยว    │
├─────────────────────────────────┤
│           เมนูหลัก              │
│  ┌─────────┐  ┌─────────────┐   │
│  │เพิ่มการ   │  │ดูรายการ      │   │
│  │เดินทาง   │  │ทั้งหมด      │   │
│  └─────────┘  └─────────────┘   │
└─────────────────────────────────┘
```

#### 3.2.2 Trip List Screen Layout

```
┌─────────────────────────────────┐
│     App Bar + Add Button       │
├─────────────────────────────────┤
│  Search: [_______________] [X]  │
│  Filters: [ทั้งหมด][🚗][🏍️]     │
├─────────────────────────────────┤
│  ┌─────────────────────────────┐ │
│  │ 🚗  ไปทำงาน                 │ │
│  │     15/03/2026              │ │
│  │     25.5 กม. • ฿120.00      │ │
│  └─────────────────────────────┘ │
│  ┌─────────────────────────────┐ │
│  │ 🏍️  ไปซื้อของ               │ │
│  │     14/03/2026              │ │
│  │     15.2 กม. • ฿80.00       │ │
│  └─────────────────────────────┘ │
│  ...                           │
└─────────────────────────────────┘
```

#### 3.2.3 Add/Edit Form Layout

```
┌─────────────────────────────────┐
│    App Bar + Save Button       │
├─────────────────────────────────┤
│  📅 วันที่: 16/03/2026          │
├─────────────────────────────────┤
│  ประเภทรถ *                     │
│  [🚗 รถยนต์] [🏍️ รถจักรยานยนต์]  │
├─────────────────────────────────┤
│  วัตถุประสงค์ *                  │
│  [_________________________]   │
├─────────────────────────────────┤
│  ระยะทาง (กม.) *  ค่าใช้จ่าย *   │
│  [_________]     [_________]    │
├─────────────────────────────────┤
│  หมายเหตุ                       │
│  [_________________________]   │
│  [_________________________]   │
│  [_________________________]   │
├─────────────────────────────────┤
│     [บันทึกการเดินทาง]           │
└─────────────────────────────────┘
```

### 3.3 Navigation Flow

```mermaid
graph TD
    A[Dashboard Screen] --> B[Trip List Screen]
    A --> C[Add Trip Screen]
    B --> C
    B --> D[Trip Detail Screen]
    B --> E[Edit Trip Screen]
    D --> E
    C --> A
    E --> B
    D --> B
```

---

## 4. การเชื่อมโยงและ Data Flow

### 4.1 Provider Pattern Implementation

#### TripProvider (ChangeNotifier)
```dart
class TripProvider with ChangeNotifier {
  // State Variables
  List<TripRecord> _trips = [];
  List<VehicleType> _vehicleTypes = [];
  Map<String, dynamic> _dashboardStats = {};
  bool _isLoading = false;
  
  // Getters
  List<TripRecord> get trips => _trips;
  // ...
  
  // Methods
  Future<void> loadTrips() async {
    // Load data from database
    notifyListeners(); // Notify UI to rebuild
  }
}
```

#### Consumer Widget Usage
```dart
Consumer<TripProvider>(
  builder: (context, tripProvider, child) {
    return ListView.builder(
      itemCount: tripProvider.trips.length,
      itemBuilder: (context, index) {
        // Build trip item
      },
    );
  },
)
```

### 4.2 Database Operations Flow

#### CRUD Operations
```mermaid
graph LR
    A[UI Action] --> B[Provider Method]
    B --> C[Database Service]
    C --> D[SQLite Query]
    D --> E[Result]
    E --> F[Update Provider State]
    F --> G[Notify Listeners]
    G --> H[UI Rebuild]
```

#### Example: Add Trip Flow
1. **User Input**: กรอกข้อมูลในฟอร์ม
2. **Validation**: ตรวจสอบข้อมูลในฟอร์ม
3. **Provider Call**: `tripProvider.addTrip(trip)`
4. **Database Insert**: `DatabaseService.insertTripRecord(trip)`
5. **Reload Data**: `loadTrips()` และ `loadDashboardStats()`
6. **UI Update**: `notifyListeners()` → UI rebuild
7. **Navigation**: กลับไปหน้าก่อนหน้า
8. **Feedback**: แสดง SnackBar แจ้งผลลัพธ์

### 4.3 Search and Filter Implementation

#### Search Flow
```dart
// User types in search box
onChanged: (query) {
  context.read<TripProvider>().searchTrips(query);
}

// Provider updates filter and reloads data
void searchTrips(String query) {
  _searchQuery = query;
  loadTrips(); // Reload with filter
}

// Database query with WHERE clause
WHERE purpose LIKE '%$searchQuery%'
```

#### Filter Flow
```dart
// User selects vehicle type filter
onSelected: (vehicleTypeId) {
  tripProvider.filterByVehicleType(vehicleTypeId);
}

// Database query with additional WHERE clause
WHERE vehicle_type_id = $vehicleTypeId
```

---

## 5. การออกแบบ Database

### 5.1 Database Design Principles

#### Normalization
- **1NF**: ทุก column มีค่าเดียว (atomic values)
- **2NF**: ไม่มี partial dependency
- **3NF**: ไม่มี transitive dependency

#### Data Integrity
- **Entity Integrity**: Primary Key ไม่เป็น NULL
- **Referential Integrity**: Foreign Key ต้องอ้างอิงค่าที่มีอยู่
- **Domain Integrity**: ข้อมูลต้องอยู่ในรูปแบบที่ถูกต้อง

### 5.2 Query Optimization

#### Indexing Strategy
```sql
-- Primary Keys (automatic indexing)
CREATE INDEX idx_trip_records_date ON trip_records(date);
CREATE INDEX idx_trip_records_vehicle_type ON trip_records(vehicle_type_id);
```

#### Efficient Queries
```sql
-- Dashboard statistics (single query)
SELECT 
  COUNT(*) as total_trips,
  SUM(distance) as total_distance,
  SUM(expense) as total_expense
FROM trip_records;

-- Join query for trip list with vehicle info
SELECT tr.*, vt.name, vt.icon
FROM trip_records tr
JOIN vehicle_types vt ON tr.vehicle_type_id = vt.id
ORDER BY tr.date DESC;
```

---

## 6. การจัดการ State และ Performance

### 6.1 State Management Strategy

#### Local State vs Global State
- **Local State**: Form inputs, loading states ของหน้าเดียว
- **Global State**: Trip data, vehicle types, dashboard stats

#### Memory Management
- ใช้ `dispose()` สำหรับ TextEditingController
- ใช้ `mounted` check ก่อน `setState()`
- Lazy loading สำหรับข้อมูลขนาดใหญ่

### 6.2 Performance Optimizations

#### UI Performance
- ใช้ `const` constructors เมื่อเป็นไปได้
- ใช้ `ListView.builder` สำหรับรายการยาว
- ใช้ `Consumer` แทน `Provider.of` เพื่อ selective rebuild

#### Database Performance
- ใช้ prepared statements
- Batch operations สำหรับ multiple inserts
- Connection pooling (handled by sqflite)

---

## 7. Error Handling และ User Experience

### 7.1 Error Handling Strategy

#### Database Errors
```dart
try {
  await DatabaseService.insertTripRecord(trip);
  return true;
} catch (e) {
  debugPrint('Error adding trip: $e');
  return false;
}
```

#### UI Error Feedback
- **SnackBar**: สำหรับ success/error messages
- **Dialog**: สำหรับ confirmation actions
- **Loading States**: แสดง CircularProgressIndicator

### 7.2 User Experience Features

#### Form Validation
- Real-time validation
- Clear error messages
- Required field indicators (*)

#### Navigation
- Intuitive back navigation
- Consistent app bar design
- Clear action buttons

#### Data Presentation
- Formatted numbers (currency, distance)
- Localized date formats
- Meaningful icons and colors

---

## 8. Testing Strategy

### 8.1 Unit Testing
- Model classes (toMap, fromMap)
- Database operations
- Provider methods

### 8.2 Widget Testing
- Screen rendering
- User interactions
- Navigation flows

### 8.3 Integration Testing
- End-to-end user flows
- Database integration
- State management integration

---

## 9. Future Enhancements

### 9.1 Potential Features
- **Export Data**: CSV, PDF reports
- **Charts**: Visual statistics
- **Backup/Restore**: Cloud sync
- **Categories**: Custom trip categories
- **Reminders**: Maintenance reminders

### 9.2 Technical Improvements
- **Offline Support**: Better offline handling
- **Performance**: Pagination for large datasets
- **Security**: Data encryption
- **Accessibility**: Screen reader support

---

## สรุป

แอป DriveTrack ได้รับการออกแบบด้วยหลักการ Clean Architecture โดยแยกชั้นการทำงานอย่างชัดเจน ใช้ Provider pattern สำหรับ state management และ SQLite สำหรับจัดเก็บข้อมูล การออกแบบ UI เน้นความเรียบง่ายและใช้งานง่าย พร้อมทั้งมีการจัดการ error และ user feedback ที่ดี ทำให้แอปมีประสิทธิภาพและประสบการณ์ผู้ใช้ที่ดี