import 'package:dbz_power_database/src/features/home/domain/entities/dbz_origin_planet_entity.dart';

class DbzCharacterEntity {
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


  DbzCharacterEntity({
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

  

  DbzCharacterEntity copyWith({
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
    return DbzCharacterEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      ki: ki ?? this.ki,
      maxKi: maxKi ?? this.maxKi,
      race: race ?? this.race,
      gender: gender ?? this.gender,
      description: description ?? this.description,
      image: image ?? this.image,
      affiliation: affiliation ?? this.affiliation,
      deletedAt: deletedAt ?? this.deletedAt,
      originPlanet: originPlanet ?? this.originPlanet,
      transformations: transformations ?? this.transformations,
    );
  }
}