import 'package:flutter/material.dart';
import '../../domain/entities/idea_entity.dart';
import '../../domain/usecases/get_daily_idea_usecase.dart';

class IdeaProvider extends ChangeNotifier {
  final GetDailyIdeaUseCase getDailyIdeaUseCase;

  IdeaEntity? _idea;
  bool _isLoading = false;
  String? _error; // NUEVO: para guardar el error

  IdeaProvider(this.getDailyIdeaUseCase);

  // Getters para que la UI lea el estado
  IdeaEntity? get idea => _idea;
  bool get isLoading => _isLoading;
  String? get error => _error; // NUEVO

  Future<void> loadIdea() async {
    _isLoading = true;
    _error = null; // Limpiar error anterior
    notifyListeners();

    try {
      _idea = await getDailyIdeaUseCase.call();
    } catch (e) {
      _error = 'No se pudo obtener la idea. Intenta de nuevo.'; // NUEVO
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}