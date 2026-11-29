import 'package:get_it/get_it.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/services/employee_name_provider.dart';
import 'package:orbit/features/hr_attendance/data/datasources/remote/attendance_remote_data_source.dart';
import 'package:orbit/features/hr_attendance/data/repositories/attendance_repository_impl.dart';
import 'package:orbit/features/hr_attendance/domain/repositories/attendance_repository.dart';
import 'package:orbit/features/hr_attendance/domain/usecases/get_attendance_usecase.dart';
import 'package:orbit/features/hr_attendance/presentation/cubits/attendance_list/attendance_list_cubit.dart';

/// Registers the hr_attendance feature dependencies (DI-5), in dependency order:
/// datasource → repository → use cases → holders.
Future<void> initHrAttendanceModule(GetIt getIt) async {
  getIt.registerLazySingleton<AttendanceRemoteDataSource>(
    () => AttendanceRemoteDataSource(getIt<BaseApiClient>()),
  );
  getIt.registerLazySingleton<AttendanceRepository>(
    () => AttendanceRepositoryImpl(getIt<AttendanceRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetAttendanceUseCase>(
    () => GetAttendanceUseCase(
      getIt<AttendanceRepository>(),
      getIt<EmployeeNameProvider>(),
    ),
  );
  getIt.registerFactory<AttendanceListCubit>(
    () => AttendanceListCubit(getIt<GetAttendanceUseCase>()),
  );
}
