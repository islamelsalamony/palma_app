import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palma_store/feature/home/cubit/categories_state.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class CategoryCubit extends Cubit<CategoryState> {
  final supabase = Supabase.instance.client;

  CategoryCubit() : super(CategoryInitial());

  Future<void> getCategories() async {
    try {
      emit(CategoryLoading());

      // جلب البيانات من جدول الفئات مرتبة بالاسم
      final data = await supabase
          .from('categories')
          .select()
          .order('name', ascending: true);

      emit(CategoryLoaded(data));
    } catch (e) {
      emit(CategoryError("خطأ في جلب الفئات: $e"));
    }
  }
}
