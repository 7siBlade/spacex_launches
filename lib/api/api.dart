import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:spacex_launches/api/models/launch.dart';
import 'package:spacex_launches/api/models/rocket.dart';

part 'api.g.dart';

@RestApi(baseUrl: 'https://api.spacexdata.com/v3')
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  @GET('/rockets')
  Future<List<Rocket>> getRockets();

  @GET('/launches')
  Future<List<Launch>> getLaunches();
}
