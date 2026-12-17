import 'package:flutter/material.dart';
import 'package:bcp_app/models/need_help_model.dart';
import 'package:provider/provider.dart';

class NeedHelpConfirmationPage extends StatelessWidget {
  const NeedHelpConfirmationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final needHelpModel = Provider.of<NeedHelpModel>(context);

    final String userName = needHelpModel.userName ?? 'ไม่ทราบชื่อ';
    // REMOVED: final String userEmail = needHelpModel.userEmail ?? 'ไม่ทราบอีเมล'; // This line is removed
    final String helpType = needHelpModel.helpType ?? 'ไม่ระบุประเภทความช่วยเหลือ';
    final String message = needHelpModel.message ?? 'ไม่มีข้อความเพิ่มเติม';
    final String userLocation = needHelpModel.userLocation ?? 'ไม่ทราบตำแหน่ง';
    final DateTime? requestTime = needHelpModel.requestTime;

    final String formattedRequestTime = requestTime != null
        ? '${requestTime.day}/${requestTime.month}/${requestTime.year} ${requestTime.hour}:${requestTime.minute.toString().padLeft(2, '0')}'
        : 'ไม่ระบุเวลา';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Help Request Confirmation'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Optionally, you might want to clear the model data when navigating back
            // needHelpModel.reset(); // Uncomment if you want to reset the model data
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () {
              // Optionally, you might want to clear the model data when navigating home
              // needHelpModel.reset(); // Uncomment if you want to reset the model data
              Navigator.pushNamedAndRemoveUntil(context, '/0', (route) => false); // Go back to home and remove all routes
            },
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.check_circle_outline,
                color: Colors.green.shade600,
                size: 100.0,
              ),
              const SizedBox(height: 20),
              Text(
                'คำขอความช่วยเหลือของคุณถูกส่งเรียบร้อยแล้ว',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 10),
              // Display the new fields from NeedHelpModel
              Text(
                'ชื่อ: $userName\n'
                // REMOVED: 'อีเมล: $userEmail\n' // This line is removed
                'ประเภทความช่วยเหลือ: $helpType\n'
                'รายละเอียด: $message\n'
                'ตำแหน่ง: $userLocation\n'
                'เวลาที่ส่ง: $formattedRequestTime',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  needHelpModel.reset();
                  Navigator.popUntil(context, ModalRoute.withName('/0'));
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 15,
                  ),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                child: const Text('กลับหน้าหลัก'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}