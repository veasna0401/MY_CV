import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

const ink = Color(0xFF0B0D0E);
const panel = Color(0xFF131719);
const accent = Color(0xFF3DE8C0);

// Change these values to update your details.
const githubUser = 'veasna0401';
const email = 'veasna145678@gmail.com';
const phone = '+855 81 782 129';
const instagram = 'Unio0410';

const sectionNames = [
  'About',
  'Projects',
  'Skills',
  'Experience',
  'Education',
  'Contact',
];

const skills = <String, List<String>>{
  'Networking': [
    'TCP/IP',
    'OSI Model',
    'IP Addressing',
    'Subnetting (Basic)',
    'Routing & Switching (Basic)',
    'LAN / WAN',
    'DNS',
    'DHCP',
  ],
  'Operating Systems': ['Linux', 'Windows'],
  'Programming': ['Java (Object-Oriented)'],
  'Software': ['Cisco Packet Tracer (Basic)', 'MATLAB', 'Microsoft Office'],
  'Soft Skills': [
    'Teamwork',
    'Communication',
    'Problem Solving',
    'Time Management',
    'Adaptability',
    'Quick Learner',
    'Customer Service',
    'Responsibility',
  ],
};

class Project {
  const Project(this.icon, this.name, this.summary, this.tags);

  final IconData icon;
  final String name;
  final String summary;
  final List<String> tags;
}

const projects = [
  Project(
    Icons.smart_toy,
    'ESP32 Robot Car',
    'An academic project: a robot car controlled over Wi-Fi using an ESP32.',
    ['ESP32', 'Wi-Fi', 'Robotics'],
  ),
  Project(
    Icons.calculate,
    'Java Calculator',
    'An academic project: a calculator application written in Java.',
    ['Java', 'Application'],
  ),
];

class Study {
  const Study(this.years, this.school, this.detail);

  final String years;
  final String school;
  final String detail;
}

const studies = [
  Study('2026', 'Pannasastra University of Cambodia (PUC)',
      'English Program, Institute of Foreign Languages'),
  Study('2024 – Present', 'Institute of Technology of Cambodia',
      'Year 4, Telecommunication and Networking Engineering'),
  Study('2021 – Present', 'Royal University of Phnom Penh',
      'Bachelor of Mathematics'),
  Study('2018 – 2021', 'Prey Deum Thneung High School', 'Graduated'),
  Study('2015 – 2018', 'Prey Toeng Secondary School', 'Certificate'),
];

const duties = [
  'Assisted customers in selecting Cambodian artwork, sculptures, furniture and home décor.',
  'Provided professional customer service and product recommendations.',
  'Processed sales transactions accurately and efficiently.',
  'Maintained attractive product displays and showroom organization.',
  'Managed inventory and supported daily store operations.',
  'Worked closely with team members to provide an excellent shopping experience.',
];

Future<void> openLink(String link) async {
  await launchUrl(Uri.parse(link));
}

Future<void> copyText(BuildContext context, String text) async {
  await Clipboard.setData(ClipboardData(text: text));
  if (!context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('Copied: $text')),
  );
}

void main() => runApp(const PortfolioApp());

class PortfolioApp extends StatefulWidget {
  const PortfolioApp({super.key});

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  bool dark = true;

  ThemeData theme(Brightness brightness) {
    final night = brightness == Brightness.dark;
    return ThemeData(
      scaffoldBackgroundColor: night ? ink : const Color(0xFFF7F3EC),
      cardTheme: CardThemeData(
        color: night ? panel : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: accent.withValues(alpha: 0.35)),
        ),
      ),
      colorScheme: ColorScheme.fromSeed(
        seedColor: accent,
        brightness: brightness,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CHHUON VEASNA | Portfolio',
      debugShowCheckedModeBanner: false,
      theme: theme(Brightness.light),
      darkTheme: theme(Brightness.dark),
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      home: HomePage(
        dark: dark,
        onToggleTheme: () => setState(() => dark = !dark),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.dark,
    required this.onToggleTheme,
  });

  final bool dark;
  final VoidCallback onToggleTheme;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final scroll = ScrollController();
  final keys = {for (final name in sectionNames) name: GlobalKey()};
  double progress = 0;
  bool showTop = false;

  @override
  void initState() {
    super.initState();
    scroll.addListener(onScroll);
  }

  @override
  void dispose() {
    scroll.dispose();
    super.dispose();
  }

  void onScroll() {
    final max = scroll.position.maxScrollExtent;
    setState(() {
      progress = max > 0 ? (scroll.offset / max).clamp(0.0, 1.0) : 0;
      showTop = scroll.offset > 400;
    });
  }

  void goTo(String name) {
    final target = keys[name]?.currentContext;
    if (target == null) return;
    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }

  void goTop() {
    scroll.animateTo(
      0,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }

  Widget section(String name, Widget child) {
    return Center(
      key: keys[name],
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1100),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 8),
          child: Reveal(
            controller: scroll,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (name != 'About') ...[
                  Text(
                    name,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontFamily: 'serif',
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: SizedBox(
                      width: 64,
                      child: Divider(thickness: 3, color: accent),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                child,
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 800;
    return Scaffold(
      appBar: AppBar(
        title: const Text('CHHUON VEASNA | Portfolio'),
        actions: [
          if (wide)
            for (final name in sectionNames)
              TextButton(
                onPressed: () => goTo(name),
                child: Text(name),
              ),
          IconButton(
            tooltip: widget.dark ? 'Light mode' : 'Dark mode',
            icon: Icon(widget.dark ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onToggleTheme,
          ),
          if (!wide)
            PopupMenuButton<String>(
              tooltip: 'Menu',
              icon: const Icon(Icons.menu),
              onSelected: goTo,
              itemBuilder: (context) => [
                for (final name in sectionNames)
                  PopupMenuItem(value: name, child: Text(name)),
              ],
            ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(value: progress),
        ),
      ),
      floatingActionButton: showTop
          ? FloatingActionButton(
              tooltip: 'Back to top',
              onPressed: goTop,
              child: const Icon(Icons.arrow_upward),
            )
          : null,
      body: SingleChildScrollView(
        controller: scroll,
        child: Column(
          children: [
            Hero1(
              onProjects: () => goTo('Projects'),
              onContact: () => goTo('Contact'),
            ),
            section('About', const AboutSection()),
            section('Projects', const ProjectsSection()),
            section('Skills', const SkillsSection()),
            section('Experience', const ExperienceSection()),
            section('Education', const EducationSection()),
            section('Contact', const ContactSection()),
            const Padding(
              padding: EdgeInsets.all(32),
              child: Text('© 2026 Chhuon Veasna'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Fades a section in the first time it scrolls into view.
class Reveal extends StatefulWidget {
  const Reveal({super.key, required this.controller, required this.child});

  final ScrollController controller;
  final Widget child;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> {
  bool visible = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(check);
    WidgetsBinding.instance.addPostFrameCallback((_) => check());
  }

  @override
  void dispose() {
    widget.controller.removeListener(check);
    super.dispose();
  }

  void check() {
    if (visible || !mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    if (top < MediaQuery.sizeOf(context).height - 60) {
      setState(() => visible = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: visible ? 1 : 0,
      duration: const Duration(milliseconds: 700),
      child: AnimatedSlide(
        offset: visible ? Offset.zero : const Offset(0, 0.05),
        duration: const Duration(milliseconds: 700),
        child: widget.child,
      ),
    );
  }
}

/// Types each phrase letter by letter.
class TypingText extends StatefulWidget {
  const TypingText({super.key});

  @override
  State<TypingText> createState() => _TypingTextState();
}

class _TypingTextState extends State<TypingText> {
  static const phrases = [
    'Year 4 Telecom & Networking Student',
    'Seeking a 3-month internship',
    'Java and ESP32 projects',
  ];

  Timer? timer;
  int phrase = 0;
  int length = 0;
  int pause = 0;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(milliseconds: 80), (_) => tick());
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void tick() {
    setState(() {
      if (length < phrases[phrase].length) {
        length++;
      } else if (pause < 20) {
        pause++;
      } else {
        phrase = (phrase + 1) % phrases.length;
        length = 0;
        pause = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      '${phrases[phrase].substring(0, length)}|',
      textAlign: TextAlign.center,
      style: const TextStyle(fontSize: 18, color: Colors.white),
    );
  }
}

void showImage(BuildContext context, String path) {
  showDialog<void>(
    context: context,
    builder: (context) => Dialog(
      backgroundColor: ink,
      child: Stack(
        alignment: Alignment.topRight,
        children: [
          InteractiveViewer(child: Image.asset(path)),
          IconButton.filled(
            tooltip: 'Close',
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close),
          ),
        ],
      ),
    ),
  );
}

/// A rounded photo with a accent frame. Tap to enlarge.
class Photo extends StatelessWidget {
  const Photo(this.path, {super.key, required this.width});

  final String path;
  final double width;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => showImage(context, path),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: Container(
          width: width,
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            border: Border.all(color: accent),
            borderRadius: BorderRadius.circular(22),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: AspectRatio(
              aspectRatio: 3 / 4,
              child: Image.asset(
                path,
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class Hero1 extends StatelessWidget {
  const Hero1({super.key, required this.onProjects, required this.onContact});

  final VoidCallback onProjects;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 800;
    final align = wide ? CrossAxisAlignment.start : CrossAxisAlignment.center;
    final textAlign = wide ? TextAlign.left : TextAlign.center;

    final intro = Column(
      crossAxisAlignment: align,
      children: [
        const Text(
          'HELLO, I AM',
          style: TextStyle(color: accent, letterSpacing: 6),
        ),
        const SizedBox(height: 12),
        Text(
          'Chhuon Veasna',
          textAlign: textAlign,
          style: const TextStyle(
            fontFamily: 'serif',
            fontSize: 48,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        const TypingText(),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: wide ? WrapAlignment.start : WrapAlignment.center,
          children: [
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: accent,
                foregroundColor: ink,
              ),
              onPressed: onProjects,
              icon: const Icon(Icons.work),
              label: const Text('My projects'),
            ),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: accent,
                side: const BorderSide(color: accent),
              ),
              onPressed: onContact,
              icon: const Icon(Icons.send),
              label: const Text('Contact me'),
            ),
          ],
        ),
      ],
    );

    const portrait = Photo('assets/studio.jpg', width: 300);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 56),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [ink, Color(0xFF0F2A24)],
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: wide
              ? Row(
                  children: [
                    Expanded(child: intro),
                    const SizedBox(width: 40),
                    portrait,
                  ],
                )
              : Column(
                  children: [portrait, const SizedBox(height: 32), intro],
                ),
        ),
      ),
    );
  }
}

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  Widget feature(IconData icon, String title, String detail) {
    return HoverCard(
      onTap: () {},
      width: 260,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: accent),
          const SizedBox(height: 10),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(detail),
        ],
      ),
    );
  }

  Widget stat(String value, String label) {
    return SizedBox(
      width: 130,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w900,
              color: accent,
            ),
          ),
          Text(label, style: const TextStyle(letterSpacing: 1)),
        ],
      ),
    );
  }

  Widget language(String name, String level, double value) {
    return SizedBox(
      width: 170,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          LinearProgressIndicator(value: value, color: accent),
          const SizedBox(height: 4),
          Text(level),
        ],
      ),
    );
  }

  Widget details(BuildContext context) {
    const big = TextStyle(fontSize: 56, fontWeight: FontWeight.w900, height: 1);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('ABOUT', style: big),
        Text(
          'ME.',
          style: big.copyWith(color: Theme.of(context).colorScheme.primary),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.only(left: 16),
          decoration: const BoxDecoration(
            border: Border(left: BorderSide(color: accent, width: 3)),
          ),
          child: const Text(
            'I am a fourth-year Telecommunication and Networking Engineering '
            'student at the Institute of Technology of Cambodia. '
            'I am seeking a three-month internship to gain '
            'practical experience and contribute to a professional engineering '
            'team.',
          ),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            feature(Icons.lan, 'NETWORKING',
                'TCP/IP, subnetting, routing and switching (basic).'),
            feature(Icons.code, 'PROGRAMMING',
                'Object-oriented programming in Java.'),
            feature(
                Icons.memory, 'HARDWARE', 'ESP32 Wi-Fi controlled robot car.'),
            feature(Icons.support_agent, 'SERVICE',
                'Sales and customer service since 2022.'),
          ],
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 20,
          runSpacing: 16,
          children: [
            stat('4+', 'YEARS IN SALES'),
            stat('2', 'PROJECTS'),
            stat('14', 'TECH SKILLS'),
            stat('3', 'LANGUAGES'),
          ],
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 20,
          runSpacing: 16,
          children: [
            language('Khmer', 'Native', 1),
            language('English', 'Intermediate', 0.6),
            language('French', 'Basic', 0.25),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        if (box.maxWidth < 760) {
          return Column(
            children: [
              const Photo('assets/outdoor.jpg', width: 280),
              const SizedBox(height: 24),
              details(context),
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Photo('assets/outdoor.jpg', width: 380),
            const SizedBox(width: 32),
            Expanded(child: details(context)),
          ],
        );
      },
    );
  }
}

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  void details(BuildContext context, Project project) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        icon: Icon(project.icon, size: 48),
        title: Text(project.name),
        content: Text(project.summary),
        actions: [
          TextButton(
            onPressed: () => openLink('https://github.com/$githubUser'),
            child: const Text('My GitHub'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: [
        for (final project in projects)
          HoverCard(
            onTap: () => details(context, project),
            child: Column(
              children: [
                Icon(project.icon, size: 56),
                const SizedBox(height: 12),
                Text(
                  project.name,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  alignment: WrapAlignment.center,
                  children: [
                    for (final tag in project.tags) Chip(label: Text(tag)),
                  ],
                ),
                const SizedBox(height: 8),
                const Text('Tap for details'),
              ],
            ),
          ),
      ],
    );
  }
}

/// A card that grows slightly under the mouse.
class HoverCard extends StatefulWidget {
  const HoverCard({
    super.key,
    required this.child,
    required this.onTap,
    this.width = 290,
  });

  final double width;

  final Widget child;
  final VoidCallback onTap;

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: AnimatedScale(
        scale: hover ? 1.04 : 1,
        duration: const Duration(milliseconds: 200),
        child: SizedBox(
          width: widget.width,
          child: Card(
            elevation: hover ? 8 : 1,
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: widget.onTap,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: widget.child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SkillsSection extends StatefulWidget {
  const SkillsSection({super.key});

  @override
  State<SkillsSection> createState() => _SkillsSectionState();
}

class _SkillsSectionState extends State<SkillsSection> {
  String selected = 'All';
  String query = '';

  @override
  Widget build(BuildContext context) {
    final shown = [
      for (final group in skills.entries)
        if (selected == 'All' || selected == group.key)
          for (final skill in group.value)
            if (skill.toLowerCase().contains(query.toLowerCase())) skill,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          decoration: const InputDecoration(
            labelText: 'Search skills',
            prefixIcon: Icon(Icons.search),
            border: OutlineInputBorder(),
          ),
          onChanged: (value) => setState(() => query = value),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final name in ['All', ...skills.keys])
              ChoiceChip(
                label: Text(name),
                selected: selected == name,
                onSelected: (_) => setState(() => selected = name),
              ),
          ],
        ),
        const SizedBox(height: 16),
        if (shown.isEmpty)
          const Text('No matching skills.')
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final skill in shown)
                Chip(
                  avatar: const Icon(Icons.check_circle, size: 18),
                  label: Text(skill),
                ),
            ],
          ),
      ],
    );
  }
}

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ExpansionTile(
        initiallyExpanded: true,
        leading: const Icon(Icons.storefront),
        title: const Text('Sales Assistant · PAVILLON D’ASIE'),
        subtitle: const Text('Phnom Penh · 4 June 2022 – Present'),
        children: [
          for (final duty in duties)
            ListTile(
              dense: true,
              leading: const Icon(Icons.arrow_right),
              title: Text(duty),
            ),
        ],
      ),
    );
  }
}

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final study in studies)
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.school)),
              title: Text(study.school),
              subtitle: Text('${study.years}\n${study.detail}'),
              isThreeLine: true,
            ),
          ),
      ],
    );
  }
}

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final form = GlobalKey<FormState>();
  final name = TextEditingController();
  final message = TextEditingController();

  @override
  void dispose() {
    name.dispose();
    message.dispose();
    super.dispose();
  }

  void send() {
    if (!form.currentState!.validate()) return;
    final subject = Uri.encodeComponent('Portfolio message from ${name.text}');
    final body = Uri.encodeComponent(message.text);
    openLink('mailto:$email?subject=$subject&body=$body');
  }

  Widget contact(IconData icon, String label, String value, String link) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(label),
        subtitle: Text(value),
        onTap: () => openLink(link),
        trailing: IconButton(
          tooltip: 'Copy',
          icon: const Icon(Icons.copy),
          onPressed: () => copyText(context, value),
        ),
      ),
    );
  }

  Widget field(TextEditingController controller, String label, int lines) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        maxLines: lines,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'Please enter your ${label.toLowerCase()}';
          }
          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        contact(Icons.email, 'Email', email, 'mailto:$email'),
        contact(Icons.phone, 'Phone', phone, 'tel:+85581782129'),
        contact(Icons.camera_alt, 'Instagram', instagram,
            'https://www.instagram.com/$instagram/'),
        contact(
            Icons.code, 'GitHub', githubUser, 'https://github.com/$githubUser'),
        const SizedBox(height: 24),
        Form(
          key: form,
          child: Column(
            children: [
              field(name, 'Name', 1),
              field(message, 'Message', 4),
              FilledButton.icon(
                onPressed: send,
                icon: const Icon(Icons.send),
                label: const Text('Write email'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Card(
          child: ListTile(
            leading: Icon(Icons.person),
            title: Text('Reference: Dr. Sokchenda Sreng'),
            subtitle: Text(
              'Head of the Department of Telecommunication and Network '
              'Engineering, ITC. Contact details available on request.',
            ),
          ),
        ),
      ],
    );
  }
}
