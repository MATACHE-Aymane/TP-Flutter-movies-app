import 'package:flutter/material.dart';
import 'package:tp1/models/user.dart';
import 'package:tp1/views/login_page.dart';
import 'package:tp1/views/todo_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _isAuthenticated = false;
  User? _currentUser;

  void _login(User user) {
    setState(() {
      _currentUser = user;
      _isAuthenticated = true;
    });
  }

  void _logout() {
    setState(() {
      _currentUser = null;
      _isAuthenticated = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Home Page",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
          ),
        ),
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
        backgroundColor: Colors.blueAccent,
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            if (!_isAuthenticated) ...[
              const DrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.blueAccent,
                ),
                child: Text(
                  "Menu",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                  ),
                ),
              ),
              ListTile(
                leading: Icon(Icons.login),
                title: Text("Login"),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          LoginPage(onLoginSuccess: _login),
                    ),
                  );
                },
              ),
            ] else ...[
              UserAccountsDrawerHeader(
                accountName: Text(_currentUser!.name),
                accountEmail: Text(_currentUser!.email),
                currentAccountPicture: CircleAvatar(
                  child: Text(_currentUser!.getInitials()),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.check_circle_outline),
                title: const Text("Mes tache"),
                onTap: ()=>{
                  Navigator.pop(context),
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>const TodoPage(),))
                },
              ),
              ListTile(
                leading: Icon(Icons.logout),
                title: Text("Logout"),
                onTap: () {
                  Navigator.pop(context);
                  _logout();
                  Navigator.pushNamed(
                    context,
                    '/loginpage',
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}
