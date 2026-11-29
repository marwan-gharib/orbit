import 'package:get_it/get_it.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/features/hr_skills/data/datasources/remote/skills_remote_data_source.dart';
import 'package:orbit/features/hr_skills/data/repositories/skills_repository_impl.dart';
import 'package:orbit/features/hr_skills/domain/repositories/skills_repository.dart';
import 'package:orbit/features/hr_skills/domain/usecases/get_skills_usecase.dart';
import 'package:orbit/features/hr_skills/presentation/cubits/skill_list/skill_list_cubit.dart';

/// Registers the hr_skills feature dependencies (DI-5), in dependency order:
/// datasource → repository → use cases → holders.
Future<void> initHrSkillsModule(GetIt getIt) async {
  getIt.registerLazySingleton<SkillsRemoteDataSource>(
    () => SkillsRemoteDataSource(getIt<BaseApiClient>()),
  );
  getIt.registerLazySingleton<SkillsRepository>(
    () => SkillsRepositoryImpl(getIt<SkillsRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetSkillsUseCase>(
    () => GetSkillsUseCase(getIt<SkillsRepository>()),
  );
  getIt.registerFactory<SkillListCubit>(
    () => SkillListCubit(getIt<GetSkillsUseCase>()),
  );
}
