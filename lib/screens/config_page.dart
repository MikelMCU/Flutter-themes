import 'package:flutter/material.dart';
import '../theme/theme_controller.dart';

class ConfigPage extends StatefulWidget {
  const ConfigPage({super.key});

  @override
  State<ConfigPage> createState() => _ConfigPageState();
}

class _ConfigPageState extends State<ConfigPage> {
  // Mapa de opciones de color (MaterialColor para acceder a tonos)
  final Map<String, MaterialColor> _colors = {
    'Verde': Colors.green,
    'Azul': Colors.blue,
    'Rojo': Colors.red,
    'Amarillo': Colors.amber,
  };

  String _selectedKey = 'Verde';
  bool _didInitSelection = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_didInitSelection) {
      final controller = MyThemeController.of(context);
      if (controller != null) {
        final match = _colors.entries.firstWhere(
          (e) => e.value == controller.primarySwatch,
          orElse: () => const MapEntry('Verde', Colors.green),
        );
        _selectedKey = match.key;
      }
      _didInitSelection = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = MyThemeController.of(context);
    final MaterialColor selectedMaterial = _colors[_selectedKey]!;

    return Scaffold(
      appBar: AppBar(title: const Text('Configuración'), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Texto que muestra el color seleccionado usando el theme global
            Text(
              'Tema: color $_selectedKey',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),

            // Selector de color
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Selecciona color: '),
                  const SizedBox(width: 8),
                  DropdownButton<String>(
                    value: _selectedKey,
                    items: _colors.keys
                        .map(
                          (k) => DropdownMenuItem<String>(
                            value: k,
                            child: Row(
                              children: [
                                Container(
                                  width: 14,
                                  height: 14,
                                  margin: const EdgeInsets.only(right: 8),
                                  decoration: BoxDecoration(
                                    color: _colors[k]?[600],
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Text(k),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (String? newKey) {
                      if (newKey == null) return;
                      setState(() {
                        _selectedKey = newKey;
                      });
                      // Actualizamos el tema global
                      if (controller != null) {
                        controller.setPrimarySwatch(_colors[newKey]!);
                      }
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Muestra de color (preview)
            Container(
              width: 120,
              height: 60,
              decoration: BoxDecoration(
                color: selectedMaterial[600],
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: Text(
                _selectedKey,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 24),

            ElevatedButton.icon(
              icon: const Icon(Icons.arrow_back),
              label: const Text('Volver'),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}
