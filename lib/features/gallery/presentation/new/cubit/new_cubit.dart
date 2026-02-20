import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:gallery/features/gallery/data/model/photo_model.dart';
import 'package:gallery/features/gallery/data/repository/photo_repository.dart';

part 'new_state.dart';

class NewCubit extends Cubit<NewState> {
  final PhotoRepository repository;

  NewCubit(this.repository) : super(const NewState());

  Future<void> loadInitial() async {
    emit(
      state.copyWith(
        status: NewStatus.loading,
        page: 1,
        errorMessage: null,
        hasReachedMax: false,
      ),
    );

    try {
      final photos = await repository.getPhotos(
        page: 1,
        itemsPerPage: 10,
        isPopular: false,
      );

      if (isClosed) return;

      if (photos.isEmpty) {
        emit(
          state.copyWith(
            status: NewStatus.empty,
            photos: [],
          ),
        );
      } else {
        emit(
          state.copyWith(
            status: NewStatus.success,
            photos: photos,
            hasReachedMax: photos.length < 10,
          ),
        );
      }
    } catch (e) {
      if (isClosed) return;

      emit(
        state.copyWith(
          status: NewStatus.error,
          errorMessage: e.toString().replaceFirst(
            "Exception: ",
            "",
          ),
        ),
      );
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || state.hasReachedMax) {
      return;
    }

    try {
      emit(state.copyWith(isLoadingMore: true));

      final nextPage = state.page + 1;

      final photos = await repository.getPhotos(
        page: nextPage,
        itemsPerPage: 10,
        isPopular: false,
      );

      if (isClosed) return;

      emit(
        state.copyWith(
          photos: [...state.photos, ...photos],
          isLoadingMore: false,
          hasReachedMax: photos.length < 10,
          page: nextPage,
        ),
      );
    } catch (e) {
      if (isClosed) return;

      emit(
        state.copyWith(
          isLoadingMore: false,
          status: NewStatus.error,
          errorMessage: e.toString().replaceFirst(
            "Exception: ",
            "",
          ),
        ),
      );
    }
  }

  Future<void> refresh() async {
    await loadInitial();
  }
}
