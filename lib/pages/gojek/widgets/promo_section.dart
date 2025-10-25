import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../models/promo_model.dart';
import '../../../providers/floating_promo_provider.dart';

/// Section untuk menampilkan promo cards
class PromoSection extends StatelessWidget {
  const PromoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _PromoHeader(),
          const SizedBox(height: 12),
          SizedBox(
            height: 180,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: SamplePromos.promos.length,
              itemBuilder: (context, index) {
                final promo = SamplePromos.promos[index];
                return _PromoCard(promo: promo, index: index);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _PromoHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Promo yang wajib dicek',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey[900],
            ),
          ),
          Consumer<FloatingPromoProvider>(
            builder: (context, provider, child) {
              return IconButton(
                icon: Icon(
                  provider.isVisible ? Icons.visibility_off : Icons.visibility,
                  size: 20,
                  color: Colors.grey[600],
                ),
                onPressed: () => provider.toggleVisibility(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _PromoCard extends StatelessWidget {
  final PromoModel promo;
  final int index;

  const _PromoCard({required this.promo, required this.index});

  // Different gradient colors for variety
  static const _gradients = [
    [Color(0xFFEE2737), Color(0xFFFF6B6B)],
    [Color(0xFF00AA13), Color(0xFF00D41C)],
    [Color(0xFFEF5DA8), Color(0xFFF77E53)],
  ];

  @override
  Widget build(BuildContext context) {
    final gradient = _gradients[index % _gradients.length];

    return Consumer<FloatingPromoProvider>(
      builder: (context, provider, child) {
        return GestureDetector(
          onTap: () => _onPromoTap(context, provider),
          child: Container(
            width: 300,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey[200]!, width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _PromoCardHeader(gradient: gradient),
                Expanded(
                  child: _PromoCardContent(
                    promo: promo,
                    gradient: gradient,
                    provider: provider,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _onPromoTap(BuildContext context, FloatingPromoProvider provider) {
    provider.setPromo(promo);
    provider.show();
    provider.expand();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Promo ditampilkan di floating widget!'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}

class _PromoCardHeader extends StatelessWidget {
  final List<Color> gradient;

  const _PromoCardHeader({required this.gradient});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradient,
        ),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -10,
            bottom: -10,
            child: Icon(
              Icons.local_offer,
              size: 70,
              color: Colors.white.withValues(alpha: 0.15),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.25),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    '🔥 HOT DEAL',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PromoCardContent extends StatelessWidget {
  final PromoModel promo;
  final List<Color> gradient;
  final FloatingPromoProvider provider;

  const _PromoCardContent({
    required this.promo,
    required this.gradient,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            promo.title,
            style: TextStyle(
              color: Colors.grey[900],
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 3),
          Flexible(
            child: Text(
              promo.description,
              style: TextStyle(color: Colors.grey[600], fontSize: 11),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (promo.discountCode != null)
                Flexible(
                  child: _DiscountCodeChip(
                    code: promo.discountCode!,
                    color: gradient[0],
                  ),
                ),
              const SizedBox(width: 8),
              _OpenButton(
                gradient: gradient,
                onPressed: () {
                  provider.setPromo(promo);
                  provider.show();
                  provider.expand();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DiscountCodeChip extends StatelessWidget {
  final String code;
  final Color color;

  const _DiscountCodeChip({required this.code, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        code,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 10,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

class _OpenButton extends StatelessWidget {
  final List<Color> gradient;
  final VoidCallback onPressed;

  const _OpenButton({required this.gradient, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor: gradient[0],
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        minimumSize: Size.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: const Text(
        'Open',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 11,
        ),
      ),
    );
  }
}
