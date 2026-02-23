// import 'package:bloc/bloc.dart';
// import 'package:meta/meta.dart';
// import 'package:palma_store/feature/auth/data/models/product_model.dart';

// import 'package:supabase_flutter/supabase_flutter.dart';

// part 'product_state.dart';

// class ProductCubit extends Cubit<ProductState> {
//   ProductCubit() : super(ProductInitial());
//   final supabase = Supabase.instance.client;
//   Future<void> getAllProduct() async {
//     emit(ProductLoading());
//     try {
//       final response = await supabase
//           .from("products")
//           .select()
//           .order("created_at", ascending: false);
//       final products = response
//           .map<ProductModel>((e) => ProductModel.fromJson(e))
//           .toList();
//       emit(ProductSuccess(products: products));
//     } catch (e) {
//       emit(ProductError(error: e.toString()));
//     }
//   }

// ignore_for_file: avoid_print

//   addProduct({
//     required String name,
//     required num price,
//     required String size,
//     required String image,
//     required int quantity,
//     required String details,
//     required int reviews,
//     required String category,
//   }) async {
//     try {
//       emit(ProductLoading());
//       await supabase.from("products").insert({
//         "Name": name,
//         "Category": category,
//         "Price": price,
//         "Size": size,
//         "Quantity": quantity,
//         "Details": details,
//         "Review": reviews,
//         "Image": image,
//       });
//       emit(AddProductSuccess());
//       await getAllProduct();
//     } catch (e) {
//       emit(ProductError(error: e.toString()));
//     }
//   }
// }
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:palma_store/feature/home/data/models/category_model.dart';
// import 'package:palma_store/feature/home/data/models/product_model.dart';
// import 'package:palma_store/feature/home/cubit/product_state.dart';
// import 'package:supabase_flutter/supabase_flutter.dart';

// class ProductCubit extends Cubit<ProductState> {
//   final SupabaseClient supabase = Supabase.instance.client;
//   ProductCubit() : super(ProductInitial());

//   Future<void> getAllProducts() async {
//     emit(ProductLoading());
//     try {
//       // بنجيب الأقسام والمنتجات مع بعض
//       final catRes = await supabase.from('categories').select();
//       final prodRes = await supabase
//           .from('products')
//           .select('*, product_variants(*)');

//       final categories = (catRes as List)
//           .map((e) => CategoryModel.fromJson(e))
//           .toList();
//       final products = (prodRes as List)
//           .map((e) => ProductModel.fromJson(e))
//           .toList();

//       emit(ProductLoaded(categories: categories, products: products));
//     } catch (e) {
//       emit(ProductError(e.toString()));
//     }
//   }

//   Future<void> addProduct({
//     required String name,
//     required double price,
//     required String size,
//     required String image,
//     required int quantity,
//     required String details,
//     required String categoryId,
//     required bool isExclusive, // اختياري لو لسه محددتش قسم
//   }) async {
//     try {
//       // 1. إضافة المنتج في جدول products
//       final productData = await supabase
//           .from('products')
//           .insert({
//             'name': name,
//             'price': price,
//             'size': size,
//             'image_url': image,
//             'description': details,
//             'category_id': int.tryParse(categoryId) ?? 1,
//             'is_exclusive': isExclusive,
//           })
//           .select()
//           .single();

//       final int newProductId = productData['id'];

//       // 2. إضافة المقاس والكمية في جدول product_variants
//       await supabase.from('product_variants').insert({
//         'product_id': newProductId,
//         'size': size,
//         'color': 'Default', // ممكن تعدلها لو عندك controller للون
//         'stock_quantity': quantity,
//       });

//       // 3. تحديث البيانات في الـ UI بعد الإضافة
//       getAllProducts();
//     } catch (e) {
//       emit(ProductError(e.toString()));
//     }
//   }
// }
// class ProductCubit extends Cubit<ProductState> {
//   final SupabaseClient supabase = Supabase.instance.client;
//   ProductCubit() : super(ProductInitial());

//   Future<void> getAllProducts() async {
//     // لو إحنا في حالة Loaded بالفعل، بلاش نرجع Loading عشان الشاشة متختفيش
//     if (state is! ProductLoaded) emit(ProductLoading());

//     try {
//       final catRes = await supabase.from('categories').select();

//       // تأمين: جرب تجيب المنتجات والكاتيجوري المرتبط بيها
//       final prodRes = await supabase
//           .from('products')
//           .select('*, product_variants(*)');

//       final categories = (catRes as List)
//           .map((e) => CategoryModel.fromJson(e))
//           .toList();

//       final products = (prodRes as List)
//           .map((e) => ProductModel.fromJson(e))
//           .toList();

//       emit(ProductLoaded(categories: categories, products: products));
//     } catch (e) {
//       // عشان تشوف الأيرور في الـ Terminal
//       emit(ProductError("error : ${e.toString()}"));
//     }
//   }

// Future<void> addProduct({
//   required String name,
//   required double price,
//   required String? size,
//   required String image,
//   required int? quantity,
//   required String details,
//   required String categoryId,
//   required bool isExclusive,
// }) async {
//   try {
//     // 1. إضافة المنتج
//     final productData = await supabase
//         .from('products')
//         .insert({
//           'name': name,
//           'price': price, // تأكد إن العمود ده موجود في جدول products
//           'image_url': image,
//           'description': details,
//           'category_id': int.tryParse(categoryId) ?? 1,
//           'is_exclusive': isExclusive,
//         })
//         .select()
//         .single();

//     final int newProductId = productData['id'];
//     print("Product Added with ID: $newProductId"); // عشان نتأكد إنه نجح

//     // 2. إضافة الـ Variant
//     await supabase.from('product_variants').insert({
//       'product_id': newProductId,
//       'size': size ?? 'Default', // لو مفيش مقاس محدد، خليها Default
//       'color': 'Default',
//       'stock_quantity': quantity ?? 0,
//     });
//     print("Variant Added Successfully!");

//     // 3. تحديث البيانات (Hot Update)
//     await getAllProducts();
//   } catch (e) {
//     emit(ProductError("error ${e.toString()}"));
//   }
// }
//   Future<void> addProduct({
//     String? name,
//     String? price,
//     String? details,
//     String? image,
//     String? categoryId,
//     String? size,
//     int? quantity,
//     bool? isExclusive,
//   }) async {
//     try {
//       emit(ProductLoading());

//       // تأمين البيانات: لو الـ Controller بعت حاجة null هنحط قيمة افتراضية
//       final String finalName = name ?? "No Name";
//       final double finalPrice = double.tryParse(price ?? "0") ?? 0.0;
//       final String finalImage = image ?? "";
//       final String finalDetails = details ?? "";
//       final int finalCategoryId = int.tryParse(categoryId ?? "1") ?? 1;
//       final bool finalIsExclusive = isExclusive ?? false;

//       // 1. إضافة المنتج
//       final productData = await supabase
//           .from('products')
//           .insert({
//             'name': finalName,
//             'price': finalPrice,
//             'image_url': finalImage,
//             'description': finalDetails,
//             'category_id': finalCategoryId,
//             'is_exclusive': finalIsExclusive,
//           })
//           .select()
//           .single();

//       final int newProductId = productData['id'];

//       // 2. إضافة الـ Variant (تأمين إضافي)
//       await supabase.from('product_variants').insert({
//         'product_id': newProductId,
//         'size': size ?? 'Standard',
//         'color': 'Default',
//         'stock_quantity': quantity ?? 0,
//       });

//       // 3. تحديث البيانات
//       await getAllProducts();
//       // ابعت حالة النجاح هنا لو عندك
//     } catch (e, stacktrace) {
//       print("STP 1 - Error Type: ${e.runtimeType}");
//       print("STP 2 - Error Message: $e");
//       print(
//         "STP 3 - StackTrace: $stacktrace",
//       ); // ده هيقولنا السطر "بالملي" اللي بيطلع Null
//       emit(ProductError("error: ${e.toString()}"));
//     }
//   }
// }

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palma_store/feature/home/data/models/product_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final SupabaseClient supabase = Supabase.instance.client;

  ProductCubit() : super(ProductInitial());

  Future<void> getAllProducts() async {
    try {
      emit(ProductLoading());
      final data = await supabase.from('products').select();

      final products = (data as List)
          .map((json) => ProductModel.fromJson(json))
          .toList();

      emit(ProductLoaded(data, products: products, categories: []));
    } catch (e) {
      emit(ProductError("error in loading products : ${e.toString()}"));
    }
  }

  Future<void> getProductsByCategory(int categoryId) async {
    emit(ProductLoading());
    try {
      final data = await supabase
          .from('products')
          .select()
          .eq('category_id', categoryId);

      emit(ProductLoaded(data, categories: [], products: []));
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }

  Future<void> addProduct({
    required String name,
    required String price,
    required String image,
    required String details,
    required String categoryId,
    required String size,
    required int quantity,
    required double rating,
    required int reviewsCount,
    required bool isExclusive,
    required bool isBestSelling,
  }) async {
    try {
      emit(ProductLoading());

      final response = await supabase.from('products').insert({
        'name': name,
        'price': double.tryParse(price) ?? 0.0,
        'image_url': image,
        'description': details,
        'category_id': int.tryParse(categoryId) ?? 1,
        'rating': rating,
        'reviews_count': reviewsCount,
        'is_exclusive': isExclusive,
        'best_selling': isBestSelling,
      }).select();

      if (response.isNotEmpty) {
        final int newProductId = response[0]['id'];

        await supabase.from('product_variants').insert({
          'product_id': newProductId,
          'size': size.isEmpty ? 'Standard' : size,
          'color': 'Default',
          'stock_quantity': quantity,
        });
      }

      await getAllProducts();
    } catch (e) {
      print("Error Detail: $e");
      emit(ProductError("error: ${e.toString()}"));
    }
  }

  Future<void> searchProducts(String query) async {
    if (query.isEmpty) {
      emit(ProductLoaded([], categories: [], products: []));

      return;
    }

    emit(ProductLoading());
    try {
      final data = await supabase
          .from('products')
          .select()
          .ilike('name', '%$query%');

      emit(ProductLoaded(data, categories: [], products: []));
    } catch (e) {
      emit(ProductError(e.toString()));
    }
  }
}
