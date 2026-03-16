import 'package:flutter/material.dart';
import '../models/trip_record.dart';
import '../models/vehicle_type.dart';
import '../services/database_service.dart';
import '../services/sample_data_service.dart';

class TripProvider with ChangeNotifier {
  List<TripRecord> _trips = [];
  List<VehicleType> _vehicleTypes = [];
  Map<String, dynamic> _dashboardStats = {};
  bool _isLoading = false;
  String _searchQuery = '';
  int? _selectedVehicleTypeId;

  // Getters
  List<TripRecord> get trips => _trips;
  List<VehicleType> get vehicleTypes => _vehicleTypes;
  Map<String, dynamic> get dashboardStats => _dashboardStats;
  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;
  int? get selectedVehicleTypeId => _selectedVehicleTypeId;

  // Initialize data
  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    try {
      await loadVehicleTypes();
      await SampleDataService.insertSampleData(); // Add sample data
      await loadTrips();
      await loadDashboardStats();
    } catch (e) {
      debugPrint('Error initializing data: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Load vehicle types
  Future<void> loadVehicleTypes() async {
    try {
      _vehicleTypes = await DatabaseService.getVehicleTypes();
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading vehicle types: $e');
    }
  }

  // Load trips with filters
  Future<void> loadTrips() async {
    try {
      _trips = await DatabaseService.getTripRecords(
        searchQuery: _searchQuery.isEmpty ? null : _searchQuery,
        vehicleTypeId: _selectedVehicleTypeId,
      );
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading trips: $e');
    }
  }

  // Load dashboard statistics
  Future<void> loadDashboardStats() async {
    try {
      _dashboardStats = await DatabaseService.getDashboardStats();
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading dashboard stats: $e');
    }
  }

  // Add trip
  Future<bool> addTrip(TripRecord trip) async {
    try {
      await DatabaseService.insertTripRecord(trip);
      await loadTrips();
      await loadDashboardStats();
      return true;
    } catch (e) {
      debugPrint('Error adding trip: $e');
      return false;
    }
  }

  // Update trip
  Future<bool> updateTrip(TripRecord trip) async {
    try {
      await DatabaseService.updateTripRecord(trip);
      await loadTrips();
      await loadDashboardStats();
      return true;
    } catch (e) {
      debugPrint('Error updating trip: $e');
      return false;
    }
  }

  // Delete trip
  Future<bool> deleteTrip(int id) async {
    try {
      await DatabaseService.deleteTripRecord(id);
      await loadTrips();
      await loadDashboardStats();
      return true;
    } catch (e) {
      debugPrint('Error deleting trip: $e');
      return false;
    }
  }

  // Get trip by ID
  Future<TripRecord?> getTripById(int id) async {
    try {
      return await DatabaseService.getTripRecordById(id);
    } catch (e) {
      debugPrint('Error getting trip by ID: $e');
      return null;
    }
  }

  // Get vehicle type by ID
  VehicleType? getVehicleTypeById(int id) {
    try {
      return _vehicleTypes.firstWhere((type) => type.id == id);
    } catch (e) {
      return null;
    }
  }

  // Search trips
  void searchTrips(String query) {
    _searchQuery = query;
    loadTrips();
  }

  // Filter by vehicle type
  void filterByVehicleType(int? vehicleTypeId) {
    _selectedVehicleTypeId = vehicleTypeId;
    loadTrips();
  }

  // Clear filters
  void clearFilters() {
    _searchQuery = '';
    _selectedVehicleTypeId = null;
    loadTrips();
  }
}
