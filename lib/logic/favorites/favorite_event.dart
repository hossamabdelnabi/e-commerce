part of 'favorite_bloc.dart';

abstract class FavoriteEvent extends Equatable {
  const FavoriteEvent();

  @override
  List<Object> get props => [];
}

class ToggleFavorite extends FavoriteEvent {
  final Product product;

  const ToggleFavorite(this.product);

  @override
  List<Object> get props => [product];
}
