import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyStudentApp());
}

class MyStudentApp extends StatefulWidget {
  const MyStudentApp({super.key});

  @override
  State<MyStudentApp> createState() => _MyStudentAppState();
}

class _MyStudentAppState extends State<MyStudentApp> {
  int _index = 0;

  // ---------- ข้อมูล ----------
  final ImageProvider avatarImage = const AssetImage('assets/image/Premruedee.jpg');
  final String fullName = 'เปรมฤดี สาริยา';
  final String faculty = 'คณะวิทยาศาสตร์และเทคโนโลยี';
  final String major = 'สาขาเทคโนโลยีดิจิทัล เอกวิทยาการคอมพิวเตอร์';
  final String studentId = '6610886121';

  final List<EduItem> education = const [
    EduItem(level: 'อนุบาล', school: 'โรงเรียนวัดนิกรรังสฤษฎ์', years: '2007 - 2010', icon: Icons.child_care),
    EduItem(level: 'ประถม', school: 'โรงเรียนวัดนิกรรังสฤษฎ์', years: '2011 - 2016', icon: Icons.school_outlined),
    EduItem(level: 'มัธยม', school: 'โรงเรียนย่านตาขาวรัฐชนูปถัมภ์', years: '2017 - 2022', icon: Icons.school),
    EduItem(level: 'มหาวิทยาลัย', school: 'มหาวิทยาลัยราชภัฏภูเก็ต', years: '2023 - ปัจจุบัน', icon: Icons.account_balance),
  ];

  final List<WorkItem> works = const [
    WorkItem(title: 'ประกวดดาวคณะวิทยาศาสตร์และเทคโนโลยี', desc: 'รองชนะเลิศอันดับ1', year: '2023'),
    WorkItem(title: 'perfume-consultant', desc: 'ChatBot', year: '2025'),
  ];

  final ContactInfo contact = const ContactInfo(
    email: 's6610886121@pkru.ac.th',
    phone: '093-582-4370',
    lineId: '0931828904',
    facebook: 'Premruedee Sariya',
    github: 'spy21470',
  );

  // ---------- พาเลตเอิร์ทโทน ----------
  // โทนอบอุ่น สบายตา
  static const _bg = Color(0xFFF3EFE7);      // ไข่ไก่อ่อน
  static const _surface = Color(0xFFFAF7F0); // ครีมอ่อน
  static const _primary = Color(0xFF7A6A57); // น้ำตาลอ่อน (taupe)
  static const _secondary = Color(0xFFBFA58A); // เบจ
  static const _tertiary = Color(0xFF8C9A6D);  // เขียวมะกอกอ่อน

  @override
  Widget build(BuildContext context) {
    final pages = [
      ProfilePage(
        avatarImage: avatarImage,
        fullName: fullName,
        faculty: faculty,
        major: major,
        studentId: studentId,
      ),
      EducationPage(items: education),
      WorksPage(items: works),
      ContactPage(info: contact),
    ];

    final titles = ['โปรไฟล์', 'ประวัติการศึกษา', 'ผลงาน', 'ติดต่อ'];

    final colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: _primary,
      onPrimary: Colors.white,
      secondary: _secondary,
      onSecondary: Colors.white,
      tertiary: _tertiary,
      onTertiary: Colors.white,
      error: const Color(0xFFBA1A1A),
      onError: Colors.white,
      background: _bg,
      onBackground: const Color(0xFF2D2A26),
      surface: _surface,
      onSurface: const Color(0xFF2D2A26),
      surfaceContainerHighest: Colors.white,
    );

    return MaterialApp(
      title: 'Student Intro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: _bg,
        appBarTheme: AppBarTheme(
          backgroundColor: _bg,
          foregroundColor: colorScheme.onBackground,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 18,
            letterSpacing: 0.2,
          ),
        ),
        cardTheme: CardThemeData(
        color: colorScheme.surface,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        margin: const EdgeInsets.symmetric(vertical: 8),
      ),
        listTileTheme: ListTileThemeData(
          iconColor: _primary,
          textColor: colorScheme.onSurface,
          dense: true,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        ),
        chipTheme: ChipThemeData(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          backgroundColor: _bg,
          side: BorderSide(color: _secondary.withOpacity(0.4)),
          labelStyle: TextStyle(color: colorScheme.onSurface),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        ),
        dividerTheme: DividerThemeData(
          color: _primary.withOpacity(0.08),
          thickness: 1,
          space: 0,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: _surface,
          indicatorColor: _secondary.withOpacity(0.25),
          surfaceTintColor: Colors.transparent,
          iconTheme: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return IconThemeData(color: selected ? _primary : _primary.withOpacity(0.55));
          }),
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return TextStyle(
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected ? _primary : _primary.withOpacity(0.7),
            );
          }),
          elevation: 0,
          height: 64,
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(fontSize: 14, height: 1.4),
          titleMedium: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: Text(titles[_index])),
        body: SafeArea(child: pages[_index]),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'โปรไฟล์'),
            NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'การศึกษา'),
            NavigationDestination(icon: Icon(Icons.workspace_premium_outlined), selectedIcon: Icon(Icons.workspace_premium), label: 'ผลงาน'),
            NavigationDestination(icon: Icon(Icons.mail_outline), selectedIcon: Icon(Icons.mail), label: 'ติดต่อ'),
          ],
        ),
      ),
    );
  }
}

// =================== PROFILE PAGE ===================
class ProfilePage extends StatelessWidget {
  final ImageProvider avatarImage;
  final String fullName;
  final String faculty;
  final String major;
  final String studentId;

  const ProfilePage({
    super.key,
    required this.avatarImage,
    required this.fullName,
    required this.faculty,
    required this.major,
    required this.studentId,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Header Card แบบมินิมอล
        Container(
          decoration: BoxDecoration(
            color: cs.surface,
            borderRadius: BorderRadius.circular(24),
          ),
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 42,
                backgroundImage: avatarImage,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(fullName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Text('$faculty • $major', style: TextStyle(color: cs.onSurface.withOpacity(0.7))),
                    const SizedBox(height: 4),
                    Text('รหัสนักศึกษา: $studentId', style: TextStyle(color: cs.onSurface.withOpacity(0.7))),
                  ],
                ),
              )
            ],
          ),
        ),
        const SizedBox(height: 16),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('เกี่ยวกับฉัน', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                const SizedBox(height: 10),
                Text(
                  'นักศึกษาวิทยาการคอมพิวเตอร์ที่หลงใหลการพัฒนา Mobile App '
                  'มุ่งเน้นการออกแบบที่เรียบง่าย ใช้งานง่าย และมีคุณค่าในโลกจริง '
                  'รักการทดลองเทคโนโลยีใหม่ ๆ และต่อยอดเป็นโปรเจกต์จริงเพื่อเติบโตสู่สายงานอย่างมืออาชีพ',
                  style: TextStyle(color: cs.onSurface.withOpacity(0.9)),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        const Text('ทักษะหลัก', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        const _SkillBar(label: 'Flutter/Dart', value: 0.50),
        const _SkillBar(label: 'Java', value: 0.60),
        const _SkillBar(label: 'Python', value: 0.30),
      ],
    );
  }
}

class _SkillBar extends StatelessWidget {
  final String label;
  final double value;
  const _SkillBar({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          SizedBox(width: 140, child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600))),
          const SizedBox(width: 12),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: value,
                minHeight: 10,
                backgroundColor: cs.surface.withOpacity(0.8),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text('${(value * 100).round()}%'),
        ],
      ),
    );
  }
}

// =================== EDUCATION PAGE ===================
class EducationPage extends StatelessWidget {
  final List<EduItem> items;
  const EducationPage({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemBuilder: (context, i) {
        final e = items[i];
        return Card(
          child: ListTile(
            leading: CircleAvatar(
              radius: 18,
              backgroundColor: cs.secondary.withOpacity(0.2),
              child: Icon(e.icon, color: cs.primary),
            ),
            title: Text('${e.level} • ${e.school}', style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text(e.years),
          ),
        );
      },
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemCount: items.length,
    );
  }
}

class EduItem {
  final String level;
  final String school;
  final String years;
  final IconData icon;
  const EduItem({required this.level, required this.school, required this.years, required this.icon});
}

// =================== WORKS PAGE ===================
class WorksPage extends StatelessWidget {
  final List<WorkItem> items;
  const WorksPage({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('ผลงาน/กิจกรรมในมหาวิทยาลัย', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        ...items.map((w) => _WorkCard(item: w, cs: cs)).toList(),
      ],
    );
  }
}

class _WorkCard extends StatelessWidget {
  final WorkItem item;
  final ColorScheme cs;
  const _WorkCard({required this.item, required this.cs});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.workspace_premium_outlined, color: cs.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(item.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                ),
                Chip(label: Text(item.year)),
              ],
            ),
            const SizedBox(height: 10),
            Text(item.desc),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: const [
                Chip(label: Text('Problem Solving')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class WorkItem {
  final String title;
  final String desc;
  final String year;
  const WorkItem({required this.title, required this.desc, required this.year});
}

// =================== CONTACT PAGE ===================
class ContactPage extends StatelessWidget {
  final ContactInfo info;
  const ContactPage({super.key, required this.info});

  void _copy(BuildContext context, String text) async {
    await Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('คัดลอก: $text')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Column(
            children: [
              ListTile(
                leading: Icon(Icons.email_outlined, color: cs.primary),
                title: Text(info.email),
                subtitle: const Text('Email'),
                trailing: IconButton(
                  icon: const Icon(Icons.copy),
                  onPressed: () => _copy(context, info.email),
                ),
              ),
              const Divider(height: 0),
              ListTile(
                leading: Icon(Icons.phone_outlined, color: cs.primary),
                title: Text(info.phone),
                subtitle: const Text('Phone'),
                trailing: IconButton(
                  icon: const Icon(Icons.copy),
                  onPressed: () => _copy(context, info.phone),
                ),
              ),
              const Divider(height: 0),
              ListTile(
                leading: Icon(Icons.chat_bubble_outline, color: cs.primary),
                title: Text(info.lineId),
                subtitle: const Text('LINE ID'),
                trailing: IconButton(
                  icon: const Icon(Icons.copy),
                  onPressed: () => _copy(context, info.lineId),
                ),
              ),
              const Divider(height: 0),
              ListTile(
                leading: Icon(Icons.facebook, color: cs.primary),
                title: Text(info.facebook),
                subtitle: const Text('Facebook'),
                trailing: IconButton(
                  icon: const Icon(Icons.copy),
                  onPressed: () => _copy(context, info.facebook),
                ),
              ),
              const Divider(height: 0),
              ListTile(
                leading: Icon(Icons.code, color: cs.primary),
                title: Text(info.github),
                subtitle: const Text('GitHub'),
                trailing: IconButton(
                  icon: const Icon(Icons.copy),
                  onPressed: () => _copy(context, info.github),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'หมายเหตุ: แตะไอคอนคัดลอกเพื่อคัดลอกไปใช้ที่อื่นได้ทันที',
          textAlign: TextAlign.center,
          style: TextStyle(color: cs.onBackground.withOpacity(0.6)),
        )
      ],
    );
  }
}

class ContactInfo {
  final String email;
  final String phone;
  final String lineId;
  final String facebook;
  final String github;
  const ContactInfo({
    required this.email,
    required this.phone,
    required this.lineId,
    required this.facebook,
    required this.github,
  });
}
