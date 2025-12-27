import 'package:flutter_bloc/flutter_bloc.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(const CartState());

  // Tambah barang ke keranjang
  void addToCart(Product product) {
    final updated = List<Product>.from(state.items)..add(product);
    emit(state.copyWith(items: updated));
  }

  // Hapus barang berdasarkan index
  void removeAt(int index) {
    final updated = List<Product>.from(state.items)..removeAt(index);
    emit(state.copyWith(items: updated));
  }

  // Kosongkan keranjang
  void clearCart() {
    emit(const CartState(items: []));
  }
}