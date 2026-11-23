import '../data/_data.dart';

abstract class StickerEvent {
  const StickerEvent();
}

class CategoryTapEvent extends StickerEvent {
  const CategoryTapEvent(this.category);
  final StickerCategory category;
}

class IncreaseQuantityEvent extends StickerEvent {
  const IncreaseQuantityEvent(this.stickerId);
  final int stickerId;
}

class DecreaseQuantityEvent extends StickerEvent {
  const DecreaseQuantityEvent(this.stickerId);
  final int stickerId;
}

class AddToCartEvent extends StickerEvent {
  const AddToCartEvent(this.stickerId);
  final int stickerId;
}

class RemoveFromCartEvent extends StickerEvent {
  const RemoveFromCartEvent(this.stickerId);
  final int stickerId;
}

class CheckOutEvent extends StickerEvent {
  const CheckOutEvent();
}

class AddRemoveFavoriteEvent extends StickerEvent {
  const AddRemoveFavoriteEvent(this.stickerId);
  final int stickerId;
}

class ToggleThemeEvent extends StickerEvent {
  const ToggleThemeEvent();
}
