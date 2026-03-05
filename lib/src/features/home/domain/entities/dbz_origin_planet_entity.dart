import 'package:dbz_power_database/src/features/home/domain/entities/dbz_character_entity.dart';

class OriginPlanetEntity {
  int? id;
  String? name;
  bool? isDestroyed;
  String? description;
  String? image;
  Null deletedAt;

  OriginPlanetEntity({
    this.id,
    this.name,
    this.isDestroyed,
    this.description,
    this.image,
    this.deletedAt,
  });

  OriginPlanetEntity copyWith({
    int? id,
    String? name,
    bool? isDestroyed,
    String? description,
    String? image,
    Null deletedAt,
  }) {
    return OriginPlanetEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      isDestroyed: isDestroyed ?? this.isDestroyed,
      description: description ?? this.description,
      image: image ?? this.image,
      deletedAt: deletedAt ?? this.deletedAt,
    );
  }
}

class TransformationEntity {
  int? id;
  String? name;
  String? description;
  String? image;
  String? ki;
  Null deletedAt;
  DbzCharacterEntity? character;

  TransformationEntity({
    this.id,
    this.name,
    this.description,
    this.image,
    this.deletedAt,
    this.character,
    this.ki
  });

  TransformationEntity copyWith({
    int? id,
    String? name,
    String? description,
    String? image,
    Null deletedAt,
    String? ki,
    DbzCharacterEntity? character,
  }) {
    return TransformationEntity(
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