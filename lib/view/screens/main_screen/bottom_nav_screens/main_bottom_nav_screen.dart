import 'package:flutter/material.dart';
import 'package:study_nest/view/screens/main_screen/bottom_nav_screens/profile_screen.dart';
import '../../../../model/study_session_model.dart';
import '../../../../utils/app_colors.dart';
import 'add_session_screen.dart';
import 'home_screen.dart';

class MainBottomNavScreen extends StatefulWidget {
  const MainBottomNavScreen({super.key});

  @override
  State<MainBottomNavScreen> createState() => _MainBottomNavScreenState();
}

class _MainBottomNavScreenState extends State<MainBottomNavScreen> {
  int _selectedIndex = 0;
  final List<StudySessionModel> sessionsList = [
    StudySessionModel(
      title: "Data Structures revision",
      description: "Chapters 4-5, practice tree problems",
      date: "Mon, 12 Oct",
      time: "4:00 PM",
      status: "Pending",
    ),
    StudySessionModel(
      title: "Flutter quiz prep",
      description: "Review ListView and Navigator",
      date: "Tue, 13 Oct",
      time: "6:30 PM",
      status: "Done",
    ),
    StudySessionModel(
      title: "Calculus problem set",
      description: "Exercise 7.2, questions 1-10",
      date: "Wed, 14 Oct",
      time: "10:00 AM",
      status: "Pending",
    ),
    StudySessionModel(
      title: "Group project meeting",
      description: "Finalize slides with the team",
      date: "Thu, 15 Oct",
      time: "2:00 PM",
      status: "Done",
    ),
  ];


  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> listOfScreens = [
      HomeScreen(sessionsList: sessionsList),
      const ProfileScreen(),
    ];
    return Scaffold(
      body: listOfScreens[_selectedIndex],
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.orangeButton,
        onPressed: () async {
          final StudySessionModel? newSession = await showModalBottomSheet<StudySessionModel>(
            context: context,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(30),
              ),
            ),
            builder: (context) => const AddSessionScreen(),
          );
          if (newSession != null) {
            setState(() {
              sessionsList.add(newSession);
            });
          }

        },
        child: const Icon(Icons.add, color: Colors.black87),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: AppColors.primaryPurple,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
      ),
    );
  }
}