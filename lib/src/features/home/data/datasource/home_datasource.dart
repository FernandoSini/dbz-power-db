import 'dart:convert';

import 'package:dbz_power_database/src/features/home/data/models/dbz_origin_planet.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import 'package:dbz_power_database/src/features/home/data/models/dbz_character.dart';

abstract class HomeDatasource {
  Future<ApiResult<List<DbzCharacter>>> getCharacters(int page, int limit, Function(int, int) onProgress, String? name, {bool fromCache = false});
  Future<ApiResult<List<OriginPlanet>>> getPlanets(int page, int limit, Function(int, int) onProgress, String? name, {bool fromCache = false});
  Future<ApiResult<List<Transformation>>> getTransformations(Function(int, int) onProgress, {bool fromCache = false});
}

class HomeDatasourceImpl extends HomeDatasource {
  final FlutterSecureStorage _storage = FlutterSecureStorage();
  @override
  Future<ApiResult<List<DbzCharacter>>> getCharacters(
    int page, int limit,Function(int, int) onProgress,
   String? name, {bool fromCache = false}) async {
    print("getCharacters");
   /*  if (fromCache == true) {
      try{
      final data = await _storage.read(key: "characters");
      if(data!=null){
     
        //pegando pelos bytes
       // return ApiSuccess(items: (jsonDecode(data)["items"] as List<dynamic>).map((e)=> DbzCharacter.fromJson(e)).toList(), fromCache: true);
       return ApiSuccess(items: (json.decode(data)["items"] as List<dynamic>).map((e)=> DbzCharacter.fromJson(e)).toList());
      }else{
        return ApiError(error:"Não foi possivel buscar do cache", statusCode: 404);
      }
      }on Exception catch(e){
        throw Exception(e);
      }
    } else { */
      try {
        final client = http.Request(
          'GET',
          Uri.parse(
            'https://dragonball-api.com/api/characters?page=$page&limit=$limit',
          ),
        );
        final streamedResponse = await client.send();
        List<int> bytes = [];
        int totalBytes = streamedResponse.contentLength ?? 0;
        int downloadedBytes = 0;

        await for (var chunk in streamedResponse.stream) {
          bytes.addAll(chunk);
          downloadedBytes += chunk.length;
          if (totalBytes > 0) {
            onProgress(downloadedBytes, totalBytes);
          }
        }
        final response = http.Response.bytes(
          bytes,
          streamedResponse.statusCode,
        );

        if (response.statusCode == 200) {
          //salvando pelos bytes;
           //await _storage.write(key: "characters", value: utf8.decode(response.bodyBytes));
          return ApiSuccess(
            items: (jsonDecode(utf8.decode(response.bodyBytes))["items"] as List<dynamic>).map((e) => DbzCharacter.fromJson(e)).toList(),
            fromCache: false,
          );
        } else {
          return ApiError(
            error: response.body,
            statusCode: response.statusCode,
          );
        }
      } catch (e) {
        throw Exception(e);
      }
    //}
  }

  @override
  Future<ApiResult<List<OriginPlanet>>> getPlanets(int page,int limit,Function(int, int) onProgress, String? name, {bool fromCache=false}) async {
    print("getPlanets");
   /*  if(fromCache==true){
       try{
      final data = await _storage.read(key: "planets");
      if(data!=null){
        
        return ApiSuccess(items: (jsonDecode(data)["items"] as List<dynamic>).map((e)=> OriginPlanet.fromJson(e)).toList(), fromCache: true);
      }else{
        return ApiError(error:"Não foi possivel buscar do cache", statusCode: 404);
      }
      }on Exception catch(e){
        throw Exception(e);
      }
      
    }else{ */
    try {
      final client = http.Request(
        'GET',
        Uri.parse(
          'https://dragonball-api.com/api/planets?page=$page&limit=$limit',
        ),
      );
      final streamedResponse = await client.send();
      List<int> bytes = [];
      int totalBytes = streamedResponse.contentLength ?? 0;
      int downloadedBytes = 0;

      await for (var chunk in streamedResponse.stream) {
        bytes.addAll(chunk);
        downloadedBytes += chunk.length;
        if (totalBytes > 0) {
          onProgress(downloadedBytes, totalBytes);
        }
      }
      final response = http.Response.bytes(bytes, streamedResponse.statusCode);
      if (response.statusCode == 200) {
        //await _storage.write(key: "planets", value: utf8.decode(response.bodyBytes));
        return ApiSuccess(
          items: (jsonDecode(utf8.decode(response.bodyBytes))["items"] as List<dynamic>).map((e) => OriginPlanet.fromJson(e)).toList(),
          fromCache: false,
        );
      } else {
        return ApiError(error: response.body, statusCode: response.statusCode);
      }
    } catch (e) {
      throw Exception(e);
    }
   // }
  }

  @override
  Future<ApiResult<List<Transformation>>> getTransformations(
    Function(int, int) onProgress,{bool fromCache = false}
  ) async {
   /*  if(fromCache ==true){
       try{
      final data = await _storage.read(key: "transformations");
      if(data!=null){
        return ApiSuccess(items: (jsonDecode(data)["items"] as List<dynamic>).map((e)=> Transformation.fromJson(e)).toList(), fromCache: true);
      }else{
        return ApiError(error:"Não foi possivel buscar do cache", statusCode: 404);
      }
      }on Exception catch(e){
        throw Exception(e);
      }
    }else{ */
    try {
      final client = http.Request(
        'Get',
        Uri.parse('https://dragonball-api.com/api/transformations'),
      );
      final streamedResponse = await client.send();
      List<int> bytes = [];
      int totalBytes = streamedResponse.contentLength ?? 0;
      int downloadedBytes = 0;
      await for (var chunk in streamedResponse.stream) {
        bytes.addAll(chunk);
        downloadedBytes += chunk.length;
        if (totalBytes > 0) {
          onProgress(downloadedBytes, totalBytes);
        }
      }
      final response = http.Response.bytes(bytes, streamedResponse.statusCode);
      if (response.statusCode == 200) {
       /*  await _storage.write(
          key: "transformations",
          value: utf8.decode(response.bodyBytes),
        ); */
        return ApiSuccess(
          items: (jsonDecode(utf8.decode(response.bodyBytes)) as List<dynamic>).map((e) => Transformation.fromJson(e)).toList(),
          fromCache: false,
        );
      } else {
        return ApiError(error: response.body, statusCode: response.statusCode);
      }
    } catch (e) {
      throw Exception(e);
    }
   // }
  }

}
