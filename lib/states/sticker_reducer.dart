import '../data/_data.dart';
import 'sticker_action.dart';
import 'sticker_state.dart';

StickerState stickerReducer(StickerState state, Object? action) {
  if (action is SelectStickerCategory) {
    final categories = state.categories.map((category) {
      return category.copyWith(isSelected: category.type == action.type);
    }).toList();
    return state.copyWith(categories: categories);
  }

  if (action is IncreaseStickerQuantity) {
    return _updateSticker(state, action.stickerId, (sticker) {
      return sticker.copyWith(quantity: sticker.quantity + 1);
    });
  }

  if (action is DecreaseStickerQuantity) {
    return _updateSticker(state, action.stickerId, (sticker) {
      return sticker.quantity <= 1
          ? sticker
          : sticker.copyWith(quantity: sticker.quantity - 1);
    });
  }

  if (action is AddStickerToCart) {
    return _updateSticker(state, action.stickerId, (sticker) {
      return sticker.cart ? sticker : sticker.copyWith(cart: true);
    });
  }

  if (action is RemoveStickerFromCart) {
    return _updateSticker(state, action.stickerId, (sticker) {
      return sticker.cart
          ? sticker.copyWith(cart: false, quantity: 1)
          : sticker;
    });
  }

  if (action is CheckoutCart) {
    final stickers = state.stickers.map((sticker) {
      return sticker.cart
          ? sticker.copyWith(cart: false, quantity: 1)
          : sticker;
    }).toList();
    return state.copyWith(stickers: stickers);
  }

  if (action is ToggleFavoriteSticker) {
    return _updateSticker(state, action.stickerId, (sticker) {
      return sticker.copyWith(favorite: !sticker.favorite);
    });
  }

  if (action is ToggleTheme) {
    return state.copyWith(light: !state.light);
  }

  return state;
}

StickerState _updateSticker(
  StickerState state,
  int stickerId,
  Sticker Function(Sticker) update,
) {
  final index = state.stickers.indexWhere((sticker) => sticker.id == stickerId);
  if (index == -1) return state;

  final sticker = state.stickers[index];
  final updated = update(sticker);
  if (identical(sticker, updated)) return state;

  final stickers = List<Sticker>.of(state.stickers);
  stickers[index] = updated;
  return state.copyWith(stickers: stickers);
}
