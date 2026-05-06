import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:netflix_app/bloc/bloc/get_languages_model_bloc.dart';
import 'package:netflix_app/bloc/get_search_model_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

class Screen1 extends StatefulWidget {
  const Screen1({super.key});

  @override
  State<Screen1> createState() => _Screen1State();
}

class _Screen1State extends State<Screen1> {
  var selectedMovie;
  String selectedLanguage = "en";

  Future<void> openNetflix() async {
    final Uri url = Uri.parse("https://www.netflix.com");

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception("Could not launch Netflix");
    }
  }

  @override
  void initState() {
    super.initState();

    context.read<GetSearchModelBloc>().add(
          FetchGetSearchEvent(language: "en"),
        );

    context.read<GetLanguagesModelBloc>().add(
          FetchGetLanguagesEvent(),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0F0F0F),
        elevation: 0,
        title: Image.asset(
          "images/BrandAssets_Logos_01-Wordmark.jpg",
          height: 40,
        ),
        actions: [
          BlocBuilder<GetLanguagesModelBloc, GetLanguagesModelState>(
            builder: (context, state) {
              if (state is GetlanguagesmodelLoaded) {
                final languages = state.getLanguagesModel;

                return PopupMenuButton<String>(
                  icon: const Icon(Icons.language, color: Colors.white),
                  onSelected: (value) {
                    setState(() {
                      selectedLanguage = value;
                    });

                    context.read<GetSearchModelBloc>().add(
                          FetchGetSearchEvent(language: value),
                        );
                  },
                  itemBuilder: (context) {
                    return languages.map((lang) {
                      return PopupMenuItem<String>(
                        value: lang.code,
                        child: Text(lang.name),
                      );
                    }).toList();
                  },
                );
              }

              return const Icon(Icons.language, color: Colors.white);
            },
          ),
          const SizedBox(width: 10),
        ],
      ),

      body: BlocBuilder<GetSearchModelBloc, GetSearchModelState>(
        builder: (context, state) {
          print("STATE: $state");

          /// 🔄 Loading
          if (state is GetSearchModelLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.red),
            );
          }

          /// ✅ Loaded
          if (state is GetSearchModelLoaded) {
            final model = state.getSearchModel;

            if (model.titles.isEmpty) {
              return const Center(
                child: Text(
                  "No Data",
                  style: TextStyle(color: Colors.white),
                ),
              );
            }

            final banner = selectedMovie ?? model.titles.first;
            final jaw = banner.jawSummary;

            final bgImage = jaw?.backgroundImage?.url ?? "";

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// 🎬 Banner
                  Stack(
                    children: [
                      Container(
                        height: 450,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: bgImage.isNotEmpty
                                ? NetworkImage(bgImage)
                                : const NetworkImage(
                                    "https://via.placeholder.com/500x750",
                                  ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      Container(
                        height: 450,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withOpacity(0.2),
                              Colors.black.withOpacity(0.7),
                              Colors.black,
                            ],
                          ),
                        ),
                      ),

                      Positioned(
                        bottom: 40,
                        left: 20,
                        right: 20,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            /// 🎞 Title
                            Text(
                              jaw?.title ?? "No Title",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            /// 📖 Synopsis
                            Text(
                              jaw?.synopsis ?? "",
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),

                            const SizedBox(height: 20),

                            /// ▶ Buttons
                            Row(
                              children: [
                                ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                  ),
                                  onPressed: openNetflix,
                                  icon: const Icon(
                                    Icons.play_arrow,
                                    color: Colors.black,
                                  ),
                                  label: const Text(
                                    "Play",
                                    style: TextStyle(color: Colors.black),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.grey,
                                  ),
                                  onPressed: () {},
                                  icon: const Icon(Icons.add),
                                  label: const Text("My List"),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  /// 🎯 Trending
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      "Trending Now",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  /// 🎞 Grid
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    itemCount: model.titles.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                      childAspectRatio: 0.7,
                    ),
                    itemBuilder: (context, index) {
                      final movie = model.titles[index];
                      final image =
                          movie.jawSummary?.backgroundImage?.url ?? "";

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedMovie = movie;
                          });
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            image.isNotEmpty
                                ? image
                                : "https://via.placeholder.com/300x450",
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) =>
                                Container(color: Colors.grey[800]),
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            );
          }

          /// ❌ Error
          if (state is GetSearchModelError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.white),
              ),
            );
          }

          /// ⚠️ Fallback
          return const Center(
            child: Text(
              "Something went wrong",
              style: TextStyle(color: Colors.white),
            ),
          );
        },
      ),
    );
  }
}