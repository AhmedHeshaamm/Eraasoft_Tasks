
// Question one
/*
int rectangleArea(int length, int width) {
  return length * width;
}

//void main() {
  int result = rectangleArea(10, 5);
  print(result);
}

//////////////////////////////////////////

// Question two


int square(int num) => num * num;

void main() {
  print(square(5));
}


///////////////////////////////////////////

// Question three

void studentInfo(String name, {int age = 20, String city = "Giza"}) {
  print("Name: $name");
  print("Age: $age");
  print("City: $city");
}

void main() {
  studentInfo("Ahmed");

  studentInfo("Mohamed", age: 22);

  studentInfo("Ali", age: 25, city: "Cairo");
  */


import 'package:flutter/material.dart';

void main() {
  runApp(const MosaedApp());
}

class MosaedApp extends StatelessWidget {
  const MosaedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Arial',
        scaffoldBackgroundColor: const Color(0xffF7F9FA),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff159B72),
        ),
      ),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'حسابي',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: Colors.white,
          elevation: 0,
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                color: Colors.white,
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 48,
                      backgroundColor: Color(0xffE1F5ED),
                      child: Icon(
                        Icons.person,
                        size: 55,
                        color: Color(0xff159B72),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'أحمد محمد',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'ahmed@email.com',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 15),
                    OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.edit, size: 18),
                      label: const Text('تعديل الملف الشخصي'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xff159B72),
                        side: const BorderSide(
                          color: Color(0xff159B72),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              _buildSectionTitle('حسابي'),

              _buildMenuItem(
                Icons.shopping_bag_outlined,
                'طلباتي',
                'تابع طلبات الأدوية الخاصة بك',
              ),

              _buildMenuItem(
                Icons.favorite_border,
                'الصيدليات المفضلة',
                'الصيدليات التي قمت بحفظها',
              ),

              _buildMenuItem(
                Icons.location_on_outlined,
                'عناويني',
                'إدارة عناوين التوصيل',
              ),

              _buildMenuItem(
                Icons.notifications_none,
                'الإشعارات',
                'تابع آخر التحديثات',
              ),

              const SizedBox(height: 15),

              _buildSectionTitle('الإعدادات والدعم'),

              _buildMenuItem(
                Icons.settings_outlined,
                'الإعدادات',
                'إدارة إعدادات التطبيق',
              ),

              _buildMenuItem(
                Icons.help_outline,
                'المساعدة والدعم',
                'نحن هنا لمساعدتك',
              ),

              _buildMenuItem(
                Icons.info_outline,
                'عن تطبيق مساعد',
                'تعرف على التطبيق',
              ),

              const SizedBox(height: 15),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: ListTile(
                  tileColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  leading: const Icon(
                    Icons.logout,
                    color: Colors.red,
                  ),
                  title: const Text(
                    'تسجيل الخروج',
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () {},
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'مساعد - صحتك تهمنا ❤️',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 10,
      ),
      child: Align(
        alignment: Alignment.centerRight,
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xff159B72),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(
      IconData icon,
      String title,
      String subtitle,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 4,
      ),
      child: ListTile(
        tileColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        leading: Icon(
          icon,
          color: const Color(0xff159B72),
          size: 26,
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 12),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
        onTap: () {},
      ),
    );
  }
}
