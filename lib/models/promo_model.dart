/// Model untuk representasi promo/diskon
class PromoModel {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final DateTime validUntil;
  final String? discountCode;

  const PromoModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.validUntil,
    this.discountCode,
  });

  bool get isValid => DateTime.now().isBefore(validUntil);
}

/// Sample promo data
class SamplePromos {
  static final List<PromoModel> promos = [
    PromoModel(
      id: '1',
      title: 'Diskon 50% GoFood',
      description: 'Pesan makanan favoritmu dengan diskon hingga 50%',
      imageUrl:
          'https://via.placeholder.com/300x150/EE2737/FFFFFF?text=GoFood+50%25',
      validUntil: DateTime.now().add(const Duration(days: 7)),
      discountCode: 'GOFOOD50',
    ),
    PromoModel(
      id: '2',
      title: 'Gratis Ongkir GoSend',
      description: 'Kirim barang gratis ongkir untuk pengguna baru',
      imageUrl:
          'https://via.placeholder.com/300x150/00AA13/FFFFFF?text=GoSend+Gratis',
      validUntil: DateTime.now().add(const Duration(days: 14)),
      discountCode: 'GOSENDGRATIS',
    ),
    PromoModel(
      id: '3',
      title: 'Cashback 30% GoRide',
      description: 'Dapatkan cashback hingga Rp 30.000',
      imageUrl:
          'https://via.placeholder.com/300x150/00AA13/FFFFFF?text=GoRide+30%25',
      validUntil: DateTime.now().add(const Duration(days: 3)),
      discountCode: 'GORIDE30',
    ),
  ];
}
