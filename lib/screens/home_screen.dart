// lib/screens/home_screen.dart

import 'package:flutter/material.dart';
import '../widgets/animated_fab.dart'; // Import AnimatedFloatingActionButton
import '../constants/app_colors.dart';  // Import your color constants

class HomeScreen extends StatelessWidget {
  final List<String> dataList = ['Item 1', 'Item 2', 'Item 3', 'Item 4'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Screen'),
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome to the Home Screen',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: dataList.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 5,
                    margin: EdgeInsets.symmetric(vertical: 8.0),
                    child: ListTile(
                      contentPadding: EdgeInsets.all(16.0),
                      title: Text(dataList[index]),
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/details',
                          arguments: dataList[index],
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _buildAddButton(context),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  // Custom Add Button with animation and style
  Widget _buildAddButton(BuildContext context) {
    return AnimatedFloatingActionButton(
      onPressed: () {
        // Action to perform when the button is pressed
        print('Add button pressed');
        // Navigate to an "Add New Item" screen or show a dialog
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text('Add New Item'),
            content: TextField(
              decoration: InputDecoration(hintText: 'Enter item name'),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text('Cancel'),
              ),
              TextButton(
                onPressed: () {
                  // Handle adding item logic
                  Navigator.of(context).pop();
                },
                child: Text('Add'),
              ),
            ],
          ),
        );
      },
    );
  }
}
