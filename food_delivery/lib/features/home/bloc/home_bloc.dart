import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:food_delivery/features/home/data/model.dart';
import 'package:food_delivery/features/home/data/repo_home.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final RepoHome repo;
  List<FoodItem> _all = [];
  String? _selectedCategory; // null => الكل

  HomeBloc({RepoHome? repo})
      : repo = repo ?? RepoHome(),
        super(const HomeInitial()) {
    on<HomeStarted>(_onStarted);
    on<HomeSelectCategory>(_onSelect);
    on<HomeRefresh>(_onRefresh);
  }

  Future<void> _onStarted(HomeStarted e, Emitter<HomeState> emit) async {
    emit(const HomeLoading());
    try {
      _all = await repo.getItems(); // يجلب كل العناصر من الـ API/Repo
      final visible = _applyFilter(_all, _selectedCategory);
      emit(visible.isEmpty
          ? const HomeEmpty()
          : HomeData(all: _all, visible: visible, selectedCategory: _selectedCategory));
    } catch (err) {
      emit(HomeError(err.toString()));
    }
  }

  Future<void> _onSelect(HomeSelectCategory e, Emitter<HomeState> emit) async {
    _selectedCategory = e.category; // قد تكون null -> "See All"
    if (_all.isEmpty) {
      add(const HomeStarted()); // لو ما تم الجلب بعد، ابدأ الجلب أولًا
      return;
    }
    final visible = _applyFilter(_all, _selectedCategory);
    emit(visible.isEmpty
        ? const HomeEmpty()
        : HomeData(all: _all, visible: visible, selectedCategory: _selectedCategory));
  }

  Future<void> _onRefresh(HomeRefresh e, Emitter<HomeState> emit) async {
    final prev = state;
    if (prev is HomeData) {
      emit(prev.copyWith(refreshing: true));
    } else {
      emit(const HomeLoading());
    }
    try {
      _all = await repo.getItems();
      final visible = _applyFilter(_all, _selectedCategory);
      emit(visible.isEmpty
          ? const HomeEmpty()
          : HomeData(all: _all, visible: visible, selectedCategory: _selectedCategory));
    } catch (err) {
      emit(HomeError(err.toString()));
    }
  }

  List<FoodItem> _applyFilter(List<FoodItem> all, String? category) {
    if (category == null || category.trim().isEmpty) {
      return List<FoodItem>.from(all);
    }
    final want = _normalize(category);
    return all.where((it) {
      final name = _normalizeItemCategory(it);
      // مساواة أو احتواء لتفادي فرق المفرد/الجمع (Burgers/Burger)
      return name == want || name.contains(want) || want.contains(name);
    }).toList();
  }

  // عدّل اسم الحقل هنا لو موديلك مختلف
  String _normalizeItemCategory(FoodItem it) => _normalize(it.categoryName ?? '');

  String _normalize(String s) {
    var t = s.trim().toLowerCase();
    if (t.endsWith('es')) {
      t = t.substring(0, t.length - 2);
    } else if (t.endsWith('s')) {
      t = t.substring(0, t.length - 1);
    }
    return t;
  }
}
