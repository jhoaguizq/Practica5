

import 'package:flutter/material.dart';
import 'package:paisesgui/config/config.dart';
import 'package:paisesgui/data/repositories/paises_repository.dart';
import 'package:paisesgui/domain/entities/pais.dart';
import 'package:paisesgui/ui/widgets/my_weather_info.dart';

class InfoPaisDetalle extends StatelessWidget {
  InfoPaisDetalle({
    super.key,
    required this.nombrePais,
  });

    // Referencia al repositorio, de donde obtendremos la lista de continentes
  final PaisesRepository _repository = PaisesRepository(Config.urlApi);

  // Nombre del pais que le pasamos
  final String nombrePais;

  @override
  Widget build(BuildContext context) {
    Pais? pais = _repository.infoPais(nombrePais);

    // TO-DO
    // Añadir la información siguiente sobre el país:
    // Población (num. de habitantes), latitud y longitud.
    // Podéis combinar Column y Row para mostrar la información tabulada
    return SingleChildScrollView
      (
        child:Column
        (
          children:
          [
            MyWeatherInfo(),
            Text('Población: ${pais?.poblacion ?? "Sin datos"}'),
            Text('Latitud: ${pais?.latitud ?? "Sin datos"}'),
            Text('Longitud: ${pais?.longitud ?? "Sin datos"}'),
          ]
        )
    );
  }
}
