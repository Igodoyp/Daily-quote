import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Necesitas agregar provider en pubspec.yaml
import '../providers/idea_provider.dart';

class IdeaPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Escuchamos al proveedor
    final provider = Provider.of<IdeaProvider>(context);

    return Scaffold(
      body: Center(
        child: provider.isLoading
            ? CircularProgressIndicator()
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (provider.error != null) // NUEVO
                    Text(
                      provider.error!,
                      style: TextStyle(color: Colors.red),
                    ),
                  Text(provider.idea?.text ?? "Presiona el botón"),
                  Text(provider.idea?.author ?? "", style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => provider.loadIdea(),
                    child: Text("Obtener Idea"),
                  )
                ],
              ),
      ),
    );
  }
}