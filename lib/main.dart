import 'package:flutter/material.dart';
import 'market_page.dart';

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
        scaffoldBackgroundColor: const Color(0xFF11131A),
        fontFamily: 'Arial',
        useMaterial3: true,
      ),
      home: const JikiHome(),
    );
  }
}

class JikiSection {
  final String title;
  final String subtitle;
  final String description;
  final IconData icon;
  final Color color;
  final List<String> features;

  const JikiSection({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
    required this.color,
    required this.features,
  });
}

const sections = [
  JikiSection(
    title: 'سوق جيكي',
    subtitle: 'تسوّق واكتشف',
    description: 'مساحتك لاكتشاف المنتجات والخدمات والتواصل مع أصحابها.',
    icon: Icons.shopping_bag_outlined,
    color: Color(0xFFB88755),
    features: ['تصفح المنتجات', 'البحث والتصنيفات', 'سلة التسوق', 'طلب المنتجات'],
  ),
  JikiSection(
    title: 'مجلس جيكي',
    subtitle: 'مكان يجمعنا',
    description: 'مجلس واحد للتعارف والحوار وتبادل الأفكار باحترام.',
    icon: Icons.groups_outlined,
    color: Color(0xFFD69A69),
    features: ['الغرفة الجماعية', 'المحادثات', 'مشاركة الصور', 'قواعد المجلس'],
  ),
  JikiSection(
    title: 'ساحة جيكي',
    subtitle: 'شارك ما تحب',
    description: 'مساحة للنشر والتعبير ومشاركة اللحظات والأفكار.',
    icon: Icons.photo_library_outlined,
    color: Color(0xFFE69B75),
    features: ['إنشاء منشور', 'الصور والمحتوى', 'التفاعل والتعليقات', 'منشوراتي'],
  ),
  JikiSection(
    title: 'حكايات بلا أبواب',
    subtitle: 'هنا تُسمع الحكايات',
    description: 'مساحة آمنة لكتابة الحكايات والتجارب ومشاركة الكلمات.',
    icon: Icons.menu_book_outlined,
    color: Color(0xFFB58ABF),
    features: ['كتابة حكاية', 'قراءة الحكايات', 'حكاياتي', 'التفاعل باحترام'],
  ),
  JikiSection(
    title: 'ركن الهدوء',
    subtitle: 'خذ وقتك لنفسك',
    description: 'حديقة افتراضية هادئة، لكل عضو شجرته ومساحته الخاصة.',
    icon: Icons.park_outlined,
    color: Color(0xFF78B88C),
    features: ['حديقتي', 'شجرتي الخاصة', 'حيواني الأليف', 'لحظات هدوء'],
  ),
  JikiSection(
    title: 'أكاديمية جيكي',
    subtitle: 'تعلّم في وقتك',
    description: 'مساحة للدروس والمحاضرات والمعرفة وتطوير المهارات.',
    icon: Icons.school_outlined,
    color: Color(0xFF78A9D5),
    features: ['المحاضرات', 'الدروس', 'موادي التعليمية', 'تقدمي في التعلم'],
  ),
  JikiSection(
    title: 'فرص جيكي',
    subtitle: 'اكتشف فرصتك',
    description: 'مساحة لاكتشاف الفرص والمبادرات والخدمات.',
    icon: Icons.lightbulb_outline,
    color: Color(0xFFE2C16D),
    features: ['الفرص المتاحة', 'إضافة فرصة', 'طلب المشاركة', 'فرصي'],
  ),
  JikiSection(
    title: 'جيجي',
    subtitle: 'مساعدتك داخل جيكي',
    description: 'رفيقك الرقمي لمساعدتك في التعرف على أقسام جيكي واستخدامها.',
    icon: Icons.auto_awesome,
    color: Color(0xFFD8B5F0),
    features: ['التعرف على جيكي', 'المساعدة والإرشاد', 'الأسئلة الشائعة', 'اقتراحاتك'],
  ),
];

class JikiHome extends StatelessWidget {
  const JikiHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF11131A),
        title: const Text(
          'JIKI',
          style: TextStyle(
            color: Color(0xFFE8C779),
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
            fontSize: 25,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.account_circle_outlined,
              color: Color(0xFFE8C779),
            ),
          ),
        ],
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF29251D), Color(0xFF171820)],
                ),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: const Color(0xFF806A3D)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'أهلاً بك في جيكي ✨',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFE8C779),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'مساحتك للتعلم والتسوق والهدوء والتواصل.',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 18),
              child: Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'اكتشف عالم جيكي',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 19,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                itemCount: sections.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.12,
                ),
                itemBuilder: (context, index) {
                  final section = sections[index];

                  return InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => index == 0
                              ? const MarketPage()
                              : SectionPage(section: section),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: const Color(0xFF22242D),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: section.color.withOpacity(0.55),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(section.icon, color: section.color, size: 36),
                          const SizedBox(height: 12),
                          Text(
                            section.title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            section.subtitle,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white60,
                              fontSize: 11,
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

class SectionPage extends StatelessWidget {
  final JikiSection section;

  const SectionPage({super.key, required this.section});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF151820),
      appBar: AppBar(
        backgroundColor: const Color(0xFF151820),
        iconTheme: IconThemeData(color: section.color),
        title: Text(
          section.title,
          style: TextStyle(
            color: section.color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: section.color.withOpacity(0.13),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: section.color.withOpacity(0.5),
                ),
              ),
              child: Column(
                children: [
                  Icon(section.icon, size: 58, color: section.color),
                  const SizedBox(height: 16),
                  Text(
                    section.subtitle,
                    style: TextStyle(
                      color: section.color,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    section.description,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                      height: 1.7,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            const Text(
              'اكتشف القسم',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            ...section.features.map(
              (feature) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(17),
                decoration: BoxDecoration(
                  color: const Color(0xFF242833),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: section.color.withOpacity(0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.circle, color: section.color, size: 10),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        feature,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.arrow_back_ios_new,
                      color: section.color,
                      size: 15,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'هذه واجهة البداية للقسم. ستتم إضافة وظائفه تدريجياً.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: section.color,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
