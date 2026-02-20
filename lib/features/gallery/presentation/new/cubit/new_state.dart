part of 'new_cubit.dart';

enum NewStatus { loading, success, empty, noInternet, error}

class NewState extends Equatable {
  final List<Photo> photos;
  final NewStatus status;
  final bool isLoadingMore;
  final bool hasReachedMax;
  final int page;
  final String? errorMessage;
  const NewState({
    this.photos = const [],
    this.status = NewStatus.loading,
    this.isLoadingMore = false,
    this.hasReachedMax = false,
    this.page = 1, this.errorMessage,
  });

  NewState copyWith({
    List<Photo>? photos,
    NewStatus? status,
    bool? isLoadingMore,
    bool? hasReachedMax,
    int? page,
    String? errorMessage,
  }) {
    return NewState(
      photos: photos ?? this.photos,
      status: status ?? this.status,
      isLoadingMore:
          isLoadingMore ?? this.isLoadingMore,
      hasReachedMax:
          hasReachedMax ?? this.hasReachedMax,
      page: page ?? this.page,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object> get props => [
    photos,
    status,
    isLoadingMore,
    hasReachedMax,
    page,
  ];
}

