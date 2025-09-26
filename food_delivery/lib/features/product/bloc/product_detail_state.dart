part of 'product_detail_bloc.dart';

class ProductDetailState extends Equatable {
  final FoodItem item;
  final bool isFavorite;
  final int qty;

  final bool recLoading;
  final List<FoodItem> recommended;
  final String? error;

  // لإطلاق إشعار "تمت الإضافة" عبر BlocListener
  final int lastAddedTick;

  const ProductDetailState({
    required this.item,
    required this.isFavorite,
    required this.qty,
    required this.recLoading,
    required this.recommended,
    required this.error,
    required this.lastAddedTick,
  });

  factory ProductDetailState.initial(FoodItem item) => ProductDetailState(
        item: item,
        isFavorite: false,
        qty: 1,
        recLoading: false,
        recommended: const [],
        error: null,
        lastAddedTick: 0,
      );

  ProductDetailState copyWith({
    FoodItem? item,
    bool? isFavorite,
    int? qty,
    bool? recLoading,
    List<FoodItem>? recommended,
    String? error,
    int? lastAddedTick,
  }) {
    return ProductDetailState(
      item: item ?? this.item,
      isFavorite: isFavorite ?? this.isFavorite,
      qty: qty ?? this.qty,
      recLoading: recLoading ?? this.recLoading,
      recommended: recommended ?? this.recommended,
      error: error,
      lastAddedTick: lastAddedTick ?? this.lastAddedTick,
    );
  }

  @override
  List<Object?> get props =>
      [item, isFavorite, qty, recLoading, recommended, error, lastAddedTick];
}
