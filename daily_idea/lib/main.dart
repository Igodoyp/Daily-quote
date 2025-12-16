import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// Importa tus archivos aquí con Ctrl + .
import 'features/daily_idea/data/datasources/idea_remote_datasource.dart';
import 'features/daily_idea/data/repositories/idea_repository_impl.dart';
import 'features/daily_idea/domain/usecases/get_daily_idea_usecase.dart';
import 'features/daily_idea/presentation/providers/idea_provider.dart';
import 'features/daily_idea/presentation/pages/idea_page.dart';

void main() {
  // 1. Instanciamos las piezas de bajo nivel
  final dataSource = IdeaRemoteDataSource();
  // 2. Inyectamos en el repositorio
  final repository = IdeaRepositoryImpl(dataSource);
  // 3. Inyectamos en el caso de uso
  final useCase = GetDailyIdeaUseCase(repository);

  runApp(
    // 4. Inyectamos en el gestor de estado (Provider)
    ChangeNotifierProvider(
      create: (_) => IdeaProvider(useCase),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: IdeaPage(),
    );
  }
}