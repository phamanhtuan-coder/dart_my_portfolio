class PortfolioProject {
  const PortfolioProject(this.group, this.label, this.labelVi, this.summary,
      this.summaryVi, this.detail, this.detailVi, this.tags,
      {this.link});
  final String group, label, labelVi, summary, summaryVi, detail, detailVi;
  final List<String> tags;
  final String? link;
}

const github = 'https://github.com/phamanhtuan-coder';
const linkedin = 'https://www.linkedin.com/in/iamphamanhtuan';
const tekPulse = 'https://github.com/TechPulseLabs';
const email = 'work.phamanhtuan@gmail.com';
const englishCertificate = 'https://cert.efset.org/NSnBTE';

const projects = [
  PortfolioProject(
    'Mobile',
    'Salon & spa POS',
    'POS cho salon & spa',
    'Flutter workflows for appointments, walk-in check-in and staff operations.',
    'Luồng Flutter cho đặt lịch, check-in tại quầy và vận hành nhân sự.',
    'Worked on booking, staff availability, ticketing and check-in across roles. The product also integrates QR/barcode scanning and thermal printing. This is a work summary, not a public source repository.',
    'Tham gia phát triển đặt lịch, lịch rảnh nhân viên, quản lý lượt và check-in theo vai trò. Sản phẩm cũng tích hợp quét QR/mã vạch và in nhiệt. Đây là tóm tắt công việc, không phải repo công khai.',
    ['Flutter', 'Riverpod', 'REST', 'Socket.IO'],
  ),
  PortfolioProject(
    'Backend',
    'Multi-tenant CRM',
    'CRM đa tổ chức',
    'NestJS APIs and a Next.js admin interface for shared business workflows.',
    'API NestJS và giao diện quản trị Next.js cho các nghiệp vụ dùng chung.',
    'Worked across the API, Prisma models and administration UI. Tenant-aware data access and PostgreSQL row-level security helped separate data across organizations.',
    'Làm việc ở API, mô hình Prisma và giao diện quản trị. Truy cập theo tenant và chính sách bảo mật theo hàng của PostgreSQL hỗ trợ tách dữ liệu giữa các tổ chức.',
    ['NestJS', 'Next.js', 'Prisma', 'PostgreSQL'],
  ),
  PortfolioProject(
    'Backend',
    'Real-time collaboration',
    'Cộng tác thời gian thực',
    'Go backend work for a self-hosted chat and voice platform.',
    'Phát triển backend Go cho nền tảng chat và gọi thoại tự lưu trữ.',
    'Worked on backend APIs for device registration, push notifications and profile workflows, in a system with a Next.js client and real-time communication.',
    'Tham gia làm API đăng ký thiết bị, thông báo đẩy và cập nhật hồ sơ trong hệ thống có giao diện Next.js và giao tiếp thời gian thực.',
    ['Go', 'Next.js', 'PostgreSQL', 'Docker'],
  ),
  PortfolioProject(
    'Web',
    'Learning management platform',
    'Nền tảng quản lý học tập',
    'A multi-portal system for students, teachers and school administrators.',
    'Hệ thống nhiều cổng cho học viên, giáo viên và quản trị trường.',
    'Contributed to the shared monorepo and worked on backend services, the API gateway and Supabase integration. No customer or deployment claims are made here.',
    'Đóng góp vào monorepo dùng chung, dịch vụ backend, cổng API và tích hợp Supabase.',
    ['Next.js', 'TypeScript', 'Supabase', 'Turborepo'],
  ),
  PortfolioProject(
    'Web',
    'Operations dashboard',
    'Dashboard vận hành',
    'An admin workflow for data import, tracking and notifications.',
    'Luồng quản trị cho nhập dữ liệu, theo dõi và thông báo.',
    'Worked on spreadsheet import/export, database migrations and browser notifications for a web-based operations tool.',
    'Tham gia nhập/xuất bảng tính, migration cơ sở dữ liệu và thông báo trình duyệt cho công cụ vận hành trên web.',
    ['Next.js', 'Supabase', 'Tailwind CSS', 'FCM'],
  ),
  PortfolioProject(
    'Mobile',
    'Flutter Realtime Lab',
    'Flutter Realtime Lab',
    'A public, AI-assisted demo of offline states, retry and foreground refresh.',
    'Demo công khai có hỗ trợ AI về mất mạng, thử lại và làm mới khi quay lại app.',
    'The demo uses synthetic data to distinguish a device going offline from a server outage, with capped exponential backoff and deterministic tests. It contains no employer code.',
    'Demo dùng dữ liệu mô phỏng để phân biệt thiết bị mất mạng với máy chủ lỗi, có backoff giới hạn và kiểm thử xác định. Không dùng code nội bộ.',
    ['Flutter', 'Dart', 'Tests', 'GitHub Actions'],
    link: '$github/flutter-realtime-lab',
  ),
];
