import 'package:flutter/material.dart';
import 'Drawersss.dart';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 3;

  final List<Widget> _pages = [
    const Center(child: Text("المزيد")),
    const Center(child: Text("الخدمات")),
    const Center(child: Text("المدفوعات")),
    const Center(child: Text("الرئيسية")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: const Color(0xFF5E2B97),
        title: const Text("47134 نبيل الجماعي"),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        actions: const [
          Icon(Icons.notifications),
          SizedBox(width: 10),
        ],
      ),

      /// Drawer
      drawer: CustomDrawer(),

      /// Body
      body: _pages[_currentIndex],

      /// Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: const Color(0xFF5E2B97),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.more_horiz),
            label: "المزيد",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.design_services),
            label: "الخدمات",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.payments),
            label: "المدفوعات",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "الرئيسية",
          ),
        ],
      ),
    );
  }

}