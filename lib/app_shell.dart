import 'package:material_ui/material_ui.dart';
import 'package:trekmate/features/calendar/calendar_screen.dart';
import 'package:trekmate/features/dashboard/dashboard_screen.dart';
import 'package:trekmate/features/notification/notification_screen_view.dart';
import 'package:trekmate/features/user_screen/user_screen_view.dart';

class AppShell extends StatefulWidget {
  const new({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    Dashboard(),
    CalendarScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(100, 116, 139, 100),
        title: Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            Row(
              children: [
                Image.asset("assests/icons/trekMate_logo.png"),
                Text("  TrekMate"),
              ],
            ),
            Column(
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => NotificationScreenView(),
                      ),
                    );
                  },
                  icon: Icon(Icons.notifications),
                ),
              ],
            ),
          ],
        ),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,

        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_today),
            label: "Calendar",
          ),
          NavigationDestination(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
