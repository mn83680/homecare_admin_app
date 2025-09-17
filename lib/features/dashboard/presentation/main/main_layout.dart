import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
import '../../../ServicesManagement/presentation/screens/ServicesManagementScreen.dart';
import '../../../user_management/presentation/screens/UserManagementScreen.dart';
import '../dashboard_screen.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout>
    with TickerProviderStateMixin {

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  int _selectedIndex = 0;
  bool _isDrawerOpen = false;

  // قائمة الصفحات مع معلوماتها
  final List<NavigationItem> _navigationItems = [
    NavigationItem(
      page: const DashboardScreen(),
      title: 'لوحة التحكم',
      icon: MaterialCommunityIcons.view_dashboard_outline,
      selectedIcon: MaterialCommunityIcons.view_dashboard,
      color: const Color(0xFF6366F1),
    ),
    NavigationItem(
      page: const UserManagementScreen(),
      title: 'إدارة المستخدمين',
      icon: Ionicons.people_outline,
      selectedIcon: Ionicons.people,
      color: const Color(0xFF10B981),
    ),
    NavigationItem(
      page: const ServicesManagementScreen(),
      title: 'إدارة الخدمات',
      icon: Ionicons.build_outline,
      selectedIcon: Ionicons.build,
      color: const Color(0xFFF59E0B),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onDestinationSelected(int index) {
    if (_selectedIndex != index) {
      // تأثير اهتزاز خفيف عند تغيير التبويب
      HapticFeedback.selectionClick();

      setState(() {
        _selectedIndex = index;
        _isDrawerOpen = false; // إغلاق القائمة عند التبديل
      });

      // إعادة تشغيل الأنيميشن
      _animationController.reset();
      _animationController.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currentItem = _navigationItems[_selectedIndex];

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFFF8FAFC),

      body: Column(
        children: [
          // AppBar محمي
          _buildAppBar(theme, currentItem),

          // Stack للمحتوى والقائمة الجانبية
          Expanded(
            child: Stack(
              children: [
                // المحتوى الرئيسي
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0.1, 0),
                          end: Offset.zero,
                        ).animate(CurvedAnimation(
                          parent: animation,
                          curve: Curves.easeInOut,
                        )),
                        child: child,
                      ),
                    );
                  },
                  child: Container(
                    key: ValueKey<int>(_selectedIndex),
                    child: _navigationItems[_selectedIndex].page,
                  ),
                ),

                // القائمة الجانبية البسيطة
                if (_isDrawerOpen) _buildSimpleDrawer(theme),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(ThemeData theme, NavigationItem currentItem) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              // معلومات التطبيق والصفحة الحالية
              Expanded(
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: currentItem.color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        currentItem.selectedIcon,
                        color: currentItem.color,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'HomeCare Pro',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Color(0xFF1F2937),
                          ),
                        ),
                        Text(
                          currentItem.title,
                          style: TextStyle(
                            fontSize: 12,
                            color: theme.textTheme.bodySmall?.color,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // زر القائمة
              Container(
                decoration: BoxDecoration(
                  color: _isDrawerOpen
                      ? currentItem.color.withOpacity(0.1)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _isDrawerOpen
                        ? currentItem.color.withOpacity(0.3)
                        : Colors.grey.withOpacity(0.2),
                  ),
                ),
                child: IconButton(
                  icon: AnimatedRotation(
                    turns: _isDrawerOpen ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      _isDrawerOpen ? Icons.close : Icons.menu_rounded,
                      color: _isDrawerOpen
                          ? currentItem.color
                          : const Color(0xFF6B7280),
                    ),
                  ),
                  tooltip: _isDrawerOpen ? 'إغلاق القائمة' : 'فتح القائمة',
                  onPressed: () {
                    setState(() {
                      _isDrawerOpen = !_isDrawerOpen;
                    });
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSimpleDrawer(ThemeData theme) {
    return Positioned(
      right: 0,
      top: 0,
      child: AnimatedSlide(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        offset: _isDrawerOpen ? Offset.zero : const Offset(-1.0, 0),
        child: Container(
          width: 300,
          height: MediaQuery.of(context).size.height,
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Color(0x1F000000),
                blurRadius: 8,
                offset: Offset(-2, 0),
              ),
            ],
          ),
          child: Column(
            children: [
              // رأس القائمة
              //_buildDrawerHeader(),

              // عناصر التنقل
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      ..._navigationItems.asMap().entries.map(
                            (entry) => _buildNavigationTile(
                          entry.key,
                          entry.value,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // تذييل القائمة
              _buildDrawerFooter(),
            ],
          ),
        ),
      ),
    );
  }

  // Widget _buildDrawerHeader() {
  //   // return Container(
  //   //   padding: const EdgeInsets.all(24),
  //   //   decoration: const BoxDecoration(
  //   //     gradient: LinearGradient(
  //   //       colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
  //   //       begin: Alignment.topLeft,
  //   //       end: Alignment.bottomRight,
  //   //     ),
  //   //   ),
  //   //   child: Column(
  //   //     crossAxisAlignment: CrossAxisAlignment.start,
  //   //     children: [
  //   //       Container(
  //   //         padding: const EdgeInsets.all(12),
  //   //         decoration: BoxDecoration(
  //   //           color: Colors.white.withOpacity(0.2),
  //   //           borderRadius: BorderRadius.circular(16),
  //   //         ),
  //   //         child: const Icon(
  //   //           MaterialCommunityIcons.home_heart,
  //   //           color: Colors.white,
  //   //           size: 32,
  //   //         ),
  //   //       ),
  //   //       const SizedBox(height: 16),
  //   //       const Text(
  //   //         'HomeCare Pro',
  //   //         style: TextStyle(
  //   //           color: Colors.white,
  //   //           fontSize: 24,
  //   //           fontWeight: FontWeight.bold,
  //   //         ),
  //   //       ),
  //   //       const Text(
  //   //         'نظام إدارة الرعاية المنزلية',
  //   //         style: TextStyle(
  //   //           color: Colors.white70,
  //   //           fontSize: 14,
  //   //         ),
  //   //       ),
  //   //     ],
  //   //   ),
  //   // );
  // }

  Widget _buildNavigationTile(int index, NavigationItem item) {
    final isSelected = _selectedIndex == index;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: () => _onDestinationSelected(index),
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            decoration: BoxDecoration(
              color: isSelected
                  ? item.color.withOpacity(0.1)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected
                    ? item.color.withOpacity(0.3)
                    : Colors.transparent,
                width: 1.5,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? item.color
                        : Colors.grey.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    isSelected ? item.selectedIcon : item.icon,
                    color: isSelected
                        ? Colors.white
                        : const Color(0xFF6B7280),
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    item.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                      color: isSelected
                          ? item.color
                          : const Color(0xFF374151),
                    ),
                  ),
                ),
                if (isSelected) ...[
                  const SizedBox(width: 8),
                  Icon(
                    Icons.arrow_back_ios_rounded,
                    size: 16,
                    color: item.color,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDrawerFooter() {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const Divider(color: Color(0xFFE5E7EB)),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(
                Icons.info_outline,
                size: 16,
                color: Colors.grey[600],
              ),
              const SizedBox(width: 8),
              Text(
                'الإصدار 1.0.0',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// كلاس مساعد لتنظيم بيانات التنقل
class NavigationItem {
  final Widget page;
  final String title;
  final IconData icon;
  final IconData selectedIcon;
  final Color color;

  const NavigationItem({
    required this.page,
    required this.title,
    required this.icon,
    required this.selectedIcon,
    required this.color,
  });
}