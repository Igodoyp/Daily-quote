import '../../domain/entities/idea_entity.dart';
import '../../domain/repositories/idea_repository.dart';
import '../datasources/idea_remote_datasource.dart';

class IdeaRepositoryImpl implements IdeaRepository {
  final IdeaRemoteDataSource remoteDataSource;

  IdeaRepositoryImpl(this.remoteDataSource);

  @override
  Future<IdeaEntity> getDailyIdea() async {
    // Aquí convertimos el Model (Data) a Entity (Dominio) implícitamente
    return await remoteDataSource.fetchIdeaFromApi();
  }
}