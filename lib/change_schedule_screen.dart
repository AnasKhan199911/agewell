import 'package:flutter/material.dart';

class ChangeScheduleScreen extends StatefulWidget {
  const ChangeScheduleScreen({super.key});

  @override
  State<ChangeScheduleScreen> createState() => _ChangeScheduleScreenState();
}

class _ChangeScheduleScreenState extends State<ChangeScheduleScreen> {
  final _medicineNameController = TextEditingController(text: 'Gabapentin');
  final _dosageController = TextEditingController(text: '300 mg');
  final _frequencyController = TextEditingController(text: '3 times daily');
  final _timesController = TextEditingController(text: '9 AM, 3 PM & 9 PM');
  final _totalDurationController = TextEditingController(text: '8 weeks');
  final _weeksRemainingController = TextEditingController(text: '6 weeks left');
  final _startDateController = TextEditingController(text: 'January 1, 2024');
  final _endDateController = TextEditingController(text: 'February 26, 2024');

  @override
  void dispose() {
    _medicineNameController.dispose();
    _dosageController.dispose();
    _frequencyController.dispose();
    _timesController.dispose();
    _totalDurationController.dispose();
    _weeksRemainingController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.notifications_outlined, color: Colors.black, size: 24),
            SizedBox(width: 8),
            Text(
              'Change Schedule',
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Dosage Details Section
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Color(0xFFE8EAF0),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dosage Details',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D3142),
                      ),
                    ),
                    SizedBox(height: 16),
                    _buildReadOnlyField(
                      'Medicine Name',
                      _medicineNameController,
                    ),
                    SizedBox(height: 12),
                    _buildReadOnlyField('Prescribed Dosage', _dosageController),
                    SizedBox(height: 12),
                    _buildReadOnlyField('Frequency', _frequencyController),
                    SizedBox(height: 12),
                    _buildReadOnlyField('Times', _timesController),
                  ],
                ),
              ),
              SizedBox(height: 20),
              // Program Duration Section
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Color(0xFFD6E8FF),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Program Duration',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D3142),
                      ),
                    ),
                    SizedBox(height: 16),
                    _buildReadOnlyField(
                      'Total Duration',
                      _totalDurationController,
                    ),
                    SizedBox(height: 12),
                    _buildReadOnlyField(
                      'Weeks Remaining',
                      _weeksRemainingController,
                    ),
                    SizedBox(height: 12),
                    _buildReadOnlyField('Start Date', _startDateController),
                    SizedBox(height: 12),
                    _buildReadOnlyField('End Date', _endDateController),
                  ],
                ),
              ),
              SizedBox(height: 32),
              // Change Schedule Button
              SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    // Handle change schedule
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Schedule updated successfully!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF4A7FE8),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.check_box_outlined, size: 22),
                      SizedBox(width: 8),
                      Text(
                        'Change Schedule',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReadOnlyField(String label, TextEditingController controller) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF6B7280),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          flex: 3,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              controller.text,
              style: TextStyle(
                fontSize: 14,
                color: Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
