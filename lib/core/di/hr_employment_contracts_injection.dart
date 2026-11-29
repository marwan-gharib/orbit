import 'package:get_it/get_it.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/features/hr_employment_contracts/data/datasources/remote/contracts_remote_data_source.dart';
import 'package:orbit/features/hr_employment_contracts/data/repositories/contracts_repository_impl.dart';
import 'package:orbit/features/hr_employment_contracts/domain/repositories/contracts_repository.dart';
import 'package:orbit/features/hr_employment_contracts/domain/usecases/get_contract_usecase.dart';
import 'package:orbit/features/hr_employment_contracts/domain/usecases/get_contracts_usecase.dart';
import 'package:orbit/features/hr_employment_contracts/presentation/blocs/contract_list/contract_list_bloc.dart';
import 'package:orbit/features/hr_employment_contracts/presentation/cubits/contract_details/contract_details_cubit.dart';

/// Registers the hr_employment_contracts feature dependencies (DI-5), in dependency order:
/// datasource → repository → use cases → holders.
Future<void> initHrEmploymentContractsModule(GetIt getIt) async {
  getIt.registerLazySingleton<ContractsRemoteDataSource>(
    () => ContractsRemoteDataSource(getIt<BaseApiClient>()),
  );
  getIt.registerLazySingleton<ContractsRepository>(
    () => ContractsRepositoryImpl(getIt<ContractsRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetContractsUseCase>(
    () => GetContractsUseCase(getIt<ContractsRepository>()),
  );
  getIt.registerLazySingleton<GetContractUseCase>(
    () => GetContractUseCase(getIt<ContractsRepository>()),
  );
  getIt.registerFactory<ContractListBloc>(
    () => ContractListBloc(getIt<GetContractsUseCase>()),
  );
  getIt.registerFactory<ContractDetailsCubit>(
    () => ContractDetailsCubit(getIt<GetContractUseCase>()),
  );
}
