// inventory_state.dart
import '../models/product_model.dart';

class InventoryState {
  final List<Product> products;
  final String searchQuery;
  final bool isLoading;

  const InventoryState({
    this.products = const [],
    this.searchQuery = '',
    this.isLoading = false,
  });

  List<Product> get filteredProducts {
    if (searchQuery.isEmpty) return products;
    final query = searchQuery.toLowerCase();
    return products.where((p) {
      return p.name.toLowerCase().contains(query) ||
          p.sku.toLowerCase().contains(query);
    }).toList();
  }

  InventoryState copyWith({
    List<Product>? products,
    String? searchQuery,
    bool? isLoading,
  }) {
    return InventoryState(
      products: products ?? this.products,
      searchQuery: searchQuery ?? this.searchQuery,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}