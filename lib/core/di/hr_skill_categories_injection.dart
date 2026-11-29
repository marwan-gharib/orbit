import 'package:get_it/get_it.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/features/hr_skill_categories/data/datasources/remote/skill_categories_remote_data_source.dart';
import 'package:orbit/features/hr_skill_categories/data/repositories/skill_categories_repository_impl.dart';
import 'package:orbit/features/hr_skill_categories/domain/repositories/skill_categories_repository.dart';
import 'package:orbit/features/hr_skill_categories/domain/usecases/get_skill_categories_usecase.dart';
import 'package:orbit/features/hr_skill_categories/presentation/cubits/skill_category_list/skill_category_list_cubit.dart';

/// Registers the hr_skill_categories feature dependencies (DI-5), in dependency order:
/// datasource → repository → use cases → holders.
Future<void> initHrSkillCategoriesModule(GetIt getIt) async {
  getIt.registerLazySingleton<SkillCategoriesRemoteDataSource>(
    () => SkillCategoriesRemoteDataSource(getIt<BaseApiClient>()),
  );
  getIt.registerLazySingleton<SkillCategoriesRepository>(
    () =>
        SkillCategoriesRepositoryImpl(getIt<SkillCategoriesRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetSkillCategoriesUseCase>(
    () => GetSkillCategoriesUseCase(getIt<SkillCategoriesRepository>()),
  );
  getIt.registerFactory<SkillCategoryListCubit>(
    () => SkillCategoryListCubit(getIt<GetSkillCategoriesUseCase>()),
  );
}
