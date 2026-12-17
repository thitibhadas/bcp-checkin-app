import 'package:flutter/material.dart';
import 'package:bcp_app/pages/02_02_safe_confimation_page.dart';
import 'package:bcp_app/pages/02_03_need_help_page.dart';

class StatusPage extends StatelessWidget {
  const StatusPage({super.key});

  // ส่วนที่ 1: ข้อมูลพนักงาน
  final String employeename = 'Somchai Jaidee';
  final String department = 'Governance';

  // ส่วนที่ 2: ตัวเลือกเมนูหลัก
  final List<String> menuTitles = const [
    'I am safe',
    'I need help.',
  ]; // List of titles
  final List<IconData> menuIcons = const [
    Icons.safety_check,
    Icons.emergency,
  ]; // Corresponding icons

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Status Page'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () {
              Navigator.pushNamed(context, '/0');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ส่วนที่ 1: ข้อมูลพนักงานและแผนก
            Container(
              margin: const EdgeInsets.only(bottom: 20.0),
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.inversePrimary,
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.people,
                    color: Colors.white,
                    size: 24.0,
                  ),
                  const SizedBox(width: 8.0),
                  Text(
                    '$employeename, $department', // Displaying both name and department
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // ส่วนที่ 2: ตัวเลือกเมนูหลัก (แสดงใน GridView)
            const Text(
              'Safe check-in',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16.0,
                  mainAxisSpacing: 16.0,
                  childAspectRatio: 1.0,
                ),
                itemCount: menuTitles.length,
                itemBuilder: (context, index) {
                  return Card(
                    elevation: 4.0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12.0),
                      onTap: () {
                        if (index == 0) {
                          // "I am safe." button
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const SafeConfirmationPage(),
                              // To pass model: SafeConfirmationPage(model: SafeConfirmationModel(...))
                            ),
                          );
                        } else if (index == 1) {
                          // "I need help" button
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const NeedHelpPage(),
                              // To pass model: NeedHelpPage(model: NeedHelpModel(...))
                            ),
                          );
                        }
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            menuIcons[index],
                            size: 48.0,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            menuTitles[index],
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 18.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
