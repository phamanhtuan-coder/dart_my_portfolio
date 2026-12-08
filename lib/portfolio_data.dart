class PortfolioProject {
  const PortfolioProject(
    this.group,
    this.label,
    this.labelVi,
    this.summary,
    this.summaryVi,
    this.detail,
    this.detailVi,
    this.tags, {
    this.link,
    this.liveUrl,
    this.status = 'CASE STUDY',
    this.statusVi = 'CASE STUDY',
    this.host,
    this.hostNoteVi,
    this.hostNote,
    this.repoNotes = const [],
    this.repoNotesVi = const [],
  });
  final String group, label, labelVi, summary, summaryVi, detail, detailVi;
  final List<String> tags, repoNotes, repoNotesVi;
  final String? link, liveUrl, host, hostNoteVi, hostNote;
  final String status, statusVi;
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
    repoNotes: [
      'Appointment updates and terminal status are synchronized over Socket.IO.',
      'Booking check-in was consolidated; app resume triggers a refresh and reconnect uses backoff.',
    ],
    repoNotesVi: [
      'Đồng bộ cập nhật lịch hẹn và trạng thái thiết bị qua Socket.IO.',
      'Gom luồng check-in lịch hẹn; khi quay lại app thì làm mới dữ liệu và thử kết nối lại theo backoff.',
    ],
    status: 'PRODUCT WORK',
    statusVi: 'DỰ ÁN SẢN PHẨM',
    hostNote:
        'Internal work; no public sandbox. The public Flutter lab illustrates the connection-recovery pattern with synthetic data.',
    hostNoteVi:
        'Dự án nội bộ, không có sandbox công khai. Flutter Lab dùng dữ liệu mô phỏng để minh hoạ cách phục hồi kết nối.',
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
    repoNotes: [
      'NestJS resolves the tenant context and checks roles before protected operations.',
      'End-to-end tests check that two tenants cannot see each other’s categories; Prisma migrations scope unique constraints by tenant.',
    ],
    repoNotesVi: [
      'NestJS xác định tenant và kiểm tra vai trò trước các thao tác được bảo vệ.',
      'Test end-to-end kiểm tra hai tenant không xem được danh mục của nhau; migration Prisma giới hạn ràng buộc duy nhất theo tenant.',
    ],
  ),
  PortfolioProject(
    'Backend',
    'Alio · Real-time collaboration',
    'Alio · Cộng tác thời gian thực',
    'Go backend work for a self-hosted chat and voice platform.',
    'Phát triển backend Go cho nền tảng chat và gọi thoại tự lưu trữ.',
    'Worked on backend APIs for device registration, push notifications and profile workflows, in a system with a Next.js client and real-time communication.',
    'Tham gia làm API đăng ký thiết bị, thông báo đẩy và cập nhật hồ sơ trong hệ thống có giao diện Next.js và giao tiếp thời gian thực.',
    ['Go', 'Next.js', 'PostgreSQL', 'Docker'],
    repoNotes: [
      'Go contributions include device registration, FCM and profile APIs; the app also supports per-room notification preferences.',
      'Attachment validation and upload-size limits are covered by handler and service tests.',
    ],
    repoNotesVi: [
      'Đóng góp Go gồm API đăng ký thiết bị, FCM và hồ sơ; ứng dụng cũng có tùy chọn thông báo theo phòng.',
      'Test ở handler và service kiểm tra xác thực tệp đính kèm và giới hạn tải tệp.',
    ],
    liveUrl:
        'https://phamanhtuan-coder.github.io/dart_my_portfolio/alio-demo.html',
    host: 'Render',
    status: 'LIVE API DEMO',
    statusVi: 'DEMO API ĐANG CHẠY',
    hostNote:
        'The isolated, read-only demo checks the Go API and its authentication boundary. Render Free may take a minute to wake. It does not provide messaging, calls or production access.',
    hostNoteVi:
        'Demo độc lập chỉ đọc, kiểm tra API Go hoạt động và từ chối truy cập khi chưa xác thực. Render Free có thể mất khoảng một phút để khởi động. Demo không có nhắn tin, gọi thoại hay truy cập production.',
  ),
  PortfolioProject(
    'Web',
    'Sapio · Learning management',
    'Sapio · Quản lý học tập',
    'A multi-portal system for students, teachers and school administrators.',
    'Hệ thống nhiều cổng cho học viên, giáo viên và quản trị trường.',
    'Contributed to the shared monorepo and worked on backend services, the API gateway and Supabase integration. No customer or deployment claims are made here.',
    'Đóng góp vào monorepo dùng chung, dịch vụ backend, cổng API và tích hợp Supabase.',
    ['Next.js', 'TypeScript', 'Supabase', 'Turborepo'],
    repoNotes: [
      'School administrators can manage courses and lessons; parent and school views cover attendance.',
      'The monorepo includes five role-specific portals and a Cloudflare Worker API gateway.',
    ],
    repoNotesVi: [
      'Quản trị trường quản lý khóa học và bài học; trường và phụ huynh có màn hình theo dõi điểm danh.',
      'Monorepo gồm năm cổng theo vai trò và cổng API trên Cloudflare Workers.',
    ],
  ),
  PortfolioProject(
    'Web',
    'Đào Nguyên · Operations dashboard',
    'Đào Nguyên · Dashboard vận hành',
    'An admin workflow for data import, tracking and notifications.',
    'Luồng quản trị cho nhập dữ liệu, theo dõi và thông báo.',
    'Worked on spreadsheet import/export, database migrations and browser notifications for a web-based operations tool.',
    'Tham gia nhập/xuất bảng tính, migration cơ sở dữ liệu và thông báo trình duyệt cho công cụ vận hành trên web.',
    ['Next.js', 'Supabase', 'Tailwind CSS', 'FCM'],
    repoNotes: [
      'Handles shared flower and seed inventory by role. OCR suggests entries from photos for human review before saving.',
      'Source includes database migrations and browser notifications; the public link opens the introduction, not the private group data.',
    ],
    repoNotesVi: [
      'Quản lý tồn hoa và hạt giống theo vai trò. OCR gợi ý dữ liệu từ ảnh để người dùng kiểm tra trước khi lưu.',
      'Repo có migration và thông báo trình duyệt; link công khai chỉ mở trang giới thiệu, không mở dữ liệu nhóm.',
    ],
    liveUrl: 'https://garden.tekpulse.io.vn/',
    host: 'Vercel · Supabase',
    status: 'LIVE LANDING PAGE',
    statusVi: 'TRANG GIỚI THIỆU ĐANG MỞ',
    hostNote:
        'The Vercel landing page is public. Team workflows require sign-in and were not tested.',
    hostNoteVi:
        'Trang giới thiệu trên Vercel mở công khai. Các luồng cho thành viên cần đăng nhập và chưa được kiểm tra.',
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
    repoNotes: [
      'The simulation keeps the last good data and caps retry delays after server failure.',
      'Unit and widget tests cover transitions; the GitHub Actions verify run passed.',
    ],
    repoNotesVi: [
      'Demo giữ dữ liệu tốt gần nhất và giới hạn thời gian chờ thử lại khi máy chủ lỗi.',
      'Có unit test và widget test cho trạng thái kết nối; luồng kiểm tra GitHub Actions đã qua.',
    ],
    link: '$github/flutter-realtime-lab',
    status: 'PUBLIC SOURCE',
    statusVi: 'MÃ NGUỒN MỞ XEM',
    hostNote:
        'Public GitHub source, screenshot, and test suite. Run locally from the README.',
    hostNoteVi:
        'Repo GitHub công khai có ảnh, test và hướng dẫn chạy máy local.',
  ),
  PortfolioProject(
    'Web',
    'Scentio',
    'Scentio',
    'A fragrance catalog demo organized for product discovery.',
    'Demo catalogue nước hoa, tập trung vào luồng khám phá sản phẩm.',
    'A TekPulse demo that presents a fragrance catalog on desktop and mobile. The public storefront is available for browsing; no claim is made about payments or order processing.',
    'Demo TekPulse trình bày catalogue nước hoa trên desktop và điện thoại. Có thể xem storefront công khai; không xác nhận thanh toán hoặc xử lý đơn hàng.',
    ['Responsive Web', 'Product Catalog'],
    liveUrl: 'https://scentio.tekpulse.io.vn/',
    status: 'LIVE WEB DEMO',
    statusVi: 'DEMO WEB ĐANG MỞ',
  ),
  PortfolioProject(
    'Web',
    'An Nhiên Spa',
    'An Nhiên Spa',
    'A service discovery website for a sample spa brand.',
    'Website giới thiệu dịch vụ cho thương hiệu spa mẫu.',
    'This TekPulse demo organizes spa services and introductory content around a responsive layout. The public pages can be browsed; booking and form submissions are not part of this verification.',
    'Demo TekPulse sắp xếp dịch vụ và nội dung giới thiệu spa theo bố cục responsive. Trang công khai mở được; chưa xác minh gửi form hoặc đặt lịch.',
    ['Responsive Web', 'Service Website'],
    liveUrl: 'https://spa.tekpulse.io.vn/',
    status: 'LIVE WEB DEMO',
    statusVi: 'DEMO WEB ĐANG MỞ',
  ),
  PortfolioProject(
    'Web',
    'Northstar Studio',
    'Northstar Studio',
    'A responsive landing-page demo for a studio.',
    'Demo landing page responsive cho một studio.',
    'A public TekPulse landing-page example. The focus is page hierarchy, service presentation and usability across screen sizes.',
    'Ví dụ landing page công khai của TekPulse, tập trung vào phân cấp nội dung, giới thiệu dịch vụ và khả năng dùng trên nhiều kích cỡ màn hình.',
    ['Landing Page', 'Responsive Web'],
    liveUrl: 'https://landing.tekpulse.io.vn/',
    status: 'LIVE WEB DEMO',
    statusVi: 'DEMO WEB ĐANG MỞ',
  ),
  PortfolioProject(
    'Web',
    'Real estate catalog',
    'Catalogue bất động sản',
    'A sample property-listing site for browsing real-estate content.',
    'Website mẫu để duyệt danh sách bất động sản.',
    'A public TekPulse demonstration of property presentation and responsive listing layouts. It is a sample catalog, not a claim about current property availability.',
    'Demo công khai của TekPulse về trình bày và bố cục danh sách bất động sản responsive. Đây là catalogue mẫu, không xác nhận tình trạng giao dịch.',
    ['Property Listings', 'Responsive Web'],
    liveUrl: 'https://estate.tekpulse.io.vn/',
    status: 'LIVE WEB DEMO',
    statusVi: 'DEMO WEB ĐANG MỞ',
  ),
  PortfolioProject(
    'Web',
    'Aurora · TekPulse',
    'Aurora · TekPulse',
    'The bilingual studio site and project catalog.',
    'Website studio song ngữ và catalogue dự án.',
    'The site brought a studio introduction, bilingual navigation and selected work into a single Next.js experience. The former public VPS endpoint is not currently serving the application.',
    'Website Next.js gom giới thiệu studio, điều hướng song ngữ và dự án tiêu biểu. Địa chỉ VPS công khai cũ hiện chưa phục vụ ứng dụng.',
    ['Next.js', 'TypeScript', 'Supabase'],
    repoNotes: [
      'The Next.js site has bilingual routing and a structured portfolio gallery with case-study pages.',
      'The catalog includes pricing and custom quote flows; the site also has a lead intake flow.',
    ],
    repoNotesVi: [
      'Website Next.js có điều hướng song ngữ, danh mục dự án và trang case study riêng.',
      'Catalogue có bảng giá và luồng báo giá tùy chỉnh; website cũng có luồng tiếp nhận liên hệ.',
    ],
    status: 'VPS OFFLINE',
    statusVi: 'VPS TẠM DỪNG',
  ),
];
