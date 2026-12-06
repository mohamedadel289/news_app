import 'package:news/sources/date/models/source.dart';

abstract class SourcesStates {}

class SourcesInitial extends SourcesStates {}

class SourcesLoading extends SourcesStates {}

class SourcesSuccess extends SourcesStates {
  final List<Source> sources;
  SourcesSuccess(this.sources);
}

class SourcesError extends SourcesStates {
  final String error;
  SourcesError(this.error);
}
