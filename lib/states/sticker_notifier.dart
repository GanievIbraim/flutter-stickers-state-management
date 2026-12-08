import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/_data.dart';
import 'sticker_state.dart';

final stickerProvider = NotifierProvider<StickerNotifier, StickerState>(
  StickerNotifier.new,
);

class StickerNotifier extends Notifier<StickerState> {
  @override
  StickerState build() => StickerState.initial();

  void selectCategory(StickerType type) {
    final categories = state.categories.map((category) {
      return category.copyWith(isSelected: category.type == type);
    }).toList();
    state = state.copyWith(categories: categories);
  }

  void increaseQuantity(int stickerId) {
    _updateSticker(stickerId, (sticker) {
      return sticker.copyWith(quantity: sticker.quantity + 1);
    });
  }

  void decreaseQuantity(int stickerId) {
    _updateSticker(stickerId, (sticker) {
      return sticker.quantity <= 1
          ? sticker
          : sticker.copyWith(quantity: sticker.quantity - 1);
    });
  }

  void addToCart(int stickerId) {
    _updateSticker(stickerId, (sticker) {
      return sticker.cart ? sticker : sticker.copyWith(cart: true);
    });
  }

  void removeFromCart(int stickerId) {
    _updateSticker(stickerId, (sticker) {
      return sticker.cart
          ? sticker.copyWith(cart: false, quantity: 1)
          : sticker;
    });
  }

  void checkout() {
    final stickers = state.stickers.map((sticker) {
      return sticker.cart
          ? sticker.copyWith(cart: false, quantity: 1)
          : sticker;
    }).toList();
    state = state.copyWith(stickers: stickers);
  }

  void toggleFavorite(int stickerId) {
    _updateSticker(stickerId, (sticker) {
      return sticker.copyWith(favorite: !sticker.favorite);
    });
  }

  void toggleTheme() {
    state = state.copyWith(light: !state.light);
  }

  void _updateSticker(int stickerId, Sticker Function(Sticker) update) {
    final index = state.stickers.indexWhere((sticker) => sticker.id == stickerId);
    if (index == -1) return;

    final sticker = state.stickers[index];
    final updated = update(sticker);
    if (identical(sticker, updated)) return;

    final stickers = List<Sticker>.of(state.stickers);
    stickers[index] = updated;
    state = state.copyWith(stickers: stickers);
  }
}
