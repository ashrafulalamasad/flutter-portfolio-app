import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/project_model.dart';
import '../models/skill_model.dart';
import '../network/portfolio_api_service.dart';

class HomeController extends GetxController {
  // Current page index
  final RxInt currentPage = 0.obs;

  // Animation states — 3 animated components
  final RxMap<int, bool> isProjectCardTapped = <int, bool>{}.obs;
  final RxMap<int, bool> isSkillCardTapped = <int, bool>{}.obs;
  final RxBool isAvatarTapped = false.obs;

  // Loading state
  final RxBool isLoading = false.obs;

  // API posts from jsonplaceholder
  final RxList<ProjectModel> apiPosts = <ProjectModel>[].obs;

  // API Service
  final PortfolioApiService _apiService = PortfolioApiService();

  // Portfolio data
  final String name = 'Ashraful Alam';
  final String title = 'Full Stack Developer';
  final String university = 'International Islamic University Chittagong';
  final String email = 'ashrafulalamyt@gmail.com';
  final String phone = '+880 1824658068';
  final String location = 'Chittagong, Bangladesh';
  final String timezone = 'GMT+6';

  // About paragraphs
  final String aboutShort =
      "I'm a passionate Computer Science student specializing in full-stack web development. "
      "With a strong foundation in both front-end and back-end technologies, I create responsive "
      "and scalable web applications. I'm dedicated to continuous learning and eager to contribute "
      "to innovative projects.";

  final String journeyText =
      "Based in Chittagong, Bangladesh, I am a Computer Science & Engineering student at "
      "International Islamic University Chittagong (IIUC). I don't just write code; I engineer "
      "scalable solutions that bridge the gap between complex logic and user-friendly design.\n\n"
      "My core expertise lies in Full Stack Development, specializing in both MERN (MongoDB) "
      "and PERN (PostgreSQL) stacks. Whether it's designing efficient database schemas or building "
      "interactive UIs with React and Next.js, I focus on performance and clean architecture.\n\n"
      "With a strong background in Competitive Programming (C++), I approach web development with "
      "an algorithmic mindset. This discipline allows me to write optimized, bug-free code and "
      "solve critical engineering challenges with precision.";

  // Tags
  final List<String> tags = [
    'MERN & PERN Stack',
    'Responsive UI/UX',
    'Scalable Solutions',
  ];

  // Engineering principles
  final List<Map<String, String>> principles = [
    {'title': 'Clean Architecture', 'icon': 'architecture'},
    {'title': 'Scalable Solutions', 'icon': 'trending_up'},
    {'title': 'Code Quality', 'icon': 'verified'},
    {'title': 'Efficient Algorithms', 'icon': 'speed'},
  ];

  // Current focus
  final List<Map<String, String>> currentFocus = [
    {'title': 'System Design', 'icon': 'hub'},
    {'title': 'Data Structures', 'icon': 'account_tree'},
    {'title': 'Cloud Architecture', 'icon': 'cloud'},
    {'title': 'Backend Engineering', 'icon': 'dns'},
  ];

  // Work philosophy
  final List<Map<String, dynamic>> philosophy = [
    {
      'title': 'Logic Driven',
      'desc': 'Implementing solutions with logical thinking.',
      'icon': Icons.psychology,
    },
    {
      'title': 'Quality Work',
      'desc': 'Committed to delivering high quality solutions.',
      'icon': Icons.workspace_premium,
    },
    {
      'title': 'Robust Dev',
      'desc': 'Robust engineering with consistent results.',
      'icon': Icons.engineering,
    },
    {
      'title': 'Problem Solver',
      'desc': 'Solving challenges with effective solutions.',
      'icon': Icons.lightbulb,
    },
  ];

  // Projects
  final List<ProjectModel> projects = [
    ProjectModel(
      id: 1,
      title: 'IIUC Lost & Found',
      description:
          'A full-stack university lost and found application with user authentication and item management.',
      category: 'Fullstack',
      techStack: ['React', 'Node.js', 'PostgreSQL', 'Express'],
    ),
    ProjectModel(
      id: 2,
      title: "Ashraf's Fashion Hub",
      description:
          'A full-stack e-commerce application with shopping cart, authentication and payment integration.',
      category: 'Fullstack',
      techStack: ['React', 'Node.js', 'MongoDB', 'Express'],
    ),
    ProjectModel(
      id: 3,
      title: 'TaskZen',
      description:
          'A beast-level task management system with robust user authentication, real-time updates, and advanced organizational tools.',
      category: 'Fullstack',
      techStack: ['Next.js', 'Node.js', 'PostgreSQL', 'Prisma', 'JWT'],
    ),
    ProjectModel(
      id: 4,
      title: 'OnlyResume',
      description:
          'A lightning-fast, browser-only resume builder that generates professional resumes from user input. Completely free with no backend or database.',
      category: 'Frontend',
      techStack: ['React', 'TypeScript', 'TailwindCSS'],
    ),
    ProjectModel(
      id: 5,
      title: 'QrByte',
      description:
          'A responsive website for QR code generation with a clean UI.',
      category: 'Micro Tools',
      techStack: ['Next.js', 'TailwindCSS', 'JavaScript'],
    ),
    ProjectModel(
      id: 6,
      title: 'Flower Shop',
      description:
          'A responsive flower shop web application featuring product browsing and checkout.',
      category: 'Frontend',
      techStack: ['HTML5', 'CSS3', 'JavaScript'],
    ),
  ];

  // Skills
  final List<SkillModel> skills = [
    // Languages
    SkillModel(name: 'JavaScript', category: 'Languages', icon: Icons.code),
    SkillModel(name: 'TypeScript', category: 'Languages', icon: Icons.code),
    SkillModel(name: 'Dart', category: 'Languages', icon: Icons.code),
    SkillModel(name: 'C++', category: 'Languages', icon: Icons.code),
    SkillModel(name: 'Python', category: 'Languages', icon: Icons.code),
    SkillModel(name: 'Java', category: 'Languages', icon: Icons.code),
    
    // Frontend
    SkillModel(name: 'React.js', category: 'Frontend', icon: Icons.web),
    SkillModel(name: 'Next.js', category: 'Frontend', icon: Icons.web),
    SkillModel(name: 'Redux Toolkit', category: 'Frontend', icon: Icons.web),
    SkillModel(name: 'Tailwind CSS', category: 'Frontend', icon: Icons.style),
    SkillModel(name: 'Material UI', category: 'Frontend', icon: Icons.style),
    SkillModel(name: 'Framer Motion', category: 'Frontend', icon: Icons.animation),
    SkillModel(name: 'HTML5', category: 'Frontend', icon: Icons.html),
    SkillModel(name: 'CSS3', category: 'Frontend', icon: Icons.css),

    // Mobile App
    SkillModel(name: 'Flutter', category: 'Mobile App', icon: Icons.phone_android),
    SkillModel(name: 'GetX', category: 'Mobile App', icon: Icons.layers),
    SkillModel(name: 'Provider', category: 'Mobile App', icon: Icons.layers),
    SkillModel(name: 'Dio', category: 'Mobile App', icon: Icons.api),

    // Backend
    SkillModel(name: 'Node.js', category: 'Backend', icon: Icons.dns),
    SkillModel(name: 'Express.js', category: 'Backend', icon: Icons.http),
    SkillModel(name: 'NestJS', category: 'Backend', icon: Icons.dns),
    SkillModel(name: 'RESTful APIs', category: 'Backend', icon: Icons.api),
    SkillModel(name: 'GraphQL', category: 'Backend', icon: Icons.api),
    SkillModel(name: 'JWT Auth', category: 'Backend', icon: Icons.security),
    SkillModel(name: 'Socket.io', category: 'Backend', icon: Icons.sync),

    // Database
    SkillModel(name: 'MongoDB', category: 'Database', icon: Icons.storage),
    SkillModel(name: 'Mongoose', category: 'Database', icon: Icons.storage),
    SkillModel(name: 'PostgreSQL', category: 'Database', icon: Icons.storage),
    SkillModel(name: 'MySQL', category: 'Database', icon: Icons.storage),
    SkillModel(name: 'Prisma ORM', category: 'Database', icon: Icons.storage),
    SkillModel(name: 'Sequelize', category: 'Database', icon: Icons.storage),
    SkillModel(name: 'Redis', category: 'Database', icon: Icons.storage),
    SkillModel(name: 'Firebase', category: 'Database', icon: Icons.storage),
    SkillModel(name: 'Supabase', category: 'Database', icon: Icons.storage),

    // Tools & DevOps
    SkillModel(name: 'Git & GitHub', category: 'Tools & DevOps', icon: Icons.merge_type),
    SkillModel(name: 'GitHub Actions', category: 'Tools & DevOps', icon: Icons.precision_manufacturing),
    SkillModel(name: 'Docker', category: 'Tools & DevOps', icon: Icons.storage),
    SkillModel(name: 'AWS', category: 'Tools & DevOps', icon: Icons.cloud),
    SkillModel(name: 'Linux', category: 'Tools & DevOps', icon: Icons.computer),
    SkillModel(name: 'Nginx', category: 'Tools & DevOps', icon: Icons.dns),
    SkillModel(name: 'Vercel / Netlify', category: 'Tools & DevOps', icon: Icons.cloud_upload),
    SkillModel(name: 'Postman', category: 'Tools & DevOps', icon: Icons.api),
    SkillModel(name: 'Figma', category: 'Tools & DevOps', icon: Icons.design_services),
  ];

  // Nav labels
  final List<String> navLabels = ['Home', 'Projects', 'Skills', 'Contact'];
  final List<IconData> navIcons = [
    Icons.home_outlined,
    Icons.work_outline,
    Icons.grid_view_outlined,
    Icons.mail_outline,
  ];
  final List<IconData> navActiveIcons = [
    Icons.home,
    Icons.work,
    Icons.grid_view,
    Icons.mail,
  ];

  @override
  void onInit() {
    super.onInit();
    fetchApiPosts();
  }

  void fetchApiPosts() async {
    isLoading.value = true;
    try {
      final result = await _apiService.fetchPosts();
      apiPosts.assignAll(result);
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void changePage(int index) {
    currentPage.value = index;
  }
}
