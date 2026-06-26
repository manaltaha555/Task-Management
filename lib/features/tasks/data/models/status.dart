import 'package:hive_ce/hive.dart';

part 'status.g.dart';

@HiveType(typeId: 4)
enum Status {
  @HiveField(0)
  pending,

  @HiveField(1)
  inProgress,

  @HiveField(2)
  done;

  String get value {
    switch (this) {
      case Status.pending:
        return 'pending';
      case Status.inProgress:
        return 'in progress';
      case Status.done:
        return 'done';
    }
  }

  String toJson() => value;

  static Status fromString(String value) {
    switch (value.trim()) {
      case 'Pending':
      case 'pending':
        return Status.pending;
      case 'In Progress':
      case 'in progress':
        return Status.inProgress;
      case 'Done':
      case 'done':
        return Status.done;
      default:
        throw ArgumentError('Invalid status value: $value');
    }
  }

  static Status fromJson(String value) => fromString(value);

  Status get next {
    switch (this) {
      case Status.pending:
        return Status.done;
      case Status.done:
        return Status.pending;
      case Status.inProgress:
        return Status.done;
    }
  }
}
