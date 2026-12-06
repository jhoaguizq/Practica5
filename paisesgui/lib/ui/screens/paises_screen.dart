import 'package:flutter/material.dart';
import 'package:paisesgui/ui/widgets/my_circular_progress_indicator.dart';
import 'package:paisesgui/config/config.dart';
import 'package:paisesgui/data/repositories/paises_repository.dart';
import 'package:paisesgui/domain/entities/pais.dart';
import 'package:paisesgui/ui/screens/infopais_general.dart';

class PaisesScreen extends StatefulWidget {
  const PaisesScreen({super.key, required this.nombreContinente});
  final String nombreContinente;

  @override
  State<PaisesScreen> createState() => _PaisesScreenState();
}

class _PaisesScreenState extends State<PaisesScreen> {
  final PaisesRepository _repository = PaisesRepository(Config.urlApi);

  late final Future<List<Pais>> _paises;

  @override
  void initState() {
    super.initState();
    _paises = _repository.getPaises(widget.nombreContinente);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.nombreContinente)),
      body: FutureBuilder<List<Pais>>(
        future: _paises,
        builder: (context, snapshot) {
          final paises = snapshot.data;
          if (paises != null) {
            return _creaListaPaises(paises);
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Error al cargar los países'));
          }
          return const MyCircularProgressIndicator();
        },
      ),
    );
  }

  Widget _creaListaPaises(List<Pais> paises) {
    // Recibimos la lista de paises

    // TO-DO
    // Debemos utilizar un ListView.builder para recorrer la lista de países
    // y generar un widget personalizado de tipo PaisCard, con la imagen y el nombre.
    return ListView.builder(
      itemCount: paises.length,
      itemBuilder: (BuildContext context, int index) {
        final Pais pais = paises[index];
        return PaisCard(imagen: pais.imagen ?? '', nombre: pais.nombre);
      },
    );
  }
}

class PaisCard extends StatelessWidget {
  const PaisCard({super.key, required this.imagen, required this.nombre});

  final String imagen;
  final String nombre;

  @override
  Widget build(BuildContext context) {
    // TO-DO
    // Devuelve un widget de tipo Card, con el diseño que desees, pero
    // que muestre la imagen  (obtenida de Internet a partir de la url)
    // y el nombre del país.
    return Card(
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => InfoPaisGeneral(nombrePais: nombre),
            ),
          );
        },
        child: SizedBox(
          height: 150,
          child: Stack(
            children: [
              Image.network(
                imagen,
                width: double.infinity,
                height: 150,
                fit: BoxFit.cover,
              ),
              Positioned(
                left: 16,
                bottom: 12,
                child: Text(
                  nombre,
                  style: Theme.of(context).textTheme.displayMedium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
