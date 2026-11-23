import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/_data.dart';
import 'sticker_event.dart';
import 'sticker_state.dart';

class StickerBloc extends Bloc<StickerEvent, StickerState> {
  StickerBloc() : super(StickerState()) {
    on<CategoryTapEvent>(_onCategoryTap);
    on<IncreaseQuantityEvent>(_onIncreaseQuantity);
    on<DecreaseQuantityEvent>(_onDecreaseQuantity);
    on<AddToCartEvent>(_onAddToCart);
    on<RemoveFromCartEvent>(_onRemoveFromCart);
    on<CheckOutEvent>(_onCheckOut);
    on<AddRemoveFavoriteEvent>(_onAddRemoveFavorite);
    on<ToggleThemeEvent>(_onToggleTheme);
  }

  //Обработчики событий
  void _onCategoryTap(CategoryTapEvent event, Emitter<StickerState> emit) {
    final categories = state.categories.map((e) {
      if (e.type == event.category.type) {
        return e.copyWith(isSelected: true);
      } else {
        return e.copyWith(isSelected: false);
      }
    }).toList();

    final List<Sticker> stickersByCategory;
    if (event.category.type == StickerType.all) {
      stickersByCategory = state.stickers;
    } else {
      stickersByCategory = state.stickers.where((e) => e.type == event.category.type).toList();
    }
    emit(state.copyWith(categories: categories, stickersByCategory: stickersByCategory));
  }

  void _onIncreaseQuantity(IncreaseQuantityEvent event, Emitter<StickerState> emit) {
    final stickers = state.stickers.map((e) {
      if (e.id == event.stickerId) {
        return e.copyWith(quantity: e.quantity + 1);
      } else {
        return e;
      }
    }).toList();
    emit(state.copyWith(stickers: stickers, cart: stickers.where((e) => e.cart).toList()));
  }

  void _onDecreaseQuantity(DecreaseQuantityEvent event, Emitter<StickerState> emit) {
    final stickers = state.stickers.map((e) {
      if (e.id == event.stickerId) {
        return e.quantity == 1 ? e : e.copyWith(quantity: e.quantity - 1);
      } else {
        return e;
      }
    }).toList();
    emit(state.copyWith(stickers: stickers, cart: stickers.where((e) => e.cart).toList()));
  }

  void _onAddToCart(AddToCartEvent event, Emitter<StickerState> emit) {
    final stickers = state.stickers.map((e) {
      if (e.id == event.stickerId) {
        return e.copyWith(cart: true);
      } else {
        return e;
      }
    }).toList();
    emit(state.copyWith(stickers: stickers, cart: stickers.where((e) => e.cart).toList()));
  }

  void _onRemoveFromCart(RemoveFromCartEvent event, Emitter<StickerState> emit) {
    final stickers = state.stickers.map((e) {
      if (e.id == event.stickerId) {
        return e.copyWith(cart: false, quantity: 1);
      } else {
        return e;
      }
    }).toList();
    emit(state.copyWith(stickers: stickers, cart: stickers.where((e) => e.cart).toList()));
  }

  void _onCheckOut(CheckOutEvent event, Emitter<StickerState> emit) {
    Set<int> cartIds = <int>{};
    for (var item in state.cart) {
      cartIds.add(item.id);
    }
    final stickers = state.stickers.map((e) {
      if (cartIds.contains(e.id)) {
        return e.copyWith(cart: false, quantity: 1);
      } else {
        return e;
      }
    }).toList();
    emit(state.copyWith(stickers: stickers, cart: stickers.where((e) => e.cart).toList()));
  }

  void _onAddRemoveFavorite(AddRemoveFavoriteEvent event, Emitter<StickerState> emit) {
    final stickers = state.stickers.map((e) {
      if (e.id == event.stickerId) {
        return e.copyWith(favorite: !e.favorite);
      } else {
        return e;
      }
    }).toList();
    emit(state.copyWith(
      stickers: stickers,
      cart: stickers.where((e) => e.cart).toList(),
      favorite: stickers.where((e) => e.favorite).toList(),
    ));
  }

  void _onToggleTheme(ToggleThemeEvent event, Emitter<StickerState> emit) {
    emit(state.copyWith(light: !state.light));
  }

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
