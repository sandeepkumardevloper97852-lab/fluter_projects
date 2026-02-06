import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';
import 'package:flutter_new_project_indivitual/Services/ApiService.dart';
import 'package:flutter_new_project_indivitual/Models/ServiceModel.dart';
import 'package:flutter_new_project_indivitual/core/theme/app_colors.dart';
import 'package:flutter_new_project_indivitual/core/theme/app_text_styles.dart';
import 'package:flutter_new_project_indivitual/core/theme/app_spacing.dart';
import 'package:flutter_new_project_indivitual/core/widgets/widgets.dart';
import 'package:flutter_new_project_indivitual/Views/Screens/Service/ServiceDetailScreen.dart';

// Placeholders for other screens
class JobListingPage extends StatelessWidget { const JobListingPage({super.key}); @override Widget build(BuildContext context) => const Center(child: Text("Jobs")); }
class OrderPage extends StatelessWidget { const OrderPage({super.key}); @override Widget build(BuildContext context) => const Center(child: Text("Orders")); }
class ProfileScreen extends StatelessWidget { const ProfileScreen({super.key}); @override Widget build(BuildContext context) => const Center(child: Text("Profile")); }
class OrdersPage extends StatelessWidget { const OrdersPage({super.key}); @override Widget build(BuildContext context) => const Center(child: Text("Orders")); }
class NotificationPage extends StatelessWidget { const NotificationPage({super.key}); @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text("Notifications")), body: const Center(child: Text("No notifications"))); }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  String userName = 'User';
  String userEmail = '';
  bool isLoading = true;
  bool isLoadingServices = true;
  int _currentNavIndex = 0;
  // int _currentCarouselIndex = 0; // Not used in current implementation of SliderWidget placeholder
  late AnimationController _fadeController;

  List<ServiceModel> _services = [];
  Map<int, String> _serviceImages = {};

  @override
  void initState() {
    super.initState();
    _loadUserData();
    _loadServices();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();
  }

  Future<void> _loadUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString('userName') ?? 'User';
      userEmail = prefs.getString('userEmail') ?? '';
      isLoading = false;
    });
  }

  Future<void> _loadServices() async {
    setState(() => isLoadingServices = true);

    final result = await ApiService.getAllServices();

    if (result['success'] == true) {
      final data = result['data'];

      // Parse services
      if (data['all_services'] != null && data['all_services']['data'] != null) {
        List<dynamic> servicesJson = data['all_services']['data'];
        setState(() {
          _services = servicesJson.map((json) => ServiceModel.fromJson(json)).toList();
        });
      }

      // Parse images
      if (data['service_image'] != null) {
        List<dynamic> imagesJson = data['service_image'];
        Map<int, String> imageMap = {};
        for (var img in imagesJson) {
          ServiceImage image = ServiceImage.fromJson(img);
          imageMap[image.imageId] = image.imgUrl;
        }
        setState(() {
          _serviceImages = imageMap;
          // Map images to services
          for (var service in _services) {
            int imageId = int.tryParse(service.image) ?? 0;
            if (_serviceImages.containsKey(imageId)) {
              service.imageUrl = _serviceImages[imageId];
            }
          }
        });
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(result['message'] ?? 'Failed to load services')),
        );
      }
    }

    setState(() => isLoadingServices = false);
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      extendBody: true,
      body: SafeArea(
        bottom: false,
        child: _buildCurrentPage(),
      ),
      bottomNavigationBar: SafeArea(
        child: FloatingNavBar(
          currentIndex: _currentNavIndex,
          onTap: _onNavTap,
          items: const [
            FloatingNavItem(icon: Icons.home_outlined, activeIcon: Icons.home, label: 'Home'),
            FloatingNavItem(icon: Icons.shopping_bag_outlined, activeIcon: Icons.shopping_bag, label: 'Orders'),
            FloatingNavItem(icon: Icons.work_outline, activeIcon: Icons.work, label: 'Jobs'),
            FloatingNavItem(icon: Icons.person_outline, activeIcon: Icons.person, label: 'Profile'),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentPage() {
    switch (_currentNavIndex) {
      case 0:
        return _buildHomePage();
      case 1:
        return const OrdersPage();
      case 2:
        return const JobListingPage();
      case 3:
        return const ProfileScreen();
      default:
        return _buildHomePage();
    }
  }

  Widget _buildHomePage() {
    return FadeTransition(
      opacity: _fadeController,
      child: RefreshIndicator(
        onRefresh: _loadServices,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // App Bar with Header
            SliverToBoxAdapter(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Padding(
                  padding: AppSpacing.screenPaddingHorizontalOnly,
                  child: Column(
                    children: [
                      AppSpacing.gapH16,
                      _buildHeader(),
                      AppSpacing.gapH20,
                      _buildSearchBar(),
                      AppSpacing.gapH20,
                    ],
                  ),
                ),
              ),
            ),

            // Carousel Slider
            SliverToBoxAdapter(
              child: Column(
                children: [
                  AppSpacing.gapH20,
                  const SliderWidget(),
                  AppSpacing.gapH24,
                ],
              ),
            ),

            // Categories Section
            SliverToBoxAdapter(
              child: Padding(
                padding: AppSpacing.screenPaddingHorizontalOnly,
                child: Column(
                  children: [
                    const CategoryWidget(),
                    AppSpacing.gapH24,
                  ],
                ),
              ),
            ),

            // Popular Services Section Header
            SliverToBoxAdapter(
              child: Padding(
                padding: AppSpacing.screenPaddingHorizontalOnly,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Popular Services',
                          style: AppTextStyles.headlineSmall.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        AppSpacing.gapH4,
                        Text(
                          'Most booked this week',
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.textTertiary,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () {
                        // Navigate to all services page
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'View All',
                              style: AppTextStyles.labelMedium.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            AppSpacing.gapW4,
                            const Icon(
                              Icons.arrow_forward_ios,
                              size: 12,
                              color: AppColors.primary,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Services Grid
            isLoadingServices
                ? SliverToBoxAdapter(
              child: Container(
                height: 300,
                alignment: Alignment.center,
                child: const CircularProgressIndicator(),
              ),
            )
                : _services.isEmpty
                ? SliverToBoxAdapter(
              child: Container(
                height: 300,
                alignment: Alignment.center,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.inbox_outlined,
                      size: 64,
                      color: AppColors.textTertiary,
                    ),
                    AppSpacing.gapH16,
                    Text(
                      'No services found',
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            )
                : SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.65,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    return _buildServiceGridCard(_services[index]);
                  },
                  childCount: _services.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceGridCard(ServiceModel service) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ServiceDetailScreen(
              serviceId: service.id,
              serviceName: service.title,
              servicePrice: '₹${service.price.toStringAsFixed(0)}',
              serviceSubtitle: service.slug,
              imageUrl: service.imageUrl,
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Container
            Container(
              height: 120,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.pastelLavender,
                    AppColors.pastelLavender.withOpacity(0.3),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Stack(
                children: [
                  // Service Image
                  if (service.imageUrl != null && service.imageUrl!.isNotEmpty)
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                      child: Image.network(
                        service.imageUrl!,
                        width: double.infinity,
                        height: 120,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Center(
                            child: Icon(
                              Icons.home_repair_service,
                              size: 48,
                              color: AppColors.primary.withOpacity(0.5),
                            ),
                          );
                        },
                      ),
                    )
                  else
                    Center(
                      child: Icon(
                        Icons.home_repair_service,
                        size: 48,
                        color: AppColors.primary.withOpacity(0.5),
                      ),
                    ),

                  // Online Badge
                  if (service.isServiceOnline == 1)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: AppColors.primaryGradient,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'ONLINE',
                          style: AppTextStyles.labelSmall.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          service.title,
                          style: AppTextStyles.titleSmall.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        AppSpacing.gapH4,
                        if (service.serviceCity != null)
                          Row(
                            children: [
                              const Icon(
                                Icons.location_on,
                                size: 12,
                                color: AppColors.textTertiary,
                              ),
                              AppSpacing.gapW4,
                              Expanded(
                                child: Text(
                                  service.serviceCity!.serviceCity,
                                  style: AppTextStyles.caption.copyWith(
                                    color: AppColors.textTertiary,
                                    fontSize: 11,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '₹${service.price.toStringAsFixed(0)}',
                          style: AppTextStyles.titleMedium.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: AppColors.primaryGradient,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.arrow_forward,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hi, $userName! 👋',
                style: AppTextStyles.headlineSmall.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              AppSpacing.gapH4,
              Text(
                'What service do you need today?',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        _buildIconButton(
          icon: Icons.notifications_outlined,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const NotificationPage()),
          ),
          showBadge: true,
        ),
      ],
    );
  }

  Widget _buildIconButton({
    required IconData icon,
    required VoidCallback onTap,
    bool showBadge = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Stack(
          children: [
            Center(child: Icon(icon, size: 22, color: AppColors.primary)),
            if (showBadge)
              Positioned(
                right: 10,
                top: 10,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: AppColors.error,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.error.withOpacity(0.5),
                        blurRadius: 4,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.scaffoldBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            const Icon(Icons.search, color: AppColors.textTertiary, size: 22),
            AppSpacing.gapW12,
            Expanded(
              child: Text(
                'Search for services...',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
            ),
            const Icon(Icons.tune, color: AppColors.primary, size: 22),
          ],
        ),
      ),
    );
  }

  void _onNavTap(int index) {
    setState(() {
      _currentNavIndex = index;
    });
  }
}
