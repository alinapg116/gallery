import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gallery/core/auth/auth_service.dart';
import 'package:gallery/features/gallery/data/repository/photo_repository.dart';
import 'package:gallery/features/gallery/presentation/detail/cubit/detail_cubit.dart';

class DetailPage extends StatelessWidget {
  final int photoId;

  const DetailPage({super.key, required this.photoId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          DetailCubit(context.read<PhotoRepository>())
            ..load(photoId),
      child: const _DetailView(),
    );
  }
}

class _DetailView extends StatelessWidget {
  const _DetailView();

  @override
  Widget build(BuildContext context) {
    final token = context.read<AuthService>().token;

    return Scaffold(
      appBar: AppBar(),
      body: BlocBuilder<DetailCubit, DetailState>(
        builder: (context, state) {
          if (state.status == DetailStatus.loading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state.status == DetailStatus.error) {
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
                          'Something went wrong',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context
                            .read<DetailCubit>()
                            .load(
                              state.photo?.id ?? 0,
                            );
                      },
                      child: const Text("Retry"),
                    ),
                  ],
                ),
              ),
            );
          }

          final photo = state.photo;

          if (photo == null) {
            return const SizedBox();
          }

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 240,
                  width: double.infinity,
                  child: CachedNetworkImage(
                    imageUrl:
                        'https://gallery.prod2.webant.ru/get_file/${photo.imagePath}',
                    httpHeaders: {
                      'Authorization': 'Bearer $token',
                    },
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 16),

                if (photo.name != null &&
                    photo.name!.isNotEmpty)
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(
                          horizontal: 16,
                        ),
                    child: Text(
                      photo.name!,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),

                if (photo.description != null &&
                    photo.description!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 14,
                      right: 16,
                      left: 16,
                    ),
                    child: Text(
                      photo.description!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
