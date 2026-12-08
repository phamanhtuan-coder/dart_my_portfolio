import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../portfolio_data.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.vietnamese,
    required this.onToggleLanguage,
    required this.onToggleTheme,
  });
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
  int stackChoice = 0;
  String t(String en, String vi) => widget.vietnamese ? vi : en;
  bool get dark => Theme.of(context).brightness == Brightness.dark;
  Color get ink => dark ? const Color(0xffeff5fa) : const Color(0xff20211d);
  Color get muted => dark ? const Color(0xffaebdcb) : const Color(0xff58584e);
  Color get accent => Theme.of(context).colorScheme.primary;
  Color get border => dark ? const Color(0xff364454) : const Color(0xffd2ccbf);
  Color get panel => dark ? const Color(0xff18222e) : const Color(0xfffbf8f0);

  @override
  void dispose() {
    scroll.dispose();
    super.dispose();
  }

  void jump(GlobalKey key) {
    final target = key.currentContext;
    if (target == null) return;
    Scrollable.ensureVisible(
      target,
      alignment: .02,
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 390),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> open(String value) async {
    var opened = false;
    try {
      opened = await launchUrl(
        Uri.parse(value),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      /* Fall back to copying if the platform has no handler. */
    }
    if (!mounted || opened) return;
    await Clipboard.setData(
      ClipboardData(text: value.replaceFirst('mailto:', '')),
    );
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(t('Link copied', 'Đã sao chép liên kết'))),
      );
    }
  }

  Text heading(String value, double size) => Text(
    value,
    style: TextStyle(
      color: ink,
      fontSize: size,
      height: 1.09,
      fontWeight: FontWeight.w800,
      letterSpacing: size >= 38 ? -1.8 : -.45,
    ),
  );

  Text body(String value, {double size = 15}) => Text(
    value,
    style: TextStyle(fontSize: size, height: 1.62, color: muted),
  );

  Widget label(String value) => Text(
    value,
    style: TextStyle(
      color: accent,
      fontSize: 11,
      fontWeight: FontWeight.w800,
      letterSpacing: 2.2,
    ),
  );

  BoxDecoration surface({Color? color}) => BoxDecoration(
    color: color ?? panel,
    borderRadius: BorderRadius.circular(22),
    border: Border.all(color: border),
  );

  Widget shell(Widget child, {double top = 25, double bottom = 38}) => Align(
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 1180),
      child: Padding(
        padding: EdgeInsets.fromLTRB(22, top, 22, bottom),
        child: child,
      ),
    ),
  );

  Widget pill(String value) => DecoratedBox(
    decoration: BoxDecoration(
      border: Border.all(color: border),
      borderRadius: BorderRadius.circular(40),
      color: panel,
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
      child: Text(
        value,
        style: TextStyle(
          color: muted,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    ),
  );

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
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: surface(),
            child: Text(
              'AT',
              style: TextStyle(
                color: accent,
                fontSize: 13,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          if (wide) ...[const SizedBox(width: 10), const Text('Phạm Anh Tuấn')],
        ],
      ),
    ),
    actions: [
      if (wide)
        ...links().map(
          (x) => TextButton(onPressed: () => jump(x.$2), child: Text(x.$1)),
        ),
      if (!wide)
        PopupMenuButton<GlobalKey>(
          tooltip: t('Navigation', 'Điều hướng'),
          onSelected: jump,
          itemBuilder: (_) => links()
              .map((x) => PopupMenuItem(value: x.$2, child: Text(x.$1)))
              .toList(),
        ),
      TextButton(
        key: const Key('language-toggle'),
        onPressed: widget.onToggleLanguage,
        child: Text(widget.vietnamese ? 'EN' : 'VI'),
      ),
      IconButton(
        key: const Key('theme-toggle'),
        tooltip: dark
            ? t('Light theme', 'Giao diện sáng')
            : t('Dark theme', 'Giao diện tối'),
        onPressed: widget.onToggleTheme,
        icon: Icon(dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
      ),
      const SizedBox(width: 12),
    ],
  );

  Widget heroBlock(bool wide) {
    final arrow = FilledButton.icon(
      key: const Key('hero-work'),
      onPressed: () => jump(work),
      icon: const Icon(Icons.south_rounded, size: 16),
      label: Text(t('Explore projects', 'Xem dự án')),
    );
    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        label(
          t(
            'PORTFOLIO   /   HO CHI MINH CITY, VN',
            'PORTFOLIO   /   TP. HỒ CHÍ MINH, VIỆT NAM',
          ),
        ),
        const SizedBox(height: 15),
        LayoutBuilder(
          builder: (context, bounds) {
            final size = (bounds.maxWidth * (wide ? .153 : .163))
                .clamp(33.0, wide ? 94.0 : 61.0)
                .toDouble();
            final nameStyle = TextStyle(
              color: ink,
              fontSize: size,
              height: 1.22,
              fontWeight: FontWeight.w800,
            );
            return Semantics(
              header: true,
              label: 'Phạm Anh Tuấn',
              excludeSemantics: true,
              child: Column(
                key: const Key('editorial-title'),
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Phạm Anh',
                    key: const Key('name-first-line'),
                    style: nameStyle,
                  ),
                  Text(
                    'Tuấn.',
                    key: const Key('name-second-line'),
                    style: nameStyle,
                  ),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 20),
        Text(
          t('Full-stack & Flutter developer', 'Full-stack & Flutter Developer'),
          style: TextStyle(
            color: ink,
            fontSize: wide ? 25 : 21,
            height: 1.2,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: body(
            t(
              'I build mobile and web tools for day-to-day operations. Two years of professional experience: Flutter in the field, and NestJS, Go and PostgreSQL behind the interface.',
              'Mình có 2 năm kinh nghiệm phát triển phần mềm: làm ứng dụng Flutter và web phục vụ vận hành, cùng API bằng NestJS, Go và PostgreSQL.',
            ),
            size: 16,
          ),
        ),
        const SizedBox(height: 18),
        Wrap(
          spacing: 10,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            arrow,
            TextButton.icon(
              onPressed: () => jump(contact),
              icon: const Icon(Icons.north_east, size: 16),
              label: Text(t('Contact', 'Liên hệ')),
            ),
          ],
        ),
      ],
    );
    final portrait = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [label('FIG. 01'), label('TP. HCM')],
        ),
        const SizedBox(height: 8),
        Container(
          height: wide ? 380 : 232,
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
            color: dark ? const Color(0xff243341) : const Color(0xffe2dccd),
            border: Border.all(color: border),
          ),
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(top: 12),
              child: ColorFiltered(
                colorFilter: const ColorFilter.matrix(<double>[
                  .299,
                  .587,
                  .114,
                  0,
                  0,
                  .299,
                  .587,
                  .114,
                  0,
                  0,
                  .299,
                  .587,
                  .114,
                  0,
                  0,
                  0,
                  0,
                  0,
                  1,
                  0,
                ]),
                child: Image.asset(
                  'assets/portrait.webp',
                  fit: BoxFit.contain,
                  semanticLabel: t(
                    'Portrait of Phạm Anh Tuấn',
                    'Chân dung Phạm Anh Tuấn',
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        body(
          t(
            'Mobile tools · business workflows · APIs',
            'Ứng dụng mobile · nghiệp vụ · API',
          ),
          size: 12,
        ),
      ],
    );
    return shell(
      KeyedSubtree(
        key: hero,
        child: Column(
          children: [
            Divider(color: ink, height: 1),
            const SizedBox(height: 23),
            if (wide)
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(flex: 11, child: copy),
                  const SizedBox(width: 55),
                  Expanded(flex: 7, child: portrait),
                ],
              )
            else
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [copy, const SizedBox(height: 24), portrait],
              ),
          ],
        ),
      ),
      top: wide ? 30 : 16,
      bottom: wide ? 43 : 32,
    );
  }

  Widget reveal(Widget child) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
      child: child,
      builder: (_, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 7 * (1 - value)),
          child: child,
        ),
      ),
    );
  }

  Widget stackBlock() {
    final tracks = [
      (
        t('Mobile', 'Mobile'),
        t('Design for bad connections', 'Thiết kế cho mạng chập chờn'),
        t(
          'In a POS workflow, losing the network is different from a server outage. Keep the last good state, then retry with a cap when the connection returns.',
          'Trong luồng POS, mất mạng khác với máy chủ lỗi. Giữ trạng thái tốt gần nhất rồi thử kết nối lại có giới hạn.',
        ),
        ['Flutter', 'Riverpod', 'Socket.IO'],
        'APP   →   CONNECTION STATE   →   RETRY',
      ),
      (
        t('Backend', 'Backend'),
        t('Keep tenant data separate', 'Tách dữ liệu giữa các tổ chức'),
        t(
          'For a multi-tenant CRM, tenant context and role checks belong on the server. Isolation tests check that an account cannot read another tenant’s records.',
          'Với CRM đa tenant, backend kiểm tra tenant và vai trò. Test cách ly kiểm tra tài khoản không đọc được dữ liệu của tenant khác.',
        ),
        ['NestJS', 'Go', 'PostgreSQL', 'Prisma'],
        'REQUEST   →   TENANT CONTEXT   →   DATA',
      ),
      (
        t('Web', 'Web'),
        t('Build for the people using it', 'Xây theo nghiệp vụ người dùng'),
        t(
          'Different roles need different views. Sapio separates student, teacher, parent, and administration workflows; the garden dashboard centers on inventory.',
          'Mỗi nhóm người dùng cần luồng riêng. Sapio tách luồng học viên, giáo viên, phụ huynh và quản trị; dashboard Đào Nguyên tập trung vào tồn kho.',
        ),
        ['Next.js', 'TypeScript', 'Supabase'],
        'ROLE   →   WORKFLOW   →   INTERFACE',
      ),
    ];
    final track = tracks[stackChoice];
    return shell(
      Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(19, 17, 19, 19),
        decoration: BoxDecoration(
          color: panel,
          border: Border.all(color: border),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            label(t('FIELD NOTES  /  ENGINEERING', 'GHI CHÚ KỸ THUẬT')),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 7,
              children: [
                for (var i = 0; i < tracks.length; i++)
                  ChoiceChip(
                    key: Key('stack-$i'),
                    label: Text(tracks[i].$1),
                    selected: stackChoice == i,
                    onSelected: (_) => setState(() => stackChoice = i),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            AnimatedSwitcher(
              duration: MediaQuery.disableAnimationsOf(context)
                  ? Duration.zero
                  : const Duration(milliseconds: 170),
              layoutBuilder: (current, previous) =>
                  current ?? const SizedBox.shrink(),
              child: Column(
                key: ValueKey(stackChoice),
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  heading(track.$2, 26),
                  const SizedBox(height: 7),
                  body(track.$3),
                  const SizedBox(height: 11),
                  Text(
                    track.$5,
                    style: TextStyle(
                      color: accent,
                      fontSize: 12,
                      letterSpacing: .7,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 7,
                    runSpacing: 7,
                    children: track.$4.map(pill).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      top: 0,
      bottom: 19,
    );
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
            label(
              t('MY CONTRIBUTION / PROJECT NOTES', 'ĐÓNG GÓP / GHI CHÚ DỰ ÁN'),
            ),
            const SizedBox(height: 7),
            body(t(p.detail, p.detailVi)),
            if (p.repoNotes.isNotEmpty) ...[
              const SizedBox(height: 15),
              label(t('IMPLEMENTATION NOTES', 'CHI TIẾT KỸ THUẬT')),
              const SizedBox(height: 5),
              for (final note
                  in widget.vietnamese ? p.repoNotesVi : p.repoNotes)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('•  ', style: TextStyle(color: accent)),
                      Expanded(child: body(note, size: 14)),
                    ],
                  ),
                ),
            ],

            if (p.host != null) ...[const SizedBox(height: 10), pill(p.host!)],
            if (p.hostNote != null) ...[
              const SizedBox(height: 15),
              label(t('AVAILABILITY', 'TÌNH TRẠNG DEMO')),
              const SizedBox(height: 5),
              body(t(p.hostNote!, p.hostNoteVi!)),
            ],
            const SizedBox(height: 18),
            Wrap(
              spacing: 7,
              runSpacing: 7,
              children: p.tags.map(pill).toList(),
            ),
          ],
        ),
      ),
      actions: [
        if (p.liveUrl != null)
          TextButton(
            onPressed: () => open(p.liveUrl!),
            child: Text(
              (p.status == 'LIVE API DEMO'
                  ? t('Open API demo', 'Mở demo API')
                  : p.host == null
                  ? t('Open live demo', 'Mở demo đang chạy')
                  : (p.status == 'SIGN-IN PAGE'
                        ? t('Open sign-in page', 'Xem trang đăng nhập')
                        : t('Open landing page', 'Mở trang giới thiệu'))),
            ),
          ),
        if (p.link != null)
          TextButton(
            onPressed: () => open(p.link!),
            child: Text(t('Open repository', 'Mở repo')),
          ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: Text(t('Close', 'Đóng')),
        ),
      ],
    ),
  );

  Widget projectCard(PortfolioProject p) {
    final number = (projects.indexOf(p) + 1).toString().padLeft(2, '0');
    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        label(p.group.toUpperCase()),
        const SizedBox(height: 7),
        heading(t(p.label, p.labelVi), 27),
        const SizedBox(height: 8),
        body(t(p.summary, p.summaryVi)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 5,
          children: [
            for (final tag in p.tags)
              Text(
                tag,
                style: TextStyle(
                  color: muted,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
          ],
        ),
      ],
    );
    final buttons = Wrap(
      spacing: 4,
      runSpacing: 3,
      children: [
        if (p.liveUrl != null)
          OutlinedButton.icon(
            onPressed: () => open(p.liveUrl!),
            icon: const Icon(Icons.north_east, size: 16),
            label: Text(
              (p.status == 'LIVE API DEMO'
                  ? t('Open API demo', 'Mở demo API')
                  : p.host == null
                  ? t('Open demo', 'Mở demo')
                  : (p.status == 'SIGN-IN PAGE'
                        ? t('Open sign-in page', 'Xem trang đăng nhập')
                        : t('Open landing page', 'Mở trang giới thiệu'))),
            ),
          ),
        TextButton.icon(
          onPressed: () => projectDetail(p),
          icon: const Icon(Icons.add, size: 16),
          label: Text(t('View project', 'Xem chi tiết')),
        ),
      ],
    );
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: border)),
      ),
      child: LayoutBuilder(
        builder: (context, box) {
          final horizontal = box.maxWidth >= 740;
          final serial = Text(
            number,
            style: TextStyle(
              color: accent,
              fontFamily: 'Georgia',
              fontWeight: FontWeight.w700,
              fontSize: horizontal ? 38 : 24,
            ),
          );
          final status = label(t(p.status, p.statusVi));
          return horizontal
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(width: 79, child: serial),
                    Expanded(flex: 5, child: details),
                    const SizedBox(width: 32),
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [status, const SizedBox(height: 9), buttons],
                      ),
                    ),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 10,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [serial, status],
                    ),
                    const SizedBox(height: 8),
                    details,
                    const SizedBox(height: 10),
                    buttons,
                  ],
                );
        },
      ),
    );
  }

  Widget projectBlock() => shell(
    KeyedSubtree(
      key: work,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          label(t('01   /   PROJECT INDEX', '01   /   DANH MỤC DỰ ÁN')),
          const SizedBox(height: 8),
          heading(t('Selected work', 'Dự án tiêu biểu'), 49),
          const SizedBox(height: 10),
          body(
            t(
              'What I worked on, the technologies I used, and what you can open today.',
              'Phần mình phụ trách, công nghệ đã dùng và những bản có thể mở xem.',
            ),
          ),
          const SizedBox(height: 15),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final f in ['All', 'Mobile', 'Web', 'Backend', 'Live'])
                FilterChip(
                  key: Key('filter-$f'),
                  label: Text(
                    f == 'All'
                        ? t('All', 'Tất cả')
                        : f == 'Live'
                        ? t('Can open', 'Có link xem')
                        : f,
                  ),
                  selected: filter == f,
                  onSelected: (_) => setState(() => filter = f),
                ),
            ],
          ),
          const SizedBox(height: 11),
          body(
            t(
              'Public links checked 8 Dec 2026. A frontend preview does not verify the backend.',
              'Link công khai được kiểm tra ngày 08/12/2026. Frontend mở được không có nghĩa backend hoạt động.',
            ),
            size: 12,
          ),
          const SizedBox(height: 14),
          for (final p in projects)
            if (filter == 'All' ||
                p.group == filter ||
                (filter == 'Live' && p.liveUrl != null))
              projectCard(p),
          if (filter == 'Live' && projects.every((p) => p.liveUrl == null))
            body(
              t(
                'No public demo has been verified yet. The case notes are still available.',
                'Chưa xác minh được demo công khai. Bạn vẫn có thể xem phần mô tả dự án.',
              ),
            ),
        ],
      ),
    ),
  );

  Widget experienceTile(String period, String title, String desc) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(vertical: 19),
    decoration: BoxDecoration(
      border: Border(top: BorderSide(color: border)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        label(period),
        const SizedBox(height: 8),
        heading(title, 22),
        const SizedBox(height: 7),
        body(desc),
      ],
    ),
  );

  Widget careerBlock() => shell(
    KeyedSubtree(
      key: career,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          label(t('02  /  EXPERIENCE', '02  /  KINH NGHIỆM')),
          const SizedBox(height: 10),
          heading(
            t('Built across the stack', 'Kinh nghiệm từ giao diện đến backend'),
            39,
          ),
          const SizedBox(height: 18),
          experienceTile(
            t('TEKPULSE LABS  /  2026', 'TEKPULSE LABS  /  2026'),
            t(
              'Founder & Full-Stack Developer',
              'Nhà sáng lập & Full-Stack Developer',
            ),
            t(
              'Build web and mobile applications and REST APIs for business workflows. Work spans implementation, deployment and client communication.',
              'Phát triển ứng dụng web, mobile và API REST cho nghiệp vụ doanh nghiệp. Công việc trải từ triển khai kỹ thuật đến bàn giao và trao đổi với khách hàng.',
            ),
          ),
          const SizedBox(height: 12),
          experienceTile(
            'TEGENCE TECHNOLOGY',
            t('Flutter & Next.js development', 'Phát triển Flutter & Next.js'),
            t(
              'Developed interfaces for spa and salon ERP/POS and integrated data into real-time monitoring workflows.',
              'Phát triển giao diện ERP/POS cho spa, salon và tích hợp dữ liệu cho các luồng giám sát thời gian thực.',
            ),
          ),
          const SizedBox(height: 12),
          experienceTile(
            t('EDUCATION & LANGUAGE', 'HỌC VẤN & NGOẠI NGỮ'),
            t(
              'Cao Thắng Technical College · Information Technology, 2022–2025',
              'Cao đẳng Kỹ thuật Cao Thắng · Công nghệ thông tin, 2022–2025',
            ),
            t(
              'GPA 8.9/10. EF SET 78/100 (C2 reading and listening). Third Prize, Office IT Skills Competition, 2024.',
              'GPA 8,9/10. EF SET 78/100 (C2 đọc và nghe). Giải Ba cuộc thi Kỹ năng Tin học Văn phòng, 2024.',
            ),
          ),
          TextButton.icon(
            onPressed: () => open(englishCertificate),
            icon: const Icon(Icons.verified_outlined),
            label: Text(t('Verify EF SET', 'Xác minh EF SET')),
          ),
        ],
      ),
    ),
  );

  Widget contactBlock() => shell(
    KeyedSubtree(
      key: contact,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(25),
        decoration: surface(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            label(t('03  /  CONTACT', '03  /  LIÊN HỆ')),
            const SizedBox(height: 10),
            heading(
              t('Let’s talk about your team', 'Trao đổi về cơ hội làm việc'),
              38,
            ),
            const SizedBox(height: 12),
            body(
              t(
                'Open to full-stack and mobile roles in Ho Chi Minh City and nearby.',
                'Mình quan tâm vị trí full-stack và mobile tại TP. Hồ Chí Minh và khu vực lân cận.',
              ),
            ),
            const SizedBox(height: 17),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                FilledButton.icon(
                  onPressed: () => open('mailto:$email'),
                  icon: const Icon(Icons.mail_outline),
                  label: Text(t('Email me', 'Gửi email')),
                ),
                OutlinedButton(
                  onPressed: () => open(linkedin),
                  child: const Text('LinkedIn'),
                ),
                OutlinedButton(
                  onPressed: () => open(github),
                  child: const Text('GitHub'),
                ),
                OutlinedButton(
                  onPressed: () => open(tekPulse),
                  child: const Text('TekPulse Labs'),
                ),
                TextButton.icon(
                  onPressed: () async {
                    await Clipboard.setData(const ClipboardData(text: email));
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(t('Email copied', 'Đã sao chép email')),
                        ),
                      );
                    }
                  },
                  icon: const Icon(Icons.copy_rounded),
                  label: Text(t('Copy email', 'Sao chép email')),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, size) {
      final wide = size.maxWidth >= 825;
      return Scaffold(
        appBar: topBar(wide),
        body: SingleChildScrollView(
          controller: scroll,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              reveal(heroBlock(wide)),
              stackBlock(),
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
                        size: 12,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () => jump(hero),
                      icon: const Icon(Icons.arrow_upward, size: 16),
                      label: Text(t('Back to top', 'Về đầu trang')),
                    ),
                  ],
                ),
                top: 0,
                bottom: 22,
              ),
            ],
          ),
        ),
      );
    },
  );
}
