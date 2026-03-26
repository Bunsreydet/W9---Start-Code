class Artist {
  final String artistId;
  final String genre;
  final Uri imageUrl;
  final String name;

  Artist({required this.artistId, required this.name, required this.imageUrl, required this.genre});

  @override
  String toString() {
    return 'Artist(genre: $genre,image: $imageUrl, artistId: $artistId, name: $name)';
  }
}
