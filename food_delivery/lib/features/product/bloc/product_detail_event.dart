part of 'product_detail_bloc.dart';

abstract class ProductDetailEvent extends Equatable {
  const ProductDetailEvent();
  @override
  List<Object?> get props => [];
}

class _LoadRecommended extends ProductDetailEvent {
  const _LoadRecommended();
}

class ToggleFavorite extends ProductDetailEvent {
  const ToggleFavorite();
}

class IncreaseQty extends ProductDetailEvent {
  const IncreaseQty();
}

class DecreaseQty extends ProductDetailEvent {
  const DecreaseQty();
}

class AddToCart extends ProductDetailEvent {
  const AddToCart();
}
