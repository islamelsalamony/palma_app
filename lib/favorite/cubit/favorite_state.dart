abstract class FavoriteState {}

class FavoriteInitial extends FavoriteState {}

class FavoriteLoading extends FavoriteState {}

class FavoriteLoaded extends FavoriteState {
  final List<dynamic> favoriteItems; // اللستة اللي هتروح للـ GridView
  FavoriteLoaded(this.favoriteItems);
}

class FavoriteError extends FavoriteState {
  final String message;
  FavoriteError(this.message);
}
