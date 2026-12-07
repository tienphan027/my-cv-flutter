// Toàn bộ nội dung CV nằm ở đây — muốn sửa gì chỉ cần sửa file này.

class Profile {
  static const name = 'Phan Tiến';
  static const role = 'Mobile Developer';
  static const tagline = 'Flutter · Native Android & iOS · React Native';
  static const location = 'Bình Thạnh, TP. Hồ Chí Minh';
  static const email = 'tienphan027@gmail.com';

  /// Đang để trống vì trang sẽ public. Muốn hiện thì điền, ví dụ: '0388 xxx xxx'
  static const phone = '';
  static const github = ''; // ví dụ: 'https://github.com/username'
  static const linkedin = ''; // ví dụ: 'https://linkedin.com/in/username'

  /// Đặt file PDF vào thư mục web/ rồi ghi tên file vào đây, ví dụ: 'Phan_Tien_CV.pdf'
  static const cvFile = '';

  static const summary =
      'Mobile Developer với 6+ năm kinh nghiệm trên Flutter, React Native và Native Android/iOS '
      '(thành thạo Dart, Kotlin, Java). Đã xây dựng các ứng dụng quy mô lớn cho Digital Health (IoMT), '
      'Logistics, Vận tải và Thanh toán, phục vụ hàng chục nghìn người dùng mỗi ngày. Chuyên sâu Clean '
      'Architecture, tích hợp phần cứng (BLE/NFC/Wi-Fi), cổng thanh toán và gọi thoại thời gian thực (VoIP).';

  static const focus = [
    'Digital Health / IoMT',
    'Logistics & Vận tải',
    'Thanh toán (MoMo, ZaloPay, VNPay, VietQR)',
    'VoIP & Real-time',
  ];
}

class Stat {
  final String value;
  final String label;
  const Stat(this.value, this.label);
}

const stats = [
  Stat('6+', 'Năm kinh nghiệm'),
  Stat('5', 'Công ty'),
  Stat('10+', 'Loại thiết bị y tế tích hợp'),
  Stat('99.8%', 'Crash-free rate'),
];

class SkillGroup {
  final String group;
  final List<String> items;
  const SkillGroup(this.group, this.items);
}

const skills = [
  SkillGroup('Mobile Development',
      ['Flutter', 'Dart', 'Kotlin', 'Java', 'Jetpack Compose', 'Native Android & iOS', 'React Native']),
  SkillGroup('Architecture & Patterns',
      ['Clean Architecture', 'BLoC', 'GetX', 'MVVM', 'MVP', 'Dagger2 (DI)', 'SOLID']),
  SkillGroup('API & Real-time', ['RESTful API', 'gRPC', 'GraphQL', 'WebSocket', 'MQTT', 'SIP', 'WebRTC']),
  SkillGroup('AI & Machine Learning',
      ['TensorFlow Lite', 'Pose Detection', 'FPT AI', 'FPT Voice Detection', 'Generative AI']),
  SkillGroup('IoT & Device Connectivity', ['BLE', 'NFC', 'Wi-Fi', 'IoMT', 'Health Connect / HealthKit']),
  SkillGroup('DevOps, Release & Tools', [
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
  final String period;
  final String company;
  final String title;
  final String description;
  final List<String> achievements;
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
    period: '12/2023 — Hiện tại',
    company: 'FPT Telecom Joint Stock Company',
    title: 'Mobile Developer',
    description:
        'IoMT health ecosystem connecting 10+ medical device types via BLE, NFC & Wi-Fi — safety-critical healthcare application.',
    achievements: [
      'Owned end-to-end BLE/NFC/Wi-Fi integration with 10+ domestic & international medical devices (glucose, BP, BMI) — real-time sync with stable background IoMT services.',
      'Built VoIP calling (app-to-app, app-to-SIM, app-to-portal) via SIP/WebRTC and real-time patient–hospital chat via WebSocket + MQTT.',
      'Integrated food image recognition, conversational AI (FPT AI / GPT-4+) and voice AI — improving health guidance quality and user engagement.',
      'Worked directly with doctors, pharmacists and international device partners to validate clinical logic and align features with healthcare requirements.',
      'Established CI/CD pipelines (Jenkins + Fastlane + GitHub Actions); primary contact for production incident triage and hotfix deployment.',
    ],
    tech: [
      'Flutter', 'Native Android & iOS', 'Firebase', 'BLoC', 'Clean Architecture', 'BLE/NFC/Wi-Fi', 'WebSocket',
      'MQTT', 'SIP/WebRTC', 'FPT AI', 'TensorFlow Lite', 'Jenkins', 'Fastlane', 'GitHub Actions',
    ],
  ),
  Job(
    period: '03/2023 — 08/2023',
    company: 'RWG Technology Company Limited',
    title: 'Mobile Developer',
    description: 'Fitalis — AI-powered fitness app with real-time pose tracking via camera, for mobile & tablet.',
    achievements: [
      'Delivered MVP in 5 months with a 7-person Scrum team; owned backlog, feature specs and implementation planning.',
      'Integrated TensorFlow Lite + Pose Detection for real-time exercise recognition across device sizes — core product differentiator.',
      'Architected with GetX + Clean Architecture; published to Google Play Store & App Store with full release compliance and post-launch support.',
    ],
    tech: ['Flutter', 'TensorFlow', 'Pose Detection', 'GetX', 'Clean Architecture', 'Firebase', 'Jenkins', 'Fastlane'],
  ),
  Job(
    period: '12/2021 — 03/2023',
    company: 'Lozi Viet Nam JSC (LoShip)',
    title: 'Mobile Developer',
    description:
        'Three interconnected apps (Customer, Merchant, Driver) — tens of thousands of daily active users across food delivery, mart and transportation.',
    achievements: [
      'Maintained crash-free rate ≥99.8% across all three apps (Firebase Crashlytics), including peak traffic periods.',
      'Integrated a multi-channel payment ecosystem: MoMo SDK, ZaloPay SDK and Bank Transfer/VietQR — thousands of daily cashless transactions with secured callback validation and reconciliation.',
      'Optimized real-time routing and order management for the Driver app, handling tens of thousands of orders/day with minimal latency.',
      'Implemented Jetpack Compose for key UI components; managed the full release lifecycle (staged rollouts, store reviews) on Google Play.',
      'Coordinated cross-app development and acted as first responder for production incidents, shipping hotfixes within SLA.',
    ],
    tech: ['Java', 'Kotlin', 'Flutter', 'MVP/MVVM', 'Clean Architecture', 'RESTful API', 'gRPC', 'Firebase', 'Jetpack Compose'],
  ),
  Job(
    period: '08/2019 — 06/2021',
    company: 'Mai Linh Group Corporation (Taxi Mai Linh)',
    title: 'Mobile Developer',
    description:
        "Customer, Driver and Employee apps for one of Vietnam's largest transportation groups — tens of thousands of daily users.",
    achievements: [
      'Designed and shipped a real-time train ticket booking module as a standalone Android library integrated into the main app — supporting thousands of bookings.',
      'Built in-app calling & messaging (SIP/VoIP) for driver–customer communication; led Jetpack Compose UI modernization.',
      'Integrated MoMo, ZaloPay and VNPay payment gateways, plus BLE/Wi-Fi for internal hardware at stacker locations.',
      'Managed releases on both stores; technical advisor for production incidents with rapid hotfix turnaround.',
    ],
    tech: ['Native Android (Java/Kotlin)', 'Jetpack Compose', 'Flutter', 'MVVM/MVC/BLoC', 'RESTful API', 'WebSocket', 'BLE', 'Wi-Fi'],
  ),
  Job(
    period: '09/2018 — 08/2019',
    company: 'Seednet Company Limited',
    title: 'Mobile Developer',
    description:
        'Event ticketing platform for students across Vietnam + remote home healthcare monitoring app for elderly users in Japan.',
    achievements: [
      'Published an event ticketing platform on Google Play — connecting thousands of students with organizers nationwide.',
      'Implemented daily health tracking and remote consultation for a Japanese healthcare client; co-designed mobile-optimized APIs with the backend team.',
      'Full delivery ownership: development, store submission, bug triage and post-release fixes.',
    ],
    tech: ['Native Android (Java/XML)', 'Flutter', 'MVC', 'MVP', 'Google Maps', 'Firebase'],
  ),
];

class Project {
  final String name;
  final String org;
  final String blurb;
  final List<String> tags;
  const Project(this.name, this.org, this.blurb, this.tags);
}

const projects = [
  Project(
    'IoMT Health Ecosystem',
    'FPT Telecom',
    'Ứng dụng sức khoẻ kết nối 10+ loại thiết bị y tế qua BLE/NFC/Wi-Fi, gọi VoIP bệnh nhân–bệnh viện, AI nhận diện món ăn và trợ lý hội thoại.',
    ['Flutter', 'BLE', 'SIP/WebRTC', 'MQTT', 'AI'],
  ),
  Project(
    'Fitalis',
    'RWG Technology',
    'App fitness dùng AI nhận diện tư thế thời gian thực qua camera, chạy trên điện thoại và tablet. MVP hoàn thành trong 5 tháng.',
    ['Flutter', 'TensorFlow Lite', 'Pose Detection'],
  ),
  Project(
    'LoShip — Customer · Merchant · Driver',
    'Lozi Việt Nam',
    'Bộ 3 app giao đồ ăn, đi chợ và vận chuyển với hàng chục nghìn người dùng/ngày, tích hợp MoMo, ZaloPay, VietQR.',
    ['Kotlin', 'Java', 'Compose', 'Payments'],
  ),
  Project(
    'Taxi Mai Linh',
    'Mai Linh Group',
    'App khách hàng, tài xế và nhân viên; module đặt vé tàu dạng thư viện Android độc lập, gọi điện/nhắn tin SIP trong app.',
    ['Android', 'SIP/VoIP', 'VNPay', 'BLE'],
  ),
];

class Education {
  final String period;
  final String school;
  final String major;
  const Education(this.period, this.school, this.major);
}

const education = [
  Education('Tốt nghiệp 08/2023', 'Trường ĐH Công nghệ Thông tin — ĐHQG TP.HCM (UIT)', 'Công nghệ Thông tin'),
  Education('Tốt nghiệp 08/2019', 'Cao đẳng FPT Polytechnic — ĐH FPT', 'Lập trình máy tính & thiết bị di động'),
];
