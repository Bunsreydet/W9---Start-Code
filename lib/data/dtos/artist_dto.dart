import 'package:w9_practice_firebase_part1/model/artists/artist.dart';

class ArtistDto {
  //static const String artistIdKey = 'artistId';
  static const String genreKey = 'genre';
  static const String imageUrlKey = 'imageUrl';
  static const String nameKey = 'name';

  static Artist fromJson(String id, Map<String, dynamic> json) {
    //assert(json[artistIdKey] is String);
    // assert(json[genreKey] is String);
    // assert(json[imageUrlKey] is String);
    // assert(json[nameKey] is String);

    return Artist(
      artistId: id,
      genre: json[genreKey],
      imageUrl: Uri.parse(json[imageUrlKey]),
      name: json[nameKey],
    );
  }

  Map<String, dynamic> toJson(Artist artist) {
    return {
      //artistIdKey: artist.artistId,
      genreKey: artist.genre,
      imageUrlKey: artist.imageUrl,
      nameKey: artist.name,
    };
  }
}
