// ignore_for_file: avoid_print

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palma_store/favorite/cubit/favorite_state.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  final supabase = Supabase.instance.client;

  FavoriteCubit() : super(FavoriteInitial());

  // 1. جلب المفضلات
  Future<void> getFavorites() async {
    try {
      emit(FavoriteLoading());
      final userId = supabase.auth.currentUser?.id;

      if (userId == null) {
        emit(FavoriteError("User not logged in "));
        return;
      }

      // بنربط جدول المفضلات بجدول المنتجات عشان نجيب الصور والأسعار
      final data = await supabase
          .from('favorites')
          .select('*, products(*)')
          .eq('user_id', userId);

      emit(FavoriteLoaded(data));
    } catch (e) {
      emit(FavoriteError(e.toString()));
    }
  }

  // 2. إضافة أو حذف من المفضلات (Toggle)
  Future<void> toggleFavorite(int productId) async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return;

    try {
      // بنشوف هل المنتج موجود أصلاً؟
      final existing = await supabase
          .from('favorites')
          .select()
          .eq('user_id', userId)
          .eq('product_id', productId)
          .maybeSingle();

      if (existing != null) {
        // لو موجود بنحذفه (Unfavorite)
        await supabase.from('favorites').delete().eq('id', existing['id']);
      } else {
        // لو مش موجود بنضيفه
        await supabase.from('favorites').insert({
          'user_id': userId,
          'product_id': productId,
        });
      }
      getFavorites(); // تحديث القائمة فوراً
    } catch (e) {
      print("Error toggling favorite: $e");
    }
  }
}
