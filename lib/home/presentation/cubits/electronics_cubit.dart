import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_eletronics_usecase.dart';
import 'electronics_state.dart';

class ElectronicsCubit extends Cubit<ElectronicsState> {
  ElectronicsCubit({required GetEletronicsUsecase getEletronicsUsecase})
    : _getEletronicsUsecase = getEletronicsUsecase,
      super(const ElectronicsState());

  final GetEletronicsUsecase _getEletronicsUsecase;

  Future<void> getProducts() async {
    emit(state.copyWith(isLoading: true));
    final result = await _getEletronicsUsecase.getEletronics();
    emit(state.copyWith(isLoading: false, products: result));
  }
}
