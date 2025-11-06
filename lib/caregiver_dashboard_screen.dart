import 'package:flutter/material.dart';

class CaregiverDashboardScreen extends StatelessWidget {
  const CaregiverDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Icon(
            Icons.ac_unit,
            color: Color(0xFF4A7FE8),
            size: 28,
          ),
        ),
        title: Text(
          'Age Well',
          style: TextStyle(
            color: Color(0xFF4A7FE8),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_outlined, color: Colors.black),
            onPressed: () {},
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: Color(0xFF9DBFB8),
              child: Icon(Icons.person, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFD6E8FF), Color(0xFFE8F0FF)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Friday, October 15', style: TextStyle(fontSize: 12, color: Color(0xFF666666))),
                          SizedBox(height: 8),
                          Text('Good Morning,', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.black)),
                          Text('Ali Hussain.', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
                        ],
                      ),
                    ),
                    Icon(Icons.wb_sunny, size: 60, color: Color(0xFFFFA726)),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Text('Linked Elders', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black)),
              SizedBox(height: 12),
              _buildElderCard('Zaib un nisa'),
              SizedBox(height: 12),
              _buildElderCard('Wazir Khan'),
              SizedBox(height: 24),
              Text('Overview', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black)),
              SizedBox(height: 12),
              LayoutBuilder(
                builder: (context, constraints) {
                  return Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      _buildOverviewCard(icon: Icons.medication_outlined, iconColor: Color(0xFF4A7FE8), title: 'Missed Medicines', subtitle: 'You have 3 missed medicines.', count: '3', width: (constraints.maxWidth - 12) / 2),
                      _buildOverviewCard(icon: Icons.warning_amber_outlined, iconColor: Colors.red, title: 'SOS Alerts Received', subtitle: 'You have 1 SOS alert.', count: '1', width: (constraints.maxWidth - 12) / 2, showBadge: true),
                      _buildOverviewCard(icon: Icons.assignment_outlined, iconColor: Color(0xFF4A7FE8), title: 'Assignments', subtitle: 'You have 2 new assignments.', count: '2', width: (constraints.maxWidth - 12) / 2),
                      _buildOverviewCard(icon: Icons.home_outlined, iconColor: Color(0xFF4A7FE8), title: 'Home Nursing Request', subtitle: '1 request pending approval.', count: '1', width: (constraints.maxWidth - 12) / 2),
                    ],
                  );
                },
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0xFF4A7FE8),
        unselectedItemColor: Color(0xFF999999),
        currentIndex: 0,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.people_outline), label: 'Elders'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_outline), label: 'Health'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildElderCard(String name) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(color: Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Container(width: 48, height: 48, decoration: BoxDecoration(color: Color(0xFFE0E0E0), borderRadius: BorderRadius.circular(8)), child: Icon(Icons.person, color: Color(0xFF999999), size: 28)),
          SizedBox(width: 16),
          Expanded(child: Text(name, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.black))),
          Icon(Icons.more_vert, color: Color(0xFF999999)),
        ],
      ),
    );
  }

  Widget _buildOverviewCard({required IconData icon, required Color iconColor, required String title, required String subtitle, required String count, required double width, bool showBadge = false}) {
    return Container(
      width: width,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(color: Color(0xFFF5F8FF), borderRadius: BorderRadius.circular(12), border: Border.all(color: Color(0xFFE0E8FF), width: 1)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(padding: EdgeInsets.all(8), decoration: BoxDecoration(color: iconColor.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)), child: Icon(icon, color: iconColor, size: 24)),
              Row(children: [if (showBadge) Container(padding: EdgeInsets.all(4), decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle), child: Icon(Icons.notifications, color: Colors.white, size: 12)), SizedBox(width: 4), Icon(Icons.more_vert, color: Color(0xFF999999), size: 20)]),
            ],
          ),
          SizedBox(height: 12),
          Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black)),
          SizedBox(height: 4),
          Text(count, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black)),
          SizedBox(height: 4),
          Text(subtitle, style: TextStyle(fontSize: 11, color: Color(0xFF666666)), maxLines: 2, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}
