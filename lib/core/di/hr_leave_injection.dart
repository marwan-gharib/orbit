import 'package:get_it/get_it.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/features/hr_leave/data/datasources/remote/leave_actions_remote_data_source.dart';
import 'package:orbit/features/hr_leave/data/datasources/remote/leave_lookups_remote_data_source.dart';
import 'package:orbit/features/hr_leave/data/datasources/remote/leave_requests_remote_data_source.dart';
import 'package:orbit/features/hr_leave/data/repositories/leave_actions_repository_impl.dart';
import 'package:orbit/features/hr_leave/data/repositories/leave_lookups_repository_impl.dart';
import 'package:orbit/features/hr_leave/data/repositories/leave_requests_repository_impl.dart';
import 'package:orbit/features/hr_leave/domain/repositories/leave_actions_repository.dart';
import 'package:orbit/features/hr_leave/domain/repositories/leave_lookups_repository.dart';
import 'package:orbit/features/hr_leave/domain/repositories/leave_requests_repository.dart';
import 'package:orbit/features/hr_leave/domain/usecases/change_leave_status_usecase.dart';
import 'package:orbit/features/hr_leave/domain/usecases/create_leave_request_usecase.dart';
import 'package:orbit/features/hr_leave/domain/usecases/delete_leave_request_usecase.dart';
import 'package:orbit/features/hr_leave/domain/usecases/get_leave_balances_usecase.dart';
import 'package:orbit/features/hr_leave/domain/usecases/get_leave_request_usecase.dart';
import 'package:orbit/features/hr_leave/domain/usecases/get_leave_requests_usecase.dart';
import 'package:orbit/features/hr_leave/domain/usecases/get_leave_types_usecase.dart';
import 'package:orbit/features/hr_leave/domain/usecases/preview_leave_usecase.dart';
import 'package:orbit/features/hr_leave/presentation/blocs/leave_request_list/leave_request_list_bloc.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_action/leave_action_cubit.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_balances/leave_balances_cubit.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_form/leave_form_cubit.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_preview/leave_preview_cubit.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_request_details/leave_request_details_cubit.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_types/leave_types_cubit.dart';

/// Registers the hr_leave feature dependencies (DI-5), in dependency order:
/// datasource → repository → use cases → holders.
Future<void> initHrLeaveModule(GetIt getIt) async {
  getIt.registerLazySingleton<LeaveRequestsRemoteDataSource>(
    () => LeaveRequestsRemoteDataSource(getIt<BaseApiClient>()),
  );
  getIt.registerLazySingleton<LeaveLookupsRemoteDataSource>(
    () => LeaveLookupsRemoteDataSource(getIt<BaseApiClient>()),
  );
  getIt.registerLazySingleton<LeaveActionsRemoteDataSource>(
    () => LeaveActionsRemoteDataSource(getIt<BaseApiClient>()),
  );
  getIt.registerLazySingleton<LeaveRequestsRepository>(
    () => LeaveRequestsRepositoryImpl(getIt<LeaveRequestsRemoteDataSource>()),
  );
  getIt.registerLazySingleton<LeaveLookupsRepository>(
    () => LeaveLookupsRepositoryImpl(getIt<LeaveLookupsRemoteDataSource>()),
  );
  getIt.registerLazySingleton<LeaveActionsRepository>(
    () => LeaveActionsRepositoryImpl(getIt<LeaveActionsRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetLeaveRequestsUseCase>(
    () => GetLeaveRequestsUseCase(getIt<LeaveRequestsRepository>()),
  );
  getIt.registerLazySingleton<GetLeaveRequestUseCase>(
    () => GetLeaveRequestUseCase(getIt<LeaveRequestsRepository>()),
  );
  getIt.registerLazySingleton<GetLeaveTypesUseCase>(
    () => GetLeaveTypesUseCase(getIt<LeaveLookupsRepository>()),
  );
  getIt.registerLazySingleton<GetLeaveBalancesUseCase>(
    () => GetLeaveBalancesUseCase(getIt<LeaveLookupsRepository>()),
  );
  getIt.registerLazySingleton<PreviewLeaveUseCase>(
    () => PreviewLeaveUseCase(getIt<LeaveLookupsRepository>()),
  );
  getIt.registerLazySingleton<CreateLeaveRequestUseCase>(
    () => CreateLeaveRequestUseCase(getIt<LeaveActionsRepository>()),
  );
  getIt.registerLazySingleton<ChangeLeaveStatusUseCase>(
    () => ChangeLeaveStatusUseCase(getIt<LeaveActionsRepository>()),
  );
  getIt.registerLazySingleton<DeleteLeaveRequestUseCase>(
    () => DeleteLeaveRequestUseCase(getIt<LeaveActionsRepository>()),
  );
  getIt.registerFactory<LeaveRequestListBloc>(
    () => LeaveRequestListBloc(getIt<GetLeaveRequestsUseCase>()),
  );
  getIt.registerFactory<LeaveRequestDetailsCubit>(
    () => LeaveRequestDetailsCubit(getIt<GetLeaveRequestUseCase>()),
  );
  getIt.registerFactory<LeaveTypesCubit>(
    () => LeaveTypesCubit(getIt<GetLeaveTypesUseCase>()),
  );
  getIt.registerFactory<LeaveBalancesCubit>(
    () => LeaveBalancesCubit(getIt<GetLeaveBalancesUseCase>()),
  );
  getIt.registerFactory<LeavePreviewCubit>(
    () => LeavePreviewCubit(getIt<PreviewLeaveUseCase>()),
  );
  getIt.registerFactory<LeaveFormCubit>(
    () => LeaveFormCubit(getIt<CreateLeaveRequestUseCase>()),
  );
  getIt.registerFactory<LeaveActionCubit>(
    () => LeaveActionCubit(
      getIt<ChangeLeaveStatusUseCase>(),
      getIt<DeleteLeaveRequestUseCase>(),
    ),
  );
}
