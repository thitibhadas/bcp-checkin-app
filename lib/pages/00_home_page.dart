import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<String> menuTitles = const [
    'Login',
    'My BCP Check',
    'Admin Dashboard',
  ];

  final List<IconData> menuIcons = const [
    Icons.login,
    Icons.person,
    Icons.dashboard,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('BCP Demo Homepage'), 
      ),
      body: GridView.count(
        crossAxisCount: 3,

        children: List.generate(menuTitles.length, (index) {
          final String routeName = '/${index + 1}';

          return InkWell(
            onTap: () {
              Navigator.pushNamed(context, routeName);
            },
            child: Container(
              margin: const EdgeInsets.all(8.0), // Added const
              padding: const EdgeInsets.all(8.0), // Added const
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.inversePrimary,
                borderRadius: BorderRadius.circular(50.0), // Added const
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [Icon(menuIcons[index]), Text(menuTitles[index])],
              ),
            ),
          );
        }),
      ),
    );
  }
}