import '../data/_data.dart';

class StickerState {
  const StickerState._({
    required this.categories,
    required this.stickers,
    required this.light,
  });

  StickerState.initial()
      : this._(
          categories: List.unmodifiable(AppData.categories),
          stickers: List.unmodifiable(AppData.stickers),
          light: true,
        );

  final List<StickerCategory> categories;
  final List<Sticker> stickers;
  final bool light;

  List<Sticker> get stickersByCategory {
    final type = categories.firstWhere((category) => category.isSelected).type;
    return type == StickerType.all
        ? stickers
        : stickers.where((sticker) => sticker.type == type).toList();
  }

  List<Sticker> get cart => stickers.where((sticker) => sticker.cart).toList();
  List<Sticker> get favorite =>
      stickers.where((sticker) => sticker.favorite).toList();

  Sticker getStickerById(int stickerId) =>
      stickers.firstWhere((sticker) => sticker.id == stickerId);

  String stickerPrice(Sticker sticker) =>
      (sticker.quantity * sticker.price).toString();

  double get subtotal => cart.fold(
        0.0,
        (amount, sticker) => amount + sticker.quantity * sticker.price,
      );

  StickerState copyWith({
    List<StickerCategory>? categories,
    List<Sticker>? stickers,
    bool? light,
  }) {
    return StickerState._(
      categories:
          categories == null ? this.categories : List.unmodifiable(categories),
      stickers: stickers == null ? this.stickers : List.unmodifiable(stickers),
      light: light ?? this.light,
    );
  }
}
