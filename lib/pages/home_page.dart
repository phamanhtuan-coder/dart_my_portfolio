import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../portfolio_data.dart';

class HomePage extends StatefulWidget {
  const HomePage(
      {super.key,
      required this.vietnamese,
      required this.onToggleLanguage,
      required this.onToggleTheme});
  final bool vietnamese;
  final VoidCallback onToggleLanguage, onToggleTheme;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final hero = GlobalKey(),
      work = GlobalKey(),
      career = GlobalKey(),
      contact = GlobalKey();
  final scroll = ScrollController();
  String filter = 'All';
  String t(String en, String vi) => widget.vietnamese ? vi : en;
  bool get dark => Theme.of(context).brightness == Brightness.dark;
  Color get ink => dark ? const Color(0xfff0edf8) : const Color(0xff211b29);
  Color get muted => dark ? const Color(0xffc3bad3) : const Color(0xff5e5066);
  Color get accent => Theme.of(context).colorScheme.primary;
  Color get border => dark ? const Color(0xff373045) : const Color(0xffe2d5df);
  Color get panel => dark ? const Color(0xff1c1828) : const Color(0xfffffcf9);

  @override
  void dispose() {
    scroll.dispose();
    super.dispose();
  }

  void jump(GlobalKey key) {
    final target = key.currentContext;
    if (target == null) return;
    Scrollable.ensureVisible(target,
        alignment: .02,
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 390),
        curve: Curves.easeOutCubic);
  }

  Future<void> open(String value) async {
    var opened = false;
    try {
      opened = await launchUrl(Uri.parse(value),
          mode: LaunchMode.externalApplication);
    } catch (_) {/* Fall back to copying if the platform has no handler. */}
    if (!mounted || opened) return;
    await Clipboard.setData(
        ClipboardData(text: value.replaceFirst('mailto:', '')));
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(t('Link copied', 'Đã sao chép liên kết'))));
    }
  }

  Text heading(String value, double size) => Text(value,
      style: TextStyle(
          color: ink,
          fontSize: size,
          height: 1.09,
          fontWeight: FontWeight.w800,
          letterSpacing: size >= 38 ? -1.8 : -.45));

  Text body(String value, {double size = 15}) =>
      Text(value, style: TextStyle(fontSize: size, height: 1.62, color: muted));

  Widget label(String value) => Text(value,
      style: TextStyle(
          color: accent,
          fontSize: 11,
          fontWeight: FontWeight.w800,
          letterSpacing: 2.2));

  BoxDecoration surface({Color? color}) => BoxDecoration(
      color: color ?? panel,
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: border));

  Widget shell(Widget child, {double top = 25, double bottom = 38}) => Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: Padding(
              padding: EdgeInsets.fromLTRB(22, top, 22, bottom),
              child: child)));

  Widget pill(String value) => DecoratedBox(
      decoration: BoxDecoration(
          border: Border.all(color: border),
          borderRadius: BorderRadius.circular(40),
          color: panel),
      child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
          child: Text(value,
              style: TextStyle(
                  color: muted, fontWeight: FontWeight.w600, fontSize: 12))));

  List<(String, GlobalKey)> links() => [
        (t('Work', 'Dự án'), work),
        (t('Experience', 'Kinh nghiệm'), career),
        (t('Contact', 'Liên hệ'), contact),
      ];

  PreferredSizeWidget topBar(bool wide) => AppBar(
        automaticallyImplyLeading: false,
        scrolledUnderElevation: 0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        titleSpacing: 16,
        title: TextButton(
            onPressed: () => jump(hero),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Container(
                  width: 34,
                  height: 34,
                  alignment: Alignment.center,
                  decoration: surface(),
                  child: Text('AT',
                      style: TextStyle(
                          color: accent,
                          fontSize: 13,
                          fontWeight: FontWeight.w900))),
              if (wide) ...[
                const SizedBox(width: 10),
                const Text('Phạm Anh Tuấn')
              ],
            ])),
        actions: [
          if (wide)
            ...links().map((x) =>
                TextButton(onPressed: () => jump(x.$2), child: Text(x.$1))),
          if (!wide)
            PopupMenuButton<GlobalKey>(
                tooltip: t('Navigation', 'Điều hướng'),
                onSelected: jump,
                itemBuilder: (_) => links()
                    .map((x) => PopupMenuItem(value: x.$2, child: Text(x.$1)))
                    .toList()),
          TextButton(
              key: const Key('language-toggle'),
              onPressed: widget.onToggleLanguage,
              child: Text(widget.vietnamese ? 'EN' : 'VI')),
          IconButton(
              key: const Key('theme-toggle'),
              tooltip: dark
                  ? t('Light theme', 'Giao diện sáng')
                  : t('Dark theme', 'Giao diện tối'),
              onPressed: widget.onToggleTheme,
              icon: Icon(
                  dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined)),
          const SizedBox(width: 12),
        ],
      );

  Widget heroBlock(bool wide) {
    final copy =
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      label(t('FULL-STACK DEVELOPER  /  HO CHI MINH CITY',
          'FULL-STACK DEVELOPER  /  TP. HỒ CHÍ MINH')),
      const SizedBox(height: 20),
      heading('Phạm Anh Tuấn', wide ? 72 : 47),
      const SizedBox(height: 13),
      Text(t('Web. Mobile. Backend.', 'Web. Mobile. Backend.'),
          style: TextStyle(
              color: accent,
              fontSize: wide ? 32 : 24,
              fontWeight: FontWeight.w600,
              height: 1.2)),
      const SizedBox(height: 18),
      ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: body(
              t('I build Flutter applications and web platforms, with backend experience in NestJS, Go and PostgreSQL. My work spans POS operations, business tools and real-time systems.',
                  'Mình phát triển ứng dụng Flutter và nền tảng web, với kinh nghiệm backend NestJS, Go và PostgreSQL. Các dự án trải từ vận hành POS đến công cụ doanh nghiệp và hệ thống thời gian thực.'),
              size: 16)),
      const SizedBox(height: 24),
      Wrap(spacing: 10, runSpacing: 10, children: [
        FilledButton.icon(
            key: const Key('hero-work'),
            onPressed: () => jump(work),
            icon: const Icon(Icons.arrow_downward_rounded),
            label: Text(t('Explore projects', 'Xem dự án'))),
        OutlinedButton.icon(
            onPressed: () => open(linkedin),
            icon: const Icon(Icons.north_east_rounded),
            label: const Text('LinkedIn')),
      ]),
      const SizedBox(height: 26),
      Wrap(
          spacing: 8,
          runSpacing: 8,
          children: ['Flutter', 'Next.js', 'NestJS', 'Go', 'PostgreSQL']
              .map(pill)
              .toList()),
    ]);
    final visual = Semantics(
        label: t('Portrait of Phạm Anh Tuấn', 'Ảnh chân dung Phạm Anh Tuấn'),
        image: true,
        child: ClipRRect(
            borderRadius: BorderRadius.circular(25),
            child: SizedBox(
              height: wide ? 385 : 278,
              width: double.infinity,
              child: Stack(fit: StackFit.expand, children: [
                CustomPaint(painter: _AuroraPainter(dark)),
                Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 32, 20, 0),
                        child: Image.asset('assets/Hero_NoBG.png',
                            fit: BoxFit.contain,
                            excludeFromSemantics: true,
                            filterQuality: FilterQuality.medium))),
                Positioned(
                    top: 15,
                    right: 17,
                    child: Text('TP. HCM  /  VN',
                        style: TextStyle(
                            color: Colors.white.withValues(alpha: .9),
                            fontSize: 10,
                            letterSpacing: 2,
                            fontWeight: FontWeight.w700))),
              ]),
            )));
    return shell(
        KeyedSubtree(
            key: hero,
            child: wide
                ? Row(children: [
                    Expanded(flex: 6, child: copy),
                    const SizedBox(width: 44),
                    Expanded(flex: 4, child: visual)
                  ])
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [copy, const SizedBox(height: 25), visual])),
        top: wide ? 65 : 32,
        bottom: wide ? 70 : 44);
  }

  void projectDetail(PortfolioProject p) => showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          scrollable: true,
          title: Text(t(p.label, p.labelVi)),
          content: SizedBox(
              width: 480,
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    body(t(p.detail, p.detailVi)),
                    const SizedBox(height: 18),
                    Wrap(
                        spacing: 7,
                        runSpacing: 7,
                        children: p.tags.map(pill).toList())
                  ])),
          actions: [
            if (p.link != null)
              TextButton(
                  onPressed: () => open(p.link!),
                  child: Text(t('Open repository', 'Mở repo'))),
            TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: Text(t('Close', 'Đóng'))),
          ],
        ),
      );

  Widget projectCard(PortfolioProject p) {
    final color = switch (p.group) {
      'Mobile' => const Color(0xff976bf0),
      'Backend' => const Color(0xff3e9db5),
      _ => const Color(0xffc86d5c),
    };
    final icon = switch (p.group) {
      'Mobile' => Icons.phone_iphone_rounded,
      'Backend' => Icons.dns_outlined,
      _ => Icons.view_quilt_outlined,
    };
    return Container(
        decoration: surface(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
                height: 105,
                decoration: BoxDecoration(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(21)),
                    gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          color.withValues(alpha: dark ? .33 : .23),
                          color.withValues(alpha: .06)
                        ])),
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(p.group.toUpperCase(),
                          style: TextStyle(
                              color: ink,
                              letterSpacing: 2.3,
                              fontSize: 11,
                              fontWeight: FontWeight.w800)),
                      Icon(icon,
                          size: 48, color: dark ? Colors.white70 : color),
                    ])),
            Padding(
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 15),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      heading(t(p.label, p.labelVi), 22),
                      const SizedBox(height: 9),
                      body(t(p.summary, p.summaryVi), size: 14),
                      const SizedBox(height: 13),
                      Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: p.tags.map(pill).toList()),
                      const SizedBox(height: 8),
                      TextButton.icon(
                          onPressed: () => projectDetail(p),
                          icon: const Icon(Icons.arrow_outward, size: 17),
                          label: Text(t('View project', 'Xem chi tiết'))),
                    ])),
          ],
        ));
  }

  Widget projectBlock() => shell(KeyedSubtree(
      key: work,
      child: LayoutBuilder(
        builder: (context, box) {
          final cols = box.maxWidth >= 960 ? 3 : (box.maxWidth >= 625 ? 2 : 1);
          const gap = 16.0;
          final width = (box.maxWidth - gap * (cols - 1)) / cols;
          final visible =
              projects.where((p) => filter == 'All' || p.group == filter);
          return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                label(t('01  /  SELECTED WORK', '01  /  DỰ ÁN TIÊU BIỂU')),
                const SizedBox(height: 10),
                heading(
                    t('Projects worth a closer look',
                        'Những dự án mình đã làm'),
                    39),
                const SizedBox(height: 12),
                body(t(
                    'Project summaries from professional work, plus a demo you can run.',
                    'Tóm tắt dự án đi làm và một demo công khai có thể chạy thử.')),
                const SizedBox(height: 16),
                Wrap(spacing: 8, runSpacing: 8, children: [
                  for (final f in ['All', 'Mobile', 'Web', 'Backend'])
                    FilterChip(
                        key: Key('filter-$f'),
                        label: Text(f == 'All' ? t('All', 'Tất cả') : f),
                        selected: filter == f,
                        onSelected: (_) => setState(() => filter = f)),
                ]),
                const SizedBox(height: 19),
                Wrap(spacing: gap, runSpacing: gap, children: [
                  for (final p in visible)
                    SizedBox(width: width, child: projectCard(p)),
                ]),
              ]);
        },
      )));

  Widget experienceTile(String period, String title, String desc) => Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: surface(),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        label(period),
        const SizedBox(height: 8),
        heading(title, 21),
        const SizedBox(height: 7),
        body(desc),
      ]));

  Widget careerBlock() => shell(KeyedSubtree(
      key: career,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          label(t('02  /  EXPERIENCE', '02  /  KINH NGHIỆM')),
          const SizedBox(height: 10),
          heading(
              t('Built across the stack',
                  'Kinh nghiệm từ giao diện đến backend'),
              39),
          const SizedBox(height: 18),
          experienceTile(
              t('TEKPULSE LABS  /  FREELANCE', 'TEKPULSE LABS  /  FREELANCE'),
              t('Founder & Full-Stack Developer',
                  'Nhà sáng lập & Full-Stack Developer'),
              t('Build web and mobile applications and REST APIs for business workflows. Work spans implementation, deployment and client communication.',
                  'Phát triển ứng dụng web, mobile và API REST cho nghiệp vụ doanh nghiệp. Công việc trải từ triển khai kỹ thuật đến bàn giao và trao đổi với khách hàng.')),
          const SizedBox(height: 12),
          experienceTile(
              'TEGENCE TECHNOLOGY',
              t('Flutter & Next.js development',
                  'Phát triển Flutter & Next.js'),
              t('Developed interfaces for spa and salon ERP/POS and integrated data into real-time monitoring workflows.',
                  'Phát triển giao diện ERP/POS cho spa, salon và tích hợp dữ liệu cho các luồng giám sát thời gian thực.')),
          const SizedBox(height: 12),
          experienceTile(
              t('EDUCATION & LANGUAGE', 'HỌC VẤN & NGOẠI NGỮ'),
              t('Cao Thắng Technical College · Information Technology',
                  'Cao đẳng Kỹ thuật Cao Thắng · Công nghệ thông tin'),
              t('EF SET 78/100 (C2 reading and listening). Third Prize, Office IT Skills Competition, 2024.',
                  'EF SET 78/100 (C2 đọc và nghe). Giải Ba cuộc thi Kỹ năng Tin học Văn phòng, 2024.')),
          TextButton.icon(
              onPressed: () => open(englishCertificate),
              icon: const Icon(Icons.verified_outlined),
              label: Text(t('Verify EF SET', 'Xác minh EF SET'))),
        ],
      )));

  Widget contactBlock() => shell(KeyedSubtree(
      key: contact,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(25),
        decoration: surface(),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          label(t('03  /  CONTACT', '03  /  LIÊN HỆ')),
          const SizedBox(height: 10),
          heading(
              t('Let’s talk about your team', 'Trao đổi về cơ hội làm việc'),
              38),
          const SizedBox(height: 12),
          body(t(
              'Open to full-stack and mobile roles in Ho Chi Minh City and nearby.',
              'Mình quan tâm vị trí full-stack và mobile tại TP. Hồ Chí Minh và khu vực lân cận.')),
          const SizedBox(height: 17),
          Wrap(spacing: 10, runSpacing: 10, children: [
            FilledButton.icon(
                onPressed: () => open('mailto:$email'),
                icon: const Icon(Icons.mail_outline),
                label: Text(t('Email me', 'Gửi email'))),
            OutlinedButton(
                onPressed: () => open(linkedin), child: const Text('LinkedIn')),
            OutlinedButton(
                onPressed: () => open(github), child: const Text('GitHub')),
            OutlinedButton(
                onPressed: () => open(tekPulse),
                child: const Text('TekPulse Labs')),
            TextButton.icon(
                onPressed: () async {
                  await Clipboard.setData(const ClipboardData(text: email));
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text(t('Email copied', 'Đã sao chép email'))));
                  }
                },
                icon: const Icon(Icons.copy_rounded),
                label: Text(t('Copy email', 'Sao chép email'))),
          ]),
        ]),
      )));

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, size) {
        final wide = size.maxWidth >= 825;
        return Scaffold(
          appBar: topBar(wide),
          body: SingleChildScrollView(
              controller: scroll,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  heroBlock(wide),
                  projectBlock(),
                  careerBlock(),
                  contactBlock(),
                  shell(
                      Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                                child: body(
                                    '© ${DateTime.now().year} Phạm Anh Tuấn',
                                    size: 12)),
                            TextButton.icon(
                                onPressed: () => jump(hero),
                                icon: const Icon(Icons.arrow_upward, size: 16),
                                label: Text(t('Back to top', 'Về đầu trang'))),
                          ]),
                      top: 0,
                      bottom: 22)
                ],
              )),
        );
      });
}

class _AuroraPainter extends CustomPainter {
  const _AuroraPainter(this.dark);
  final bool dark;

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    canvas.drawRect(
        bounds,
        Paint()
          ..shader = const LinearGradient(
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
              colors: [
                Color(0xff2b1d49),
                Color(0xff422a57),
                Color(0xff815352)
              ]).createShader(bounds));
    final lines = Paint()
      ..color = Colors.white.withValues(alpha: dark ? .08 : .13);
    for (double x = 0; x < size.width; x += 24) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), lines);
    }
    for (double y = 0; y < size.height; y += 24) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), lines);
    }
    final center = Offset(size.width * .54, size.height * .54);
    final ring = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = const Color(0xffffc289).withValues(alpha: .42);
    final radius = math.min(size.width, size.height) * .32;
    for (final multiplier in [1.0, 1.35, 1.75]) {
      canvas.drawCircle(center, radius * multiplier, ring);
    }
    canvas.drawCircle(Offset(size.width * .18, size.height * .28), 5,
        Paint()..color = const Color(0xffffbf83));
    canvas.drawCircle(Offset(size.width * .81, size.height * .69), 3,
        Paint()..color = const Color(0xffdfb5ff));
  }

  @override
  bool shouldRepaint(covariant _AuroraPainter oldDelegate) =>
      dark != oldDelegate.dark;
}
