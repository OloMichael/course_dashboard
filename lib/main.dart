import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const CourseDashboardApp());
}

class CourseDashboardApp extends StatelessWidget {
  const CourseDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Course Dashboard',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6A5AE0)),
        useMaterial3: true,
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      home: const DashboardHome(),
    );
  }
}

class DashboardHome extends StatefulWidget {
  const DashboardHome({super.key});

  @override
  State<DashboardHome> createState() => _DashboardHomeState();
}

class _DashboardHomeState extends State<DashboardHome> {
  int _currentIndex = 0;
  String _selectedCategory = 'Science';
  bool _enrolled = false;

  final List<Map<String, dynamic>> _courses = [
    {"name": "Mobile App Development", "instructor": "Mr.Emmanuel Botchway", "icon": Icons.phone_android},
    {"name": "Database Systems", "instructor": "Dr.Michael Opoku", "icon": Icons.storage},
    {"name": "Research Method", "instructor": "Prof.Appiahene", "icon": Icons.router},
    {"name": "Programming in Python", "instructor": "Mr.Ayitey Michael Jnr", "icon": Icons.psychology},
    {"name": "Information Security", "instructor": "Mr.Jacob Mensah", "icon": Icons.security},
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _showExitDialog() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to exit the app?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('No'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Yes'),
          ),
        ],
      ),
    );

    //  Safe use of context after await
    if (!mounted) return;   // short for: if (!context.mounted) return;

    if (confirm ?? false) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final tabs = [
      // Home Tab
      Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Welcome to Course Dashboard',
              style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _showExitDialog,
              icon: const Icon(Icons.logout),
              label: const Text("Logout"),
            ),
          ],
        ),
      ),

      // Courses Tab
      Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: _courses.length,
                itemBuilder: (context, index) {
                  final course = _courses[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      leading: Icon(course['icon'], color: theme.colorScheme.primary),
                      title: Text(course['name'], style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                      subtitle: Text('Instructor: ${course['instructor']}'),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            // e) Course Selection Dropdown
            DropdownButtonFormField<String>(
              initialValue: _selectedCategory,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Select Category',
              ),
              items: const [
                DropdownMenuItem(value: 'Science', child: Text('Science')),
                DropdownMenuItem(value: 'Arts', child: Text('Arts')),
                DropdownMenuItem(value: 'Technology', child: Text('Technology')),
              ],
              onChanged: (val) {
                setState(() => _selectedCategory = val ?? 'Science');
              },
            ),
            const SizedBox(height: 8),
            Text('Selected Category: $_selectedCategory'),

            const SizedBox(height: 20),

            // d) Animated Action Button
            AnimatedScale(
              scale: _enrolled ? 1.2 : 1.0,
              duration: const Duration(milliseconds: 300),
              child: FilledButton(
                onPressed: () {
                  setState(() {
                    _enrolled = !_enrolled;
                  });
                },
                child: Text(_enrolled ? 'Enrolled!' : 'Enroll in a Course'),
              ),
            ),
          ],
        ),
      ),

      // Profile Tab
      Center(
        child: Text(
          'Profile Section (coming soon)',
          style: GoogleFonts.poppins(fontSize: 18),
        ),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(['Home', 'Courses', 'Profile'][_currentIndex]),
        centerTitle: true,
      ),
      body: tabs[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Courses'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
