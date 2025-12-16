// Abstract class es como una licitación. Define QUÉ necesitamos, no CÓMO se hace.
import '../entities/idea_entity.dart';

abstract class IdeaRepository {
  Future<IdeaEntity> getDailyIdea();
}