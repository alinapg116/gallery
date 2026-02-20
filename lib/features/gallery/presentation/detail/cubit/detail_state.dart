part of 'detail_cubit.dart';

enum DetailStatus { initial, loading, success, error }

class DetailState extends Equatable {
  final DetailStatus status;
  final Photo? photo;
  final String? errorMessage;

  const DetailState({
    this.status = DetailStatus.initial,
    this.photo,
    this.errorMessage,
  });

  DetailState copyWith({
    DetailStatus? status,
    Photo? photo,
    String? errorMessage,
  }) {
    return DetailState(
      status: status ?? this.status,
      photo: photo ?? this.photo,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    photo,
    errorMessage,
  ];
}
