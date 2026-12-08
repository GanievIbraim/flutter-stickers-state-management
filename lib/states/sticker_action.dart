import '../data/_data.dart';

class SelectStickerCategory {
  const SelectStickerCategory(this.type);

  final StickerType type;
}

class IncreaseStickerQuantity {
  const IncreaseStickerQuantity(this.stickerId);

  final int stickerId;
}

class DecreaseStickerQuantity {
  const DecreaseStickerQuantity(this.stickerId);

  final int stickerId;
}

class AddStickerToCart {
  const AddStickerToCart(this.stickerId);

  final int stickerId;
}

class RemoveStickerFromCart {
  const RemoveStickerFromCart(this.stickerId);

  final int stickerId;
}

class CheckoutCart {
  const CheckoutCart();
}

class ToggleFavoriteSticker {
  const ToggleFavoriteSticker(this.stickerId);

  final int stickerId;
}

class ToggleTheme {
  const ToggleTheme();
}
