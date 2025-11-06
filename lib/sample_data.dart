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
  // Nuevas películas para cubrir más días y variedad
  Movie(
    id: 'inception',
    title: 'Inception',
    year: 2010,
    durationMinutes: 148,
    director: 'Christopher Nolan',
    genres: ['Sci‑Fi', 'Action'],
    rating: 4.6,
    posterUrl: 'https://picsum.photos/seed/inception-poster/500/700',
    backdropUrl: 'https://picsum.photos/seed/inception-backdrop/900/1200',
    imdbUrl: 'https://www.imdb.com/title/tt1375666/',
    plot:
        'Un ladrón que roba secretos corporativos mediante el uso de tecnología de sueños es contratado para implantar una idea en la mente de un CEO.',
    cast: [
      CastMember(name: 'Leonardo DiCaprio', avatarUrl: _avatars[0]),
      CastMember(name: 'Joseph Gordon‑Levitt', avatarUrl: _avatars[1]),
      CastMember(name: 'Elliot Page', avatarUrl: _avatars[2]),
    ],
    trailers: const [
      TrailerInfo(
        title: 'Official Trailer',
        thumbnailUrl: 'https://picsum.photos/seed/inception-trailer/300/170',
        videoUrl: 'https://www.youtube.com/watch?v=YoHD9XEInc0',
      ),
    ],
    availableDays: [15],
  ),
  Movie(
    id: 'la-la-land',
    title: 'La La Land',
    year: 2016,
    durationMinutes: 128,
    director: 'Damien Chazelle',
    genres: ['Drama', 'Romance', 'Musical'],
    rating: 4.3,
    posterUrl: 'https://picsum.photos/seed/lalaland-poster/500/700',
    backdropUrl: 'https://picsum.photos/seed/lalaland-backdrop/900/1200',
    imdbUrl: 'https://www.imdb.com/title/tt3783958/',
    plot:
        'Una actriz y un pianista de jazz se enamoran mientras persiguen sus sueños en Los Ángeles.',
    cast: [
      CastMember(name: 'Emma Stone', avatarUrl: _avatars[3]),
      CastMember(name: 'Ryan Gosling', avatarUrl: _avatars[4]),
    ],
    trailers: const [
      TrailerInfo(
        title: 'Trailer',
        thumbnailUrl: 'https://picsum.photos/seed/lalaland-trailer/300/170',
        videoUrl: 'https://www.youtube.com/watch?v=0pdq0FzSRwI',
      ),
    ],
    availableDays: [15],
  ),
  Movie(
    id: 'dark-knight',
    title: 'The Dark Knight',
    year: 2008,
    durationMinutes: 152,
    director: 'Christopher Nolan',
    genres: ['Action', 'Crime'],
    rating: 4.8,
    posterUrl: 'https://picsum.photos/seed/darkknight-poster/500/700',
    backdropUrl: 'https://picsum.photos/seed/darkknight-backdrop/900/1200',
    imdbUrl: 'https://www.imdb.com/title/tt0468569/',
    plot:
        'Batman enfrenta al Joker, un criminal que desata el caos en Gotham.',
    cast: [
      CastMember(name: 'Christian Bale', avatarUrl: _avatars[0]),
      CastMember(name: 'Heath Ledger', avatarUrl: _avatars[1]),
    ],
    trailers: const [
      TrailerInfo(
        title: 'Trailer',
        thumbnailUrl: 'https://picsum.photos/seed/darkknight-trailer/300/170',
        videoUrl: 'https://www.youtube.com/watch?v=EXeTwQWrcwY',
      ),
    ],
    availableDays: [16],
  ),
  Movie(
    id: 'interstellar',
    title: 'Interstellar',
    year: 2014,
    durationMinutes: 169,
    director: 'Christopher Nolan',
    genres: ['Sci‑Fi', 'Adventure'],
    rating: 4.7,
    posterUrl: 'https://picsum.photos/seed/interstellar-poster/500/700',
    backdropUrl: 'https://picsum.photos/seed/interstellar-backdrop/900/1200',
    imdbUrl: 'https://www.imdb.com/title/tt0816692/',
    plot:
        'Un grupo de exploradores viaja a través de un agujero de gusano en el espacio para asegurar el futuro de la humanidad.',
    cast: [
      CastMember(name: 'Matthew McConaughey', avatarUrl: _avatars[2]),
      CastMember(name: 'Anne Hathaway', avatarUrl: _avatars[3]),
    ],
    trailers: const [
      TrailerInfo(
        title: 'Trailer',
        thumbnailUrl: 'https://picsum.photos/seed/interstellar-trailer/300/170',
        videoUrl: 'https://www.youtube.com/watch?v=zSWdZVtXT7E',
      ),
    ],
    availableDays: [16],
  ),
  Movie(
    id: 'parasite',
    title: 'Parasite',
    year: 2019,
    durationMinutes: 132,
    director: 'Bong Joon‑ho',
    genres: ['Thriller', 'Drama'],
    rating: 4.6,
    posterUrl: 'https://picsum.photos/seed/parasite-poster/500/700',
    backdropUrl: 'https://picsum.photos/seed/parasite-backdrop/900/1200',
    imdbUrl: 'https://www.imdb.com/title/tt6751668/',
    plot:
        'Una familia pobre se infiltra en la vida de una familia rica con consecuencias inesperadas.',
    cast: [
      CastMember(name: 'Song Kang‑ho', avatarUrl: _avatars[4]),
      CastMember(name: 'Cho Yeo‑jeong', avatarUrl: _avatars[1]),
    ],
    trailers: const [
      TrailerInfo(
        title: 'Trailer',
        thumbnailUrl: 'https://picsum.photos/seed/parasite-trailer/300/170',
        videoUrl: 'https://www.youtube.com/watch?v=SEUXfv87Wpk',
      ),
    ],
    availableDays: [16],
  ),
  Movie(
    id: 'whiplash',
    title: 'Whiplash',
    year: 2014,
    durationMinutes: 106,
    director: 'Damien Chazelle',
    genres: ['Drama', 'Music'],
    rating: 4.5,
    posterUrl: 'https://picsum.photos/seed/whiplash-poster/500/700',
    backdropUrl: 'https://picsum.photos/seed/whiplash-backdrop/900/1200',
    imdbUrl: 'https://www.imdb.com/title/tt2582802/',
    plot:
        'Un joven baterista busca la perfección bajo la tutela de un instructor implacable.',
    cast: [
      CastMember(name: 'Miles Teller', avatarUrl: _avatars[0]),
      CastMember(name: 'J.K. Simmons', avatarUrl: _avatars[2]),
    ],
    trailers: const [
      TrailerInfo(
        title: 'Trailer',
        thumbnailUrl: 'https://picsum.photos/seed/whiplash-trailer/300/170',
        videoUrl: 'https://www.youtube.com/watch?v=7d_jQycdQGo',
      ),
    ],
    availableDays: [17],
  ),
  Movie(
    id: 'coco',
    title: 'Coco',
    year: 2017,
    durationMinutes: 105,
    director: 'Lee Unkrich',
    genres: ['Animation', 'Family'],
    rating: 4.4,
    posterUrl: 'https://picsum.photos/seed/coco-poster/500/700',
    backdropUrl: 'https://picsum.photos/seed/coco-backdrop/900/1200',
    imdbUrl: 'https://www.imdb.com/title/tt2380307/',
    plot:
        'Un niño viaja a la Tierra de los Muertos para descubrir el legado de su familia.',
    cast: [
      CastMember(name: 'Anthony Gonzalez', avatarUrl: _avatars[3]),
      CastMember(name: 'Gael García Bernal', avatarUrl: _avatars[4]),
    ],
    trailers: const [
      TrailerInfo(
        title: 'Trailer',
        thumbnailUrl: 'https://picsum.photos/seed/coco-trailer/300/170',
        videoUrl: 'https://www.youtube.com/watch?v=zNCz4mQzfEI',
      ),
    ],
    availableDays: [17],
  ),
  Movie(
    id: 'joker',
    title: 'Joker',
    year: 2019,
    durationMinutes: 122,
    director: 'Todd Phillips',
    genres: ['Crime', 'Drama'],
    rating: 4.3,
    posterUrl: 'https://picsum.photos/seed/joker-poster/500/700',
    backdropUrl: 'https://picsum.photos/seed/joker-backdrop/900/1200',
    imdbUrl: 'https://www.imdb.com/title/tt7286456/',
    plot:
        'La historia de origen de uno de los villanos más famosos de Gotham.',
    cast: [
      CastMember(name: 'Joaquin Phoenix', avatarUrl: _avatars[0]),
      CastMember(name: 'Zazie Beetz', avatarUrl: _avatars[1]),
    ],
    trailers: const [
      TrailerInfo(
        title: 'Trailer',
        thumbnailUrl: 'https://picsum.photos/seed/joker-trailer/300/170',
        videoUrl: 'https://www.youtube.com/watch?v=zAGVQLHvwOY',
      ),
    ],
    availableDays: [18],
  ),
  Movie(
    id: 'dune',
    title: 'Dune',
    year: 2021,
    durationMinutes: 155,
    director: 'Denis Villeneuve',
    genres: ['Adventure', 'Sci‑Fi'],
    rating: 4.2,
    posterUrl: 'https://picsum.photos/seed/dune-poster/500/700',
    backdropUrl: 'https://picsum.photos/seed/dune-backdrop/900/1200',
    imdbUrl: 'https://www.imdb.com/title/tt1160419/',
    plot:
        'El hijo de una familia noble debe proteger el recurso más valioso de la galaxia.',
    cast: [
      CastMember(name: 'Timothée Chalamet', avatarUrl: _avatars[2]),
      CastMember(name: 'Zendaya', avatarUrl: _avatars[3]),
    ],
    trailers: const [
      TrailerInfo(
        title: 'Trailer',
        thumbnailUrl: 'https://picsum.photos/seed/dune-trailer/300/170',
        videoUrl: 'https://www.youtube.com/watch?v=n9xhJrPXop4',
      ),
    ],
    availableDays: [19],
  ),
  Movie(
    id: 'arrival',
    title: 'Arrival',
    year: 2016,
    durationMinutes: 116,
    director: 'Denis Villeneuve',
    genres: ['Sci‑Fi', 'Drama'],
    rating: 4.3,
    posterUrl: 'https://picsum.photos/seed/arrival-poster/500/700',
    backdropUrl: 'https://picsum.photos/seed/arrival-backdrop/900/1200',
    imdbUrl: 'https://www.imdb.com/title/tt2543164/',
    plot:
        'Una lingüista es reclutada para comunicarse con extraterrestres que han llegado a la Tierra.',
    cast: [
      CastMember(name: 'Amy Adams', avatarUrl: _avatars[3]),
      CastMember(name: 'Jeremy Renner', avatarUrl: _avatars[4]),
    ],
    trailers: const [
      TrailerInfo(
        title: 'Trailer',
        thumbnailUrl: 'https://picsum.photos/seed/arrival-trailer/300/170',
        videoUrl: 'https://www.youtube.com/watch?v=tFMo3UJ4B4g',
      ),
    ],
    availableDays: [19],
  ),
  Movie(
    id: 'blade-runner-2049',
    title: 'Blade Runner 2049',
    year: 2017,
    durationMinutes: 164,
    director: 'Denis Villeneuve',
    genres: ['Sci‑Fi', 'Mystery'],
    rating: 4.2,
    posterUrl: 'https://picsum.photos/seed/br2049-poster/500/700',
    backdropUrl: 'https://picsum.photos/seed/br2049-backdrop/900/1200',
    imdbUrl: 'https://www.imdb.com/title/tt1856101/',
    plot:
        'Un joven blade runner descubre un secreto que podría sumir a la sociedad en el caos.',
    cast: [
      CastMember(name: 'Ryan Gosling', avatarUrl: _avatars[0]),
      CastMember(name: 'Harrison Ford', avatarUrl: _avatars[1]),
    ],
    trailers: const [
      TrailerInfo(
        title: 'Trailer',
        thumbnailUrl: 'https://picsum.photos/seed/br2049-trailer/300/170',
        videoUrl: 'https://www.youtube.com/watch?v=gCcx85zbxz4',
      ),
    ],
    availableDays: [20],
  ),
  Movie(
    id: 'pulp-fiction',
    title: 'Pulp Fiction',
    year: 1994,
    durationMinutes: 154,
    director: 'Quentin Tarantino',
    genres: ['Crime', 'Drama'],
    rating: 4.6,
    posterUrl: 'https://picsum.photos/seed/pulpfiction-poster/500/700',
    backdropUrl: 'https://picsum.photos/seed/pulpfiction-backdrop/900/1200',
    imdbUrl: 'https://www.imdb.com/title/tt0110912/',
    plot:
        'Historias entrelazadas de crimen y redención en Los Ángeles.',
    cast: [
      CastMember(name: 'John Travolta', avatarUrl: _avatars[2]),
      CastMember(name: 'Uma Thurman', avatarUrl: _avatars[3]),
    ],
    trailers: const [
      TrailerInfo(
        title: 'Trailer',
        thumbnailUrl: 'https://picsum.photos/seed/pulpfiction-trailer/300/170',
        videoUrl: 'https://www.youtube.com/watch?v=s7EdQ4FqbhY',
      ),
    ],
    availableDays: [21],
  ),
  Movie(
    id: 'titanic',
    title: 'Titanic',
    year: 1997,
    durationMinutes: 194,
    director: 'James Cameron',
    genres: ['Drama', 'Romance'],
    rating: 4.4,
    posterUrl: 'https://picsum.photos/seed/titanic-poster/500/700',
    backdropUrl: 'https://picsum.photos/seed/titanic-backdrop/900/1200',
    imdbUrl: 'https://www.imdb.com/title/tt0120338/',
    plot:
        'Una joven de la alta sociedad se enamora de un artista a bordo del Titanic.',
    cast: [
      CastMember(name: 'Kate Winslet', avatarUrl: _avatars[4]),
      CastMember(name: 'Leonardo DiCaprio', avatarUrl: _avatars[0]),
    ],
    trailers: const [
      TrailerInfo(
        title: 'Trailer',
        thumbnailUrl: 'https://picsum.photos/seed/titanic-trailer/300/170',
        videoUrl: 'https://www.youtube.com/watch?v=JNwNXF9Y6kY',
      ),
    ],
    availableDays: [21],
  ),
];