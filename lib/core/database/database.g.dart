// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $WorkoutSessionsTable extends WorkoutSessions
    with TableInfo<$WorkoutSessionsTable, WorkoutSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _startTimeMeta = const VerificationMeta(
    'startTime',
  );
  @override
  late final GeneratedColumn<DateTime> startTime = GeneratedColumn<DateTime>(
    'start_time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endTimeMeta = const VerificationMeta(
    'endTime',
  );
  @override
  late final GeneratedColumn<DateTime> endTime = GeneratedColumn<DateTime>(
    'end_time',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _exerciseTypeMeta = const VerificationMeta(
    'exerciseType',
  );
  @override
  late final GeneratedColumn<String> exerciseType = GeneratedColumn<String>(
    'exercise_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalRepsMeta = const VerificationMeta(
    'totalReps',
  );
  @override
  late final GeneratedColumn<int> totalReps = GeneratedColumn<int>(
    'total_reps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _averageAccuracyMeta = const VerificationMeta(
    'averageAccuracy',
  );
  @override
  late final GeneratedColumn<double> averageAccuracy = GeneratedColumn<double>(
    'average_accuracy',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationInSecondsMeta = const VerificationMeta(
    'durationInSeconds',
  );
  @override
  late final GeneratedColumn<int> durationInSeconds = GeneratedColumn<int>(
    'duration_in_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startTime,
    endTime,
    exerciseType,
    totalReps,
    averageAccuracy,
    durationInSeconds,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('start_time')) {
      context.handle(
        _startTimeMeta,
        startTime.isAcceptableOrUnknown(data['start_time']!, _startTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_startTimeMeta);
    }
    if (data.containsKey('end_time')) {
      context.handle(
        _endTimeMeta,
        endTime.isAcceptableOrUnknown(data['end_time']!, _endTimeMeta),
      );
    }
    if (data.containsKey('exercise_type')) {
      context.handle(
        _exerciseTypeMeta,
        exerciseType.isAcceptableOrUnknown(
          data['exercise_type']!,
          _exerciseTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exerciseTypeMeta);
    }
    if (data.containsKey('total_reps')) {
      context.handle(
        _totalRepsMeta,
        totalReps.isAcceptableOrUnknown(data['total_reps']!, _totalRepsMeta),
      );
    } else if (isInserting) {
      context.missing(_totalRepsMeta);
    }
    if (data.containsKey('average_accuracy')) {
      context.handle(
        _averageAccuracyMeta,
        averageAccuracy.isAcceptableOrUnknown(
          data['average_accuracy']!,
          _averageAccuracyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_averageAccuracyMeta);
    }
    if (data.containsKey('duration_in_seconds')) {
      context.handle(
        _durationInSecondsMeta,
        durationInSeconds.isAcceptableOrUnknown(
          data['duration_in_seconds']!,
          _durationInSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_durationInSecondsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      startTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_time'],
      )!,
      endTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_time'],
      ),
      exerciseType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_type'],
      )!,
      totalReps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_reps'],
      )!,
      averageAccuracy: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}average_accuracy'],
      )!,
      durationInSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_in_seconds'],
      )!,
    );
  }

  @override
  $WorkoutSessionsTable createAlias(String alias) {
    return $WorkoutSessionsTable(attachedDatabase, alias);
  }
}

class WorkoutSession extends DataClass implements Insertable<WorkoutSession> {
  final int id;
  final DateTime startTime;
  final DateTime? endTime;
  final String exerciseType;
  final int totalReps;
  final double averageAccuracy;
  final int durationInSeconds;
  const WorkoutSession({
    required this.id,
    required this.startTime,
    this.endTime,
    required this.exerciseType,
    required this.totalReps,
    required this.averageAccuracy,
    required this.durationInSeconds,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['start_time'] = Variable<DateTime>(startTime);
    if (!nullToAbsent || endTime != null) {
      map['end_time'] = Variable<DateTime>(endTime);
    }
    map['exercise_type'] = Variable<String>(exerciseType);
    map['total_reps'] = Variable<int>(totalReps);
    map['average_accuracy'] = Variable<double>(averageAccuracy);
    map['duration_in_seconds'] = Variable<int>(durationInSeconds);
    return map;
  }

  WorkoutSessionsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutSessionsCompanion(
      id: Value(id),
      startTime: Value(startTime),
      endTime: endTime == null && nullToAbsent
          ? const Value.absent()
          : Value(endTime),
      exerciseType: Value(exerciseType),
      totalReps: Value(totalReps),
      averageAccuracy: Value(averageAccuracy),
      durationInSeconds: Value(durationInSeconds),
    );
  }

  factory WorkoutSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutSession(
      id: serializer.fromJson<int>(json['id']),
      startTime: serializer.fromJson<DateTime>(json['startTime']),
      endTime: serializer.fromJson<DateTime?>(json['endTime']),
      exerciseType: serializer.fromJson<String>(json['exerciseType']),
      totalReps: serializer.fromJson<int>(json['totalReps']),
      averageAccuracy: serializer.fromJson<double>(json['averageAccuracy']),
      durationInSeconds: serializer.fromJson<int>(json['durationInSeconds']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'startTime': serializer.toJson<DateTime>(startTime),
      'endTime': serializer.toJson<DateTime?>(endTime),
      'exerciseType': serializer.toJson<String>(exerciseType),
      'totalReps': serializer.toJson<int>(totalReps),
      'averageAccuracy': serializer.toJson<double>(averageAccuracy),
      'durationInSeconds': serializer.toJson<int>(durationInSeconds),
    };
  }

  WorkoutSession copyWith({
    int? id,
    DateTime? startTime,
    Value<DateTime?> endTime = const Value.absent(),
    String? exerciseType,
    int? totalReps,
    double? averageAccuracy,
    int? durationInSeconds,
  }) => WorkoutSession(
    id: id ?? this.id,
    startTime: startTime ?? this.startTime,
    endTime: endTime.present ? endTime.value : this.endTime,
    exerciseType: exerciseType ?? this.exerciseType,
    totalReps: totalReps ?? this.totalReps,
    averageAccuracy: averageAccuracy ?? this.averageAccuracy,
    durationInSeconds: durationInSeconds ?? this.durationInSeconds,
  );
  WorkoutSession copyWithCompanion(WorkoutSessionsCompanion data) {
    return WorkoutSession(
      id: data.id.present ? data.id.value : this.id,
      startTime: data.startTime.present ? data.startTime.value : this.startTime,
      endTime: data.endTime.present ? data.endTime.value : this.endTime,
      exerciseType: data.exerciseType.present
          ? data.exerciseType.value
          : this.exerciseType,
      totalReps: data.totalReps.present ? data.totalReps.value : this.totalReps,
      averageAccuracy: data.averageAccuracy.present
          ? data.averageAccuracy.value
          : this.averageAccuracy,
      durationInSeconds: data.durationInSeconds.present
          ? data.durationInSeconds.value
          : this.durationInSeconds,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSession(')
          ..write('id: $id, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('exerciseType: $exerciseType, ')
          ..write('totalReps: $totalReps, ')
          ..write('averageAccuracy: $averageAccuracy, ')
          ..write('durationInSeconds: $durationInSeconds')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    startTime,
    endTime,
    exerciseType,
    totalReps,
    averageAccuracy,
    durationInSeconds,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutSession &&
          other.id == this.id &&
          other.startTime == this.startTime &&
          other.endTime == this.endTime &&
          other.exerciseType == this.exerciseType &&
          other.totalReps == this.totalReps &&
          other.averageAccuracy == this.averageAccuracy &&
          other.durationInSeconds == this.durationInSeconds);
}

class WorkoutSessionsCompanion extends UpdateCompanion<WorkoutSession> {
  final Value<int> id;
  final Value<DateTime> startTime;
  final Value<DateTime?> endTime;
  final Value<String> exerciseType;
  final Value<int> totalReps;
  final Value<double> averageAccuracy;
  final Value<int> durationInSeconds;
  const WorkoutSessionsCompanion({
    this.id = const Value.absent(),
    this.startTime = const Value.absent(),
    this.endTime = const Value.absent(),
    this.exerciseType = const Value.absent(),
    this.totalReps = const Value.absent(),
    this.averageAccuracy = const Value.absent(),
    this.durationInSeconds = const Value.absent(),
  });
  WorkoutSessionsCompanion.insert({
    this.id = const Value.absent(),
    required DateTime startTime,
    this.endTime = const Value.absent(),
    required String exerciseType,
    required int totalReps,
    required double averageAccuracy,
    required int durationInSeconds,
  }) : startTime = Value(startTime),
       exerciseType = Value(exerciseType),
       totalReps = Value(totalReps),
       averageAccuracy = Value(averageAccuracy),
       durationInSeconds = Value(durationInSeconds);
  static Insertable<WorkoutSession> custom({
    Expression<int>? id,
    Expression<DateTime>? startTime,
    Expression<DateTime>? endTime,
    Expression<String>? exerciseType,
    Expression<int>? totalReps,
    Expression<double>? averageAccuracy,
    Expression<int>? durationInSeconds,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startTime != null) 'start_time': startTime,
      if (endTime != null) 'end_time': endTime,
      if (exerciseType != null) 'exercise_type': exerciseType,
      if (totalReps != null) 'total_reps': totalReps,
      if (averageAccuracy != null) 'average_accuracy': averageAccuracy,
      if (durationInSeconds != null) 'duration_in_seconds': durationInSeconds,
    });
  }

  WorkoutSessionsCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? startTime,
    Value<DateTime?>? endTime,
    Value<String>? exerciseType,
    Value<int>? totalReps,
    Value<double>? averageAccuracy,
    Value<int>? durationInSeconds,
  }) {
    return WorkoutSessionsCompanion(
      id: id ?? this.id,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      exerciseType: exerciseType ?? this.exerciseType,
      totalReps: totalReps ?? this.totalReps,
      averageAccuracy: averageAccuracy ?? this.averageAccuracy,
      durationInSeconds: durationInSeconds ?? this.durationInSeconds,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (startTime.present) {
      map['start_time'] = Variable<DateTime>(startTime.value);
    }
    if (endTime.present) {
      map['end_time'] = Variable<DateTime>(endTime.value);
    }
    if (exerciseType.present) {
      map['exercise_type'] = Variable<String>(exerciseType.value);
    }
    if (totalReps.present) {
      map['total_reps'] = Variable<int>(totalReps.value);
    }
    if (averageAccuracy.present) {
      map['average_accuracy'] = Variable<double>(averageAccuracy.value);
    }
    if (durationInSeconds.present) {
      map['duration_in_seconds'] = Variable<int>(durationInSeconds.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSessionsCompanion(')
          ..write('id: $id, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('exerciseType: $exerciseType, ')
          ..write('totalReps: $totalReps, ')
          ..write('averageAccuracy: $averageAccuracy, ')
          ..write('durationInSeconds: $durationInSeconds')
          ..write(')'))
        .toString();
  }
}

class $WorkoutRepsTable extends WorkoutReps
    with TableInfo<$WorkoutRepsTable, WorkoutRep> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutRepsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<int> sessionId = GeneratedColumn<int>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES workout_sessions (id)',
    ),
  );
  static const VerificationMeta _repNumberMeta = const VerificationMeta(
    'repNumber',
  );
  @override
  late final GeneratedColumn<int> repNumber = GeneratedColumn<int>(
    'rep_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accuracyMeta = const VerificationMeta(
    'accuracy',
  );
  @override
  late final GeneratedColumn<double> accuracy = GeneratedColumn<double>(
    'accuracy',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _timestampMeta = const VerificationMeta(
    'timestamp',
  );
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
    'timestamp',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    repNumber,
    accuracy,
    timestamp,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_reps';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutRep> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('rep_number')) {
      context.handle(
        _repNumberMeta,
        repNumber.isAcceptableOrUnknown(data['rep_number']!, _repNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_repNumberMeta);
    }
    if (data.containsKey('accuracy')) {
      context.handle(
        _accuracyMeta,
        accuracy.isAcceptableOrUnknown(data['accuracy']!, _accuracyMeta),
      );
    } else if (isInserting) {
      context.missing(_accuracyMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(
        _timestampMeta,
        timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta),
      );
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutRep map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutRep(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}session_id'],
      )!,
      repNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rep_number'],
      )!,
      accuracy: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}accuracy'],
      )!,
      timestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}timestamp'],
      )!,
    );
  }

  @override
  $WorkoutRepsTable createAlias(String alias) {
    return $WorkoutRepsTable(attachedDatabase, alias);
  }
}

class WorkoutRep extends DataClass implements Insertable<WorkoutRep> {
  final int id;
  final int sessionId;
  final int repNumber;
  final double accuracy;
  final DateTime timestamp;
  const WorkoutRep({
    required this.id,
    required this.sessionId,
    required this.repNumber,
    required this.accuracy,
    required this.timestamp,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['session_id'] = Variable<int>(sessionId);
    map['rep_number'] = Variable<int>(repNumber);
    map['accuracy'] = Variable<double>(accuracy);
    map['timestamp'] = Variable<DateTime>(timestamp);
    return map;
  }

  WorkoutRepsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutRepsCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      repNumber: Value(repNumber),
      accuracy: Value(accuracy),
      timestamp: Value(timestamp),
    );
  }

  factory WorkoutRep.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutRep(
      id: serializer.fromJson<int>(json['id']),
      sessionId: serializer.fromJson<int>(json['sessionId']),
      repNumber: serializer.fromJson<int>(json['repNumber']),
      accuracy: serializer.fromJson<double>(json['accuracy']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sessionId': serializer.toJson<int>(sessionId),
      'repNumber': serializer.toJson<int>(repNumber),
      'accuracy': serializer.toJson<double>(accuracy),
      'timestamp': serializer.toJson<DateTime>(timestamp),
    };
  }

  WorkoutRep copyWith({
    int? id,
    int? sessionId,
    int? repNumber,
    double? accuracy,
    DateTime? timestamp,
  }) => WorkoutRep(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    repNumber: repNumber ?? this.repNumber,
    accuracy: accuracy ?? this.accuracy,
    timestamp: timestamp ?? this.timestamp,
  );
  WorkoutRep copyWithCompanion(WorkoutRepsCompanion data) {
    return WorkoutRep(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      repNumber: data.repNumber.present ? data.repNumber.value : this.repNumber,
      accuracy: data.accuracy.present ? data.accuracy.value : this.accuracy,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutRep(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('repNumber: $repNumber, ')
          ..write('accuracy: $accuracy, ')
          ..write('timestamp: $timestamp')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, sessionId, repNumber, accuracy, timestamp);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutRep &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.repNumber == this.repNumber &&
          other.accuracy == this.accuracy &&
          other.timestamp == this.timestamp);
}

class WorkoutRepsCompanion extends UpdateCompanion<WorkoutRep> {
  final Value<int> id;
  final Value<int> sessionId;
  final Value<int> repNumber;
  final Value<double> accuracy;
  final Value<DateTime> timestamp;
  const WorkoutRepsCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.repNumber = const Value.absent(),
    this.accuracy = const Value.absent(),
    this.timestamp = const Value.absent(),
  });
  WorkoutRepsCompanion.insert({
    this.id = const Value.absent(),
    required int sessionId,
    required int repNumber,
    required double accuracy,
    required DateTime timestamp,
  }) : sessionId = Value(sessionId),
       repNumber = Value(repNumber),
       accuracy = Value(accuracy),
       timestamp = Value(timestamp);
  static Insertable<WorkoutRep> custom({
    Expression<int>? id,
    Expression<int>? sessionId,
    Expression<int>? repNumber,
    Expression<double>? accuracy,
    Expression<DateTime>? timestamp,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (repNumber != null) 'rep_number': repNumber,
      if (accuracy != null) 'accuracy': accuracy,
      if (timestamp != null) 'timestamp': timestamp,
    });
  }

  WorkoutRepsCompanion copyWith({
    Value<int>? id,
    Value<int>? sessionId,
    Value<int>? repNumber,
    Value<double>? accuracy,
    Value<DateTime>? timestamp,
  }) {
    return WorkoutRepsCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      repNumber: repNumber ?? this.repNumber,
      accuracy: accuracy ?? this.accuracy,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<int>(sessionId.value);
    }
    if (repNumber.present) {
      map['rep_number'] = Variable<int>(repNumber.value);
    }
    if (accuracy.present) {
      map['accuracy'] = Variable<double>(accuracy.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutRepsCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('repNumber: $repNumber, ')
          ..write('accuracy: $accuracy, ')
          ..write('timestamp: $timestamp')
          ..write(')'))
        .toString();
  }
}

class $ExerciseHistoriesTable extends ExerciseHistories
    with TableInfo<$ExerciseHistoriesTable, ExerciseHistory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExerciseHistoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exerciseMeta = const VerificationMeta(
    'exercise',
  );
  @override
  late final GeneratedColumn<String> exercise = GeneratedColumn<String>(
    'exercise',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationInSecondsMeta = const VerificationMeta(
    'durationInSeconds',
  );
  @override
  late final GeneratedColumn<int> durationInSeconds = GeneratedColumn<int>(
    'duration_in_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accuracyMeta = const VerificationMeta(
    'accuracy',
  );
  @override
  late final GeneratedColumn<double> accuracy = GeneratedColumn<double>(
    'accuracy',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repetitionsMeta = const VerificationMeta(
    'repetitions',
  );
  @override
  late final GeneratedColumn<int> repetitions = GeneratedColumn<int>(
    'repetitions',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    date,
    exercise,
    durationInSeconds,
    accuracy,
    repetitions,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercise_histories';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExerciseHistory> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('exercise')) {
      context.handle(
        _exerciseMeta,
        exercise.isAcceptableOrUnknown(data['exercise']!, _exerciseMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseMeta);
    }
    if (data.containsKey('duration_in_seconds')) {
      context.handle(
        _durationInSecondsMeta,
        durationInSeconds.isAcceptableOrUnknown(
          data['duration_in_seconds']!,
          _durationInSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_durationInSecondsMeta);
    }
    if (data.containsKey('accuracy')) {
      context.handle(
        _accuracyMeta,
        accuracy.isAcceptableOrUnknown(data['accuracy']!, _accuracyMeta),
      );
    } else if (isInserting) {
      context.missing(_accuracyMeta);
    }
    if (data.containsKey('repetitions')) {
      context.handle(
        _repetitionsMeta,
        repetitions.isAcceptableOrUnknown(
          data['repetitions']!,
          _repetitionsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_repetitionsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExerciseHistory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExerciseHistory(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      )!,
      exercise: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise'],
      )!,
      durationInSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_in_seconds'],
      )!,
      accuracy: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}accuracy'],
      )!,
      repetitions: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}repetitions'],
      )!,
    );
  }

  @override
  $ExerciseHistoriesTable createAlias(String alias) {
    return $ExerciseHistoriesTable(attachedDatabase, alias);
  }
}

class ExerciseHistory extends DataClass implements Insertable<ExerciseHistory> {
  final int id;
  final DateTime date;
  final String exercise;
  final int durationInSeconds;
  final double accuracy;
  final int repetitions;
  const ExerciseHistory({
    required this.id,
    required this.date,
    required this.exercise,
    required this.durationInSeconds,
    required this.accuracy,
    required this.repetitions,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<DateTime>(date);
    map['exercise'] = Variable<String>(exercise);
    map['duration_in_seconds'] = Variable<int>(durationInSeconds);
    map['accuracy'] = Variable<double>(accuracy);
    map['repetitions'] = Variable<int>(repetitions);
    return map;
  }

  ExerciseHistoriesCompanion toCompanion(bool nullToAbsent) {
    return ExerciseHistoriesCompanion(
      id: Value(id),
      date: Value(date),
      exercise: Value(exercise),
      durationInSeconds: Value(durationInSeconds),
      accuracy: Value(accuracy),
      repetitions: Value(repetitions),
    );
  }

  factory ExerciseHistory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExerciseHistory(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      exercise: serializer.fromJson<String>(json['exercise']),
      durationInSeconds: serializer.fromJson<int>(json['durationInSeconds']),
      accuracy: serializer.fromJson<double>(json['accuracy']),
      repetitions: serializer.fromJson<int>(json['repetitions']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<DateTime>(date),
      'exercise': serializer.toJson<String>(exercise),
      'durationInSeconds': serializer.toJson<int>(durationInSeconds),
      'accuracy': serializer.toJson<double>(accuracy),
      'repetitions': serializer.toJson<int>(repetitions),
    };
  }

  ExerciseHistory copyWith({
    int? id,
    DateTime? date,
    String? exercise,
    int? durationInSeconds,
    double? accuracy,
    int? repetitions,
  }) => ExerciseHistory(
    id: id ?? this.id,
    date: date ?? this.date,
    exercise: exercise ?? this.exercise,
    durationInSeconds: durationInSeconds ?? this.durationInSeconds,
    accuracy: accuracy ?? this.accuracy,
    repetitions: repetitions ?? this.repetitions,
  );
  ExerciseHistory copyWithCompanion(ExerciseHistoriesCompanion data) {
    return ExerciseHistory(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      exercise: data.exercise.present ? data.exercise.value : this.exercise,
      durationInSeconds: data.durationInSeconds.present
          ? data.durationInSeconds.value
          : this.durationInSeconds,
      accuracy: data.accuracy.present ? data.accuracy.value : this.accuracy,
      repetitions: data.repetitions.present
          ? data.repetitions.value
          : this.repetitions,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseHistory(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('exercise: $exercise, ')
          ..write('durationInSeconds: $durationInSeconds, ')
          ..write('accuracy: $accuracy, ')
          ..write('repetitions: $repetitions')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, date, exercise, durationInSeconds, accuracy, repetitions);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExerciseHistory &&
          other.id == this.id &&
          other.date == this.date &&
          other.exercise == this.exercise &&
          other.durationInSeconds == this.durationInSeconds &&
          other.accuracy == this.accuracy &&
          other.repetitions == this.repetitions);
}

class ExerciseHistoriesCompanion extends UpdateCompanion<ExerciseHistory> {
  final Value<int> id;
  final Value<DateTime> date;
  final Value<String> exercise;
  final Value<int> durationInSeconds;
  final Value<double> accuracy;
  final Value<int> repetitions;
  const ExerciseHistoriesCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.exercise = const Value.absent(),
    this.durationInSeconds = const Value.absent(),
    this.accuracy = const Value.absent(),
    this.repetitions = const Value.absent(),
  });
  ExerciseHistoriesCompanion.insert({
    this.id = const Value.absent(),
    required DateTime date,
    required String exercise,
    required int durationInSeconds,
    required double accuracy,
    required int repetitions,
  }) : date = Value(date),
       exercise = Value(exercise),
       durationInSeconds = Value(durationInSeconds),
       accuracy = Value(accuracy),
       repetitions = Value(repetitions);
  static Insertable<ExerciseHistory> custom({
    Expression<int>? id,
    Expression<DateTime>? date,
    Expression<String>? exercise,
    Expression<int>? durationInSeconds,
    Expression<double>? accuracy,
    Expression<int>? repetitions,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (exercise != null) 'exercise': exercise,
      if (durationInSeconds != null) 'duration_in_seconds': durationInSeconds,
      if (accuracy != null) 'accuracy': accuracy,
      if (repetitions != null) 'repetitions': repetitions,
    });
  }

  ExerciseHistoriesCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? date,
    Value<String>? exercise,
    Value<int>? durationInSeconds,
    Value<double>? accuracy,
    Value<int>? repetitions,
  }) {
    return ExerciseHistoriesCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      exercise: exercise ?? this.exercise,
      durationInSeconds: durationInSeconds ?? this.durationInSeconds,
      accuracy: accuracy ?? this.accuracy,
      repetitions: repetitions ?? this.repetitions,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (exercise.present) {
      map['exercise'] = Variable<String>(exercise.value);
    }
    if (durationInSeconds.present) {
      map['duration_in_seconds'] = Variable<int>(durationInSeconds.value);
    }
    if (accuracy.present) {
      map['accuracy'] = Variable<double>(accuracy.value);
    }
    if (repetitions.present) {
      map['repetitions'] = Variable<int>(repetitions.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExerciseHistoriesCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('exercise: $exercise, ')
          ..write('durationInSeconds: $durationInSeconds, ')
          ..write('accuracy: $accuracy, ')
          ..write('repetitions: $repetitions')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $WorkoutSessionsTable workoutSessions = $WorkoutSessionsTable(
    this,
  );
  late final $WorkoutRepsTable workoutReps = $WorkoutRepsTable(this);
  late final $ExerciseHistoriesTable exerciseHistories =
      $ExerciseHistoriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    workoutSessions,
    workoutReps,
    exerciseHistories,
  ];
}

typedef $$WorkoutSessionsTableCreateCompanionBuilder =
    WorkoutSessionsCompanion Function({
      Value<int> id,
      required DateTime startTime,
      Value<DateTime?> endTime,
      required String exerciseType,
      required int totalReps,
      required double averageAccuracy,
      required int durationInSeconds,
    });
typedef $$WorkoutSessionsTableUpdateCompanionBuilder =
    WorkoutSessionsCompanion Function({
      Value<int> id,
      Value<DateTime> startTime,
      Value<DateTime?> endTime,
      Value<String> exerciseType,
      Value<int> totalReps,
      Value<double> averageAccuracy,
      Value<int> durationInSeconds,
    });

final class $$WorkoutSessionsTableReferences
    extends
        BaseReferences<_$AppDatabase, $WorkoutSessionsTable, WorkoutSession> {
  $$WorkoutSessionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$WorkoutRepsTable, List<WorkoutRep>>
  _workoutRepsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.workoutReps,
    aliasName: 'workout_sessions__id__workout_reps__session_id',
  );

  $$WorkoutRepsTableProcessedTableManager get workoutRepsRefs {
    final manager = $$WorkoutRepsTableTableManager(
      $_db,
      $_db.workoutReps,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_workoutRepsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$WorkoutSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutSessionsTable> {
  $$WorkoutSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exerciseType => $composableBuilder(
    column: $table.exerciseType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalReps => $composableBuilder(
    column: $table.totalReps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get averageAccuracy => $composableBuilder(
    column: $table.averageAccuracy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationInSeconds => $composableBuilder(
    column: $table.durationInSeconds,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> workoutRepsRefs(
    Expression<bool> Function($$WorkoutRepsTableFilterComposer f) f,
  ) {
    final $$WorkoutRepsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutReps,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutRepsTableFilterComposer(
            $db: $db,
            $table: $db.workoutReps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WorkoutSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutSessionsTable> {
  $$WorkoutSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exerciseType => $composableBuilder(
    column: $table.exerciseType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalReps => $composableBuilder(
    column: $table.totalReps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get averageAccuracy => $composableBuilder(
    column: $table.averageAccuracy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationInSeconds => $composableBuilder(
    column: $table.durationInSeconds,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WorkoutSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutSessionsTable> {
  $$WorkoutSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startTime =>
      $composableBuilder(column: $table.startTime, builder: (column) => column);

  GeneratedColumn<DateTime> get endTime =>
      $composableBuilder(column: $table.endTime, builder: (column) => column);

  GeneratedColumn<String> get exerciseType => $composableBuilder(
    column: $table.exerciseType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalReps =>
      $composableBuilder(column: $table.totalReps, builder: (column) => column);

  GeneratedColumn<double> get averageAccuracy => $composableBuilder(
    column: $table.averageAccuracy,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationInSeconds => $composableBuilder(
    column: $table.durationInSeconds,
    builder: (column) => column,
  );

  Expression<T> workoutRepsRefs<T extends Object>(
    Expression<T> Function($$WorkoutRepsTableAnnotationComposer a) f,
  ) {
    final $$WorkoutRepsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutReps,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutRepsTableAnnotationComposer(
            $db: $db,
            $table: $db.workoutReps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WorkoutSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkoutSessionsTable,
          WorkoutSession,
          $$WorkoutSessionsTableFilterComposer,
          $$WorkoutSessionsTableOrderingComposer,
          $$WorkoutSessionsTableAnnotationComposer,
          $$WorkoutSessionsTableCreateCompanionBuilder,
          $$WorkoutSessionsTableUpdateCompanionBuilder,
          (WorkoutSession, $$WorkoutSessionsTableReferences),
          WorkoutSession,
          PrefetchHooks Function({bool workoutRepsRefs})
        > {
  $$WorkoutSessionsTableTableManager(
    _$AppDatabase db,
    $WorkoutSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> startTime = const Value.absent(),
                Value<DateTime?> endTime = const Value.absent(),
                Value<String> exerciseType = const Value.absent(),
                Value<int> totalReps = const Value.absent(),
                Value<double> averageAccuracy = const Value.absent(),
                Value<int> durationInSeconds = const Value.absent(),
              }) => WorkoutSessionsCompanion(
                id: id,
                startTime: startTime,
                endTime: endTime,
                exerciseType: exerciseType,
                totalReps: totalReps,
                averageAccuracy: averageAccuracy,
                durationInSeconds: durationInSeconds,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime startTime,
                Value<DateTime?> endTime = const Value.absent(),
                required String exerciseType,
                required int totalReps,
                required double averageAccuracy,
                required int durationInSeconds,
              }) => WorkoutSessionsCompanion.insert(
                id: id,
                startTime: startTime,
                endTime: endTime,
                exerciseType: exerciseType,
                totalReps: totalReps,
                averageAccuracy: averageAccuracy,
                durationInSeconds: durationInSeconds,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$WorkoutSessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({workoutRepsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (workoutRepsRefs) db.workoutReps],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (workoutRepsRefs)
                    await $_getPrefetchedData<
                      WorkoutSession,
                      $WorkoutSessionsTable,
                      WorkoutRep
                    >(
                      currentTable: table,
                      referencedTable: $$WorkoutSessionsTableReferences
                          ._workoutRepsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$WorkoutSessionsTableReferences(
                            db,
                            table,
                            p0,
                          ).workoutRepsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.sessionId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$WorkoutSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkoutSessionsTable,
      WorkoutSession,
      $$WorkoutSessionsTableFilterComposer,
      $$WorkoutSessionsTableOrderingComposer,
      $$WorkoutSessionsTableAnnotationComposer,
      $$WorkoutSessionsTableCreateCompanionBuilder,
      $$WorkoutSessionsTableUpdateCompanionBuilder,
      (WorkoutSession, $$WorkoutSessionsTableReferences),
      WorkoutSession,
      PrefetchHooks Function({bool workoutRepsRefs})
    >;
typedef $$WorkoutRepsTableCreateCompanionBuilder =
    WorkoutRepsCompanion Function({
      Value<int> id,
      required int sessionId,
      required int repNumber,
      required double accuracy,
      required DateTime timestamp,
    });
typedef $$WorkoutRepsTableUpdateCompanionBuilder =
    WorkoutRepsCompanion Function({
      Value<int> id,
      Value<int> sessionId,
      Value<int> repNumber,
      Value<double> accuracy,
      Value<DateTime> timestamp,
    });

final class $$WorkoutRepsTableReferences
    extends BaseReferences<_$AppDatabase, $WorkoutRepsTable, WorkoutRep> {
  $$WorkoutRepsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WorkoutSessionsTable _sessionIdTable(_$AppDatabase db) => db
      .workoutSessions
      .createAlias('workout_reps__session_id__workout_sessions__id');

  $$WorkoutSessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<int>('session_id')!;

    final manager = $$WorkoutSessionsTableTableManager(
      $_db,
      $_db.workoutSessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$WorkoutRepsTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutRepsTable> {
  $$WorkoutRepsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repNumber => $composableBuilder(
    column: $table.repNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get accuracy => $composableBuilder(
    column: $table.accuracy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnFilters(column),
  );

  $$WorkoutSessionsTableFilterComposer get sessionId {
    final $$WorkoutSessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.workoutSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutSessionsTableFilterComposer(
            $db: $db,
            $table: $db.workoutSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorkoutRepsTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutRepsTable> {
  $$WorkoutRepsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repNumber => $composableBuilder(
    column: $table.repNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get accuracy => $composableBuilder(
    column: $table.accuracy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
    column: $table.timestamp,
    builder: (column) => ColumnOrderings(column),
  );

  $$WorkoutSessionsTableOrderingComposer get sessionId {
    final $$WorkoutSessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.workoutSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutSessionsTableOrderingComposer(
            $db: $db,
            $table: $db.workoutSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorkoutRepsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutRepsTable> {
  $$WorkoutRepsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get repNumber =>
      $composableBuilder(column: $table.repNumber, builder: (column) => column);

  GeneratedColumn<double> get accuracy =>
      $composableBuilder(column: $table.accuracy, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  $$WorkoutSessionsTableAnnotationComposer get sessionId {
    final $$WorkoutSessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.workoutSessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutSessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.workoutSessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorkoutRepsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkoutRepsTable,
          WorkoutRep,
          $$WorkoutRepsTableFilterComposer,
          $$WorkoutRepsTableOrderingComposer,
          $$WorkoutRepsTableAnnotationComposer,
          $$WorkoutRepsTableCreateCompanionBuilder,
          $$WorkoutRepsTableUpdateCompanionBuilder,
          (WorkoutRep, $$WorkoutRepsTableReferences),
          WorkoutRep,
          PrefetchHooks Function({bool sessionId})
        > {
  $$WorkoutRepsTableTableManager(_$AppDatabase db, $WorkoutRepsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutRepsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutRepsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutRepsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> sessionId = const Value.absent(),
                Value<int> repNumber = const Value.absent(),
                Value<double> accuracy = const Value.absent(),
                Value<DateTime> timestamp = const Value.absent(),
              }) => WorkoutRepsCompanion(
                id: id,
                sessionId: sessionId,
                repNumber: repNumber,
                accuracy: accuracy,
                timestamp: timestamp,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int sessionId,
                required int repNumber,
                required double accuracy,
                required DateTime timestamp,
              }) => WorkoutRepsCompanion.insert(
                id: id,
                sessionId: sessionId,
                repNumber: repNumber,
                accuracy: accuracy,
                timestamp: timestamp,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$WorkoutRepsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (sessionId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sessionId,
                                referencedTable: $$WorkoutRepsTableReferences
                                    ._sessionIdTable(db),
                                referencedColumn: $$WorkoutRepsTableReferences
                                    ._sessionIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$WorkoutRepsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkoutRepsTable,
      WorkoutRep,
      $$WorkoutRepsTableFilterComposer,
      $$WorkoutRepsTableOrderingComposer,
      $$WorkoutRepsTableAnnotationComposer,
      $$WorkoutRepsTableCreateCompanionBuilder,
      $$WorkoutRepsTableUpdateCompanionBuilder,
      (WorkoutRep, $$WorkoutRepsTableReferences),
      WorkoutRep,
      PrefetchHooks Function({bool sessionId})
    >;
typedef $$ExerciseHistoriesTableCreateCompanionBuilder =
    ExerciseHistoriesCompanion Function({
      Value<int> id,
      required DateTime date,
      required String exercise,
      required int durationInSeconds,
      required double accuracy,
      required int repetitions,
    });
typedef $$ExerciseHistoriesTableUpdateCompanionBuilder =
    ExerciseHistoriesCompanion Function({
      Value<int> id,
      Value<DateTime> date,
      Value<String> exercise,
      Value<int> durationInSeconds,
      Value<double> accuracy,
      Value<int> repetitions,
    });

class $$ExerciseHistoriesTableFilterComposer
    extends Composer<_$AppDatabase, $ExerciseHistoriesTable> {
  $$ExerciseHistoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exercise => $composableBuilder(
    column: $table.exercise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationInSeconds => $composableBuilder(
    column: $table.durationInSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get accuracy => $composableBuilder(
    column: $table.accuracy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ExerciseHistoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExerciseHistoriesTable> {
  $$ExerciseHistoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exercise => $composableBuilder(
    column: $table.exercise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationInSeconds => $composableBuilder(
    column: $table.durationInSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get accuracy => $composableBuilder(
    column: $table.accuracy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ExerciseHistoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExerciseHistoriesTable> {
  $$ExerciseHistoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get exercise =>
      $composableBuilder(column: $table.exercise, builder: (column) => column);

  GeneratedColumn<int> get durationInSeconds => $composableBuilder(
    column: $table.durationInSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<double> get accuracy =>
      $composableBuilder(column: $table.accuracy, builder: (column) => column);

  GeneratedColumn<int> get repetitions => $composableBuilder(
    column: $table.repetitions,
    builder: (column) => column,
  );
}

class $$ExerciseHistoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExerciseHistoriesTable,
          ExerciseHistory,
          $$ExerciseHistoriesTableFilterComposer,
          $$ExerciseHistoriesTableOrderingComposer,
          $$ExerciseHistoriesTableAnnotationComposer,
          $$ExerciseHistoriesTableCreateCompanionBuilder,
          $$ExerciseHistoriesTableUpdateCompanionBuilder,
          (
            ExerciseHistory,
            BaseReferences<
              _$AppDatabase,
              $ExerciseHistoriesTable,
              ExerciseHistory
            >,
          ),
          ExerciseHistory,
          PrefetchHooks Function()
        > {
  $$ExerciseHistoriesTableTableManager(
    _$AppDatabase db,
    $ExerciseHistoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExerciseHistoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExerciseHistoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExerciseHistoriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> date = const Value.absent(),
                Value<String> exercise = const Value.absent(),
                Value<int> durationInSeconds = const Value.absent(),
                Value<double> accuracy = const Value.absent(),
                Value<int> repetitions = const Value.absent(),
              }) => ExerciseHistoriesCompanion(
                id: id,
                date: date,
                exercise: exercise,
                durationInSeconds: durationInSeconds,
                accuracy: accuracy,
                repetitions: repetitions,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required DateTime date,
                required String exercise,
                required int durationInSeconds,
                required double accuracy,
                required int repetitions,
              }) => ExerciseHistoriesCompanion.insert(
                id: id,
                date: date,
                exercise: exercise,
                durationInSeconds: durationInSeconds,
                accuracy: accuracy,
                repetitions: repetitions,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ExerciseHistoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExerciseHistoriesTable,
      ExerciseHistory,
      $$ExerciseHistoriesTableFilterComposer,
      $$ExerciseHistoriesTableOrderingComposer,
      $$ExerciseHistoriesTableAnnotationComposer,
      $$ExerciseHistoriesTableCreateCompanionBuilder,
      $$ExerciseHistoriesTableUpdateCompanionBuilder,
      (
        ExerciseHistory,
        BaseReferences<_$AppDatabase, $ExerciseHistoriesTable, ExerciseHistory>,
      ),
      ExerciseHistory,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$WorkoutSessionsTableTableManager get workoutSessions =>
      $$WorkoutSessionsTableTableManager(_db, _db.workoutSessions);
  $$WorkoutRepsTableTableManager get workoutReps =>
      $$WorkoutRepsTableTableManager(_db, _db.workoutReps);
  $$ExerciseHistoriesTableTableManager get exerciseHistories =>
      $$ExerciseHistoriesTableTableManager(_db, _db.exerciseHistories);
}
