// Toàn bộ nội dung CV nằm ở đây — muốn sửa gì chỉ cần sửa file này.
// Mỗi đoạn chữ viết dạng Tr('tiếng Việt', 'English').
import '../i18n.dart';

class Profile {
  static const name = 'Phan Tiến';
  static const role = 'Mobile Developer';
  static const tagline = 'Flutter · Native Android & iOS · React Native';
  static const location = Tr('Bình Thạnh, TP. Hồ Chí Minh', 'Binh Thanh, Ho Chi Minh City, Vietnam');
  static const email = 'tienphan027@gmail.com';

  /// Đang để trống vì trang sẽ public. Muốn hiện thì điền, ví dụ: '0388 xxx xxx'
  static const phone = '0388 001 401';
  static const github = 'https://github.com/tienphan027';
  static const linkedin = ''; // ví dụ: 'https://linkedin.com/in/username'

  /// Đặt file PDF vào thư mục web/ rồi ghi tên file vào đây, ví dụ: 'Phan_Tien_CV.pdf'
  static const cvFile = '';

  static const summary = Tr(
    'Mobile Developer với 6+ năm kinh nghiệm trên Flutter, React Native và Native Android/iOS '
        '(thành thạo Dart, Kotlin, Java). Đã xây dựng các ứng dụng quy mô lớn cho Digital Health (IoMT), '
        'Logistics, Vận tải và Thanh toán, phục vụ hàng chục nghìn người dùng mỗi ngày. Chuyên sâu Clean '
        'Architecture, tích hợp phần cứng (BLE/NFC/Wi-Fi), cổng thanh toán và gọi thoại thời gian thực (VoIP).',
    'Mobile Developer with 6+ years of experience across Flutter, React Native and Native Android/iOS '
        '(proficient in Dart, Kotlin and Java). Proven track record building scalable applications for '
        'Digital Health (IoMT), Logistics, Transportation and Payment systems serving tens of thousands of '
        'daily active users. Specialized in Clean Architecture, hardware integration (BLE/NFC/Wi-Fi), payment '
        'gateways and real-time VoIP communications.',
  );

  static const focus = [
    Tr('Y tế số / IoMT', 'Digital Health / IoMT'),
    Tr('Logistics & Vận tải', 'Logistics & Transportation'),
    Tr('Thanh toán (MoMo, ZaloPay, VNPay, VietQR)', 'Payments (MoMo, ZaloPay, VNPay, VietQR)'),
    Tr('VoIP & Thời gian thực', 'VoIP & Real-time'),
  ];
}

class Stat {
  final String value;
  final Tr label;
  const Stat(this.value, this.label);
}

const stats = [
  Stat('6+', Tr('Năm kinh nghiệm', 'Years of experience')),
  Stat('5', Tr('Công ty', 'Companies')),
  Stat('10+', Tr('Loại thiết bị y tế tích hợp', 'Medical device types integrated')),
  Stat('99.8%', Tr.same('Crash-free rate')),
];

class SkillGroup {
  final Tr group;
  final List<String> items;
  const SkillGroup(this.group, this.items);
}

const skills = [
  SkillGroup(Tr('Phát triển Mobile', 'Mobile Development'),
      ['Flutter', 'Dart', 'Kotlin', 'Java', 'Jetpack Compose', 'Native Android & iOS', 'React Native']),
  SkillGroup(Tr('Kiến trúc & Pattern', 'Architecture & Patterns'),
      ['Clean Architecture', 'BLoC', 'GetX', 'MVVM', 'MVP', 'Dagger2 (DI)', 'SOLID']),
  SkillGroup(Tr('API & Thời gian thực', 'API & Real-time'),
      ['RESTful API', 'gRPC', 'GraphQL', 'WebSocket', 'MQTT', 'SIP', 'WebRTC']),
  SkillGroup(Tr('AI & Machine Learning', 'AI & Machine Learning'),
      ['TensorFlow Lite', 'Pose Detection', 'FPT AI', 'FPT Voice Detection', 'Generative AI']),
  SkillGroup(Tr('IoT & Kết nối thiết bị', 'IoT & Device Connectivity'),
      ['BLE', 'NFC', 'Wi-Fi', 'IoMT', 'Health Connect / HealthKit']),
  SkillGroup(Tr('DevOps, Phát hành & Công cụ', 'DevOps, Release & Tools'), [
    'Jenkins',
    'Fastlane',
    'GitHub Actions',
    'Firebase',
    'App Store Connect',
    'Google Play Console',
    'Jira',
    'Figma',
    'Agile/Scrum',
  ]),
];

class Job {
  final Tr period;
  final String company;
  final String title;
  final Tr description;
  final List<Tr> achievements;
  final List<String> tech;
  const Job({
    required this.period,
    required this.company,
    required this.title,
    required this.description,
    required this.achievements,
    required this.tech,
  });
}

const experience = [
  Job(
    period: Tr('12/2023 — Hiện tại', '12/2023 — Present'),
    company: 'FPT Telecom Joint Stock Company',
    title: 'Mobile Developer',
    description: Tr(
      'Hệ sinh thái sức khoẻ IoMT kết nối 10+ loại thiết bị y tế qua BLE, NFC & Wi-Fi — ứng dụng y tế đòi hỏi độ an toàn cao.',
      'IoMT health ecosystem connecting 10+ medical device types via BLE, NFC & Wi-Fi — safety-critical healthcare application.',
    ),
    achievements: [
      Tr(
        'Phụ trách toàn bộ tích hợp BLE/NFC/Wi-Fi với 10+ thiết bị y tế trong và ngoài nước (đường huyết, huyết áp, BMI) — đồng bộ thời gian thực, dịch vụ IoMT chạy nền ổn định.',
        'Owned end-to-end BLE/NFC/Wi-Fi integration with 10+ domestic & international medical devices (glucose, BP, BMI) — real-time sync with stable background IoMT services.',
      ),
      Tr(
        'Xây dựng tính năng gọi VoIP (app-to-app, app-to-SIM, app-to-portal) qua SIP/WebRTC và chat thời gian thực giữa bệnh nhân – bệnh viện qua WebSocket + MQTT.',
        'Built VoIP calling (app-to-app, app-to-SIM, app-to-portal) via SIP/WebRTC and real-time patient–hospital chat via WebSocket + MQTT.',
      ),
      Tr(
        'Tích hợp nhận diện hình ảnh món ăn, AI hội thoại (FPT AI / GPT-4+) và AI giọng nói — nâng cao chất lượng tư vấn sức khoẻ và mức độ tương tác của người dùng.',
        'Integrated food image recognition, conversational AI (FPT AI / GPT-4+) and voice AI — improving health guidance quality and user engagement.',
      ),
      Tr(
        'Làm việc trực tiếp với bác sĩ, dược sĩ và đối tác thiết bị quốc tế để kiểm chứng logic lâm sàng và đảm bảo tính năng đúng yêu cầu y tế.',
        'Worked directly with doctors, pharmacists and international device partners to validate clinical logic and align features with healthcare requirements.',
      ),
      Tr(
        'Thiết lập CI/CD (Jenkins + Fastlane + GitHub Actions); đầu mối chính xử lý sự cố production và triển khai hotfix.',
        'Established CI/CD pipelines (Jenkins + Fastlane + GitHub Actions); primary contact for production incident triage and hotfix deployment.',
      ),
    ],
    tech: [
      'Flutter', 'Native Android & iOS', 'Firebase', 'BLoC', 'Clean Architecture', 'BLE/NFC/Wi-Fi', 'WebSocket',
      'MQTT', 'SIP/WebRTC', 'FPT AI', 'TensorFlow Lite', 'Jenkins', 'Fastlane', 'GitHub Actions',
    ],
  ),
  Job(
    period: Tr.same('03/2023 — 08/2023'),
    company: 'RWG Technology Company Limited',
    title: 'Mobile Developer',
    description: Tr(
      'Fitalis — ứng dụng fitness dùng AI theo dõi tư thế thời gian thực qua camera, cho điện thoại & tablet.',
      'Fitalis — AI-powered fitness app with real-time pose tracking via camera, for mobile & tablet.',
    ),
    achievements: [
      Tr(
        'Hoàn thành MVP trong 5 tháng cùng team Scrum 7 người; phụ trách backlog, đặc tả tính năng và kế hoạch triển khai.',
        'Delivered MVP in 5 months with a 7-person Scrum team; owned backlog, feature specs and implementation planning.',
      ),
      Tr(
        'Tích hợp TensorFlow Lite + Pose Detection để nhận diện bài tập thời gian thực trên nhiều kích thước màn hình — điểm khác biệt cốt lõi của sản phẩm.',
        'Integrated TensorFlow Lite + Pose Detection for real-time exercise recognition across device sizes — core product differentiator.',
      ),
      Tr(
        'Thiết kế kiến trúc GetX + Clean Architecture; phát hành lên Google Play & App Store, đáp ứng đầy đủ quy định store và hỗ trợ sau ra mắt.',
        'Architected with GetX + Clean Architecture; published to Google Play Store & App Store with full release compliance and post-launch support.',
      ),
    ],
    tech: ['Flutter', 'TensorFlow', 'Pose Detection', 'GetX', 'Clean Architecture', 'Firebase', 'Jenkins', 'Fastlane'],
  ),
  Job(
    period: Tr.same('12/2021 — 03/2023'),
    company: 'Lozi Viet Nam JSC (LoShip)',
    title: 'Mobile Developer',
    description: Tr(
      'Bộ 3 ứng dụng liên kết (Khách hàng, Cửa hàng, Tài xế) — hàng chục nghìn người dùng mỗi ngày cho giao đồ ăn, đi chợ và vận chuyển.',
      'Three interconnected apps (Customer, Merchant, Driver) — tens of thousands of daily active users across food delivery, mart and transportation.',
    ),
    achievements: [
      Tr(
        'Duy trì tỉ lệ crash-free ≥99.8% trên cả 3 app (Firebase Crashlytics), kể cả giờ cao điểm.',
        'Maintained crash-free rate ≥99.8% across all three apps (Firebase Crashlytics), including peak traffic periods.',
      ),
      Tr(
        'Tích hợp hệ sinh thái thanh toán đa kênh: MoMo SDK, ZaloPay SDK và Chuyển khoản/VietQR — xử lý hàng nghìn giao dịch không tiền mặt mỗi ngày với xác thực callback an toàn và đối soát.',
        'Integrated a multi-channel payment ecosystem: MoMo SDK, ZaloPay SDK and Bank Transfer/VietQR — thousands of daily cashless transactions with secured callback validation and reconciliation.',
      ),
      Tr(
        'Tối ưu định tuyến và quản lý đơn hàng thời gian thực cho app Tài xế, xử lý hàng chục nghìn đơn/ngày với độ trễ thấp.',
        'Optimized real-time routing and order management for the Driver app, handling tens of thousands of orders/day with minimal latency.',
      ),
      Tr(
        'Áp dụng Jetpack Compose cho các thành phần UI chính; quản lý toàn bộ vòng đời phát hành (staged rollout, review store) trên Google Play.',
        'Implemented Jetpack Compose for key UI components; managed the full release lifecycle (staged rollouts, store reviews) on Google Play.',
      ),
      Tr(
        'Điều phối phát triển giữa các app và là người xử lý đầu tiên khi có sự cố production, phát hành hotfix đúng SLA.',
        'Coordinated cross-app development and acted as first responder for production incidents, shipping hotfixes within SLA.',
      ),
    ],
    tech: ['Java', 'Kotlin', 'Flutter', 'MVP/MVVM', 'Clean Architecture', 'RESTful API', 'gRPC', 'Firebase', 'Jetpack Compose'],
  ),
  Job(
    period: Tr.same('08/2019 — 06/2021'),
    company: 'Mai Linh Group Corporation (Taxi Mai Linh)',
    title: 'Mobile Developer',
    description: Tr(
      'Ứng dụng Khách hàng, Tài xế và Nhân viên cho một trong những tập đoàn vận tải lớn nhất Việt Nam — hàng chục nghìn người dùng mỗi ngày.',
      "Customer, Driver and Employee apps for one of Vietnam's largest transportation groups — tens of thousands of daily users.",
    ),
    achievements: [
      Tr(
        'Thiết kế và phát hành module đặt vé tàu thời gian thực dưới dạng thư viện Android độc lập, tích hợp vào app chính — phục vụ hàng nghìn lượt đặt vé.',
        'Designed and shipped a real-time train ticket booking module as a standalone Android library integrated into the main app — supporting thousands of bookings.',
      ),
      Tr(
        'Xây dựng gọi điện & nhắn tin trong app (SIP/VoIP) giữa tài xế và khách hàng; hiện đại hoá UI bằng Jetpack Compose.',
        'Built in-app calling & messaging (SIP/VoIP) for driver–customer communication; led Jetpack Compose UI modernization.',
      ),
      Tr(
        'Tích hợp cổng thanh toán MoMo, ZaloPay và VNPay, cùng BLE/Wi-Fi cho phần cứng nội bộ tại các điểm tiếp nhận xe.',
        'Integrated MoMo, ZaloPay and VNPay payment gateways, plus BLE/Wi-Fi for internal hardware at stacker locations.',
      ),
      Tr(
        'Quản lý phát hành trên cả 2 store; cố vấn kỹ thuật khi có sự cố production, xử lý hotfix nhanh chóng.',
        'Managed releases on both stores; technical advisor for production incidents with rapid hotfix turnaround.',
      ),
    ],
    tech: ['Native Android (Java/Kotlin)', 'Jetpack Compose', 'Flutter', 'MVVM/MVC/BLoC', 'RESTful API', 'WebSocket', 'BLE', 'Wi-Fi'],
  ),
  Job(
    period: Tr.same('09/2018 — 08/2019'),
    company: 'Seednet Company Limited',
    title: 'Mobile Developer',
    description: Tr(
      'Nền tảng bán vé sự kiện cho sinh viên toàn quốc + ứng dụng theo dõi sức khoẻ tại nhà cho người cao tuổi ở Nhật Bản.',
      'Event ticketing platform for students across Vietnam + remote home healthcare monitoring app for elderly users in Japan.',
    ),
    achievements: [
      Tr(
        'Phát hành nền tảng bán vé sự kiện trên Google Play — kết nối hàng nghìn sinh viên với ban tổ chức trên cả nước.',
        'Published an event ticketing platform on Google Play — connecting thousands of students with organizers nationwide.',
      ),
      Tr(
        'Xây dựng tính năng theo dõi sức khoẻ hằng ngày và tư vấn từ xa cho khách hàng y tế Nhật Bản; cùng team backend thiết kế API tối ưu cho mobile.',
        'Implemented daily health tracking and remote consultation for a Japanese healthcare client; co-designed mobile-optimized APIs with the backend team.',
      ),
      Tr(
        'Chịu trách nhiệm toàn bộ: phát triển, nộp store, xử lý lỗi và sửa lỗi sau phát hành.',
        'Full delivery ownership: development, store submission, bug triage and post-release fixes.',
      ),
    ],
    tech: ['Native Android (Java/XML)', 'Flutter', 'MVC', 'MVP', 'Google Maps', 'Firebase'],
  ),
];

class Project {
  final String name;
  final String org;
  final Tr blurb;
  final List<String> tags;
  const Project(this.name, this.org, this.blurb, this.tags);
}

const projects = [
  Project(
    'IoMT Health Ecosystem',
    'FPT Telecom',
    Tr(
      'Ứng dụng sức khoẻ kết nối 10+ loại thiết bị y tế qua BLE/NFC/Wi-Fi, gọi VoIP bệnh nhân–bệnh viện, AI nhận diện món ăn và trợ lý hội thoại.',
      'Health app connecting 10+ medical device types via BLE/NFC/Wi-Fi, with patient–hospital VoIP calls, AI food recognition and a conversational assistant.',
    ),
    ['Flutter', 'BLE', 'SIP/WebRTC', 'MQTT', 'AI'],
  ),
  Project(
    'Fitalis',
    'RWG Technology',
    Tr(
      'App fitness dùng AI nhận diện tư thế thời gian thực qua camera, chạy trên điện thoại và tablet. MVP hoàn thành trong 5 tháng.',
      'AI fitness app with real-time pose recognition via camera on phones and tablets. MVP delivered in 5 months.',
    ),
    ['Flutter', 'TensorFlow Lite', 'Pose Detection'],
  ),
  Project(
    'LoShip — Customer · Merchant · Driver',
    'Lozi Việt Nam',
    Tr(
      'Bộ 3 app giao đồ ăn, đi chợ và vận chuyển với hàng chục nghìn người dùng/ngày, tích hợp MoMo, ZaloPay, VietQR.',
      'Three apps for food delivery, groceries and transport with tens of thousands of daily users, integrating MoMo, ZaloPay and VietQR.',
    ),
    ['Kotlin', 'Java', 'Compose', 'Payments'],
  ),
  Project(
    'Taxi Mai Linh',
    'Mai Linh Group',
    Tr(
      'App khách hàng, tài xế và nhân viên; module đặt vé tàu dạng thư viện Android độc lập, gọi điện/nhắn tin SIP trong app.',
      'Customer, driver and employee apps; a train ticket booking module shipped as a standalone Android library, plus in-app SIP calling and messaging.',
    ),
    ['Android', 'SIP/VoIP', 'VNPay', 'BLE'],
  ),
];

class Education {
  final Tr period;
  final Tr school;
  final Tr major;
  const Education(this.period, this.school, this.major);
}

const education = [
  Education(
    Tr('Tốt nghiệp 08/2023', 'Graduated 08/2023'),
    Tr('Trường ĐH Công nghệ Thông tin — ĐHQG TP.HCM (UIT)', 'University of Information Technology — VNU-HCM (UIT)'),
    Tr('Công nghệ Thông tin', 'Information Technology'),
  ),
  Education(
    Tr('Tốt nghiệp 08/2019', 'Graduated 08/2019'),
    Tr('Cao đẳng FPT Polytechnic — ĐH FPT', 'FPT Polytechnic College — FPT University'),
    Tr('Lập trình máy tính & thiết bị di động', 'Computer Programming & Mobile Devices'),
  ),
];
