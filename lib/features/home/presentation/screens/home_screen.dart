import 'package:demo_ecommerce/config/di/di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/values/app_strings.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/category_chip.dart';
import '../widgets/home_header.dart';
import '../widgets/home_search_bar.dart';
import '../widgets/home_skeletons.dart';
import '../widgets/product_card.dart';
import '../widgets/sort_bottom_sheet.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<HomeCubit>()..init(),
      child: const _HomeScreenContent(),
    );
  }
}

class _HomeScreenContent extends StatefulWidget {
  const _HomeScreenContent();

  @override
  State<_HomeScreenContent> createState() => _HomeScreenContentState();
}

class _HomeScreenContentState extends State<_HomeScreenContent> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<HomeCubit>().loadMoreProducts();
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll - 200);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _showSortSheet(BuildContext context) {
    final cubit = context.read<HomeCubit>();
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => SortBottomSheet(
        currentSortBy: cubit.state.sortBy,
        currentOrder: cubit.state.sortOrder,
        onSortSelected: (sortBy, order) {
          if (_scrollController.hasClients) {
            _scrollController.jumpTo(0);
          }
          cubit.applySort(sortBy: sortBy, sortOrder: order);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: BlocListener<HomeCubit, HomeState>(
          listenWhen: (previous, current) =>
              previous.categoriesState.errorMessage !=
                  current.categoriesState.errorMessage ||
              previous.productsState.errorMessage !=
                  current.productsState.errorMessage,
          listener: (context, state) {
            final error =
                state.categoriesState.errorMessage ??
                state.productsState.errorMessage;
            if (error != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(error),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          child: RefreshIndicator(
            onRefresh: () => context.read<HomeCubit>().refresh(),
            color: AppTheme.primary,
            child: CustomScrollView(
              controller: _scrollController,
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const HomeHeader(),
                        const SizedBox(height: 32),
                        Text(
                          AppStrings.explore,
                          style: Theme.of(context)
                              .textTheme
                              .displayLarge
                              ?.copyWith(fontSize: 36),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          AppStrings.bestTrendyCollection,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(fontSize: 18),
                        ),
                        const SizedBox(height: 32),
                        BlocSelector<HomeCubit, HomeState, bool>(
                          selector: (state) => state.hasActiveSort,
                          builder: (context, hasActiveSort) {
                            return HomeSearchBar(
                              controller: _searchController,
                              hasActiveSort: hasActiveSort,
                              onChanged: (value) =>
                                  context.read<HomeCubit>().onSearchChanged(value),
                              onClear: () {
                                _searchController.clear();
                                context.read<HomeCubit>().clearSearch();
                              },
                              onFilterTap: () => _showSortSheet(context),
                            );
                          },
                        ),
                        const SizedBox(height: 32),
                        _CategoriesSection(
                          onCategoryChanged: () {
                            _searchController.clear();
                            if (_scrollController.hasClients) {
                              _scrollController.jumpTo(0);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                const _ProductsSection(),
                BlocSelector<HomeCubit, HomeState, bool>(
                  selector: (state) => state.isLoadingMore,
                  builder: (context, isLoadingMore) {
                    if (!isLoadingMore) {
                      return const SliverToBoxAdapter(child: SizedBox.shrink());
                    }
                    return const SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: Center(
                          child: SizedBox(
                            width: 28,
                            height: 28,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: AppTheme.primary,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 24)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoriesSection extends StatelessWidget {
  final VoidCallback onCategoryChanged;

  const _CategoriesSection({required this.onCategoryChanged});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) =>
          previous.categoriesState != current.categoriesState ||
          previous.selectedCategoryIndex != current.selectedCategoryIndex,
      builder: (context, state) {
        final categories = state.categoriesState.data ?? [];

        if (state.categoriesState.isLoading) {
          return const CategorySkeletonList();
        }

        if (state.categoriesState.errorMessage != null && categories.isEmpty) {
          return Row(
            children: [
              Expanded(
                child: Text(
                  state.categoriesState.errorMessage ??
                      AppStrings.serverDefaultError,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
              TextButton(
                onPressed: () => context.read<HomeCubit>().getCategories(),
                child: const Text(AppStrings.retry),
              ),
            ],
          );
        }

        if (categories.isEmpty) {
          return const Text(
            AppStrings.noCategoriesFound,
            style: TextStyle(color: Colors.grey),
          );
        }

        return SizedBox(
          height: 44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final category = categories[index];
              final isSelected = state.selectedCategoryIndex == index;
              return CategoryChip(
                label: category.name ?? '',
                isSelected: isSelected,
                onTap: () {
                  if (state.selectedCategoryIndex != index) {
                    onCategoryChanged();
                    context.read<HomeCubit>().selectCategory(
                          index: index,
                          categorySlug: category.slug,
                        );
                  }
                },
              );
            },
          ),
        );
      },
    );
  }
}

class _ProductsSection extends StatelessWidget {
  const _ProductsSection();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) =>
          previous.productsState != current.productsState,
      builder: (context, state) {
        final products = state.productsState.data ?? [];

        if (state.productsState.isLoading) {
          return const ProductSkeletonGrid();
        }

        if (state.productsState.errorMessage != null && products.isEmpty) {
          return SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 48),
                  const SizedBox(height: 12),
                  Text(
                    state.productsState.errorMessage ??
                        AppStrings.serverDefaultError,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => context.read<HomeCubit>().refresh(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primary,
                    ),
                    child: const Text(
                      AppStrings.retry,
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        if (products.isEmpty) {
          return const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 64),
              child: Center(
                child: Column(
                  children: [
                    Icon(
                      Icons.inventory_2_outlined,
                      size: 48,
                      color: Colors.grey,
                    ),
                    SizedBox(height: 12),
                    Text(
                      AppStrings.noProductsFound,
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        return SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) => ProductCard(product: products[index]),
              childCount: products.length,
            ),
          ),
        );
      },
    );
  }
}
