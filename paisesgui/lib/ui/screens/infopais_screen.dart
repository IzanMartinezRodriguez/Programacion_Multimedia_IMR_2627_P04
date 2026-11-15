import 'package:flutter/material.dart';
import 'package:paisesgui/data/repositories/paises_repository.dart';
import 'package:paisesgui/domain/entities/pais.dart';
import 'package:paisesgui/ui/screens/infopais_detalle.dart';
import 'package:paisesgui/ui/screens/infopais_general.dart';

// Pantalla nueva: Scaffold con AppBar (con flecha de volver automática) y
// barra de navegación inferior que alterna entre dos vistas del país.
class InfoPaisScreen extends StatefulWidget {
  const InfoPaisScreen({super.key, required this.nombrePais});

  final String nombrePais;

  @override
  State<InfoPaisScreen> createState() => _InfoPaisScreenState();
}

class _InfoPaisScreenState extends State<InfoPaisScreen> {
  final PaisesRepository _repository = PaisesRepository();
  late final Pais _pais;

  // 0 = información general, 1 = información detallada (población y tiempo)
  int _indice = 0;

  @override
  void initState() {
    super.initState();
    _pais = _repository.infoPais(widget.nombrePais);
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pantallas = [
      InfoPaisGeneral(pais: _pais),
      InfoPaisDetalle(pais: _pais),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _indice == 0 ? "Información General" : "Población y tiempo",
          style: const TextStyle(fontFamily: 'LeckerliOne', fontSize: 22),
        ),
      ),
      body: pantallas[_indice],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indice,
        onDestinationSelected: (int i) => setState(() => _indice = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.info),
            label: "Información general",
          ),
          NavigationDestination(
            icon: Icon(Icons.wb_sunny_outlined),
            selectedIcon: Icon(Icons.wb_sunny),
            label: "Información detallada",
          ),
        ],
      ),
    );
  }
}