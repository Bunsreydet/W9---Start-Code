import 'package:flutter/material.dart';
import 'package:w9_practice_firebase_part1/data/repositories/artists/artist_repository.dart';
import 'package:w9_practice_firebase_part1/model/artists/artist.dart';
import 'package:w9_practice_firebase_part1/ui/utils/async_value.dart';

class ArtistViewModel extends ChangeNotifier {
  final ArtistRepository artistRepository;

  AsyncValue<List<Artist>> artistsValue = AsyncValue.loading();

  ArtistViewModel({required this.artistRepository}) {
    _int();
  }

  void _int() async {
    fetchArtists();
  }

  void fetchArtists() async {
    artistsValue = AsyncValue.loading();
    notifyListeners();

    try {
      List<Artist> artists = await artistRepository.fetchArtists();
      artistsValue = AsyncValue.success(artists);
    } catch (e) {
      print(e);
      artistsValue = AsyncValue.error(e);
    }
    notifyListeners();
  }
}
