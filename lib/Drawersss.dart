import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({Key? key}) : super(key: key);

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  File? _profileImage;
  final ImagePicker _picker = ImagePicker();

  /// اختيار الصورة
  Future<void> _pickImage(ImageSource source) async {
    final XFile? picked =
        await _picker.pickImage(source: source, imageQuality: 80);

    if (picked != null) {
      setState(() {
        _profileImage = File(picked.path);
      });
    }
  }

  /// نافذة اختيار (كاميرا / معرض)
  void _showImageSourceDialog() {
    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo),
              title: const Text("المعرض"),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.gallery);
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text("الكاميرا"),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.camera);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: const Color(0xFF5E2B97),
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(
                color: Color(0xFF5E2B97),
              ),

              /// الصورة
              currentAccountPicture: Stack(
                children: [
                  GestureDetector(
                    onTap: _showImageSourceDialog,
                    child: CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.white,
                      backgroundImage: _profileImage != null
                          ? FileImage(_profileImage!)
                          : const AssetImage("assets/profile.png")
                              as ImageProvider,
                    ),
                  ),

                  /// أيقونة الكاميرا
                  const Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      radius: 14,
                      backgroundColor: Colors.orange,
                      child: Icon(
                        Icons.camera_alt,
                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),

              accountName: const Text(
                "نبيل حمود احمد يحي الجماعي",
                style: TextStyle(fontSize: 14),
              ),
              accountEmail: const Text("47134"),
            ),

            _drawerItem(Icons.insert_chart, "التقارير"),
            _drawerItem(Icons.person, "الملف الشخصي"),
            _drawerItem(Icons.list_alt, "العمليات", badge: "10+"),
            _drawerItem(Icons.notifications, "الإشعارات", badge: "10+"),
            _drawerItem(Icons.settings, "الإعدادات"),
            _drawerItem(Icons.email, "شات أب"),
            _drawerItem(Icons.help_outline, "مساعدة"),
          ],
        ),
      ),
    );
  }
}

/// عنصر القائمة
Widget _drawerItem(IconData icon, String title, {String? badge}) {
  return ListTile(
    leading: Icon(icon, color: Colors.white),
    title: Text(
      title,
      style: const TextStyle(color: Colors.white),
    ),
    trailing: badge != null
        ? Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.orange,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              badge,
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          )
        : null,
    onTap: () {},
  );
}
