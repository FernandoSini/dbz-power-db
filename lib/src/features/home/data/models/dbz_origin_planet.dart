// ignore_for_file: overridden_fields

import 'package:dbz_power_database/src/features/home/data/models/dbz_character.dart';
import 'package:dbz_power_database/src/features/home/domain/entities/dbz_character_entity.dart';
import 'package:dbz_power_database/src/features/home/domain/entities/dbz_origin_planet_entity.dart';

class OriginPlanet extends OriginPlanetEntity{
  @override
  int? id;
  @override
  String? name;
  @override
  bool? isDestroyed;
  @override
  String? description;
  @override
  String? image;
  @override
  Null deletedAt;

  OriginPlanet({
    this.id,
    this.name,
    this.isDestroyed,
    this.description,
    this.image,
    this.deletedAt,
  });

  OriginPlanet.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    isDestroyed = json['isDestroyed'];
    description = json['description'];
    image = json['image'];
    deletedAt = json['deletedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['isDestroyed'] = isDestroyed;
    data['description'] = description;
    data['image'] = image;
    data['deletedAt'] = deletedAt;
    return data;
  }

  @override
  OriginPlanet copyWith({
    int? id,
    String? name,
    bool? isDestroyed,
    String? description,
    String? image,
    Null deletedAt,
  }) {
    return OriginPlanet(
      id: id ?? this.id,
      name: name ?? this.name,
      isDestroyed: isDestroyed ?? this.isDestroyed,
      description: description ?? this.description,
      image: image ?? this.image,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }
}

class Transformation extends TransformationEntity {
  @override
  int? id;
  @override
  String? name;
  @override
  String? description;
  @override
  String? image;
  @override
  Null deletedAt;
  @override
  DbzCharacterEntity? character;
  @override
  String? ki;
  Transformation({
    this.id,
    this.name,
    this.description,
    this.image,
    this.deletedAt,
    this.character,
    this.ki,
  });

  Transformation.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    image = json['image'];
    deletedAt = json['deletedAt'];
    ki = json['ki'];
    character = json['character'] != null
        ? DbzCharacter.fromJson(json['character'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['description'] = description;
    data['image'] = image;
    data['deletedAt'] = deletedAt;
    data['ki'] = ki;
    data['character'] = DbzCharacter().copyWith(
      id: character!.id,
      name: character!.name,
      ki: character!.ki,
      maxKi: character!.maxKi,
      race: character!.race,
      gender: character!.gender,
      description: character!.description,
      image: character!.image,
      affiliation: character!.affiliation,
      deletedAt: character!.deletedAt,
      originPlanet: character!.originPlanet,
      transformations: character!.transformations,
    ).toJson();
    return data;
  }
  @override
  Transformation copyWith({
    int? id,
    String? name,
    String? description,
    String? image,
    Null deletedAt,
    String? ki,
    DbzCharacterEntity? character,
  }) {
    return Transformation(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      image: image ?? this.image,
      deletedAt: deletedAt ?? this.deletedAt,
      character: character ?? this.character,
      ki: ki ?? this.ki,
    );
  }
}