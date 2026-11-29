import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orbit/features/hr_employment_contracts/domain/usecases/get_contract_usecase.dart';
import 'package:orbit/features/hr_employment_contracts/presentation/cubits/contract_details/contract_details_state.dart';

class ContractDetailsCubit extends Cubit<ContractDetailsState> {
  ContractDetailsCubit(this._getContract)
    : super(const ContractDetailsLoading());

  final GetContractUseCase _getContract;

  Future<void> load(int contractId) async {
    emit(const ContractDetailsLoading());
    final result = await _getContract(contractId);
    if (isClosed) return;
    result.fold(
      (failure) => emit(ContractDetailsError(failure)),
      (contract) => emit(ContractDetailsSuccess(contract)),
    );
  }
}
