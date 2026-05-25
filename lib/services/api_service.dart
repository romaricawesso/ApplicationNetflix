import 'package:dio/dio.dart';
import 'package:appcours/services/api.dart';

class ApiService {
  final API api = API();
  final Dio dio = Dio();

  Future<Response> getData(String path, {Map<String, dynamic>? params}) async {
    // on contruit l'url
    String _url = api.baseURL + path;

    // on contruit les parametres de la requete
    Map<String, dynamic> query = {'api_key': api.apiKey, 'language': 'fr-FR'};

    if (params != null) {
      query.addAll(params);
    }

    // on fait l'appel
    final Response = await dio.get(_url, queryParameters: query);
    //on check si la requete s'est bien passe
    if (Response.statusCode == 200) {
      return Response;
    } else {
      throw Response;
    }
  }
}
