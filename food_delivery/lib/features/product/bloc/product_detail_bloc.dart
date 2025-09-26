import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:food_delivery/features/home/data/model.dart';
import 'package:food_delivery/features/home/data/repo_home.dart';

part 'product_detail_event.dart';
part 'product_detail_state.dart';

class ProductDetailBloc extends Bloc<ProductDetailEvent, ProductDetailState> {
  final RepoHome repo;

  ProductDetailBloc({
    required RepoHome this.repo,
    required FoodItem item,
  }) : super(ProductDetailState.initial(item)) {
    on<_LoadRecommended>(_onLoadRecommended);
    on<ToggleFavorite>(_onToggleFavorite);
    on<IncreaseQty>((e, emit) => emit(state.copyWith(qty: state.qty + 1)));
    on<DecreaseQty>((e, emit) {
      if (state.qty > 1) emit(state.copyWith(qty: state.qty - 1));
    });
    on<AddToCart>(_onAddToCart);
  }

  Future<void> _onLoadRecommended(
      _LoadRecommended e, Emitter<ProductDetailState> emit) async {
    emit(state.copyWith(recLoading: true, error: null));
    try {
      // فلترة بسيطة بتصنيف العنصر نفسه
      final all = await repo.getItems();
      final cat = (state.item.categoryName ?? '').toLowerCase().trim();
      final rec = all
          .where((it) =>
              it.id != state.item.id &&
              (it.categoryName ?? '').toLowerCase().trim() == cat)
          .take(10)
          .toList();
      emit(state.copyWith(recLoading: false, recommended: rec));
    } catch (err) {
      emit(state.copyWith(recLoading: false, error: err.toString()));
    }
  }

  Future<void> _onAddToCart(AddToCart e, Emitter<ProductDetailState> emit) async {
    // هنا يمكنك مناداة CartRepo / CartBloc. مؤقتًا نعتبرها نجحت.
    emit(state.copyWith(lastAddedTick: state.lastAddedTick + 1));
  }

  void _onToggleFavorite(ToggleFavorite e, Emitter<ProductDetailState> emit) {
    emit(state.copyWith(isFavorite: !state.isFavorite));
  }
}
