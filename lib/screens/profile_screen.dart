import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  // Updated Settings List
  static const List<Map<String, dynamic>> settingsList = [
    {'icon': Icons.person, 'title': 'Account'},
    {'icon': Icons.lock, 'title': 'Privacy'},
    {'icon': Icons.notifications, 'title': 'Notifications'},
    {'icon': Icons.archive, 'title': 'Archive'}, // Archived Story
    {'icon': Icons.access_time, 'title': 'Screen Time Management'},
    {'icon': Icons.block, 'title': 'Blocked'},
    {'icon': Icons.payment, 'title': 'Payments'},
    {'icon': Icons.help, 'title': 'Help'},
    {'icon': Icons.info, 'title': 'About'},
    {'icon': Icons.logout, 'title': 'Logout'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color.fromARGB(255, 255, 242, 63),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, size: 28.0, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Profile Header
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 255, 242, 63),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: const [
                CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('assets/images/PFPsnapchat.jpg'),
                ),
                SizedBox(height: 12),
                Text(
                  'Sue Smith',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '@suesmith',
                  style: TextStyle(
                    color: Color.fromARGB(255, 85, 84, 84),
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          // Settings List
          Expanded(
            child: ListView.builder(
              itemCount: settingsList.length,
              itemBuilder: (context, index) {
                final item = settingsList[index];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    leading: Icon(item['icon'], color: Colors.black87),
                    title: Text(
                      item['title'],
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      // Add your onTap actions here
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
