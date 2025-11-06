import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/providers/current_song_notifier.dart';
import 'package:frontend/core/theme/app_pallette.dart';
import 'package:frontend/core/widgets/loader.dart';
import 'package:frontend/features/home/view/pages/upload_song_page.dart';
import 'package:frontend/features/home/viewmodels/home_viewmodel.dart';

class LibraryPage extends ConsumerWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favSongsAsync = ref.watch(getFavSongsProvider);

    return favSongsAsync.when(
      loading: () => const Loader(),
      error: (error, _) => Center(
        child: Text(
          error.toString(),
          style: const TextStyle(color: Colors.white),
        ),
      ),
      data: (data) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Favorite Songs",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Pallete.whiteColor,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "Your liked tracks",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Pallete.subtitleText,
                      ),
                    ),
                  ],
                ),
              ),
            ),

           
            Expanded(
              child: ListView.builder(
                itemCount: data.length + 1,
                itemBuilder: (context, index) {
                  if (index == data.length) {
                    
                    return ListTile(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const UploadSong(),
                          ),
                        );
                      },
                      leading: const CircleAvatar(
                        radius: 35,
                        backgroundColor: Pallete.backgroundColor,
                        child: Icon(
                          CupertinoIcons.plus,
                          color: Pallete.whiteColor,
                        ),
                      ),
                      title: const Text(
                        'Upload New Song',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Pallete.whiteColor,
                        ),
                      ),
                    );
                  }

                  final song = data[index];

                  
                  return ListTile(
                    onTap: () {
                      ref.read(currentSongProvider.notifier).songUpdate(song);
                    },
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(song.thumbnail_url),
                      radius: 35,
                      backgroundColor: Pallete.backgroundColor,
                    ),
                    title: Text(
                      song.song_name,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Pallete.whiteColor,
                      ),
                    ),
                    subtitle: Text(
                      song.artist,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Pallete.subtitleText,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
