import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../constant/my_constant.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  bool isDarkMode = false;
  DateTime selectedDate = DateTime.now();
  
  // Sample task data
  List<Map<String, dynamic>> tasks = [
    {
      'time': '9:00 - 12:00',
      'title': 'Class 1',
      'subtitle': 'Study',
      'isCompleted': true,
    },
    {
      'time': '13:00 - 15:00',
      'title': 'Class 2',
      'subtitle': 'Study',
      'isCompleted': true,
    },
    {
      'time': '13:00 - 15:00',
      'title': 'Class 2',
      'subtitle': 'Study',
      'isCompleted': true,
    },
    {
      'time': '13:00 - 15:00',
      'title': 'Class 2',
      'subtitle': 'Study',
      'isCompleted': false,
    },
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    
    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ProfileScreen()),
      );
    }
  }

  List<DateTime> _getNextDays() {
    List<DateTime> days = [];
    DateTime now = DateTime.now();
    for (int i = 0; i < 4; i++) {
      days.add(now.add(Duration(days: i)));
    }
    return days;
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final dateFormat = DateFormat('d MMM');
    final nextDays = _getNextDays();
    
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: isDarkMode ? const Color(0xFF1a1a2e) : Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          dateFormat.format(now),
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              isDarkMode ? Icons.light_mode : Icons.nightlight_round,
              color: Colors.white,
            ),
            onPressed: () {
              setState(() {
                isDarkMode = !isDarkMode;
              });
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Section
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isDarkMode
                      ? [const Color(0xFF16213e), const Color(0xFF0f3460)]
                      : [lightBackgroundColor, const Color.fromARGB(255, 64, 154, 251)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      SizedBox(height: 40),
                      // Today Section
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Today',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 42,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                '${tasks.length} Tasks',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.8),
                                  fontSize: 18,
                                ),
                              ),
                            ],
                          ),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white.withOpacity(0.9),
                              foregroundColor: isDarkMode 
                                  ? const Color(0xFF0f3460)
                                  : const Color(0xFF4A90E2),
                              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                            ),
                            child: Row(
                              children: [
                                Text(
                                  'To-do',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Icon(Icons.add, size: 20),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
            
            // Date Selector
            Container(
              padding: EdgeInsets.symmetric(vertical: 20),
              color: isDarkMode ? const Color(0xFF1a1a2e) : Colors.white,
              child: SizedBox(
                height: 80,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  itemCount: nextDays.length,
                  itemBuilder: (context, index) {
                    final date = nextDays[index];
                    final isSelected = date.day == selectedDate.day && 
                                     date.month == selectedDate.month;
                    final dayName = DateFormat('EEE').format(date);
                    
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedDate = date;
                        });
                      },
                      child: Container(
                        width: 80,
                        margin: EdgeInsets.only(right: 12),
                        decoration: BoxDecoration(
                          color: isSelected 
                              ? (isDarkMode ? const Color(0xFF0f3460) : const Color(0xFF4A90E2))
                              : (isDarkMode ? const Color(0xFF16213e) : Colors.white),
                          borderRadius: BorderRadius.circular(15),
                          border: !isSelected ? Border.all(
                            color: isDarkMode 
                                ? const Color(0xFF0f3460)
                                : const Color(0xFF4A90E2),
                            width: 2,
                          ) : null,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${date.day}',
                              style: TextStyle(
                                color: isSelected 
                                    ? Colors.white
                                    : (isDarkMode ? Colors.white70 : const Color(0xFF4A90E2)),
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              dayName,
                              style: TextStyle(
                                color: isSelected 
                                    ? Colors.white
                                    : (isDarkMode ? Colors.white70 : const Color(0xFF4A90E2)),
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            
            // My Tasks Section
            Container(
              width: double.infinity,
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height - 400,
              ),
              color: isDarkMode ? const Color(0xFF1a1a2e) : Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      'My Tasks',
                      style: TextStyle(
                        color: isDarkMode ? Colors.white : Colors.black,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      final isHighlighted = task['isHighlighted'] ?? false;
                      final isCompleted = task['isCompleted'] ?? false;
                      
                      return MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 200),
                          margin: EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: isHighlighted
                                ? (isDarkMode ? const Color(0xFF0f3460) : const Color(0xFF4A90E2))
                                : (isDarkMode ? const Color(0xFF16213e) : Colors.white),
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 5,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(15),
                              onTap: () {
                                setState(() {
                                  tasks[index]['isCompleted'] = !isCompleted;
                                });
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            task['time'],
                                            style: TextStyle(
                                              color: isHighlighted 
                                                  ? Colors.white
                                                  : (isDarkMode ? Colors.white70 : Colors.black54),
                                              fontSize: 14,
                                            ),
                                          ),
                                          SizedBox(height: 4),
                                          Text(
                                            task['title'],
                                            style: TextStyle(
                                              color: isHighlighted 
                                                  ? Colors.white
                                                  : (isDarkMode ? Colors.white : Colors.black),
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            task['subtitle'],
                                            style: TextStyle(
                                              color: isHighlighted 
                                                  ? Colors.white.withOpacity(0.9)
                                                  : (isDarkMode ? Colors.white70 : Colors.black54),
                                              fontSize: 16,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      width: 28,
                                      height: 28,
                                      decoration: BoxDecoration(
                                        color: isCompleted
                                            ? (isDarkMode ? const Color(0xFF16213e) : const Color(0xFF2C5F8D))
                                            : Colors.transparent,
                                        border: Border.all(
                                          color: isHighlighted 
                                              ? Colors.white
                                              : (isDarkMode ? Colors.white70 : const Color(0xFF4A90E2)),
                                          width: 2,
                                        ),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: isCompleted
                                          ? Icon(
                                              Icons.check,
                                              color: Colors.white,
                                              size: 20,
                                            )
                                          : null,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: isDarkMode ? const Color(0xFF4A90E2) : Colors.lightBlueAccent,
        unselectedItemColor: Colors.grey,
        backgroundColor: isDarkMode ? const Color(0xFF16213e) : Colors.white,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}