
import 'package:flutter/material.dart';

void main() {
  runApp(const JikiApp());
}

class JikiApp extends StatelessWidget {
  const JikiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'JIKI',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF111722),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD7B779),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const JikiHome(),
    );
  }
}

class JikiHome extends StatelessWidget {
  const JikiHome({super.key});

  final List<Map<String, dynamic>> sections = const [
    {'name': 'سوق جيكي', 'icon': Icons.storefront},
    {'name': 'مجلس جيكي', 'icon': Icons.forum},
    {'name': 'ساحة جيكي', 'icon': Icons.people},
    {'name': 'حكايات بلا أبواب', 'icon': Icons.auto_stories},
    {'name': 'ركن الهدوء', 'icon': Icons.spa},
    {'name': 'أكاديمية جيكي', 'icon': Icons.school},
    {'name': 'فرص جيكي', 'icon': Icons.work},
    {'name': 'جيجي', 'icon': Icons.auto_awesome},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'JIKI',
          style: TextStyle(
            color: Color(0xFFD7B779),
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 25),
            const Icon(
              Icons.auto_awesome,
              color: Color(0xFFD7B779),
              size: 65,
            ),
            const SizedBox(height: 15),
            const Text(
              'أهلاً بك في جيكي',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'نصنع المهارة، ونمنح الحرية',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFFD7B779),
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 35),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: sections.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 1.2,
              ),
              itemBuilder: (context, index) {
                final section = sections[index];
                return Card(
                  color: const Color(0xFF202638),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            '${section['name']} - قريباً',
                          ),
                        ),
                      );
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          section['icon'] as IconData,
                          color: const Color(0xFFD7B779),
                          size: 34,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          section['name'] as String,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 25),
            const Text(
              'JIKI — MORE THAN A BRAND',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFFD7B779),
                letterSpacing: 2,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
