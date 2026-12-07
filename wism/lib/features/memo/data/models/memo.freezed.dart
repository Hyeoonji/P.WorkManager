// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'memo.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MemoLine {

 String get id; String get name;
/// Create a copy of MemoLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemoLineCopyWith<MemoLine> get copyWith => _$MemoLineCopyWithImpl<MemoLine>(this as MemoLine, _$identity);

  /// Serializes this MemoLine to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MemoLine&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'MemoLine(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class $MemoLineCopyWith<$Res>  {
  factory $MemoLineCopyWith(MemoLine value, $Res Function(MemoLine) _then) = _$MemoLineCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class _$MemoLineCopyWithImpl<$Res>
    implements $MemoLineCopyWith<$Res> {
  _$MemoLineCopyWithImpl(this._self, this._then);

  final MemoLine _self;
  final $Res Function(MemoLine) _then;

/// Create a copy of MemoLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MemoLine].
extension MemoLinePatterns on MemoLine {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MemoLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MemoLine() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MemoLine value)  $default,){
final _that = this;
switch (_that) {
case _MemoLine():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MemoLine value)?  $default,){
final _that = this;
switch (_that) {
case _MemoLine() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MemoLine() when $default != null:
return $default(_that.id,_that.name);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name)  $default,) {final _that = this;
switch (_that) {
case _MemoLine():
return $default(_that.id,_that.name);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _MemoLine() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MemoLine implements MemoLine {
  const _MemoLine({required this.id, required this.name});
  factory _MemoLine.fromJson(Map<String, dynamic> json) => _$MemoLineFromJson(json);

@override final  String id;
@override final  String name;

/// Create a copy of MemoLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemoLineCopyWith<_MemoLine> get copyWith => __$MemoLineCopyWithImpl<_MemoLine>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemoLineToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MemoLine&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name);

@override
String toString() {
  return 'MemoLine(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$MemoLineCopyWith<$Res> implements $MemoLineCopyWith<$Res> {
  factory _$MemoLineCopyWith(_MemoLine value, $Res Function(_MemoLine) _then) = __$MemoLineCopyWithImpl;
@override @useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class __$MemoLineCopyWithImpl<$Res>
    implements _$MemoLineCopyWith<$Res> {
  __$MemoLineCopyWithImpl(this._self, this._then);

  final _MemoLine _self;
  final $Res Function(_MemoLine) _then;

/// Create a copy of MemoLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_MemoLine(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Memo {

 String get id; String get title; String? get content; MemoLine? get line; UserRef get author; List<Assignee> get assignees; DateTime get createdAt; int get readBy;// 읽은 확인자 수 (N)
 int get totalReaders;// 확인자 수 (M)
 bool get isRead;// 내가 읽었는지
 bool get isConfirmer;
/// Create a copy of Memo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MemoCopyWith<Memo> get copyWith => _$MemoCopyWithImpl<Memo>(this as Memo, _$identity);

  /// Serializes this Memo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Memo&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.line, line) || other.line == line)&&(identical(other.author, author) || other.author == author)&&const DeepCollectionEquality().equals(other.assignees, assignees)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.readBy, readBy) || other.readBy == readBy)&&(identical(other.totalReaders, totalReaders) || other.totalReaders == totalReaders)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.isConfirmer, isConfirmer) || other.isConfirmer == isConfirmer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,content,line,author,const DeepCollectionEquality().hash(assignees),createdAt,readBy,totalReaders,isRead,isConfirmer);

@override
String toString() {
  return 'Memo(id: $id, title: $title, content: $content, line: $line, author: $author, assignees: $assignees, createdAt: $createdAt, readBy: $readBy, totalReaders: $totalReaders, isRead: $isRead, isConfirmer: $isConfirmer)';
}


}

/// @nodoc
abstract mixin class $MemoCopyWith<$Res>  {
  factory $MemoCopyWith(Memo value, $Res Function(Memo) _then) = _$MemoCopyWithImpl;
@useResult
$Res call({
 String id, String title, String? content, MemoLine? line, UserRef author, List<Assignee> assignees, DateTime createdAt, int readBy, int totalReaders, bool isRead, bool isConfirmer
});


$MemoLineCopyWith<$Res>? get line;$UserRefCopyWith<$Res> get author;

}
/// @nodoc
class _$MemoCopyWithImpl<$Res>
    implements $MemoCopyWith<$Res> {
  _$MemoCopyWithImpl(this._self, this._then);

  final Memo _self;
  final $Res Function(Memo) _then;

/// Create a copy of Memo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? content = freezed,Object? line = freezed,Object? author = null,Object? assignees = null,Object? createdAt = null,Object? readBy = null,Object? totalReaders = null,Object? isRead = null,Object? isConfirmer = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as MemoLine?,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as UserRef,assignees: null == assignees ? _self.assignees : assignees // ignore: cast_nullable_to_non_nullable
as List<Assignee>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,readBy: null == readBy ? _self.readBy : readBy // ignore: cast_nullable_to_non_nullable
as int,totalReaders: null == totalReaders ? _self.totalReaders : totalReaders // ignore: cast_nullable_to_non_nullable
as int,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,isConfirmer: null == isConfirmer ? _self.isConfirmer : isConfirmer // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of Memo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemoLineCopyWith<$Res>? get line {
    if (_self.line == null) {
    return null;
  }

  return $MemoLineCopyWith<$Res>(_self.line!, (value) {
    return _then(_self.copyWith(line: value));
  });
}/// Create a copy of Memo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserRefCopyWith<$Res> get author {
  
  return $UserRefCopyWith<$Res>(_self.author, (value) {
    return _then(_self.copyWith(author: value));
  });
}
}


/// Adds pattern-matching-related methods to [Memo].
extension MemoPatterns on Memo {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Memo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Memo() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Memo value)  $default,){
final _that = this;
switch (_that) {
case _Memo():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Memo value)?  $default,){
final _that = this;
switch (_that) {
case _Memo() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String? content,  MemoLine? line,  UserRef author,  List<Assignee> assignees,  DateTime createdAt,  int readBy,  int totalReaders,  bool isRead,  bool isConfirmer)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Memo() when $default != null:
return $default(_that.id,_that.title,_that.content,_that.line,_that.author,_that.assignees,_that.createdAt,_that.readBy,_that.totalReaders,_that.isRead,_that.isConfirmer);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String? content,  MemoLine? line,  UserRef author,  List<Assignee> assignees,  DateTime createdAt,  int readBy,  int totalReaders,  bool isRead,  bool isConfirmer)  $default,) {final _that = this;
switch (_that) {
case _Memo():
return $default(_that.id,_that.title,_that.content,_that.line,_that.author,_that.assignees,_that.createdAt,_that.readBy,_that.totalReaders,_that.isRead,_that.isConfirmer);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String? content,  MemoLine? line,  UserRef author,  List<Assignee> assignees,  DateTime createdAt,  int readBy,  int totalReaders,  bool isRead,  bool isConfirmer)?  $default,) {final _that = this;
switch (_that) {
case _Memo() when $default != null:
return $default(_that.id,_that.title,_that.content,_that.line,_that.author,_that.assignees,_that.createdAt,_that.readBy,_that.totalReaders,_that.isRead,_that.isConfirmer);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Memo implements Memo {
  const _Memo({required this.id, required this.title, this.content, this.line, required this.author, final  List<Assignee> assignees = const <Assignee>[], required this.createdAt, this.readBy = 0, this.totalReaders = 0, this.isRead = false, this.isConfirmer = false}): _assignees = assignees;
  factory _Memo.fromJson(Map<String, dynamic> json) => _$MemoFromJson(json);

@override final  String id;
@override final  String title;
@override final  String? content;
@override final  MemoLine? line;
@override final  UserRef author;
 final  List<Assignee> _assignees;
@override@JsonKey() List<Assignee> get assignees {
  if (_assignees is EqualUnmodifiableListView) return _assignees;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_assignees);
}

@override final  DateTime createdAt;
@override@JsonKey() final  int readBy;
// 읽은 확인자 수 (N)
@override@JsonKey() final  int totalReaders;
// 확인자 수 (M)
@override@JsonKey() final  bool isRead;
// 내가 읽었는지
@override@JsonKey() final  bool isConfirmer;

/// Create a copy of Memo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MemoCopyWith<_Memo> get copyWith => __$MemoCopyWithImpl<_Memo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MemoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Memo&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.content, content) || other.content == content)&&(identical(other.line, line) || other.line == line)&&(identical(other.author, author) || other.author == author)&&const DeepCollectionEquality().equals(other._assignees, _assignees)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.readBy, readBy) || other.readBy == readBy)&&(identical(other.totalReaders, totalReaders) || other.totalReaders == totalReaders)&&(identical(other.isRead, isRead) || other.isRead == isRead)&&(identical(other.isConfirmer, isConfirmer) || other.isConfirmer == isConfirmer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,content,line,author,const DeepCollectionEquality().hash(_assignees),createdAt,readBy,totalReaders,isRead,isConfirmer);

@override
String toString() {
  return 'Memo(id: $id, title: $title, content: $content, line: $line, author: $author, assignees: $assignees, createdAt: $createdAt, readBy: $readBy, totalReaders: $totalReaders, isRead: $isRead, isConfirmer: $isConfirmer)';
}


}

/// @nodoc
abstract mixin class _$MemoCopyWith<$Res> implements $MemoCopyWith<$Res> {
  factory _$MemoCopyWith(_Memo value, $Res Function(_Memo) _then) = __$MemoCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String? content, MemoLine? line, UserRef author, List<Assignee> assignees, DateTime createdAt, int readBy, int totalReaders, bool isRead, bool isConfirmer
});


@override $MemoLineCopyWith<$Res>? get line;@override $UserRefCopyWith<$Res> get author;

}
/// @nodoc
class __$MemoCopyWithImpl<$Res>
    implements _$MemoCopyWith<$Res> {
  __$MemoCopyWithImpl(this._self, this._then);

  final _Memo _self;
  final $Res Function(_Memo) _then;

/// Create a copy of Memo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? content = freezed,Object? line = freezed,Object? author = null,Object? assignees = null,Object? createdAt = null,Object? readBy = null,Object? totalReaders = null,Object? isRead = null,Object? isConfirmer = null,}) {
  return _then(_Memo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,line: freezed == line ? _self.line : line // ignore: cast_nullable_to_non_nullable
as MemoLine?,author: null == author ? _self.author : author // ignore: cast_nullable_to_non_nullable
as UserRef,assignees: null == assignees ? _self._assignees : assignees // ignore: cast_nullable_to_non_nullable
as List<Assignee>,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,readBy: null == readBy ? _self.readBy : readBy // ignore: cast_nullable_to_non_nullable
as int,totalReaders: null == totalReaders ? _self.totalReaders : totalReaders // ignore: cast_nullable_to_non_nullable
as int,isRead: null == isRead ? _self.isRead : isRead // ignore: cast_nullable_to_non_nullable
as bool,isConfirmer: null == isConfirmer ? _self.isConfirmer : isConfirmer // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of Memo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MemoLineCopyWith<$Res>? get line {
    if (_self.line == null) {
    return null;
  }

  return $MemoLineCopyWith<$Res>(_self.line!, (value) {
    return _then(_self.copyWith(line: value));
  });
}/// Create a copy of Memo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserRefCopyWith<$Res> get author {
  
  return $UserRefCopyWith<$Res>(_self.author, (value) {
    return _then(_self.copyWith(author: value));
  });
}
}

// dart format on
