import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/floating_promo_provider.dart';
import '../models/promo_model.dart';

/// Draggable floating widget untuk menampilkan promo
/// Mirip seperti Facebook Messenger chat head yang bisa dipindah-pindahkan
class DraggableFloatingPromo extends StatefulWidget {
  const DraggableFloatingPromo({super.key});

  @override
  State<DraggableFloatingPromo> createState() => _DraggableFloatingPromoState();
}

class _DraggableFloatingPromoState extends State<DraggableFloatingPromo> {
  @override
  Widget build(BuildContext context) {
    return Consumer<FloatingPromoProvider>(
      builder: (context, provider, child) {
        if (!provider.isVisible || provider.currentPromo == null) {
          return const SizedBox.shrink();
        }

        return Positioned(
          left: provider.position.dx,
          top: provider.position.dy,
          child: Draggable(
            feedback: _buildWidget(provider, isDragging: true),
            childWhenDragging: Opacity(
              opacity: 0.3,
              child: _buildWidget(provider),
            ),
            onDragEnd: (details) {
              // Update position setelah drag selesai
              // Pastikan tidak keluar dari screen bounds
              final screenSize = MediaQuery.of(context).size;
              final widgetSize = provider.isExpanded ? 280.0 : 60.0;

              double newX = details.offset.dx;
              double newY = details.offset.dy;

              // Constrain to screen bounds
              newX = newX.clamp(0, screenSize.width - widgetSize);
              newY = newY.clamp(0, screenSize.height - 120);

              provider.updatePosition(Offset(newX, newY));
            },
            child: _buildWidget(provider),
          ),
        );
      },
    );
  }

  Widget _buildWidget(
    FloatingPromoProvider provider, {
    bool isDragging = false,
  }) {
    return Material(
      elevation: isDragging ? 8 : 4,
      borderRadius: BorderRadius.circular(provider.isExpanded ? 16 : 30),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: provider.isExpanded ? 280 : 60,
        height: provider.isExpanded ? 140 : 60,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF00AA13), Color(0xFF00D41C)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(provider.isExpanded ? 16 : 30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: provider.isExpanded
            ? _buildExpandedContent(provider)
            : _buildCollapsedContent(provider),
      ),
    );
  }

  Widget _buildCollapsedContent(FloatingPromoProvider provider) {
    return InkWell(
      onTap: () => provider.expand(),
      borderRadius: BorderRadius.circular(30),
      child: Container(
        padding: const EdgeInsets.all(12),
        child: Stack(
          children: [
            const Center(
              child: Icon(Icons.local_offer, color: Colors.white, size: 28),
            ),
            // Badge untuk indicate ada promo
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '${SamplePromos.promos.length}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpandedContent(FloatingPromoProvider provider) {
    final promo = provider.currentPromo!;

    return GestureDetector(
      // Swipe horizontal untuk ganti promo
      onHorizontalDragEnd: (details) {
        if (details.primaryVelocity! < 0) {
          // Swipe left - next promo
          provider.nextPromo();
        } else if (details.primaryVelocity! > 0) {
          // Swipe right - previous promo
          final currentIndex = SamplePromos.promos.indexOf(promo);
          if (currentIndex > 0) {
            provider.setPromo(SamplePromos.promos[currentIndex - 1]);
          } else {
            provider.setPromo(SamplePromos.promos.last);
          }
        }
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // Content
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.local_offer,
                        color: Colors.white,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          promo.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 20,
                        ),
                        onPressed: () => provider.collapse(),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: Text(
                      promo.description,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 12,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      if (promo.discountCode != null)
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              promo.discountCode!,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ),
                      const SizedBox(width: 8),
                      TextButton(
                        onPressed: () {
                          // Copy discount code or navigate to detail
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Kode ${promo.discountCode} tersalin!',
                              ),
                              duration: const Duration(seconds: 2),
                            ),
                          );
                        },
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text(
                          'Gunakan',
                          style: TextStyle(
                            color: Color(0xFF00AA13),
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Swipe indicator untuk next promo
            if (SamplePromos.promos.length > 1)
              Positioned(
                bottom: 4,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    SamplePromos.promos.length,
                    (index) => GestureDetector(
                      onTap: () {
                        provider.setPromo(SamplePromos.promos[index]);
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        width: SamplePromos.promos[index] == promo ? 16 : 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: SamplePromos.promos[index] == promo
                              ? Colors.white
                              : Colors.white.withValues(alpha: 0.4),
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
