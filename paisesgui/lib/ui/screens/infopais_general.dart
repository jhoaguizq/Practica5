import 'package:flutter/material.dart';
import 'package:paisesgui/config/config.dart';
import 'package:paisesgui/data/repositories/paises_repository.dart';
import 'package:paisesgui/domain/entities/pais.dart';
import 'package:paisesgui/ui/screens/infopais_detalle.dart';

class InfoPaisGeneral extends StatefulWidget {
  const InfoPaisGeneral({
    super.key,
    required this.nombrePais,
  });

  final String nombrePais;

  @override
  InfoPaisAppBarState createState() => InfoPaisAppBarState();
}

class InfoPaisAppBarState extends State<InfoPaisGeneral> {
  final PaisesRepository _repository = PaisesRepository(Config.urlApi);
  int indexActual = 0;

  @override
  Widget build(BuildContext context) {

    final Pais? pais = _repository.infoPais(widget.nombrePais);

    return Scaffold(
      appBar: AppBar(
        title: [
          const Text('Informacion general'),
          const Text('Informacion detallada'),
        ][indexActual],
      ),
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (int index) {
          setState(() {
            indexActual = index;
          });
        },
        selectedIndex: indexActual,
        destinations: const <Widget>[
          NavigationDestination(
            icon: Icon(Icons.info_outlined),
            selectedIcon: Icon(Icons.info),
            label: 'Informacion general',
          ),
          NavigationDestination(
            icon: Icon(Icons.wb_sunny_outlined),
            selectedIcon: Icon(Icons.sunny),
            label: 'Informacion detallada',
          ),
        ],
      ),
      body: <Widget>[
        SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                  pais?.imagen ?? '',
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 14),
                Text(
                  pais?.nombre ?? '',
                  style: Theme.of(context).textTheme.displayLarge,
                ),
                const SizedBox(height: 8),
                Text('Capital: ${pais?.capital ?? ''}'),
                const SizedBox(height: 14),
                Text(
                  pais?.descripcion ?? 'Sin descripción disponible.',
                  textAlign: TextAlign.justify,
                ),
              ],
            ),
          ),
        ),
        InfoPaisDetalle(nombrePais: widget.nombrePais),
      ][indexActual],
    );
  }
}