part of 'popular_cubit.dart';

enum PopularStatus { loading, success, empty, noInternet, error }

class PopularState extends Equatable {
  final List<Photo> photos;
  final PopularStatus status;
  final bool isLoadingMore;
  final bool hasReachedMax;
  final int page;
  final String? errorMessage;
  const PopularState({
    this.photos = const [],
    this.status = PopularStatus.loading,
    this.isLoadingMore = false,
    this.hasReachedMax = false,
    this.page = 1, this.errorMessage,
  });

  PopularState copyWith({
    List<Photo>? photos,
    PopularStatus? status,
    bool? isLoadingMore,
    bool? hasReachedMax,
    int? page,
    String? errorMessage,
  }) {
    return PopularState(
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
