import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/product_model.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(const CartLoaded()) {
    on<AddToCart>(_onAddToCart);
    on<RemoveFromCart>(_onRemoveFromCart);
  }

  void _onAddToCart(AddToCart event, Emitter<CartState> emit) {
    if (state is CartLoaded) {
      final List<Product> currentItems = List.from((state as CartLoaded).items);
      currentItems.add(event.product);
      final total = currentItems.fold(0.0, (sum, item) => sum + item.price);
      emit(CartLoaded(items: currentItems, totalPrice: total));
    }
  }

  void _onRemoveFromCart(RemoveFromCart event, Emitter<CartState> emit) {
    if (state is CartLoaded) {
      final List<Product> currentItems = List.from((state as CartLoaded).items);
      currentItems.remove(event.product);
      final total = currentItems.fold(0.0, (sum, item) => sum + item.price);
      emit(CartLoaded(items: currentItems, totalPrice: total));
    }
  }
}
