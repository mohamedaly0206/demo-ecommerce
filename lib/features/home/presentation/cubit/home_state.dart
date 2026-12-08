import 'package:equatable/equatable.dart';
import '../../../../config/base_state/base_state.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/entities/product_entity.dart';

const Object _sentinel = Object();

class HomeState extends Equatable {
  final BaseState<List<CategoryEntity>> categoriesState;
  final BaseState<List<ProductEntity>> productsState;
  final int selectedCategoryIndex;
  final String? selectedCategorySlug;
  final String searchQuery;
  final String? sortBy;
  final String? sortOrder;
  final bool isLoadingMore;
  final bool hasMoreProducts;

  const HomeState({
    this.categoriesState = const BaseState<List<CategoryEntity>>(),
    this.productsState = const BaseState<List<ProductEntity>>(),
    this.selectedCategoryIndex = 0,
    this.selectedCategorySlug,
    this.searchQuery = '',
    this.sortBy,
    this.sortOrder,
    this.isLoadingMore = false,
    this.hasMoreProducts = true,
  });

  bool get hasActiveSort => sortBy != null && sortOrder != null;

  HomeState copyWith({
    BaseState<List<CategoryEntity>>? categoriesState,
    BaseState<List<ProductEntity>>? productsState,
    int? selectedCategoryIndex,
    Object? selectedCategorySlug = _sentinel,
    String? searchQuery,
    Object? sortBy = _sentinel,
    Object? sortOrder = _sentinel,
    bool? isLoadingMore,
    bool? hasMoreProducts,
  }) {
    return HomeState(
      categoriesState: categoriesState ?? this.categoriesState,
      productsState: productsState ?? this.productsState,
      selectedCategoryIndex:
          selectedCategoryIndex ?? this.selectedCategoryIndex,
      selectedCategorySlug: identical(selectedCategorySlug, _sentinel)
          ? this.selectedCategorySlug
          : selectedCategorySlug as String?,
      searchQuery: searchQuery ?? this.searchQuery,
      sortBy: identical(sortBy, _sentinel) ? this.sortBy : sortBy as String?,
      sortOrder: identical(sortOrder, _sentinel)
          ? this.sortOrder
          : sortOrder as String?,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMoreProducts: hasMoreProducts ?? this.hasMoreProducts,
    );
  }

  @override
  List<Object?> get props => [
        categoriesState,
        productsState,
        selectedCategoryIndex,
        selectedCategorySlug,
        searchQuery,
        sortBy,
        sortOrder,
        isLoadingMore,
        hasMoreProducts,
      ];
}
