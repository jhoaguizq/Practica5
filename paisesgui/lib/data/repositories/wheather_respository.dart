import 'package:paisesgui/data/services/weather_service.dart';

class WheatherRespository {
  static Future<dynamic> obtenerClima({required double longitud, required double latitud }) async{
    return WeatherService.obtenerClima(longitud: longitud, latitud: latitud);
  }
}
