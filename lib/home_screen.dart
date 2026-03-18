import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  static const String id = 'home_screen';
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  Widget _buildTab(
    int index,
    String label,
    IconData selectedIcon,
    IconData unselectedIcon,
  ) {
    bool isSelected = _selectedIndex == index;
    return Tab(
      height: 70,
      child: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              decoration: BoxDecoration(
                color: isSelected ? Color(0xff1D8B73) : Colors.transparent,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                isSelected ? selectedIcon : unselectedIcon,
                color: Colors.white,
                size: 22,
              ),
            ),
            SizedBox(height: 3),
            SizedBox(
              width: double.infinity,
              child: Text(
                label,
                style: TextStyle(fontSize: 13, color: Colors.white),
                overflow: TextOverflow.visible,
                softWrap: false,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      initialIndex: _selectedIndex,
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 118.0,
          backgroundColor: Color(0xff075E54),
          title: Text(
            "WhatsApp",
            style: TextStyle(
              color: Colors.white,
              fontSize: 24.0,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.camera_alt_outlined, color: Colors.white),
              onPressed: () {
                print("Camera Clicked");
              },
            ),
            PopupMenuButton(
              icon: Icon(Icons.more_vert, color: Colors.white),
              itemBuilder: (context) => [
                PopupMenuItem(value: 1, child: Text("New group")),
                PopupMenuItem(value: 2, child: Text("New community")),
                PopupMenuItem(value: 3, child: Text("Broadcast lists")),
                PopupMenuItem(value: 4, child: Text("Linked devices")),
                PopupMenuItem(value: 5, child: Text("Starred")),
                PopupMenuItem(value: 6, child: Text("Read all")),
                PopupMenuItem(value: 7, child: Text("Settings")),
              ],
            ),
          ],
          bottom: PreferredSize(
            preferredSize: Size.fromHeight(1),
            child: Padding(
              padding: EdgeInsets.fromLTRB(12.0, 0, 12.0, 10.0),
              child: SearchBar(
                hintText: 'Ask Meta AI or Search',
                hintStyle: WidgetStateProperty.all(
                  TextStyle(color: Colors.grey),
                ),
                leading: Icon(Icons.search, color: Colors.grey),
                backgroundColor: WidgetStateProperty.all(Color(0xff054C42)),
                constraints: BoxConstraints(minHeight: 47, maxHeight: 47),
                padding: WidgetStateProperty.all(
                  EdgeInsets.symmetric(horizontal: 16.0),
                ),
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: [
            ListView.builder(
              itemCount: 100,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    maxRadius: 25,
                    minRadius: 20,
                    backgroundImage: NetworkImage(index % 3 == 0 ? "https://i.pinimg.com/736x/89/2e/c4/892ec425a021783c66785aec3b61c446.jpg" : "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT0nZ8NKtUEFbZXxHVmqned-Ya3nsq9xgJo4g&s"),
                    ),
                  title: Text(index % 3 == 0 ? "Neymar Jr." : "Desire Doue"),
                  subtitle: Text(index % 3 == 0 ? "Eu parado no bailao!!" : "Joga Bonito!"),
                  trailing: Text(index % 3 == 0 ? "3:45 PM" : "4:20 PM"),
                );
              },
            ),
            ListView.builder(
              itemCount: 100,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    maxRadius: 25,
                    minRadius: 20,
                    backgroundImage: NetworkImage(index % 3 == 0 ? "https://i.pinimg.com/736x/89/2e/c4/892ec425a021783c66785aec3b61c446.jpg" : "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT0nZ8NKtUEFbZXxHVmqned-Ya3nsq9xgJo4g&s"),
                    ),
                  title: Text(index % 3 == 0 ? "Neymar Jr." : "Desire Doue"),
                  subtitle: Text(index % 3 == 0 ? "Eu parado no bailao!!" : "Joga Bonito!"),
                  trailing: Text(index % 3 == 0 ? "3:45 PM" : "4:20 PM"),
                );
              },
            ),
            ListView.builder(
              itemCount: 100,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    maxRadius: 25,
                    minRadius: 20,
                    backgroundImage: NetworkImage(index % 3 == 0 ? "https://i.pinimg.com/736x/89/2e/c4/892ec425a021783c66785aec3b61c446.jpg" : "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT0nZ8NKtUEFbZXxHVmqned-Ya3nsq9xgJo4g&s"),
                    ),
                  title: Text(index % 3 == 0 ? "Neymar Jr." : "Desire Doue"),
                  subtitle: Text(index % 3 == 0 ? "Eu parado no bailao!!" : "Joga Bonito!"),
                  trailing: Text(index % 3 == 0 ? "3:45 PM" : "4:20 PM"),
                );
              },
            ),
            ListView.builder(
              itemCount: 100,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    maxRadius: 25,
                    minRadius: 20,
                    backgroundImage: NetworkImage(index % 3 == 0 ? "https://i.pinimg.com/736x/89/2e/c4/892ec425a021783c66785aec3b61c446.jpg" : "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT0nZ8NKtUEFbZXxHVmqned-Ya3nsq9xgJo4g&s"),
                    ),
                  title: Text(index % 3 == 0 ? "Neymar Jr." : "Desire Doue"),
                  subtitle: Row(
                    children: [
                      Icon(index % 3 == 0 ? Icons.call_made : Icons.call_received, size: 16, color: Colors.green),
                      SizedBox(width: 4),
                      Text(index % 3 == 0 ? "Yesterday, 8:30 PM" : "Today, 9:15 AM"),
                    ],
                  ),
                  
                  trailing: Icon(index % 3 == 0 ? Icons.call_outlined : Icons.videocam_outlined),
                );
              },
            ),
          ],
        ),
        bottomNavigationBar: SizedBox(
          height: 80,
          child: Container(
            color: Color(0xff075E54),
            child: TabBar(
              onTap: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              indicator: BoxDecoration(),
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white,
              tabs: [
                _buildTab(0, "Chats", Icons.chat, Icons.chat_outlined),
                _buildTab(
                  1,
                  "Updates",
                  Icons.radio_button_checked,
                  Icons.radio_button_off_outlined,
                ),
                _buildTab(
                  2,
                  "Communities",
                  Icons.groups,
                  Icons.groups_outlined,
                ),
                _buildTab(3, "Calls", Icons.call, Icons.call_outlined),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
