import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/trip_provider.dart';
import '../models/trip_record.dart';

class AddEditTripScreen extends StatefulWidget {
  final int? tripId;

  const AddEditTripScreen({super.key, this.tripId});

  @override
  State<AddEditTripScreen> createState() => _AddEditTripScreenState();
}

class _AddEditTripScreenState extends State<AddEditTripScreen> {
  final _formKey = GlobalKey<FormState>();
  final _purposeController = TextEditingController();
  final _distanceController = TextEditingController();
  final _expenseController = TextEditingController();
  final _notesController = TextEditingController();

  DateTime _selectedDate = DateTime.now();
  int? _selectedVehicleTypeId;
  bool _isLoading = false;
  TripRecord? _existingTrip;

  bool get isEditing => widget.tripId != null;

  @override
  void initState() {
    super.initState();
    if (isEditing) {
      _loadExistingTrip();
    }
  }

  Future<void> _loadExistingTrip() async {
    setState(() => _isLoading = true);

    final tripProvider = context.read<TripProvider>();
    _existingTrip = await tripProvider.getTripById(widget.tripId!);

    if (_existingTrip != null) {
      _purposeController.text = _existingTrip!.purpose;
      _distanceController.text = _existingTrip!.distance.toString();
      _expenseController.text = _existingTrip!.expense.toString();
      _notesController.text = _existingTrip!.notes ?? '';
      _selectedDate = _existingTrip!.date;
      _selectedVehicleTypeId = _existingTrip!.vehicleTypeId;
    }

    setState(() => _isLoading = false);
  }

  @override
  void dispose() {
    _purposeController.dispose();
    _distanceController.dispose();
    _expenseController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _saveTrip() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedVehicleTypeId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('กรุณาเลือกประเภทรถ')));
      return;
    }

    setState(() => _isLoading = true);

    final tripProvider = context.read<TripProvider>();

    final trip = TripRecord(
      id: isEditing ? _existingTrip!.id : null,
      date: _selectedDate,
      distance: double.parse(_distanceController.text),
      purpose: _purposeController.text.trim(),
      expense: double.parse(_expenseController.text),
      vehicleTypeId: _selectedVehicleTypeId!,
      notes: _notesController.text.trim().isEmpty
          ? null
          : _notesController.text.trim(),
      createdAt: isEditing ? _existingTrip!.createdAt : DateTime.now(),
    );

    bool success;
    if (isEditing) {
      success = await tripProvider.updateTrip(trip);
    } else {
      success = await tripProvider.addTrip(trip);
    }

    setState(() => _isLoading = false);

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(isEditing ? 'แก้ไขข้อมูลสำเร็จ' : 'เพิ่มข้อมูลสำเร็จ'),
        ),
      );
      Navigator.pop(context);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isEditing ? 'แก้ไขข้อมูลไม่สำเร็จ' : 'เพิ่มข้อมูลไม่สำเร็จ',
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'แก้ไขการเดินทาง' : 'เพิ่มการเดินทาง'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        actions: [
          if (_isLoading)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
              ),
            )
          else
            IconButton(icon: const Icon(Icons.save), onPressed: _saveTrip),
        ],
      ),
      body: _isLoading && isEditing
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Date Selection
                    Card(
                      child: ListTile(
                        leading: const Icon(Icons.calendar_today),
                        title: const Text('วันที่'),
                        subtitle: Text(
                          DateFormat('dd/MM/yyyy').format(_selectedDate),
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: _selectDate,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Vehicle Type Selection
                    const Text(
                      'ประเภทรถ *',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Consumer<TripProvider>(
                      builder: (context, tripProvider, child) {
                        return Wrap(
                          spacing: 8,
                          children: tripProvider.vehicleTypes.map((
                            vehicleType,
                          ) {
                            final isSelected =
                                _selectedVehicleTypeId == vehicleType.id;
                            return ChoiceChip(
                              label: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(vehicleType.icon),
                                  const SizedBox(width: 4),
                                  Text(vehicleType.name),
                                ],
                              ),
                              selected: isSelected,
                              onSelected: (selected) {
                                setState(() {
                                  _selectedVehicleTypeId = selected
                                      ? vehicleType.id
                                      : null;
                                });
                              },
                            );
                          }).toList(),
                        );
                      },
                    ),
                    const SizedBox(height: 16),

                    // Purpose
                    TextFormField(
                      controller: _purposeController,
                      decoration: const InputDecoration(
                        labelText: 'วัตถุประสงค์การเดินทาง *',
                        hintText: 'เช่น ไปทำงาน, ไปซื้อของ',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'กรุณากรอกวัตถุประสงค์การเดินทาง';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Distance and Expense Row
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _distanceController,
                            decoration: const InputDecoration(
                              labelText: 'ระยะทาง (กม.) *',
                              border: OutlineInputBorder(),
                            ),
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'กรุณากรอกระยะทาง';
                              }
                              final distance = double.tryParse(value);
                              if (distance == null || distance <= 0) {
                                return 'กรุณากรอกระยะทางที่ถูกต้อง';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: TextFormField(
                            controller: _expenseController,
                            decoration: const InputDecoration(
                              labelText: 'ค่าใช้จ่าย (บาท) *',
                              border: OutlineInputBorder(),
                            ),
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'กรุณากรอกค่าใช้จ่าย';
                              }
                              final expense = double.tryParse(value);
                              if (expense == null || expense < 0) {
                                return 'กรุณากรอกค่าใช้จ่ายที่ถูกต้อง';
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Notes
                    TextFormField(
                      controller: _notesController,
                      decoration: const InputDecoration(
                        labelText: 'หมายเหตุ',
                        hintText: 'ข้อมูลเพิ่มเติม (ไม่บังคับ)',
                        border: OutlineInputBorder(),
                      ),
                      maxLines: 3,
                    ),
                    const SizedBox(height: 24),

                    // Save Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _saveTrip,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(
                            context,
                          ).colorScheme.primary,
                          foregroundColor: Theme.of(
                            context,
                          ).colorScheme.onPrimary,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Colors.white,
                                  ),
                                ),
                              )
                            : Text(
                                isEditing
                                    ? 'บันทึกการแก้ไข'
                                    : 'เพิ่มการเดินทาง',
                                style: const TextStyle(fontSize: 16),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
