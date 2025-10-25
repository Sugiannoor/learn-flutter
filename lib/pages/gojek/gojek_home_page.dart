import 'package:flutter/material.dart';
import 'widgets/gojek_fixed_header.dart';
import 'widgets/banner_section.dart';
import 'widgets/services_section.dart';
import 'widgets/promo_section.dart';

/// Gojek Clone HomePage
/// Mirip struktur homepage Gojek dengan GoPay balance, services, dan promo
class GojekHomePage extends StatefulWidget {
  const GojekHomePage({super.key});

  @override
  State<GojekHomePage> createState() => _GojekHomePageState();
}

class _GojekHomePageState extends State<GojekHomePage> {
  final ScrollController _scrollController = ScrollController();
  bool _isScrolled = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // Change header color when scrolled
    if (_scrollController.offset > 10 && !_isScrolled) {
      setState(() => _isScrolled = true);
    } else if (_scrollController.offset <= 10 && _isScrolled) {
      setState(() => _isScrolled = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // Background gradient di top
          _buildBackgroundGradient(),

          // Main scrollable content
          _buildMainContent(),

          // Fixed Header - Changes color on scroll
          GojekFixedHeader(isScrolled: _isScrolled),
        ],
      ),
    );
  }

  Widget _buildBackgroundGradient() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFFEF5DA8).withValues(alpha: 0.15),
            const Color(0xFFFAFAFA),
          ],
        ),
      ),
    );
  }

  Widget _buildMainContent() {
    return CustomScrollView(
      controller: _scrollController,
      slivers: const [
        // Transparent space for header
        SliverToBoxAdapter(child: SizedBox(height: 90)),

        // GoPay Balance Card

        // Banner Section
        SliverToBoxAdapter(child: BannerSection()),

        // Services Grid
        SliverToBoxAdapter(child: ServicesSection()),

        // Promo Section
        SliverToBoxAdapter(child: PromoSection()),

        // Extra spacing for floating widget
        SliverToBoxAdapter(child: SizedBox(height: 80)),
      ],
    );
  }
}
