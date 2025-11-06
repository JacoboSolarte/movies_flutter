import 'models.dart';

// Utilizamos imágenes de Picsum para evitar depender de APIs externas.
const _avatars = [
  'https://picsum.photos/seed/actor1/200',
  'https://picsum.photos/seed/actor2/200',
  'https://picsum.photos/seed/actor3/200',
  'https://picsum.photos/seed/actor4/200',
  'https://picsum.photos/seed/actor5/200',
];

final List<Movie> kMovies = [
  Movie(
    id: 'her',
    title: 'Her',
    year: 2013,
    durationMinutes: 126,
    director: 'Spike Jonze',
    genres: ['Drama', 'Romance', 'Sci‑Fi'],
    rating: 4.5,
    posterUrl: 'https://picsum.photos/seed/her-poster/500/700',
    backdropUrl: 'https://picsum.photos/seed/her-backdrop/900/1200',
    imdbUrl: 'https://www.imdb.com/title/tt1798709/',
    plot:
        'En un futuro cercano, un escritor solitario desarrolla una relación con un sistema operativo diseñado para satisfacer todas sus necesidades.',
    cast: [
      CastMember(name: 'Joaquin Phoenix', avatarUrl: _avatars[0]),
      CastMember(name: 'Scarlett Johansson', avatarUrl: _avatars[1]),
      CastMember(name: 'Rooney Mara', avatarUrl: _avatars[2]),
      CastMember(name: 'Amy Adams', avatarUrl: _avatars[3]),
      CastMember(name: 'Chris Pratt', avatarUrl: _avatars[4]),
    ],
    trailers: const [
      TrailerInfo(
        title: 'Official Trailer',
        thumbnailUrl: 'https://picsum.photos/seed/her-trailer/300/170',
        videoUrl: 'https://www.youtube.com/watch?v=ne6p6MfLBxc',
      ),
      TrailerInfo(
        title: 'Featurette',
        thumbnailUrl: 'https://picsum.photos/seed/her-featurette/300/170',
        videoUrl: 'https://www.youtube.com/watch?v=WK4mpmZNg8M',
      ),
    ],
    availableDays: [15, 16, 17, 18],
  ),
  Movie(
    id: 'irishman',
    title: 'The Irishman',
    year: 2019,
    durationMinutes: 209,
    director: 'Martin Scorsese',
    genres: ['Crime', 'Drama'],
    rating: 4.2,
    posterUrl: 'https://picsum.photos/seed/irishman-poster/500/700',
    backdropUrl: 'https://picsum.photos/seed/irishman-backdrop/900/1200',
    imdbUrl: 'https://www.imdb.com/title/tt1302006/',
    plot:
        'Un asesino a sueldo recuerda su participación en hechos clave del crimen organizado y su relación con Jimmy Hoffa.',
    cast: [
      CastMember(name: 'Robert De Niro', avatarUrl: _avatars[0]),
      CastMember(name: 'Al Pacino', avatarUrl: _avatars[1]),
      CastMember(name: 'Joe Pesci', avatarUrl: _avatars[2]),
    ],
    trailers: const [
      TrailerInfo(
        title: 'Teaser',
        thumbnailUrl: 'https://picsum.photos/seed/irishman-teaser/300/170',
        videoUrl: 'https://www.youtube.com/watch?v=WHXxVmeGQUc',
      ),
    ],
    availableDays: [16, 17],
  ),
  Movie(
    id: 'robot-dreams',
    title: 'Robot Dreams',
    year: 2023,
    durationMinutes: 102,
    director: 'Pablo Berger',
    genres: ['Animation', 'Drama'],
    rating: 4.0,
    posterUrl: 'https://picsum.photos/seed/robot-poster/500/700',
    backdropUrl: 'https://picsum.photos/seed/robot-backdrop/900/1200',
    imdbUrl: 'https://www.imdb.com/title/tt21806856/',
    plot:
        'Un perro solitario compra un robot para tener compañía. Su amistad pondrá a prueba sus emociones.',
    cast: [
      CastMember(name: 'Dog', avatarUrl: _avatars[3]),
      CastMember(name: 'Robot', avatarUrl: _avatars[4]),
    ],
    trailers: const [
      TrailerInfo(
        title: 'Trailer',
        thumbnailUrl: 'https://picsum.photos/seed/robot-trailer/300/170',
        videoUrl: 'https://www.youtube.com/watch?v=GzH2N1ZYQyo',
      ),
    ],
    availableDays: [18],
  ),
];