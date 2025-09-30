import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_furniture_usecase.dart';
import 'furniture_state.dart';

class FurnitureCubit extends Cubit<FurnitureState> {
  FurnitureCubit({required GetFurnitureUsecase getFurnitureUsecase})
    : _getFurnitureUsecase = getFurnitureUsecase,
      super(const FurnitureState());

  final GetFurnitureUsecase _getFurnitureUsecase;

  Future<void> getProducts() async {
    emit(state.copyWith(isLoading: true));
    final result = await _getFurnitureUsecase.getFurniture();
    emit(state.copyWith(isLoading: false, products: result));
  }
}
