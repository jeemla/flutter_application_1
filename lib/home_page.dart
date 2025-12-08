
import 'package:flutter/material.dart';
import 'products_page.dart';
import 'home_content.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0; 
  late final List<Widget> _screenOptions;

  @override
  void initState() {
    super.initState();
    _screenOptions = [
      const HomeContent(),
      ProductsPage(),
      const ProfilePage(),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    String appBarTitle = '';
    if (_selectedIndex == 1) {
      appBarTitle = 'المنتجات';
    } else if (_selectedIndex == 2) {
      appBarTitle = 'الحساب الشخصي';
    }

    return Scaffold(
      appBar: _selectedIndex != 0 
        ? AppBar(
            title: Text(appBarTitle, style: const TextStyle(fontWeight: FontWeight.bold)),
            backgroundColor: const Color.fromARGB(255, 246, 241, 241),
          )
        : null,
      
      body: _screenOptions.elementAt(_selectedIndex), 

      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'الرئيسية',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view),
            label: 'المنتجات',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'حسابي',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: const Color.fromARGB(255, 22, 19, 19),
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
      ),
    );
  }
}

