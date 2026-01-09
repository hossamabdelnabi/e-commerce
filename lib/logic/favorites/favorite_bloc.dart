import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/product_model.dart';

part 'favorite_event.dart';
part 'favorite_state.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  FavoriteBloc() : super(const FavoriteLoaded()) {
    on<ToggleFavorite>(_onToggleFavorite);
  }

  void _onToggleFavorite(ToggleFavorite event, Emitter<FavoriteState> emit) {
    if (state is FavoriteLoaded) {
      final List<Product> currentFavorites = List.from(
        (state as FavoriteLoaded).favorites,
      );
      if (currentFavorites.contains(event.product)) {
        currentFavorites.remove(event.product);
      } else {
        currentFavorites.add(event.product);
      }
      emit(FavoriteLoaded(favorites: currentFavorites));
    }
  }
}
