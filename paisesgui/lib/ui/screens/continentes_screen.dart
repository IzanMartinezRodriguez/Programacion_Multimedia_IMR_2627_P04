import 'package:flutter/material.dart';
import 'package:paisesgui/data/repositories/paises_repository.dart';
import 'package:paisesgui/domain/entities/continente.dart';
import 'package:paisesgui/ui/screens/paises_screen.dart';

/* Pantalla ContinentesScreen: muestra los continentes; al pulsar uno
   navegamos a la pantalla con los países de ese continente */

class ContinentesScreen extends StatelessWidget {
  ContinentesScreen({super.key});

  final PaisesRepository _repository = PaisesRepository();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              // Ahora necesitamos el context para poder navegar
              children: _creaListaContinentes(
                context,
                _repository.getContinentes(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

List<Widget> _creaListaContinentes(
  BuildContext context,
  List<Continente> listaContinentes,
) {
  List<Widget> listaWidgets = [];

  for (Continente continente in listaContinentes) {
    listaWidgets.add(
      // InkWell hace que el widget responda al toque (con efecto de onda).
      // customBorder lo recorta en forma de círculo.
      InkWell(
        customBorder: const CircleBorder(),
        onTap: () {
          Navigator.push<void>(
            context,
            MaterialPageRoute<void>(
              builder: (BuildContext context) =>
                  PaisesScreen(continente: continente.nombre),
            ),
          );
        },
        child: ContinenteRoundButton(
          nombre: continente.nombre,
          imagen: continente.imagen ?? "",
        ),
      ),
    );
    listaWidgets.add(const SizedBox(height: 20));
  }
  return listaWidgets;
}

class ContinenteRoundButton extends StatelessWidget {
  const ContinenteRoundButton({
    required this.imagen,
    required this.nombre,
    super.key,
  });

  final String imagen;
  final String nombre;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 110,
      backgroundImage: NetworkImage(imagen),
      child: Text(
        nombre,
        style: Theme.of(context).textTheme.displayMedium,
      ),
    );
  }
}