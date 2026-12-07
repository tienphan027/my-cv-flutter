import '../i18n.dart';

/// Chữ cố định trên giao diện (menu, tiêu đề, nút...). Nội dung CV nằm ở cv_data.dart.
class S {
  // Menu
  static const navAbout = Tr('Giới thiệu', 'About');
  static const navSkills = Tr('Kỹ năng', 'Skills');
  static const navExperience = Tr('Kinh nghiệm', 'Experience');
  static const navProjects = Tr('Dự án', 'Projects');
  static const navEducation = Tr('Học vấn', 'Education');
  static const navContact = Tr('Liên hệ', 'Contact');

  // Hero
  static const hello = Tr('Xin chào, tôi là', "Hi, I'm");
  static const heroLead = Tr(
    '6+ năm xây dựng ứng dụng cho Y tế số, Vận tải và Thanh toán.',
    '6+ years building apps for Digital Health, Transportation and Payments.',
  );
  static const ctaContact = Tr('Liên hệ', 'Contact me');
  static const ctaExperience = Tr('Xem kinh nghiệm', 'View experience');
  static const ctaDownloadCv = Tr('Tải CV (PDF)', 'Download CV (PDF)');

  // Tiêu đề section
  static const titleAbout = Tr('Giới thiệu', 'About me');
  static const titleSkills = Tr('Kỹ năng', 'Skills');
  static const titleExperience = Tr('Kinh nghiệm làm việc', 'Work experience');
  static const titleProjects = Tr('Dự án tiêu biểu', 'Featured projects');
  static const titleEducation = Tr('Học vấn', 'Education');
  static const titleContact = Tr('Liên hệ', 'Get in touch');

  // Liên hệ
  static const contactLead = Tr(
    'Mình đang sẵn sàng cho các cơ hội Mobile Developer mới. Cứ nhắn mình nhé!',
    "I'm open to new Mobile Developer opportunities. Feel free to reach out!",
  );
  static const email = Tr.same('Email');
  static const phone = Tr('Điện thoại', 'Phone');
  static const address = Tr('Địa chỉ', 'Location');
  static const sendEmail = Tr('Gửi email', 'Send an email');

  static const builtWith = Tr('Xây dựng bằng Flutter Web', 'Built with Flutter Web');
}
