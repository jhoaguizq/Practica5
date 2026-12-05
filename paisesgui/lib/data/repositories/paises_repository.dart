// Define el repositorio de acceso a los datos
// Esta capa es la que se usa desde la aplicación para abstraer
// el acceso a los datos.


import 'package:paisesgui/data/services/paises_api.dart';
import 'package:paisesgui/domain/entities/continente.dart';
import 'package:paisesgui/domain/entities/pais.dart';

class PaisesRepository
{
  late final String urlBase;

  // Con late indicamos que este valor 
  // se inicializar posteriormente (en el constructor)
  late PaisesApi api;

  PaisesRepository(this.urlBase) 
  {
    api = PaisesApi(urlBase);
  }

  Future<List<Continente>> getContinentes() async 
  {
   
    return (await api.getContinentes()).map((continente) {
      return Continente.fromJSON(continente);
      
    }).toList();
  }
  // TO-DO:
  // Implementar el método getPaises
  // Método getPaises(String continente). Obtiene los paises de un continente determinado
  // List<Pais> getPaises(String continente) 
 Future<List<Pais>> getPaises(String continente) async 
 {
   
    return (await api.getPaises(continente)).map((pais) 
    {
      return Pais.fromJSON(pais); 
    }).toList();
 }

  // TO-DO:
  // Implementar el método infoPais
  // Pais infoPais(String pais) 

 Future<Pais> getInfoPais(String pais) async 
 {
  final infoPais = await api.getInfoPais(pais);
  return Pais.fromJSON(infoPais);
 }
}
