// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bucket_item_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class BucketItemModelAdapter extends TypeAdapter<BucketItemModel> {
  @override
  final int typeId = 2;

  @override
  BucketItemModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return BucketItemModel(
      id: fields[0] as String,
      title: fields[1] as String,
      description: fields[2] as String?,
      category: fields[3] as BucketCategory,
      status: fields[4] as BucketStatus,
      createdAt: fields[5] as DateTime,
      completedAt: fields[6] as DateTime?,
      photos: (fields[7] as List?)?.cast<String>(),
      priority: fields[8] as int,
      targetDate: fields[9] as String?,
      subTasks: (fields[10] as List?)?.cast<SubTaskModel>(),
    );
  }

  @override
  void write(BinaryWriter writer, BucketItemModel obj) {
    writer
      ..writeByte(11)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.category)
      ..writeByte(4)
      ..write(obj.status)
      ..writeByte(5)
      ..write(obj.createdAt)
      ..writeByte(6)
      ..write(obj.completedAt)
      ..writeByte(7)
      ..write(obj.photos)
      ..writeByte(8)
      ..write(obj.priority)
      ..writeByte(9)
      ..write(obj.targetDate)
      ..writeByte(10)
      ..write(obj.subTasks);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BucketItemModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class BucketStatusAdapter extends TypeAdapter<BucketStatus> {
  @override
  final int typeId = 0;

  @override
  BucketStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return BucketStatus.notStarted;
      case 1:
        return BucketStatus.inProgress;
      case 2:
        return BucketStatus.completed;
      default:
        return BucketStatus.notStarted;
    }
  }

  @override
  void write(BinaryWriter writer, BucketStatus obj) {
    switch (obj) {
      case BucketStatus.notStarted:
        writer.writeByte(0);
        break;
      case BucketStatus.inProgress:
        writer.writeByte(1);
        break;
      case BucketStatus.completed:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BucketStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class BucketCategoryAdapter extends TypeAdapter<BucketCategory> {
  @override
  final int typeId = 1;

  @override
  BucketCategory read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return BucketCategory.travel;
      case 1:
        return BucketCategory.adventure;
      case 2:
        return BucketCategory.skill;
      case 3:
        return BucketCategory.career;
      case 4:
        return BucketCategory.relationship;
      case 5:
        return BucketCategory.health;
      case 6:
        return BucketCategory.creativity;
      case 7:
        return BucketCategory.other;
      default:
        return BucketCategory.travel;
    }
  }

  @override
  void write(BinaryWriter writer, BucketCategory obj) {
    switch (obj) {
      case BucketCategory.travel:
        writer.writeByte(0);
        break;
      case BucketCategory.adventure:
        writer.writeByte(1);
        break;
      case BucketCategory.skill:
        writer.writeByte(2);
        break;
      case BucketCategory.career:
        writer.writeByte(3);
        break;
      case BucketCategory.relationship:
        writer.writeByte(4);
        break;
      case BucketCategory.health:
        writer.writeByte(5);
        break;
      case BucketCategory.creativity:
        writer.writeByte(6);
        break;
      case BucketCategory.other:
        writer.writeByte(7);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is BucketCategoryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
