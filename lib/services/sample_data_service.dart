import '../models/trip_record.dart';
import 'database_service.dart';

class SampleDataService {
  static Future<void> insertSampleData() async {
    // Check if data already exists
    final existingTrips = await DatabaseService.getTripRecords();
    if (existingTrips.isNotEmpty) {
      return; // Data already exists
    }

    // Sample trip data
    final sampleTrips = [
      TripRecord(
        date: DateTime.now().subtract(const Duration(days: 1)),
        distance: 25.5,
        purpose: 'ไปทำงาน',
        expense: 120.0,
        vehicleTypeId: 1, // รถยนต์
        notes: 'เส้นทางปกติ ไม่มีการจราจรติดขัด',
      ),
      TripRecord(
        date: DateTime.now().subtract(const Duration(days: 2)),
        distance: 15.2,
        purpose: 'ไปซื้อของ',
        expense: 80.0,
        vehicleTypeId: 2, // รถจักรยานยนต์
        notes: 'ไปตลาดสดเช้า',
      ),
      TripRecord(
        date: DateTime.now().subtract(const Duration(days: 3)),
        distance: 45.0,
        purpose: 'ไปพบแพทย์',
        expense: 200.0,
        vehicleTypeId: 1, // รถยนต์
        notes: 'นัดหมายตรวจสุขภาพประจำปี',
      ),
      TripRecord(
        date: DateTime.now().subtract(const Duration(days: 4)),
        distance: 8.5,
        purpose: 'ไปธนาคาร',
        expense: 45.0,
        vehicleTypeId: 2, // รถจักรยานยนต์
        notes: 'ทำธุรกรรมการเงิน',
      ),
      TripRecord(
        date: DateTime.now().subtract(const Duration(days: 5)),
        distance: 32.0,
        purpose: 'ไปเยี่ยมญาติ',
        expense: 150.0,
        vehicleTypeId: 1, // รถยนต์
        notes: 'ไปบ้านคุณยาย',
      ),
      TripRecord(
        date: DateTime.now().subtract(const Duration(days: 6)),
        distance: 12.3,
        purpose: 'ไปร้านอาหาร',
        expense: 65.0,
        vehicleTypeId: 2, // รถจักรยานยนต์
        notes: 'ไปกินข้าวกับเพื่อน',
      ),
      TripRecord(
        date: DateTime.now().subtract(const Duration(days: 7)),
        distance: 55.0,
        purpose: 'ไปสนามบิน',
        expense: 280.0,
        vehicleTypeId: 3, // รถตู้
        notes: 'ไปส่งเพื่อนที่สนามบิน',
      ),
      TripRecord(
        date: DateTime.now().subtract(const Duration(days: 8)),
        distance: 18.7,
        purpose: 'ไปออกกำลังกาย',
        expense: 95.0,
        vehicleTypeId: 1, // รถยนต์
        notes: 'ไปฟิตเนส',
      ),
      TripRecord(
        date: DateTime.now().subtract(const Duration(days: 9)),
        distance: 22.1,
        purpose: 'ไปทำงาน',
        expense: 110.0,
        vehicleTypeId: 2, // รถจักรยานยนต์
        notes: 'วันเสาร์ต้องไปทำงานล่วงเวลา',
      ),
      TripRecord(
        date: DateTime.now().subtract(const Duration(days: 10)),
        distance: 35.8,
        purpose: 'ไปห้างสรรพสินค้า',
        expense: 175.0,
        vehicleTypeId: 1, // รถยนต์
        notes: 'ไปซื้อของใช้ในบ้าน',
      ),
      TripRecord(
        date: DateTime.now().subtract(const Duration(days: 11)),
        distance: 28.4,
        purpose: 'ไปโรงเรียน',
        expense: 140.0,
        vehicleTypeId: 1, // รถยนต์
        notes: 'ไปรับลูกจากโรงเรียน',
      ),
      TripRecord(
        date: DateTime.now().subtract(const Duration(days: 12)),
        distance: 14.6,
        purpose: 'ไปซ่อมรถ',
        expense: 75.0,
        vehicleTypeId: 2, // รถจักรยานยนต์
        notes: 'ไปเซอร์วิสรถ',
      ),
    ];

    // Insert sample data
    for (final trip in sampleTrips) {
      await DatabaseService.insertTripRecord(trip);
    }
  }
}
