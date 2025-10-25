import 'package:flutter/material.dart';

/// Model untuk representasi layanan Gojek seperti GoRide, GoFood, dll
class GojekService {
  final String id;
  final String name;
  final IconData icon;
  final Color backgroundColor;
  final String route;

  const GojekService({
    required this.id,
    required this.name,
    required this.icon,
    required this.backgroundColor,
    required this.route,
  });
}

/// Daftar layanan Gojek yang tersedia
class GojekServices {
  static const List<GojekService> mainServices = [
    GojekService(
      id: 'goride',
      name: 'GoRide',
      icon: Icons.motorcycle,
      backgroundColor: Color(0xFF00AA13),
      route: '/goride',
    ),
    GojekService(
      id: 'gocar',
      name: 'GoCar',
      icon: Icons.directions_car,
      backgroundColor: Color(0xFF00AA13),
      route: '/gocar',
    ),
    GojekService(
      id: 'gofood',
      name: 'GoFood',
      icon: Icons.restaurant,
      backgroundColor: Color(0xFFEE2737),
      route: '/gofood',
    ),
    GojekService(
      id: 'gosend',
      name: 'GoSend',
      icon: Icons.local_shipping,
      backgroundColor: Color(0xFF00AA13),
      route: '/gosend',
    ),
    GojekService(
      id: 'gomart',
      name: 'GoMart',
      icon: Icons.shopping_cart,
      backgroundColor: Color(0xFFEE2737),
      route: '/gomart',
    ),
    GojekService(
      id: 'gopulsa',
      name: 'GoPulsa',
      icon: Icons.phone_android,
      backgroundColor: Color(0xFF00AA13),
      route: '/gopulsa',
    ),
    GojekService(
      id: 'gotagihan',
      name: 'GoTagihan',
      icon: Icons.receipt_long,
      backgroundColor: Color(0xFF00AA13),
      route: '/gotagihan',
    ),
    GojekService(
      id: 'other',
      name: 'Lainnya',
      icon: Icons.grid_view,
      backgroundColor: Colors.grey,
      route: '/other',
    ),
  ];
}
