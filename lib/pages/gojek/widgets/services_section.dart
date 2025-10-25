import 'package:flutter/material.dart';
import '../../../models/gojek_service.dart';

/// Grid section untuk menampilkan layanan Gojek
class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          childAspectRatio: 0.85,
          crossAxisSpacing: 4,
          mainAxisSpacing: 12,
        ),
        itemCount: GojekServices.mainServices.length,
        itemBuilder: (context, index) {
          final service = GojekServices.mainServices[index];
          return _ServiceItem(service: service);
        },
      ),
    );
  }
}

class _ServiceItem extends StatelessWidget {
  final GojekService service;

  const _ServiceItem({required this.service});

  @override
  Widget build(BuildContext context) {
    // Softer colors
    Color itemColor;
    if (service.backgroundColor == const Color(0xFF00AA13)) {
      itemColor = const Color(0xFF00AA13); // Softer green
    } else if (service.backgroundColor == const Color(0xFFEE2737)) {
      itemColor = const Color(0xFFEE2737); // Softer red
    } else {
      itemColor = service.backgroundColor;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: () => _onServiceTap(context),
            borderRadius: BorderRadius.circular(14),
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: itemColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(service.icon, color: itemColor, size: 24),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            service.name,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: Colors.grey[800],
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  void _onServiceTap(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Membuka ${service.name}'),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
