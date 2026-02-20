import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gallery/core/auth/auth_service.dart';
import 'package:gallery/features/gallery/data/repository/photo_repository.dart';
import 'package:gallery/features/gallery/presentation/popular/cubit/popular_cubit.dart';

class PopularPage extends StatelessWidget {
  const PopularPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          PopularCubit(context.read<PhotoRepository>())
            ..loadInitial(),
      child: _PopularView(),
    );
  }
}

class _PopularView extends StatefulWidget {
  const _PopularView();

  @override
  State<_PopularView> createState() =>
      __PopularViewState();
}

class __PopularViewState extends State<_PopularView> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PopularCubit, PopularState>(
      builder: (context, state) {
        switch (state.status) {
          case PopularStatus.error:
            return Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                ),
                child: Column(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children: [
                    Text(
                      state.errorMessage ??
                          "Something went wrong",
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context
                            .read<PopularCubit>()
                            .loadInitial();
                      },
                      child: const Text("Retry"),
                    ),
                  ],
                ),
              ),
            );
          case PopularStatus.loading:
            return Center(
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    strokeWidth: 1,
                    color: Color(0xFFB3B3B3),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Loading...',
                    style: TextStyle(
                      color: Color(0xFFB3B3B3),
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            );
          case PopularStatus.empty:
            return RefreshIndicator(
              onRefresh: () async {
                await context
                    .read<PopularCubit>()
                    .refresh();
              },
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return ListView(
                    physics: const BouncingScrollPhysics(
                      parent:
                          AlwaysScrollableScrollPhysics(),
                    ),
                    children: [
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment:
                                MainAxisAlignment.center,
                            children: [
                              Stack(
                                alignment:
                                    Alignment.center,
                                children: [
                                  Image.asset(
                                    'assets/images/logo.png',
                                    width: 74,
                                    height: 78,
                                    color: Color(
                                      0xFFEEEEEF,
                                    ),
                                    colorBlendMode:
                                        BlendMode.srcIn,
                                  ),
                                  Positioned(
                                    top: 29,
                                    left: 27,
                                    child: Icon(
                                      Icons.close,
                                      size: 36,
                                      color: Color(
                                        0xFFEEEEEF,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Sorry!',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight:
                                      FontWeight.w400,
                                  color: Color(
                                    0xFFB3B3B3,
                                  ),
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'There is no pictures. \nPleace come back later.',
                                textAlign:
                                    TextAlign.center,
                                style: TextStyle(
                                  fontWeight:
                                      FontWeight.w400,
                                  fontSize: 12,
                                  color: Color(
                                    0xFFB3B3B3,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            );
          case PopularStatus.noInternet:
            return Center(
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(
                        'assets/images/logo.png',
                        width: 74,
                        height: 78,
                        color: Color(0xFFEEEEEF),
                        colorBlendMode:
                            BlendMode.srcIn,
                      ),
                      Positioned(
                        top: 29,
                        left: 27,
                        child: Icon(
                          Icons.close,
                          size: 36,
                          color: Color(0xFFEEEEEF),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Sorry!',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFFB3B3B3),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'No internet connection',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                      color: Color(0xFFB3B3B3),
                    ),
                  ),
                ],
              ),
            );
          case PopularStatus.success:
            return _ContentView();
        }
      },
    );
  }
}

class _ContentView extends StatelessWidget {
  const _ContentView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PopularCubit, PopularState>(
      builder: (context, state) {
        final photos = state.photos;
        return Padding(
          padding: const EdgeInsets.all(16),
          child: RefreshIndicator(
            onRefresh: () async {
              await context
                  .read<PopularCubit>()
                  .refresh();
            },
            child: GridView.builder(
              physics: BouncingScrollPhysics(
                parent:
                    AlwaysScrollableScrollPhysics(),
              ),
              itemCount:
                  photos.length +
                  (state.hasReachedMax ? 0 : 1),
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    childAspectRatio: 1,
                  ),
              itemBuilder: (context, index) {
                if (index >= photos.length) {
                  context
                      .read<PopularCubit>()
                      .loadMore();
                  return const Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 1,
                      color: Color(0xFFB3B3B3),
                    ),
                  );
                }

                final photo = photos[index];

                return ClipRRect(
                  borderRadius: BorderRadius.circular(
                    10,
                  ),
                  child: CachedNetworkImage(
                    imageUrl:
                        'https://gallery.prod2.webant.ru/get_file/${photo.imagePath}',
                    httpHeaders: {
                      'Authorization':
                          'Bearer ${context.read<AuthService>().token}',
                    },
                    fit: BoxFit.cover,
                    placeholder: (context, url) =>
                        const Center(
                          child:
                              CircularProgressIndicator(
                                strokeWidth: 1,
                                color: Color(
                                  0xFFB3B3B3,
                                ),
                              ),
                        ),

                    errorWidget:
                        (context, url, error) =>
                            const Icon(Icons.error),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
