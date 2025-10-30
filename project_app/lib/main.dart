import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: ProfilePage(),
    debugShowCheckedModeBanner: false,
  ));
}
class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        floatingActionButton: Container(
          decoration: BoxDecoration(
            color: Colors.pink,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3))
            ],
          ),
          padding: EdgeInsets.all(16),
          child: Icon(Icons.shopping_bag, color: Colors.white, size: 26),
        ),
        bottomNavigationBar: BottomNavigationBar(
          selectedItemColor: Colors.pink,
          unselectedItemColor: Colors.black,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Items"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              SizedBox(height: 20),
              Text(
                "Profile",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 25),
              Container(
                height: 90,
                width: 90,
                decoration: BoxDecoration(
                  color: Colors.pink[100],
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.person, size: 60, color: Colors.pink),
              ),

              SizedBox(height: 15),

              Text(
                "User full Name",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.pink),
              ),

              SizedBox(height: 30),
              buildProfileItem(Icons.person, "My Profile"),
              SizedBox(height: 15),
              buildProfileItem(Icons.shopping_bag_outlined, "My Orders"),
              SizedBox(height: 15),
              buildProfileItem(Icons.favorite_border, "My Favorites"),
              SizedBox(height: 15),
              buildProfileItem(Icons.settings, "Settings"),

              SizedBox(height: 20),
              Divider(thickness: 1),

              SizedBox(height: 15),
              Row(
                children: [
                  Icon(Icons.logout, color: Colors.black),
                  SizedBox(width: 10),
                  Text(
                    "Log Out",
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget buildProfileItem(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, color: Colors.black),
        SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black54),
      ],
    );
  }
}