// part of 'product_cubit.dart';

// @immutable
// abstract class ProductState {}

// class ProductInitial extends ProductState {}

// class ProductLoading extends ProductState {}

// class ProductSuccess extends ProductState {
//   final List<ProductModel> products;
//   ProductSuccess({required this.products});
// }

// class AddProductSuccess extends ProductState {}

// class ProductError extends ProductState {
//   final String error;
//   ProductError({required this.error});
// }
import 'package:palma_store/feature/home/data/models/models/category_model.dart';
import 'package:palma_store/feature/home/data/models/product_model.dart';
import 'package:postgrest/src/types.dart';

abstract class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductLoaded extends ProductState {
  final List<CategoryModel> categories;
  final List<ProductModel> products;
  final int? selectedCategoryId;

  ProductLoaded(
    PostgrestList data, {
    required this.categories,
    required this.products,
    this.selectedCategoryId,
  });

  get data => null;
}

class ProductError extends ProductState {
  final String message;
  ProductError(this.message);
}
