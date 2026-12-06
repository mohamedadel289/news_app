import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/sources/date/repository/sources_repository.dart';
import 'package:news/sources/viewmodel/sources_states.dart';

enum SourcesViewModelState { initial, loading, success, error }

class SourcesViewModel extends Cubit<SourcesStates> {
  final SourcesRepository repositery;
  SourcesViewModel(this.repositery) : super(SourcesInitial());
  Future<void> getSources(String categoryId) async {
    emit(SourcesLoading());
    try {
      final sources = await repositery.getSources(categoryId);
      emit(SourcesSuccess(sources));
    } catch (error) {
      emit(SourcesError(error.toString()));
    }
  }
}
