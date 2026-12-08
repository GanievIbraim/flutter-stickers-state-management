import 'package:flutter/foundation.dart';

import '../data/_data.dart';

class StickerState extends ChangeNotifier {
  //Переменные
  List<StickerCategory> categories = AppData.categories;
  List<Sticker> stickers = AppData.stickers;
  bool light = true;

  List<Sticker> get stickersByCategory {
    final type = categories.firstWhere((category) => category.isSelected).type;
    return type == StickerType.all
        ? stickers
        : stickers.where((sticker) => sticker.type == type).toList();
  }

  List<Sticker> get cart => stickers.where((sticker) => sticker.cart).toList();
  List<Sticker> get favorite =>
      stickers.where((sticker) => sticker.favorite).toList();

  //Действия
  Future<void> onCategoryTap(StickerCategory category) async {
    categories = categories
        .map((item) => item.copyWith(isSelected: item.type == category.type))
        .toList();
    notifyListeners();
  }

  Future<void> onIncreaseQuantityTap(int stickerId) async {
    stickers = stickers.map((e) {
      if (e.id == stickerId) {
        return e.copyWith(quantity: e.quantity + 1);
      } else {
        return e;
      }
    }).toList();
    notifyListeners();
  }

  Future<void> onDecreaseQuantityTap(int stickerId) async {
    stickers = stickers.map((e) {
      if (e.id == stickerId) {
        return e.quantity == 1 ? e : e.copyWith(quantity: e.quantity - 1);
      } else {
        return e;
      }
    }).toList();
    notifyListeners();
  }

  Future<void> onAddToCartTap(int stickerId) async {
    stickers = stickers.map((e) {
      if (e.id == stickerId) {
        return e.copyWith(cart: true);
      } else {
        return e;
      }
    }).toList();
    notifyListeners();
  }

  Future<void> onRemoveFromCartTap(int stickerId) async {
    stickers = stickers.map((e) {
      if (e.id == stickerId) {
        return e.copyWith(cart: false, quantity: 1);
      } else {
        return e;
      }
    }).toList();
    notifyListeners();
  }

  Future<void> onCheckOutTap() async {
    stickers = stickers.map((e) {
      if (e.cart) {
        return e.copyWith(cart: false, quantity: 1);
      } else {
        return e;
      }
    }).toList();
    notifyListeners();
  }

  Future<void> onAddRemoveFavoriteTap(int stickerId) async {
    stickers = stickers.map((e) {
      if (e.id == stickerId) {
        return e.copyWith(favorite: !e.favorite);
      } else {
        return e;
      }
    }).toList();
    notifyListeners();
  }

  void toggleTheme() {
    light = !light;
    notifyListeners();
  }

  int getIndex(int stickerId) {
    int index = stickers.indexWhere((e) => e.id == stickerId);
    return index;
  }
  Sticker getStickerById(int stickerId) {
    return stickers[getIndex(stickerId)];
  }

  //Вспомогательные  методы
  String stickerPrice(Sticker sticker) {
    return (sticker.quantity * sticker.price).toString();
  }

  double get subtotal {
    double amount = 0.0;
    for (var e in cart) {
      amount = amount + e.price * e.quantity;
    }
    return amount;
  }


  //BLoC, Cubit, GetX, MobX, Provider, Riverpod, Redux

  // 14 шагов логики
  //
  //
  // 1.  Подсветка выбранной категории
  // 2.  Продукты по категории
  // 3.  Детали: отображение продукта
  // 4.  Детали: количество
  // 5.  Корзина: управление пустой корзиной
  // 6.  Детали: добавление в корзину
  // 7.  Корзина: список в корзине
  // 8.  Корзина: стоимость корзины
  // 9.  Корзина: количество
  // 10. Корзина: удаление
  // 11. Корзина: чистка корзина на checkout
  // 12. Любимые: управление пустым экраном
  // 13. Детали: Добавление/удаление любимые
  // 14. Смена темы
}
