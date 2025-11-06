import 'package:flutter/material.dart';

class NewReminderScreen extends StatefulWidget {
  const NewReminderScreen({super.key});

  @override
  State<NewReminderScreen> createState() => _NewReminderScreenState();
}

class _NewReminderScreenState extends State<NewReminderScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _medicineNameController = TextEditingController();
  final TextEditingController _doseController = TextEditingController();
  final TextEditingController _durationController = TextEditingController();
  
  int _selectedHour = 8;
  int _selectedMinute = 0;
  String _selectedDoseType = 'tablet';
  String _selectedMealTime = 'Before meal';
  int _selectedFrequency = 1;
  String _selectedDurationType = 'days';
  DateTime _selectedDate = DateTime(2025, 10, 7);

  final List<String> _doseTypes = ['tablet', 'capsule', 'ml', 'drops'];
  final List<String> _durationTypes = ['days', 'weeks', 'months'];

  @override
  void dispose() {
    _medicineNameController.dispose();
    _doseController.dispose();
    _durationController.dispose();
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
        title: Text('Add a reminder', style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.w600)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Time', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black)),
                SizedBox(height: 12),
                Container(
                  height: 120,
                  decoration: BoxDecoration(color: Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(12)),
                  child: Row(
                    children: [
                      Expanded(
                        child: ListWheelScrollView.useDelegate(
                          itemExtent: 40,
                          diameterRatio: 1.5,
                          physics: FixedExtentScrollPhysics(),
                          onSelectedItemChanged: (index) => setState(() => _selectedHour = index),
                          childDelegate: ListWheelChildBuilderDelegate(
                            builder: (context, index) {
                              if (index < 0 || index > 23) return null;
                              final isSelected = index == _selectedHour;
                              return Center(child: Text(index.toString().padLeft(2, '0'), style: TextStyle(fontSize: isSelected ? 24 : 18, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal, color: isSelected ? Colors.black : Colors.grey)));
                            },
                            childCount: 24,
                          ),
                        ),
                      ),
                      Text(':', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                      Expanded(
                        child: ListWheelScrollView.useDelegate(
                          itemExtent: 40,
                          diameterRatio: 1.5,
                          physics: FixedExtentScrollPhysics(),
                          onSelectedItemChanged: (index) => setState(() => _selectedMinute = index),
                          childDelegate: ListWheelChildBuilderDelegate(
                            builder: (context, index) {
                              if (index < 0 || index > 59) return null;
                              final isSelected = index == _selectedMinute;
                              return Center(child: Text(index.toString().padLeft(2, '0'), style: TextStyle(fontSize: isSelected ? 24 : 18, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal, color: isSelected ? Colors.black : Colors.grey)));
                            },
                            childCount: 60,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Text('Medicine name', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black)),
                SizedBox(height: 8),
                TextFormField(
                  controller: _medicineNameController,
                  decoration: InputDecoration(hintText: 'Paracetamol', hintStyle: TextStyle(color: Colors.grey[400]), filled: true, fillColor: Color(0xFFF5F5F5), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none), contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14)),
                  validator: (value) => value == null || value.isEmpty ? 'Please enter medicine name' : null,
                ),
                SizedBox(height: 20),
                Text('Dose', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black)),
                SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(flex: 2, child: TextFormField(controller: _doseController, keyboardType: TextInputType.number, decoration: InputDecoration(hintText: '1', hintStyle: TextStyle(color: Colors.grey[400]), filled: true, fillColor: Color(0xFFF5F5F5), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none), contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14)), validator: (value) => value == null || value.isEmpty ? 'Required' : null)),
                    SizedBox(width: 12),
                    Expanded(flex: 3, child: DropdownButtonFormField<String>(value: _selectedDoseType, decoration: InputDecoration(filled: true, fillColor: Color(0xFFF5F5F5), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none), contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14)), items: _doseTypes.map((type) => DropdownMenuItem(value: type, child: Text(type))).toList(), onChanged: (value) => setState(() => _selectedDoseType = value!))),
                  ],
                ),
                SizedBox(height: 20),
                Text('Consumed when?', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black)),
                SizedBox(height: 8),
                Row(children: [Expanded(child: _buildMealTimeButton('Before meal')), SizedBox(width: 12), Expanded(child: _buildMealTimeButton('After meal'))]),
                SizedBox(height: 20),
                Text('How many times a day?', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black)),
                SizedBox(height: 8),
                Row(children: [Expanded(child: _buildFrequencyButton(1)), SizedBox(width: 12), Expanded(child: _buildFrequencyButton(2)), SizedBox(width: 12), Expanded(child: _buildFrequencyButton(3))]),
                SizedBox(height: 20),
                Text('How long?', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black)),
                SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(flex: 2, child: TextFormField(controller: _durationController, keyboardType: TextInputType.number, decoration: InputDecoration(hintText: '5', hintStyle: TextStyle(color: Colors.grey[400]), filled: true, fillColor: Color(0xFFF5F5F5), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none), contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14)), validator: (value) => value == null || value.isEmpty ? 'Required' : null)),
                    SizedBox(width: 12),
                    Expanded(flex: 3, child: DropdownButtonFormField<String>(value: _selectedDurationType, decoration: InputDecoration(filled: true, fillColor: Color(0xFFF5F5F5), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none), contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14)), items: _durationTypes.map((type) => DropdownMenuItem(value: type, child: Text(type))).toList(), onChanged: (value) => setState(() => _selectedDurationType = value!))),
                  ],
                ),
                SizedBox(height: 20),
                _buildCalendar(),
                SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Reminder saved successfully!')));
                      }
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF4A7FE8), padding: EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    child: Text('Save reminder', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white)),
                  ),
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMealTimeButton(String label) {
    final isSelected = _selectedMealTime == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedMealTime = label),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(color: isSelected ? Color(0xFF4A7FE8) : Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(12)),
        child: Center(child: Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: isSelected ? Colors.white : Colors.black))),
      ),
    );
  }

  Widget _buildFrequencyButton(int frequency) {
    final isSelected = _selectedFrequency == frequency;
    return GestureDetector(
      onTap: () => setState(() => _selectedFrequency = frequency),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(color: isSelected ? Color(0xFF4A7FE8) : Colors.white, border: Border.all(color: isSelected ? Color(0xFF4A7FE8) : Color(0xFFE0E0E0), width: 2), borderRadius: BorderRadius.circular(12)),
        child: Center(child: Text('$frequency time${frequency > 1 ? 's' : ''}', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: isSelected ? Colors.white : Colors.black))),
      ),
    );
  }

  Widget _buildCalendar() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(color: Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Oct 2025', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black)),
              Row(children: [Icon(Icons.chevron_left, color: Colors.black), SizedBox(width: 8), Icon(Icons.chevron_right, color: Colors.black)]),
            ],
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'].map((day) => Expanded(child: Center(child: Text(day, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.grey))))).toList(),
          ),
          SizedBox(height: 12),
          _buildCalendarWeeks(),
        ],
      ),
    );
  }

  Widget _buildCalendarWeeks() {
    final weeks = [
      [null, null, null, null, 1, 2, 3],
      [4, 5, 6, 7, 8, 9, 10],
      [11, 12, 13, 14, 15, 16, 17],
      [18, 19, 20, 21, 22, 23, 24],
      [25, 26, 27, 28, 29, 30, 31],
    ];
    return Column(
      children: weeks.map((week) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: week.map((day) {
              if (day == null) return Expanded(child: SizedBox());
              final isSelected = day == _selectedDate.day;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _selectedDate = DateTime(2025, 10, day)),
                  child: Container(
                    height: 36,
                    decoration: BoxDecoration(color: isSelected ? Color(0xFF4A7FE8) : Colors.transparent, shape: BoxShape.circle),
                    child: Center(child: Text('$day', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: isSelected ? Colors.white : Colors.black))),
                  ),
                ),
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }
}