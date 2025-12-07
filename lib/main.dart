import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CV Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home:  CvPage(),
    );
  }
}

class CvPage extends StatelessWidget {
   CvPage({super.key});

  // بيانات المستخدم (غير ثابتة هنا — لأنها بسيطة وسهلة التعديل)
  final String name = 'Ahmed khaled Alamoudi';
  final String role = 'Developer';
  final String email = '2003alamoudi@gmail.com';
  final String phone = '776467050';

  final List<String> qualifications = [
    'Bachelor of Computer Science, King Saud University (2022)',
    'Diploma in Web Development, Technical College (2020)',
  ];

  final List<String> skills = [
    'Flutter & Dart',
    'UI/UX Design',
    'REST APIs',
    'Git / GitHub',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CV'),
        elevation: 0,
      ),
      body: SafeArea(
        child: Container(
          color: Colors.blue[50],
          width: double.infinity,
          child: SingleChildScrollView( // مهم لتفادي overflow عندما الصفحة طويلة
            padding: const EdgeInsets.all(16.0),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18.0, vertical: 22.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // الدائرة للـ avatar
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.blueAccent,
                            // لو عندك صورة محلية: استخدم DecorationImage هنا
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          name,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          role,
                          style: TextStyle(
                              fontSize: 14, color: Colors.grey[700]),
                        ),
                        const SizedBox(height: 18),
                        const Divider(),
                        const SizedBox(height: 8),

                        // الايميل والهاتف
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Email:',
                                      style: TextStyle(
                                          color: Colors.blueAccent,
                                          fontWeight: FontWeight.w600)),
                                  const SizedBox(height: 6),
                                  Text(email),
                                ],
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Phone:',
                                      style: TextStyle(
                                          color: Colors.blueAccent,
                                          fontWeight: FontWeight.w600)),
                                  const SizedBox(height: 6),
                                  Text(phone),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        const Divider(),
                        const SizedBox(height: 12),

                        // المؤهلات
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Qualifications:',
                            style: TextStyle(
                                color: Colors.blue[700],
                                fontWeight: FontWeight.bold,
                                fontSize: 16),
                          ),
                        ),
                        const SizedBox(height: 8),
                        ...qualifications.map((q) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('•  ',
                                      style:
                                          TextStyle(fontWeight: FontWeight.bold)),
                                  Expanded(child: Text(q)),
                                ],
                              ),
                            )),

                        const SizedBox(height: 16),

                        // شريط توضيحي (مثلاً مثل الصورة)
                        Container(
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(6),
                            // هنا تقدر تحط صورة داخل ال container لو تريد
                          ),
                          child: const Center(
                              child: Text(
                            'Banner/attachment space',
                            style: TextStyle(color: Colors.black54),
                          )),
                        ),

                        const SizedBox(height: 16),

                        // المهارات
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Skills:',
                            style: TextStyle(
                                color: Colors.blue[700],
                                fontWeight: FontWeight.bold,
                                fontSize: 16),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: skills
                              .map((s) => Chip(
                                    label: Text(s),
                                    backgroundColor: Colors.blue[50],
                                  ))
                              .toList(),
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}