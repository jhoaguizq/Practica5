import 'package:flutter/material.dart';
import 'package:paisesgui/ui/widgets/my_circular_progress_indicator.dart';
import 'package:paisesgui/config/config.dart';
import 'package:paisesgui/data/repositories/paises_repository.dart';
import 'package:paisesgui/domain/entities/continente.dart';
import 'package:paisesgui/ui/screens/paises_screen.dart';

/* Pantalla ContinentesScreen: muestra cinco CircleAvatar con los distintos continentes */

class ContinentesScreen extends StatefulWidget {
  const ContinentesScreen({super.key});

  @override
  State<ContinentesScreen> createState() => _ContinentesScreenState();
}

class _ContinentesScreenState extends State<ContinentesScreen> {
  final PaisesRepository _repository = PaisesRepository(Config.urlApi);
  late final Future<List<Continente>> _continentes;
  @override
  void initState() {
    super.initState();
    _continentes = _repository.getContinentes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<Continente>>(
        future: _continentes,
        builder: (context, snapshot) {
          final continentes = snapshot.data;
          if (continentes != null) {
            return SizedBox.expand(
              child: SingleChildScrollView(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: _creaListaContinentes(continentes),
                  ),
                ),
              ),
            );
          }

          if (snapshot.hasError) {
            return const Center(child: Text('Error al cargar los continentes'));
          }

          return const MyCircularProgressIndicator();
        },
      ),
    );
  }
}

List<Widget> _creaListaContinentes(List<Continente> listaContinentes) {
  // Devolveremos una lista de widgets
  List<Widget> listaWidgets = [];

  // Recorremos la lista de continentes
  for (Continente continente in listaContinentes) {
    listaWidgets.add(
      // Y añadimos a la lista un widget personalizado de tipo ContinenteRoundButton
      ContinenteRoundButton(
        nombre: continente.nombre,
        imagen: continente.imagen ?? "",
      ),
    );
    listaWidgets.add(
      const SizedBox(height: 20),
    ); // Añadimos un espacio después del widget con el continente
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
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PaisesScreen(nombreContinente: nombre),
          ),
        );
      },
      child: CircleAvatar(
        radius: 110,
        backgroundImage: NetworkImage(imagen),
        child: Text(nombre, style: Theme.of(context).textTheme.displayMedium),
      ),
    );
  }
}
