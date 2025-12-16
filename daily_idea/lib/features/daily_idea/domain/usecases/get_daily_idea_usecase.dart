import '../entities/idea_entity.dart';
import '../repositories/idea_repository.dart';

class GetDailyIdeaUseCase {
  final IdeaRepository repository;

  // Inyección de Dependencias: Le damos el repositorio, no lo crea él.
  GetDailyIdeaUseCase(this.repository);

  Future<IdeaEntity> call() async {
    // Aquí podrías poner lógica de negocio (ej: si el usuario es premium...)
    return await repository.getDailyIdea();
  }
}