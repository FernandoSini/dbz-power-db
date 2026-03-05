import 'package:dbz_power_database/src/features/home/data/models/dbz_origin_planet.dart';
import 'package:dbz_power_database/src/features/home/domain/entities/dbz_character_entity.dart';
import 'package:dbz_power_database/src/features/home/domain/entities/dbz_origin_planet_entity.dart';

class DbzCharacter extends DbzCharacterEntity {
  int? id;
  String? name;
  String? ki;
  String? maxKi;
  String? race;
  String? gender;
  String? description;
  String? image;
  String? affiliation;
  Null deletedAt;
  OriginPlanetEntity? originPlanet;
  List<TransformationEntity>? transformations;

  DbzCharacter({
    this.id,
    this.name,
    this.ki,
    this.maxKi,
    this.race,
    this.gender,
    this.description,
    this.image,
    this.affiliation,
    this.deletedAt,
    this.originPlanet,
    this.transformations,
  });

  DbzCharacter.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    ki = json['ki'];
    maxKi = json['maxKi'];
    race = json['race'];
    gender = json['gender'];
    description = json['description'];
    image = json['image'];
    affiliation = json['affiliation'];
    deletedAt = json['deletedAt'];
    originPlanet = json['originPlanet'] != null
        ? OriginPlanet.fromJson(json['originPlanet'])
        : null;
    if (json['transformations'] != null) {
      transformations = <Transformation>[];
      json['transformations'].forEach((v) {
        transformations!.add(Transformation.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['ki'] = ki;
    data['maxKi'] = maxKi;
    data['race'] = race;
    data['gender'] = gender;
    data['description'] = description;
    data['image'] = image;
    data['affiliation'] = affiliation;
    data['deletedAt'] = deletedAt;
    if (originPlanet != null) {
      data['originPlanet'] = OriginPlanet()
          .copyWith(
            id: originPlanet!.id,
            name: originPlanet!.name,
            isDestroyed: originPlanet!.isDestroyed,
            description: originPlanet!.description,
            image: originPlanet!.image,
            deletedAt: originPlanet!.deletedAt,
          )
          .toJson();
    }
    if (transformations != null) {
      data['transformations'] = transformations!
          .map(
            (v) => Transformation()
                .copyWith(
                  id: v.id,
                  name: v.name,
                  description: v.description,
                  image: v.image,
                  deletedAt: v.deletedAt,
                )
                .toJson(),
          )
          .toList();
    }
    return data;
  }

  @override
  DbzCharacter copyWith({
    int? id,
    String? name,
    String? ki,
    String? maxKi,
    String? race,
    String? gender,
    String? description,
    String? image,
    String? affiliation,
    Null deletedAt,
    OriginPlanetEntity? originPlanet,
    List<TransformationEntity>? transformations,
  }) {
    return DbzCharacter(
      id: id ?? this.id,
      name: name ?? this.name,
      ki: ki ?? this.ki,
      maxKi: maxKi ?? this.maxKi,
      race: race ?? this.race,
    );
  }
}

sealed class ApiResult<T> {
  T? items;
  Map<String, dynamic>? meta;
  Map<String, dynamic>? links;
  int? statusCode;
  String? error;
  bool? fromCache;

  ApiResult({this.items, this.meta, this.links, this.statusCode, this.error,this.fromCache});

  ApiResult.fromJson(Map<String, dynamic> json) {
    items = json['items'];
    meta = json['meta'];
    links = json['links'];
    statusCode = json['statusCode'];
    error = json['error'];
    fromCache = json["fromCache"];
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['data'] = data;
    data['meta'] = meta;
    data['links'] = links;
    data["fromCache"] = fromCache;
    return data;
  }
}

class ApiSuccess<T> extends ApiResult<T> {
  ApiSuccess({super.items, super.meta, super.links, super.fromCache});
}

class ApiError<T> extends ApiResult<T> {
  ApiError({super.error, super.statusCode});
}

class ApiInitial<T> extends ApiResult<T> {
  ApiInitial({super.items, super.meta, super.links});
}
