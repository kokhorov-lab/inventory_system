// inventory_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/product_model.dart';
import 'inventory_state.dart';

class InventoryCubit extends Cubit<InventoryState> {
  InventoryCubit() : super(const InventoryState());

  void search(String query) {
    emit(state.copyWith(searchQuery: query));
  }

  // 1. Add a new product
  void addProduct({
    required String sku,
    required String name,
    required double costPrice,
    required double sellingPrice,
    required int initialStock,
  }) {
    final newProduct = Product(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      sku: sku.trim().toUpperCase(),
      name: name.trim(),
      costPrice: costPrice,
      sellingPrice: sellingPrice,
      stockQuantity: initialStock,
    );

    emit(state.copyWith(products: [newProduct, ...state.products]));
  }

  // 2. Edit price
  void updatePrice({
    required String productId,
    required double newCostPrice,
    required double newSellingPrice,
  }) {
    final updated = state.products.map((product) {
      if (product.id == productId) {
        return product.copyWith(
          costPrice: newCostPrice,
          sellingPrice: newSellingPrice,
        );
      }
      return product;
    }).toList();

    emit(state.copyWith(products: updated));
  }

  // 3. Add or deduct inventory stock
  void adjustStock({
    required String productId,
    required int quantityDelta, // Positive to add, negative to deduct
  }) {
    final updated = state.products.map((product) {
      if (product.id == productId) {
        final nextQty = (product.stockQuantity + quantityDelta).clamp(0, 999999);
        return product.copyWith(stockQuantity: nextQty);
      }
      return product;
    }).toList();

    emit(state.copyWith(products: updated));
  }
}