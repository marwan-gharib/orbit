import 'package:get_it/get_it.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/features/hr_public_holidays/data/datasources/remote/holidays_year_remote_data_source.dart';
import 'package:orbit/features/hr_public_holidays/data/datasources/remote/public_holidays_remote_data_source.dart';
import 'package:orbit/features/hr_public_holidays/data/repositories/holidays_year_repository_impl.dart';
import 'package:orbit/features/hr_public_holidays/data/repositories/public_holidays_repository_impl.dart';
import 'package:orbit/features/hr_public_holidays/domain/repositories/holidays_year_repository.dart';
import 'package:orbit/features/hr_public_holidays/domain/repositories/public_holidays_repository.dart';
import 'package:orbit/features/hr_public_holidays/domain/usecases/get_holidays_for_year_usecase.dart';
import 'package:orbit/features/hr_public_holidays/domain/usecases/get_public_holiday_usecase.dart';
import 'package:orbit/features/hr_public_holidays/domain/usecases/get_public_holidays_usecase.dart';
import 'package:orbit/features/hr_public_holidays/presentation/blocs/public_holiday_list/public_holiday_list_bloc.dart';
import 'package:orbit/features/hr_public_holidays/presentation/cubits/holidays_year/holidays_year_cubit.dart';
import 'package:orbit/features/hr_public_holidays/presentation/cubits/public_holiday_details/public_holiday_details_cubit.dart';

/// Registers the hr_public_holidays feature dependencies (DI-5), in dependency order:
/// datasource → repository → use cases → holders.
Future<void> initHrPublicHolidaysModule(GetIt getIt) async {
  getIt.registerLazySingleton<PublicHolidaysRemoteDataSource>(
    () => PublicHolidaysRemoteDataSource(getIt<BaseApiClient>()),
  );
  getIt.registerLazySingleton<HolidaysYearRemoteDataSource>(
    () => HolidaysYearRemoteDataSource(getIt<BaseApiClient>()),
  );
  getIt.registerLazySingleton<PublicHolidaysRepository>(
    () => PublicHolidaysRepositoryImpl(getIt<PublicHolidaysRemoteDataSource>()),
  );
  getIt.registerLazySingleton<HolidaysYearRepository>(
    () => HolidaysYearRepositoryImpl(getIt<HolidaysYearRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetPublicHolidaysUseCase>(
    () => GetPublicHolidaysUseCase(getIt<PublicHolidaysRepository>()),
  );
  getIt.registerLazySingleton<GetPublicHolidayUseCase>(
    () => GetPublicHolidayUseCase(getIt<PublicHolidaysRepository>()),
  );
  getIt.registerLazySingleton<GetHolidaysForYearUseCase>(
    () => GetHolidaysForYearUseCase(getIt<HolidaysYearRepository>()),
  );
  getIt.registerFactory<PublicHolidayListBloc>(
    () => PublicHolidayListBloc(getIt<GetPublicHolidaysUseCase>()),
  );
  getIt.registerFactory<PublicHolidayDetailsCubit>(
    () => PublicHolidayDetailsCubit(getIt<GetPublicHolidayUseCase>()),
  );
  getIt.registerFactory<HolidaysYearCubit>(
    () => HolidaysYearCubit(getIt<GetHolidaysForYearUseCase>()),
  );
}
