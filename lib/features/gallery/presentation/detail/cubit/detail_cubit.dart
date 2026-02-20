import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:gallery/features/gallery/data/model/photo_model.dart';
import 'package:gallery/features/gallery/data/repository/photo_repository.dart';

part 'detail_state.dart';

class DetailCubit extends Cubit<DetailState> {
  final PhotoRepository repository;

  DetailCubit(this.repository)
    : super(const DetailState());

  Future<void> load(int id) async {
    emit(
      state.copyWith(
        status: DetailStatus.loading,
        errorMessage: null,
      ),
    );

    try {
      final photo = await repository.getPhotoById(id);

      if (isClosed) return;

      emit(
        state.copyWith(
          status: DetailStatus.success,
          photo: photo,
        ),
      );
    } catch (e) {
      if (isClosed) return;

      final message = e.toString().replaceFirst(
        "Exception: ",
        "",
      );

      emit(
        state.copyWith(
          status: DetailStatus.error,
          errorMessage: message,
        ),
      );
    }
  }
}
