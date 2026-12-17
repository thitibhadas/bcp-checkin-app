import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bcp_app/models/need_help_model.dart';
import 'package:bcp_app/pages/02_03_02_need_help_confirmation_page.dart'; 
import 'package:url_launcher/url_launcher.dart';

class NeedHelpPage extends StatefulWidget {
  const NeedHelpPage({super.key});

  @override
  State<NeedHelpPage> createState() => _NeedHelpPageState();
}

class _NeedHelpPageState extends State<NeedHelpPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  // Removed: late TextEditingController _emailController;
  late TextEditingController _locationController;
  late TextEditingController _messageController;

  final List<String> _helpOptions = [
    'การแพทย์',
    'อาหาร',
    'น้ำดื่ม',
    'ที่พัก',
    'เสื้อผ้า',
    'อุปกรณ์สื่อสาร',
    'อื่น ๆ',
  ];

  final List<String> _selectedHelpTypes = [];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: 'Somchai Jaidee');
    // Removed: _emailController = TextEditingController();
    _locationController = TextEditingController();
    _messageController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    // Removed: _emailController.dispose();
    _locationController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  String? _validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName ห้ามว่างเปล่า';
    }
    return null;
  }


  // <<< เพิ่มฟังก์ชันนี้เข้ามา เพื่อเปิด Google Maps
  Future<void> _launchGoogleMaps(String address) async {
    if (address.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('กรุณากรอกที่อยู่หรือตำแหน่งเพื่อเปิดแผนที่'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    // สร้าง URL สำหรับ Google Maps Search
    // api=1 หมายถึงใช้ Maps Search API
    // query จะเป็นข้อความที่ค้นหา
    final String googleMapsUrl = 'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(address)}';
    final Uri uri = Uri.parse(googleMapsUrl);

    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication); // เปิดในแอป Google Maps หากมี หรือเบราว์เซอร์
      } else {
        // กรณีไม่สามารถเปิด URL ได้
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('ไม่สามารถเปิด Google Maps สำหรับ "$address" ได้'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      // ดักจับข้อผิดพลาดเพิ่มเติม เช่น ไม่มีแอปเบราว์เซอร์
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('เกิดข้อผิดพลาดในการเปิดแผนที่: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
  // ปิดฟังก์ชัน _launchGoogleMaps

  @override
  Widget build(BuildContext context) {
    final needHelpModel = Provider.of<NeedHelpModel>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Need Help Page'),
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
              Navigator.pushNamedAndRemoveUntil(context, '/0', (route) => false);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User Information Section
              Text(
                'ข้อมูลผู้ขอความช่วยเหลือ:',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'ชื่อ-นามสกุล',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) => _validateRequired(value, 'ชื่อ-นามสกุล'),
              ),
              const SizedBox(height: 16),
              // Removed: TextFormField for email
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  labelText: 'ที่อยู่/ตำแหน่งปัจจุบัน',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.location_on),
                  hintText: 'เช่น บ้านเลขที่, ถนน, เขต, จังหวัด หรือตำแหน่งที่อยู่ปัจจุบัน',
                ),
                validator: (value) => _validateRequired(value, 'ที่อยู่/ตำแหน่ง'),
              ),
              const SizedBox(height: 24),

              // Help Type Checklist Section
              Text(
                'เลือกประเภทความช่วยเหลือที่ต้องการ:',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              ..._helpOptions.map((type) {
                return CheckboxListTile(
                  title: Text(type),
                  value: _selectedHelpTypes.contains(type),
                  onChanged: (bool? checked) {
                    setState(() {
                      if (checked!) {
                        _selectedHelpTypes.add(type);
                      } else {
                        _selectedHelpTypes.remove(type);
                      }
                    });
                  },
                );
              }).toList(),
              const SizedBox(height: 24),

              // Additional Message Section
              TextFormField(
                controller: _messageController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'รายละเอียดเพิ่มเติม (ไม่บังคับ)',
                  border: OutlineInputBorder(),
                  hintText: 'เช่น อาการป่วย, จำนวนคน, อุปกรณ์ที่ต้องการ',
                ),
              ),
              const SizedBox(height: 32),

              // Submit Button
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      if (_selectedHelpTypes.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('กรุณาเลือกประเภทความช่วยเหลืออย่างน้อย 1 อย่าง'),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      // Update NeedHelpModel with all collected data
                      needHelpModel.requestHelp(
                        name: _nameController.text,
                        type: _selectedHelpTypes.join(', '),
                        details: _messageController.text.isNotEmpty ? _messageController.text : null,
                        location: _locationController.text,
                      );

                      // Navigate to the confirmation page
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const NeedHelpConfirmationPage()),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  child: const Text('ส่งคำขอความช่วยเหลือ'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}