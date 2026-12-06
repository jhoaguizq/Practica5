import 'package:flutter/material.dart';
import 'package:paisesgui/domain/entities/pais.dart';
import 'package:paisesgui/ui/widgets/my_weather_info.dart';

class InfoPaisDetalle extends StatelessWidget {
  const InfoPaisDetalle({super.key, required this.pais});

  final Pais pais;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          MyWeatherInfo(latitud: pais.latitud, longitud: pais.longitud),
          Text('Población: ${pais.poblacion ?? "Sin datos"}'),
          Text('Latitud: ${pais.latitud ?? "Sin datos"}'),
          Text('Longitud: ${pais.longitud ?? "Sin datos"}'),
        ],
      ),
    );
  }
}
