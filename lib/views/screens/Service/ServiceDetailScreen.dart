import 'package:flutter/material.dart';
import 'package:flutter_new_project_indivitual/core/theme/app_colors.dart';
import 'package:flutter_new_project_indivitual/core/theme/app_text_styles.dart';
import 'package:flutter_new_project_indivitual/core/theme/app_spacing.dart';
import 'package:flutter_new_project_indivitual/core/widgets/widgets.dart';

class ServiceDetailScreen extends StatefulWidget {
  final int? serviceId;
  final String? serviceName;
  final String? servicePrice;
  final String? serviceSubtitle;
  final String? imageUrl;
  final Color? serviceColor;

  const ServiceDetailScreen({
    super.key,
    this.serviceId,
    this.serviceName,
    this.servicePrice,
    this.serviceSubtitle,
    this.imageUrl,
    this.serviceColor,
  });

  @override
  State<ServiceDetailScreen> createState() => _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends State<ServiceDetailScreen> {
  int _selectedTierIndex = 0;

  final List<Map<String, String>> _pricingTiers = [
    {'name': 'Classic', 'price': '₹499', 'oldPrice': '₹699', 'desc': 'Basic cleaning'},
    {'name': 'Premium', 'price': '₹899', 'oldPrice': '₹1199', 'desc': 'Deep cleaning'},
    {'name': 'Platinum', 'price': '₹1299', 'oldPrice': '₹1699', 'desc': 'Complete care'},
  ];

  final List<String> _features = [
    'Professional cleaning equipment',
    'Eco-friendly cleaning products',
    'Trained & verified cleaners',
    '100% satisfaction guarantee',
    'Same-day service available',
  ];

  final List<Map<String, dynamic>> _reviews = [
    {'name': 'Rahul Sharma', 'review': 'Excellent service! Very professional.', 'rating': 5.0, 'date': '2 days ago'},
    {'name': 'Priya Singh', 'review': 'Great value for money. Will book again.', 'rating': 4.0, 'date': '1 week ago'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: Column(
        children: [
          // Header Image
          Container(
            height: 280,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  widget.serviceColor ?? AppColors.pastelPink,
                  (widget.serviceColor ?? AppColors.pastelPink).withOpacity(0.7)
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Stack(
              children: [
                 if (widget.imageUrl != null && widget.imageUrl!.isNotEmpty)
                   Positioned.fill(
                     child: Image.network(
                       widget.imageUrl!,
                       fit: BoxFit.cover,
                       errorBuilder: (context, error, stackTrace) =>
                           Center(child: Text('🏠', style: const TextStyle(fontSize: 80))),
                     ),
                   )
                 else
                  Center(child: Text('🏠', style: const TextStyle(fontSize: 80))),
                
                Positioned(
                  top: MediaQuery.of(context).padding.top + 12,
                  left: 16,
                  right: 16,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildNavButton(Icons.arrow_back, () => Navigator.pop(context)),
                      _buildNavButton(Icons.favorite_outline, () {}),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: AppSpacing.screenPaddingHorizontalOnly,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppSpacing.gapH20,
                  // Title & Price
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(widget.serviceName ?? 'Service', style: AppTextStyles.headlineMedium),
                            AppSpacing.gapH4,
                            Text(widget.serviceSubtitle ?? 'Professional service', style: AppTextStyles.bodySmall),
                            AppSpacing.gapH12,
                            Row(
                              children: [
                                Text(widget.servicePrice ?? '₹0', style: AppTextStyles.priceLarge),
                                AppSpacing.gapW8,
                                // Assuming discount or old price logic is not dynamic for now, utilizing placeholder
                                Text(_pricingTiers[_selectedTierIndex]['oldPrice']!, style: AppTextStyles.priceStrike),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.pastelMint,
                          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                        ),
                        child: Column(
                          children: [
                            Text('Up to', style: AppTextStyles.overline),
                            Text('30%', style: AppTextStyles.headlineSmall.copyWith(fontWeight: FontWeight.bold)),
                            Text('Off', style: AppTextStyles.overline),
                          ],
                        ),
                      ),
                    ],
                  ),
                  AppSpacing.gapH24,
                  // Pricing Tiers (Mocked for now as API might not provide them structurely yet)
                  Text('Select Package', style: AppTextStyles.titleMedium),
                  AppSpacing.gapH12,
                  Row(
                    children: List.generate(_pricingTiers.length, (index) {
                      final tier = _pricingTiers[index];
                      final isSelected = index == _selectedTierIndex;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _selectedTierIndex = index),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: EdgeInsets.only(right: index < _pricingTiers.length - 1 ? 8 : 0),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: isSelected ? AppColors.textPrimary : AppColors.surface,
                              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                              border: isSelected ? null : Border.all(color: AppColors.border),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(tier['name']!, style: AppTextStyles.labelSmall.copyWith(color: isSelected ? Colors.white70 : AppColors.textSecondary)),
                                AppSpacing.gapH4,
                                Text(tier['price']!, style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.bold, color: isSelected ? Colors.white : AppColors.textPrimary)),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                  AppSpacing.gapH24,
                  // Provider Info
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: const BoxDecoration(color: AppColors.pastelLavender, shape: BoxShape.circle),
                          child: Center(child: Text('S', style: AppTextStyles.titleLarge.copyWith(color: AppColors.primary))),
                        ),
                        AppSpacing.gapW12,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('ServicePro Team', style: AppTextStyles.titleSmall),
                              Row(
                                children: [
                                  const Icon(Icons.star, size: 14, color: Colors.amber),
                                  AppSpacing.gapW4,
                                  Text('4.8 (256 reviews)', style: AppTextStyles.caption),
                                ],
                              ),
                            ],
                          ),
                        ),
                        _buildIconButton(Icons.chat_outlined),
                        AppSpacing.gapW8,
                        _buildIconButton(Icons.call_outlined),
                      ],
                    ),
                  ),
                  AppSpacing.gapH24,
                  // Features
                  Text('What\'s Included', style: AppTextStyles.titleMedium),
                  AppSpacing.gapH12,
                  ...List.generate(_features.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Container(
                            width: 20,
                            height: 20,
                            decoration: const BoxDecoration(color: AppColors.pastelMint, shape: BoxShape.circle),
                            child: const Icon(Icons.check, size: 12, color: AppColors.success),
                          ),
                          AppSpacing.gapW12,
                          Expanded(child: Text(_features[index], style: AppTextStyles.bodyMedium)),
                        ],
                      ),
                    );
                  }),
                  AppSpacing.gapH24,
                  // Reviews
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Reviews', style: AppTextStyles.titleMedium),
                      Text('See All', style: AppTextStyles.labelMedium.copyWith(color: AppColors.primary)),
                    ],
                  ),
                  AppSpacing.gapH12,
                  ...List.generate(_reviews.length, (index) {
                    final review = _reviews[index];
                    return Container(
                      margin: EdgeInsets.only(bottom: index < _reviews.length - 1 ? 12 : 0),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: const BoxDecoration(color: AppColors.pastelBlue, shape: BoxShape.circle),
                                child: Center(child: Text(review['name'][0], style: AppTextStyles.titleSmall)),
                              ),
                              AppSpacing.gapW12,
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(review['name'], style: AppTextStyles.titleSmall),
                                    Row(
                                      children: [
                                        ...List.generate(5, (i) => Icon(
                                          i < review['rating'].floor() ? Icons.star : Icons.star_border,
                                          size: 14,
                                          color: Colors.amber,
                                        )),
                                        AppSpacing.gapW8,
                                        Text(review['date'], style: AppTextStyles.caption),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          AppSpacing.gapH12,
                          Text(review['review'], style: AppTextStyles.bodyMedium),
                        ],
                      ),
                    );
                  }),
                  AppSpacing.gapH32,
                ],
              ),
            ),
          ),
          // Bottom Bar
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: const BoxDecoration(
              color: AppColors.scaffoldBackground,
              border: Border(top: BorderSide(color: AppColors.border)),
            ),
            child: SafeArea(
              top: false,
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Text(widget.servicePrice ?? '₹499', style: AppTextStyles.price),
                  ),
                  AppSpacing.gapW12,
                  Expanded(
                    child: PrimaryButton(
                      backgroundColor: Colors.blue,
                      text: 'Book Now',
                      // Placeholder action
                      onPressed: () {
                         ScaffoldMessenger.of(context).showSnackBar(
                           const SnackBar(content: Text('Booking flow to be implemented')),
                         );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.8), shape: BoxShape.circle),
        child: Icon(icon, size: 20, color: AppColors.textPrimary),
      ),
    );
  }

  Widget _buildIconButton(IconData icon) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.surface,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.border),
      ),
      child: Icon(icon, size: 18, color: AppColors.textSecondary),
    );
  }
}
