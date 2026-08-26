import '../models/content_item.dart';
import '../models/episode.dart';
import '../models/movie.dart';
import '../models/category.dart';

class ComprehensiveData {
  ComprehensiveData._();

  static final List<ContentItem> trendingNow = [
    const ContentItem(
      id: 66735, title: 'Stranger Things', name: 'Stranger Things',
      overview: 'When a young boy disappears, his mother, a police chief and his friends must confront terrifying supernatural forces in order to get him back.',
      posterPath: '/49WJfeN0moxb9IPfGn8AIqMGskD.jpg',
      backdropPath: '/56v2KjBlYj3Ey2t4WDrYRAin39.jpg',
      voteAverage: 8.7, releaseDate: '2022-05-27', firstAirDate: '2022-05-27',
      mediaType: 'tv', popularity: 9999, voteCount: 17000, trailerId: 'b9EkMc79ZSU',
      contentType: ContentType.series, genres: ['Sci-Fi', 'Horror', 'Drama'],
      maturityRating: 'TV-14', numberOfSeasons: 4, numberOfEpisodes: 34,
      seasons: [
        SeasonInfo(seasonNumber: 1, name: 'Season 1', episodeCount: 8),
        SeasonInfo(seasonNumber: 2, name: 'Season 2', episodeCount: 9),
        SeasonInfo(seasonNumber: 3, name: 'Season 3', episodeCount: 8),
        SeasonInfo(seasonNumber: 4, name: 'Season 4', episodeCount: 9),
      ],
    ),
    const ContentItem(
      id: 93405, title: 'Squid Game', name: 'Squid Game',
      overview: 'Hundreds of cash-strapped players accept a strange invitation to compete in children\'s games for a tempting prize.',
      posterPath: '/dDlEmu3EZ0Pgg93K2SVNLCjCSvE.jpg',
      backdropPath: '/oaGvjB0DvdhXhOAuADfHb261ZHa.jpg',
      voteAverage: 7.8, releaseDate: '2021-09-17', firstAirDate: '2021-09-17',
      mediaType: 'tv', popularity: 9998, voteCount: 15000, trailerId: 'oqxAJKy0ii4',
      contentType: ContentType.series, genres: ['Action', 'Drama', 'Thriller'],
      maturityRating: 'TV-MA', numberOfSeasons: 2, numberOfEpisodes: 16,
      seasons: [
        SeasonInfo(seasonNumber: 1, name: 'Season 1', episodeCount: 9),
        SeasonInfo(seasonNumber: 2, name: 'Season 2', episodeCount: 7),
      ],
    ),
    const ContentItem(
      id: 76479, title: 'Wednesday', name: 'Wednesday',
      overview: 'Smart, sarcastic and a little dead inside, Wednesday Addams investigates a murder spree while making new friends at Nevermore Academy.',
      posterPath: '/9PFonBhy4cQy7Jz20NpMygczOkv.jpg',
      backdropPath: '/iHSwvRVNfFFFj8Kq27JjZYF5w5i.jpg',
      voteAverage: 8.1, releaseDate: '2022-11-23', firstAirDate: '2022-11-23',
      mediaType: 'tv', popularity: 9997, voteCount: 13000, trailerId: 'Di310WS8zLk',
      contentType: ContentType.series, genres: ['Comedy', 'Crime', 'Fantasy'],
      maturityRating: 'TV-14', numberOfSeasons: 1, numberOfEpisodes: 8,
      seasons: [SeasonInfo(seasonNumber: 1, name: 'Season 1', episodeCount: 8)],
    ),
    const ContentItem(
      id: 1399, title: 'Game of Thrones', name: 'Game of Thrones',
      overview: 'Seven noble families fight for control of the lands of Westeros, while an ancient enemy returns after being dormant for millennia.',
      posterPath: '/1XS1oqL89opfnbLl8WnZY1O1uJx.jpg',
      backdropPath: '/suopoADq0k8YZr4dQXcU6pToj6s.jpg',
      voteAverage: 8.4, releaseDate: '2011-04-17', firstAirDate: '2011-04-17',
      mediaType: 'tv', popularity: 9996, voteCount: 22000, trailerId: 'KPLWUO-uxP4',
      contentType: ContentType.series, genres: ['Action', 'Adventure', 'Drama'],
      maturityRating: 'TV-MA', numberOfSeasons: 8, numberOfEpisodes: 73,
    ),
    const ContentItem(
      id: 1396, title: 'Breaking Bad', name: 'Breaking Bad',
      overview: 'A high school chemistry teacher diagnosed with inoperable lung cancer turns to manufacturing and selling methamphetamine.',
      posterPath: '/ggFHVNu6YYI5L9pCfOacjizRGt.jpg',
      backdropPath: '/tsRy63Mu5cu8etL1X7ZLyf7UP1M.jpg',
      voteAverage: 9.5, releaseDate: '2008-01-20', firstAirDate: '2008-01-20',
      mediaType: 'tv', popularity: 9995, voteCount: 14000, trailerId: 'HhesaQQLuJ8',
      contentType: ContentType.series, genres: ['Action', 'Crime', 'Drama'],
      maturityRating: 'TV-MA', numberOfSeasons: 5, numberOfEpisodes: 62,
    ),
    const ContentItem(
      id: 63174, title: 'The Witcher', name: 'The Witcher',
      overview: 'Geralt of Rivia, a solitary monster hunter, struggles to find his place in a world where people often prove more wicked than beasts.',
      posterPath: '/7vjaCdMw15FEbXyLQTVa04URsPm.jpg',
      backdropPath: '/jBJWaqoSCiARWtfV0GlqHrcdiJq.jpg',
      voteAverage: 8.0, releaseDate: '2019-12-20', firstAirDate: '2019-12-20',
      mediaType: 'tv', popularity: 9994, voteCount: 11000, trailerId: 'ndl1W4ltMgM',
      contentType: ContentType.series, genres: ['Action', 'Adventure', 'Fantasy'],
      maturityRating: 'TV-MA', numberOfSeasons: 3, numberOfEpisodes: 24,
    ),
    const ContentItem(
      id: 84958, title: 'Loki', name: 'Loki',
      overview: 'The mercurial villain Loki resumes his role as the God of Mischief in a new series that takes place after the events of Avengers: Endgame.',
      posterPath: '/voHUmluYmKyleFkTu3lOXQGCw6M.jpg',
      backdropPath: '/kC7nB3KFDIJPuBqwjH1FPsX5p5.jpg',
      voteAverage: 8.2, releaseDate: '2021-06-09', firstAirDate: '2021-06-09',
      mediaType: 'tv', popularity: 9993, voteCount: 10000, trailerId: 'nSudN0AooT0',
      contentType: ContentType.series, genres: ['Sci-Fi', 'Fantasy', 'Action'],
      maturityRating: 'TV-14', numberOfSeasons: 2, numberOfEpisodes: 12,
    ),
    const ContentItem(
      id: 114461, title: 'The Acolyte', name: 'The Acolyte',
      overview: 'A former Padawan reunites with her Jedi Master to investigate a series of crimes but discovers the forces they confront are more sinister than they anticipated.',
      posterPath: '/gXMqB0c0hD8V0P9kViSbfpVzAaM.jpg',
      backdropPath: '/fQb1TjTc8BHC7v04AwF0V4Cd8dJ.jpg',
      voteAverage: 6.5, releaseDate: '2024-06-04', firstAirDate: '2024-06-04',
      mediaType: 'tv', popularity: 9992, voteCount: 2000, trailerId: 'xTv-44dXfcU',
      contentType: ContentType.series, genres: ['Sci-Fi', 'Action', 'Drama'],
      maturityRating: 'TV-14', numberOfSeasons: 1, numberOfEpisodes: 8,
    ),
    const ContentItem(
      id: 1398, title: 'Money Heist', name: 'Money Heist',
      overview: 'Eight thieves take hostages and lock themselves in the Royal Mint of Spain as a criminal mastermind manipulates the police.',
      posterPath: '/reEMJA1uzscCbkpeRJeTT2bjqUp.jpg',
      backdropPath: '/gFZriCkpJYsApPZEF3jhxL4yLzG.jpg',
      voteAverage: 8.3, releaseDate: '2017-05-02', firstAirDate: '2017-05-02',
      mediaType: 'tv', popularity: 9991, voteCount: 16000, trailerId: 'htGMgtrV8Bc',
      contentType: ContentType.series, genres: ['Action', 'Crime', 'Drama'],
      maturityRating: 'TV-MA', numberOfSeasons: 5, numberOfEpisodes: 41,
    ),
  ];

  static final List<ContentItem> popularMovies = [
    const ContentItem(
      id: 693134, title: 'Dune: Part Two', name: 'Dune: Part Two',
      overview: 'Follow the mythic journey of Paul Atreides as he unites with Chani and the Fremen while on a warpath of revenge against the conspirators who destroyed his family.',
      posterPath: '/czembW0Rk1Ke7lCJGahbOhdCuhV.jpg',
      backdropPath: '/xOMo8BRK7PfcJv9JCnx7s5hj0PX.jpg',
      voteAverage: 8.2, releaseDate: '2024-02-27', mediaType: 'movie',
      popularity: 8000, voteCount: 3000, trailerId: 'Way9Dexny3w',
      contentType: ContentType.movie, genres: ['Sci-Fi', 'Adventure', 'Action'],
      runtime: 166, director: 'Denis Villeneuve', maturityRating: 'PG-13',
      cast: 'Timothée Chalamet, Zendaya, Austin Butler, Florence Pugh',
    ),
    const ContentItem(
      id: 872585, title: 'Oppenheimer', name: 'Oppenheimer',
      overview: 'The story of American scientist J. Robert Oppenheimer and his role in the development of the atomic bomb.',
      posterPath: '/8Gxv8gSFCU0XGDykEGv7zR1n2ua.jpg',
      backdropPath: '/fm6KqXpk3M2HVveHwCrBSSBaO0V.jpg',
      voteAverage: 8.3, releaseDate: '2023-07-19', mediaType: 'movie',
      popularity: 7000, voteCount: 7000, trailerId: 'uYPbbksJxIg',
      contentType: ContentType.movie, genres: ['Drama', 'History'],
      runtime: 181, director: 'Christopher Nolan', maturityRating: 'R',
      cast: 'Cillian Murphy, Emily Blunt, Matt Damon, Robert Downey Jr.',
    ),
    const ContentItem(
      id: 823464, title: 'Godzilla x Kong: The New Empire', name: 'Godzilla x Kong: The New Empire',
      overview: 'Two ancient titans, Godzilla and Kong, join forces against a colossal undiscovered threat hidden within our world.',
      posterPath: '/z1p34vh7dEOnLDV4jC2GSjQ7Bb.jpg',
      backdropPath: '/qrGtVFxaD8c7et0hUt8aPCOmg0U.jpg',
      voteAverage: 7.0, releaseDate: '2024-03-29', mediaType: 'movie',
      popularity: 7500, voteCount: 2000, trailerId: 'lV1OOlGwExM',
      contentType: ContentType.movie, genres: ['Action', 'Sci-Fi', 'Adventure'],
      runtime: 115, director: 'Adam Wingard', maturityRating: 'PG-13',
    ),
    const ContentItem(
      id: 438631, title: 'Dune', name: 'Dune',
      overview: 'Paul Atreides, a brilliant and gifted young man born into a great destiny beyond his understanding, must travel to the most dangerous planet in the universe.',
      posterPath: '/d5NXSklXo0qyIYkgV94XAgMIckC.jpg',
      backdropPath: '/jYEW5xZkZk2WTrdbMGAPFuBqbDc.jpg',
      voteAverage: 7.8, releaseDate: '2021-09-15', mediaType: 'movie',
      popularity: 6500, voteCount: 9000, trailerId: '8g18jFHCLXk',
      contentType: ContentType.movie, genres: ['Sci-Fi', 'Adventure'],
      runtime: 155, director: 'Denis Villeneuve', maturityRating: 'PG-13',
    ),
    const ContentItem(
      id: 1011985, title: 'Kung Fu Panda 4', name: 'Kung Fu Panda 4',
      overview: 'Po must train a new warrior when he\'s chosen to become the Spiritual Leader of the Valley of Peace.',
      posterPath: '/kDp1vUBnMpe8ak4rjgl3cLELqjU.jpg',
      backdropPath: '/kYgQzzjNis5jJalYtIHgrom0gOx.jpg',
      voteAverage: 6.8, releaseDate: '2024-03-02', mediaType: 'movie',
      popularity: 6000, voteCount: 2500, trailerId: '_inKs4eeHiI',
      contentType: ContentType.movie, genres: ['Animation', 'Comedy', 'Family'],
      runtime: 94, director: 'Mike Mitchell', maturityRating: 'PG',
    ),
    const ContentItem(
      id: 786892, title: 'Furiosa: A Mad Max Saga', name: 'Furiosa: A Mad Max Saga',
      overview: 'The origin story of the renegade young Furiosa before she teamed up with Mad Max in the wasteland.',
      posterPath: '/iADOJ8Zymht2JPMoy3R7xceZprc.jpg',
      backdropPath: '/shrwC6U8Bkst9c9SnP8K1kFYJIT.jpg',
      voteAverage: 7.5, releaseDate: '2024-05-22', mediaType: 'movie',
      popularity: 5500, voteCount: 1500, trailerId: 'XJMuhwVlca4',
      contentType: ContentType.movie, genres: ['Action', 'Adventure', 'Sci-Fi'],
      runtime: 148, director: 'George Miller', maturityRating: 'R',
    ),
    const ContentItem(
      id: 346698, title: 'Barbie', name: 'Barbie',
      overview: 'Barbie and Ken are having the time of their lives in the colorful and seemingly perfect world of Barbie Land.',
      posterPath: '/iuFNMS8U5cb6xfzi51Dbkovj7vM.jpg',
      backdropPath: '/nHf61UzkfFno5X1ofIhugCPus2R.jpg',
      voteAverage: 7.0, releaseDate: '2023-07-19', mediaType: 'movie',
      popularity: 3500, voteCount: 8000, trailerId: '8zIf0XvoL9Y',
      contentType: ContentType.movie, genres: ['Comedy', 'Fantasy', 'Romance'],
      runtime: 114, director: 'Greta Gerwig', maturityRating: 'PG-13',
    ),
    const ContentItem(
      id: 929590, title: 'Civil War', name: 'Civil War',
      overview: 'In the near future, a group of war journalists must survive a journey across a fractured America to reach Washington D.C. before rebel factions descend on the White House.',
      posterPath: '/sh7Rg8Er3tFcN9BpKIPOMvALgZd.jpg',
      backdropPath: '/z121dSTR7PY9KxKuvwiIFSYW8cf.jpg',
      voteAverage: 7.0, releaseDate: '2024-04-10', mediaType: 'movie',
      popularity: 4500, voteCount: 1800, trailerId: 'c2G18nIVqNE',
      contentType: ContentType.movie, genres: ['Action', 'Drama', 'Thriller'],
      runtime: 109, director: 'Alex Garland', maturityRating: 'R',
    ),
  ];

  static final List<ContentItem> topRatedMovies = [
    const ContentItem(
      id: 278, title: 'The Shawshank Redemption', name: 'The Shawshank Redemption',
      overview: 'Framed in the 1940s for the double murder of his wife and her lover, upstanding banker Andy Dufresne begins a new life at the Shawshank prison.',
      posterPath: '/9cjIGRiQoRCgTNEMmco2lC4blhD.jpg',
      backdropPath: '/kXfqcdQKsToO0OUXHcrrNCHDBzO.jpg',
      voteAverage: 8.7, releaseDate: '1994-09-23', mediaType: 'movie',
      popularity: 3000, voteCount: 25000, trailerId: 'PLl99DlL6b4',
      contentType: ContentType.movie, genres: ['Drama'], runtime: 142,
      director: 'Frank Darabont', maturityRating: 'R',
    ),
    const ContentItem(
      id: 238, title: 'The Godfather', name: 'The Godfather',
      overview: 'The aging patriarch of an organized crime dynasty transfers control of his clandestine empire to his reluctant youngest son.',
      posterPath: '/3bhkrj58Vtu7enYsRolD1fZdja1.jpg',
      backdropPath: '/tmU7GeKVybMWFButWEGl2M4GeiP.jpg',
      voteAverage: 8.7, releaseDate: '1972-03-14', mediaType: 'movie',
      popularity: 2500, voteCount: 19000, trailerId: 'UaVTIH8mujA',
      contentType: ContentType.movie, genres: ['Crime', 'Drama'], runtime: 175,
      director: 'Francis Ford Coppola', maturityRating: 'R',
    ),
    const ContentItem(
      id: 155, title: 'The Dark Knight', name: 'The Dark Knight',
      overview: 'Batman raises the stakes in his war on crime with the help of Lt. Jim Gordon and District Attorney Harvey Dent.',
      posterPath: '/qJ2tW6WMUDux911BTUgMe1nF1iC.jpg',
      backdropPath: '/nMKdUUepR0i5zn0y1T4CsSB5ez.jpg',
      voteAverage: 8.5, releaseDate: '2008-07-16', mediaType: 'movie',
      popularity: 1300, voteCount: 30000, trailerId: 'EXeTwQWrcwY',
      contentType: ContentType.movie, genres: ['Action', 'Crime', 'Drama'],
      runtime: 152, director: 'Christopher Nolan', maturityRating: 'PG-13',
    ),
    const ContentItem(
      id: 680, title: 'Pulp Fiction', name: 'Pulp Fiction',
      overview: 'A burger-loving hit man, his philosophical partner, a drug-addled gangster\'s moll and a washed-up boxer converge in this sprawling crime caper.',
      posterPath: '/d5iIlFn5s0ImszYzBPb8JPIfbXD.jpg',
      backdropPath: '/suaEOtk1N1sgg2MTM7oZd2cfVp3.jpg',
      voteAverage: 8.5, releaseDate: '1994-09-10', mediaType: 'movie',
      popularity: 1400, voteCount: 26000, trailerId: 's7EdQ4FqbhY',
      contentType: ContentType.movie, genres: ['Crime', 'Drama'], runtime: 154,
      director: 'Quentin Tarantino', maturityRating: 'R',
    ),
    const ContentItem(
      id: 13, title: 'Forrest Gump', name: 'Forrest Gump',
      overview: 'A man with a low IQ has accomplished great things in his life and been present during significant historic events.',
      posterPath: '/arw2vcBveWOVZr6ht6TXYpDfF2c.jpg',
      backdropPath: '/3h1JZGDhZ8nzxdgvkxha0qBgiy7.jpg',
      voteAverage: 8.5, releaseDate: '1994-06-23', mediaType: 'movie',
      popularity: 1100, voteCount: 25000, trailerId: 'bLvqamHBKug',
      contentType: ContentType.movie, genres: ['Drama', 'Romance'], runtime: 142,
      director: 'Robert Zemeckis', maturityRating: 'PG-13',
    ),
  ];

  static final List<ContentItem> actionMovies = [
    const ContentItem(
      id: 299536, title: 'Avengers: Infinity War', name: 'Avengers: Infinity War',
      overview: 'The Avengers and their allies must be willing to sacrifice all in an attempt to defeat the powerful Thanos.',
      posterPath: '/7WsyChQLEftFiDhRDUMS2jD9YmZ.jpg',
      backdropPath: '/bOGkgRGdhrBYJSLpXaxhXVsttdV.jpg',
      voteAverage: 8.3, releaseDate: '2018-04-25', mediaType: 'movie',
      popularity: 8000, voteCount: 22000, trailerId: '6ZfuNTICBW4',
      contentType: ContentType.movie, genres: ['Action', 'Adventure', 'Sci-Fi'],
      runtime: 149, director: 'Anthony Russo', maturityRating: 'PG-13',
    ),
    const ContentItem(
      id: 244786, title: 'The Revenant', name: 'The Revenant',
      overview: 'A frontiersman on a fur trading expedition in the 1820s fights for survival after being mauled by a bear and left for dead.',
      posterPath: '/oXiYBhUeLw2EI1C6uFbIM1sOqGM.jpg',
      backdropPath: '/xMMY1mBxiBKFX3Bs2p6RxBZ02sU.jpg',
      voteAverage: 7.6, releaseDate: '2015-12-25', mediaType: 'movie',
      popularity: 5000, voteCount: 14000, trailerId: '30b8f0aX0k',
      contentType: ContentType.movie, genres: ['Action', 'Adventure', 'Drama'],
      runtime: 156, director: 'Alejandro G. Iñárritu', maturityRating: 'R',
    ),
    const ContentItem(
      id: 299534, title: 'Avengers: Endgame', name: 'Avengers: Endgame',
      overview: 'After the devastating events of Infinity War, the universe is in ruins. The remaining Avengers assemble to reverse Thanos\' actions.',
      posterPath: '/or06FN3Dka5tukK1e9sl16pB3iy.jpg',
      backdropPath: '/7RyHsO4yDXtBv1zUU3mTpHeQ0d5.jpg',
      voteAverage: 8.4, releaseDate: '2019-04-24', mediaType: 'movie',
      popularity: 9000, voteCount: 24000, trailerId: 'TcMBFSDViKk',
      contentType: ContentType.movie, genres: ['Action', 'Adventure', 'Drama'],
      runtime: 181, director: 'Anthony Russo', maturityRating: 'PG-13',
    ),
  ];

  static final List<ContentItem> comedyMovies = [
    const ContentItem(
      id: 467244, title: 'The Summer I Turned Pretty', name: 'The Summer I Turned Pretty',
      overview: 'A young woman navigates the emotional journey of a love triangle between two brothers during summer.',
      posterPath: '/nXkEaB1XJu4JVlmpgp55P65m6bM.jpg',
      backdropPath: '/pV6hS4IaV8tP9B3T9LkGmMj6bZs.jpg',
      voteAverage: 7.5, releaseDate: '2022-06-17', firstAirDate: '2022-06-17',
      mediaType: 'tv', popularity: 6000, voteCount: 3000, trailerId: 'Bw7fGp4e6OE',
      contentType: ContentType.series, genres: ['Comedy', 'Drama', 'Romance'],
      maturityRating: 'TV-14', numberOfSeasons: 2, numberOfEpisodes: 14,
    ),
    const ContentItem(
      id: 456, title: 'The Simpsons', name: 'The Simpsons',
      overview: 'The satirized animated sitcom follows the everyday lives of Homer, Marge, Bart, Lisa and Maggie Simpson.',
      posterPath: '/tubgEpjTUA7t0kejVMBsNBZDarZ.jpg',
      backdropPath: '/AvbUMnTMFj3Mj3VWpuJkXl4LrjN.jpg',
      voteAverage: 8.0, releaseDate: '1989-12-17', firstAirDate: '1989-12-17',
      mediaType: 'tv', popularity: 9990, voteCount: 9000, trailerId: 'XyO-93BxR5o',
      contentType: ContentType.series, genres: ['Animation', 'Comedy'],
      maturityRating: 'TV-14', numberOfSeasons: 35, numberOfEpisodes: 770,
    ),
    const ContentItem(
      id: 346364, title: 'It\'s Always Sunny in Philadelphia', name: 'It\'s Always Sunny in Philadelphia',
      overview: 'Four egotistical friends who run a neighborhood Irish pub find themselves in misadventures.',
      posterPath: '/g24W1W6YinRlBoOe4Z9fR1qPO1q.jpg',
      backdropPath: '/30MNMEjXyB1G7bJp8v9r3Rq6G3E.jpg',
      voteAverage: 8.0, releaseDate: '2005-08-04', firstAirDate: '2005-08-04',
      mediaType: 'tv', popularity: 4000, voteCount: 4000, trailerId: '0bCpq5nZnZo',
      contentType: ContentType.series, genres: ['Comedy'], maturityRating: 'TV-MA',
      numberOfSeasons: 16, numberOfEpisodes: 170,
    ),
  ];

  static final List<ContentItem> horrorMovies = [
    const ContentItem(
      id: 762441, title: 'A Quiet Place Part II', name: 'A Quiet Place Part II',
      overview: 'Following the events at home, the Abbott family now faces the terrors of the outside world.',
      posterPath: '/zU0TAM2WbwqU1Jf4RkJ9KdRbAXD.jpg',
      backdropPath: '/p1zH1p4f1RdVf0q5yMKqRz25O8o.jpg',
      voteAverage: 7.3, releaseDate: '2021-05-21', mediaType: 'movie',
      popularity: 4500, voteCount: 3500, trailerId: '4qFnEaW3cp0',
      contentType: ContentType.movie, genres: ['Horror', 'Drama', 'Sci-Fi'],
      runtime: 97, director: 'John Krasinski', maturityRating: 'PG-13',
    ),
    const ContentItem(
      id: 503736, title: 'Us', name: 'Us',
      overview: 'Accompanied by her husband, daughter and son, Adelaide Wilson returns to her beachside childhood home.',
      posterPath: '/ux2dU1jQ2ACIMShzB3yP93Udpzc.jpg',
      backdropPath: '/Q0JlXhDlk8bPPhfv0p3JlRixfE.jpg',
      voteAverage: 7.1, releaseDate: '2019-03-20', mediaType: 'movie',
      popularity: 4000, voteCount: 5000, trailerId: 'H3bjGGCne-4',
      contentType: ContentType.movie, genres: ['Horror', 'Mystery', 'Thriller'],
      runtime: 116, director: 'Jordan Peele', maturityRating: 'R',
    ),
  ];

  static final List<ContentItem> sciFiMovies = [
    const ContentItem(
      id: 27205, title: 'Inception', name: 'Inception',
      overview: 'A thief who steals corporate secrets through the use of dream-sharing technology is given the inverse task of planting an idea.',
      posterPath: '/edv5CZvWj09upOsy2Y6IwDhK8bt.jpg',
      backdropPath: '/s3TBrRGB1iav7gFOCNx3H31MoES.jpg',
      voteAverage: 8.4, releaseDate: '2010-07-15', mediaType: 'movie',
      popularity: 7000, voteCount: 34000, trailerId: 'YoHD9XEInc0',
      contentType: ContentType.movie, genres: ['Sci-Fi', 'Action', 'Thriller'],
      runtime: 148, director: 'Christopher Nolan', maturityRating: 'PG-13',
    ),
    const ContentItem(
      id: 11, title: 'Star Wars', name: 'Star Wars',
      overview: 'Luke Skywalker joins forces with a Jedi Knight to save the galaxy from the Empire\'s planet-destroying battle station.',
      posterPath: '/6FfCtHgnYMnKBOXTtSmP1ig1FIo.jpg',
      backdropPath: '/4LAbMkGCg9gBvO9C0K3WEDf2bqH.jpg',
      voteAverage: 8.2, releaseDate: '1977-05-25', mediaType: 'movie',
      popularity: 6000, voteCount: 20000, trailerId: 'vZ724mAOJWC',
      contentType: ContentType.movie, genres: ['Sci-Fi', 'Adventure', 'Action'],
      runtime: 121, director: 'George Lucas', maturityRating: 'PG',
    ),
  ];

  static final List<ContentItem> romanceMovies = [
    const ContentItem(
      id: 19404, title: 'Dilwale Dulhania Le Jayenge', name: 'DDLJ',
      overview: 'A young man and woman of Indian descent fall in love during a trip through Europe.',
      posterPath: '/2CAL2KoUd176vB3kIRYGBXdBn5d.jpg',
      backdropPath: '/u9IYi040a8gYjBfC0b1f2N1n2pQ.jpg',
      voteAverage: 8.2, releaseDate: '1995-10-20', mediaType: 'movie',
      popularity: 3000, voteCount: 4000, trailerId: 'eBfP1o2Py7s',
      contentType: ContentType.movie, genres: ['Romance', 'Drama', 'Comedy'],
      runtime: 190, director: 'Aditya Chopra', maturityRating: 'PG-13',
    ),
    const ContentItem(
      id: 11036, title: 'The Notebook', name: 'The Notebook',
      overview: 'A poor yet passionate young man falls in love with a rich young woman, giving her a sense of freedom.',
      posterPath: '/qCBXbM4w9sM2FRYfR0M8lIj8w5p.jpg',
      backdropPath: '/k9wB8YJk76Kj4YwT6d7R8Y2f6fO.jpg',
      voteAverage: 7.9, releaseDate: '2004-06-25', mediaType: 'movie',
      popularity: 2500, voteCount: 8000, trailerId: 'VXBAaQp1hLk',
      contentType: ContentType.movie, genres: ['Romance', 'Drama'],
      runtime: 123, director: 'Nick Cassavetes', maturityRating: 'PG-13',
    ),
  ];

  static final List<ContentItem> animeContent = [
    const ContentItem(
      id: 1, title: 'Attack on Titan', name: 'Attack on Titan',
      overview: 'After his hometown is destroyed and his mother is killed, young Eren Jaeger vows to cleanse the earth of the giant humanoid Titans.',
      posterPath: '/hTP1DtLGFamjfu8WqjnuQdP1n4i.jpg',
      backdropPath: '/sIRK4NY8N2kCr58Yd9e8Y6x3O1q.jpg',
      voteAverage: 8.5, releaseDate: '2013-04-07', firstAirDate: '2013-04-07',
      mediaType: 'tv', popularity: 8000, voteCount: 5000, trailerId: 'MGRm4IzMELs',
      contentType: ContentType.series, genres: ['Animation', 'Action', 'Sci-Fi'],
      maturityRating: 'TV-MA', numberOfSeasons: 4, numberOfEpisodes: 87,
      seasons: [
        SeasonInfo(seasonNumber: 1, name: 'Season 1', episodeCount: 25),
        SeasonInfo(seasonNumber: 2, name: 'Season 2', episodeCount: 12),
        SeasonInfo(seasonNumber: 3, name: 'Season 3', episodeCount: 22),
        SeasonInfo(seasonNumber: 4, name: 'The Final Season', episodeCount: 28),
      ],
    ),
    const ContentItem(
      id: 2, title: 'Demon Slayer', name: 'Demon Slayer',
      overview: 'A boy raised by demons embarks on a quest to find the demon that killed his family and turned his sister into a demon.',
      posterPath: '/wrCVHdkBlBWdJUZPvnxe0XhmnhZ.jpg',
      backdropPath: '/5DUMPBSnHOZsbhLDnWKIHyGZPvO.jpg',
      voteAverage: 8.7, releaseDate: '2019-04-06', firstAirDate: '2019-04-06',
      mediaType: 'tv', popularity: 7500, voteCount: 4000, trailerId: 'VQGkl7nDdns',
      contentType: ContentType.series, genres: ['Animation', 'Action', 'Fantasy'],
      maturityRating: 'TV-MA', numberOfSeasons: 4, numberOfEpisodes: 55,
    ),
    const ContentItem(
      id: 3, title: 'Jujutsu Kaisen', name: 'Jujutsu Kaisen',
      overview: 'A boy swallows a cursed talisman and becomes the host of a powerful curse. He enrolls in a school of sorcerers.',
      posterPath: '/fHnXGb3MCQ8mE0yc5x6WbFGbMfb.jpg',
      backdropPath: '/dQFhpMRbWyGSIJpvxFtfCJDcTqk.jpg',
      voteAverage: 8.6, releaseDate: '2020-10-03', firstAirDate: '2020-10-03',
      mediaType: 'tv', popularity: 7000, voteCount: 3500, trailerId: 'TvnKQ9Yd0x0',
      contentType: ContentType.series, genres: ['Animation', 'Action', 'Fantasy'],
      maturityRating: 'TV-MA', numberOfSeasons: 2, numberOfEpisodes: 24,
    ),
  ];

  static final List<ContentItem> kidsContent = [
    const ContentItem(
      id: 100, title: 'Bluey', name: 'Bluey',
      overview: 'Bluey, a six-year-old Blue Heeler dog, loves to play and turns everyday family life into extraordinary adventures.',
      posterPath: '/gRnZG4nBIwsn22b5BT7VZ4V0zYq.jpg',
      backdropPath: '/p6j6qCj3b8Xb2Vj4a5p2sQ2fG5n.jpg',
      voteAverage: 8.2, releaseDate: '2018-10-01', firstAirDate: '2018-10-01',
      mediaType: 'tv', popularity: 6000, voteCount: 2000, trailerId: '8bCMaUjBXy0',
      contentType: ContentType.series, genres: ['Animation', 'Family', 'Comedy'],
      maturityRating: 'TV-Y', numberOfSeasons: 3, numberOfEpisodes: 150,
    ),
    const ContentItem(
      id: 101, title: 'Cocomelon', name: 'Cocomelon',
      overview: '3D animated nursery rhymes and children\'s songs that entertain and educate toddlers.',
      posterPath: '/kY39WMMVx3YqNd1RZpL6KXf5vOw.jpg',
      backdropPath: '/7GHNv9RMWn8X0qJqXJQnQXpRQ7d.jpg',
      voteAverage: 6.5, releaseDate: '2006-08-12', firstAirDate: '2006-08-12',
      mediaType: 'tv', popularity: 8000, voteCount: 1000, trailerId: '0oIvBc9pSFA',
      contentType: ContentType.series, genres: ['Animation', 'Family', 'Kids'],
      maturityRating: 'TV-Y', numberOfSeasons: 5, numberOfEpisodes: 200,
    ),
  ];

  static final List<ContentItem> documentaries = [
    const ContentItem(
      id: 200, title: 'Our Planet', name: 'Our Planet',
      overview: 'Experience our planet\'s natural beauty and examine how climate change impacts all living creatures.',
      posterPath: '/3dLqoJL3V1Wf5sD3KZbKQXN1p3V.jpg',
      backdropPath: '/20Z8fX5J9MNh4vx9pY7P0dK3h2f.jpg',
      voteAverage: 8.7, releaseDate: '2019-04-05', firstAirDate: '2019-04-05',
      mediaType: 'tv', popularity: 5000, voteCount: 3000, trailerId: 'aETNYyrqNYE',
      contentType: ContentType.series, genres: ['Documentary', 'Nature'],
      maturityRating: 'TV-PG', numberOfSeasons: 2, numberOfEpisodes: 10,
    ),
    const ContentItem(
      id: 201, title: 'Tiger King', name: 'Tiger King',
      overview: 'An exploration of big cat breeding and its bizarre cast of characters including gun-toting exotic-animal dealer.',
      posterPath: '/2dCRLhEMFG6d9Ckv9sE7YR6Ry2s.jpg',
      backdropPath: '/1CgZaL83d1q2a3b4c5d6e7f8g9h.jpg',
      voteAverage: 7.2, releaseDate: '2020-03-20', firstAirDate: '2020-03-20',
      mediaType: 'tv', popularity: 6000, voteCount: 4000, trailerId: '45B8GhbknQc',
      contentType: ContentType.series, genres: ['Documentary', 'Crime'],
      maturityRating: 'TV-MA', numberOfSeasons: 2, numberOfEpisodes: 12,
    ),
  ];

  static final List<ContentItem> comingSoon = [
    const ContentItem(
      id: 1022789, title: 'Inside Out 2', name: 'Inside Out 2',
      overview: 'Follow Riley through the teenage years as new emotions arrive at headquarters.',
      posterPath: '/vpnVM9B6NMmQpWeZvzLvDESb2QY.jpg',
      backdropPath: '/xg27NrXi7VXCGUr7MN75UqLl6Vg.jpg',
      voteAverage: 7.5, releaseDate: '2024-06-11', mediaType: 'movie',
      popularity: 9000, voteCount: 500, trailerId: 'LEjhY15eCx0',
      contentType: ContentType.movie, genres: ['Animation', 'Comedy', 'Family'],
      runtime: 96, maturityRating: 'PG',
    ),
    const ContentItem(
      id: 533535, title: 'Deadpool & Wolverine', name: 'Deadpool & Wolverine',
      overview: 'Deadpool\'s world is turned upside down by the TVA. He must team up with a reluctant Wolverine.',
      posterPath: '/8cdWjvZQUExUUTzyp4t6EDMubfO.jpg',
      backdropPath: '/yDHYTfA3R0jFYba16jBB1ef8oIt.jpg',
      voteAverage: 8.0, releaseDate: '2024-07-24', mediaType: 'movie',
      popularity: 8500, voteCount: 200, trailerId: '73_1biulkYk',
      contentType: ContentType.movie, genres: ['Action', 'Comedy', 'Sci-Fi'],
      runtime: 128, maturityRating: 'R',
    ),
    const ContentItem(
      id: 1184918, title: 'The Wild Robot', name: 'The Wild Robot',
      overview: 'A robot must learn to survive in the wilderness after being shipwrecked on an uninhabited island.',
      posterPath: '/wTnV3PCVW5O92JMrFvvrRcV39RU.jpg',
      backdropPath: '/hlLXt2tOPT6RRnjiUmoxyG1LTFi.jpg',
      voteAverage: 8.0, releaseDate: '2024-09-20', mediaType: 'movie',
      popularity: 4000, voteCount: 100, trailerId: 'nx44M9qMh0c',
      contentType: ContentType.movie, genres: ['Animation', 'Sci-Fi', 'Family'],
      runtime: 102, maturityRating: 'PG',
    ),
  ];

  static final List<ContentItem> newAndHot = [
    ...comingSoon,
    const ContentItem(
      id: 300, title: 'The Gentleman', name: 'The Gentleman',
      overview: 'An aristocrat\'s inheritance turns out to be a drug empire, and various parties vie to take control.',
      posterPath: '/kM5MTRpEdk6a4BY1jt5U9eM6f8g.jpg',
      backdropPath: '/2gd33YhL0pDqA3DqL6JpK9B5bJ1.jpg',
      voteAverage: 8.1, releaseDate: '2024-03-07', firstAirDate: '2024-03-07',
      mediaType: 'tv', popularity: 7000, voteCount: 3000, trailerId: 'gCxaKMYb2Dk',
      contentType: ContentType.series, genres: ['Action', 'Comedy', 'Crime'],
      maturityRating: 'TV-MA', numberOfSeasons: 1, numberOfEpisodes: 8,
    ),
  ];

  static final List<Movie> trendingAllMovies = trendingNow.map((c) => c.toMovie()).toList();
  static final List<Movie> popularMoviesList = popularMovies.map((c) => c.toMovie()).toList();
  static final List<Movie> topRatedMoviesList = topRatedMovies.map((c) => c.toMovie()).toList();
  static final List<Movie> trendingTvMovies = trendingNow.where((c) => c.isTvShow).map((c) => c.toMovie()).toList();

  static List<ContentCategory> get homeCategories {
    return [
      ContentCategory(
        title: 'Trending Now',
        movies: trendingAllMovies,
        type: CategoryType.standard,
      ),
      ContentCategory(
        title: 'Top 10 in India Today',
        movies: trendingAllMovies.take(10).toList(),
        type: CategoryType.topTen,
      ),
      ContentCategory(
        title: 'Popular Movies',
        movies: popularMoviesList,
        type: CategoryType.standard,
      ),
      ContentCategory(
        title: 'Top Rated Movies',
        movies: topRatedMoviesList,
        type: CategoryType.standard,
      ),
      ContentCategory(
        title: 'Trending TV Shows',
        movies: trendingTvMovies,
        type: CategoryType.standard,
      ),
      ContentCategory(
        title: 'Coming Soon',
        movies: comingSoon.map((c) => c.toMovie()).toList(),
        type: CategoryType.standard,
      ),
    ];
  }

  static final Map<String, List<ContentItem>> genreContentMap = {
    'Action': actionMovies,
    'Comedy': comedyMovies,
    'Horror': horrorMovies,
    'Sci-Fi': sciFiMovies,
    'Romance': romanceMovies,
    'Anime': animeContent,
    'Kids': kidsContent,
    'Documentaries': documentaries,
  };

  static final List<Genre> allGenres = [
    const Genre(id: 28, name: 'Action'),
    const Genre(id: 12, name: 'Adventure'),
    const Genre(id: 16, name: 'Animation'),
    const Genre(id: 35, name: 'Comedy'),
    const Genre(id: 80, name: 'Crime'),
    const Genre(id: 99, name: 'Documentary'),
    const Genre(id: 18, name: 'Drama'),
    const Genre(id: 10751, name: 'Family'),
    const Genre(id: 14, name: 'Fantasy'),
    const Genre(id: 36, name: 'History'),
    const Genre(id: 27, name: 'Horror'),
    const Genre(id: 10402, name: 'Music'),
    const Genre(id: 9648, name: 'Mystery'),
    const Genre(id: 10749, name: 'Romance'),
    const Genre(id: 878, name: 'Sci-Fi'),
    const Genre(id: 53, name: 'Thriller'),
    const Genre(id: 10752, name: 'War'),
    const Genre(id: 37, name: 'Western'),
  ];

  static final List<ContentItem> allContent = [
    ...trendingNow,
    ...popularMovies,
    ...topRatedMovies,
    ...actionMovies,
    ...comedyMovies,
    ...horrorMovies,
    ...sciFiMovies,
    ...romanceMovies,
    ...animeContent,
    ...kidsContent,
    ...documentaries,
    ...comingSoon,
  ];

  static List<Episode> getSeasonEpisodes(int seasonNumber, String showTitle) {
    final episodeCount = seasonNumber <= 2 ? 10 : 8;
    return List.generate(episodeCount, (i) {
      return Episode(
        id: seasonNumber * 100 + i + 1,
        seasonNumber: seasonNumber,
        episodeNumber: i + 1,
        title: _getEpisodeTitle(showTitle, seasonNumber, i + 1),
        overview: 'Episode ${i + 1} of $showTitle Season $seasonNumber. An exciting continuation of the story unfolds with new challenges and revelations.',
        voteAverage: 7.0 + (i % 3) * 0.5,
        runtime: 45 + (i % 4) * 5,
        airDate: '2024-0${seasonNumber > 9 ? 9 : seasonNumber}-${(i * 7 + 1).toString().padLeft(2, '0')}',
        qualities: [
          const VideoQuality(label: '1080p', url: 'https://example.com/1080p', bitrate: 5000),
          const VideoQuality(label: '720p', url: 'https://example.com/720p', bitrate: 2500),
          const VideoQuality(label: '480p', url: 'https://example.com/480p', bitrate: 1000),
          const VideoQuality(label: '360p', url: 'https://example.com/360p', bitrate: 500),
        ],
      );
    });
  }

  static String _getEpisodeTitle(String show, int season, int episode) {
    final titles = [
      'The Beginning', 'New Horizons', 'Into the Unknown', 'The Reckoning',
      'Crossroads', 'Revelations', 'The Storm', 'Convergence',
      'Fractures', 'The Return', 'Convergence', 'New Beginnings',
      'Breaking Point', 'The Alliance', 'Dark Waters', 'Signal Lost',
      'The Plan', 'Aftermath', 'Gathering Storm', 'Edge of Tomorrow',
    ];
    return titles[(season * 5 + episode - 1) % titles.length];
  }
}
