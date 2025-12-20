# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     Myapp.Repo.insert!(%Myapp.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.


# Insert Countries
Myapp.Repo.insert!(%Myapp.Country.Country{country_name: "Japan"})
Myapp.Repo.insert!(%Myapp.Country.Country{country_name: "Canada"})
Myapp.Repo.insert!(%Myapp.Country.Country{country_name: "South Korea"})
Myapp.Repo.insert!(%Myapp.Country.Country{country_name: "Germany"})
Myapp.Repo.insert!(%Myapp.Country.Country{country_name: "France"})
Myapp.Repo.insert!(%Myapp.Country.Country{country_name: "Australia"})

# Insert Genres
Myapp.Repo.insert!(%Myapp.Genre.Genre{genre_name: "Drama"})
Myapp.Repo.insert!(%Myapp.Genre.Genre{genre_name: "Action"})
Myapp.Repo.insert!(%Myapp.Genre.Genre{genre_name: "Adventure"})
Myapp.Repo.insert!(%Myapp.Genre.Genre{genre_name: "Science Fiction"})
Myapp.Repo.insert!(%Myapp.Genre.Genre{genre_name: "Fantasy"})
Myapp.Repo.insert!(%Myapp.Genre.Genre{genre_name: "Horror"})
Myapp.Repo.insert!(%Myapp.Genre.Genre{genre_name: "Thriller"})
Myapp.Repo.insert!(%Myapp.Genre.Genre{genre_name: "Mystery"})
Myapp.Repo.insert!(%Myapp.Genre.Genre{genre_name: "Romance"})
Myapp.Repo.insert!(%Myapp.Genre.Genre{genre_name: "Animation"})
Myapp.Repo.insert!(%Myapp.Genre.Genre{genre_name: "Anime"})
Myapp.Repo.insert!(%Myapp.Genre.Genre{genre_name: "Documentary"})
Myapp.Repo.insert!(%Myapp.Genre.Genre{genre_name: "Crime"})
Myapp.Repo.insert!(%Myapp.Genre.Genre{genre_name: "Musical"})

# Insert Media Types
Myapp.Repo.insert!(%Myapp.MediaType.MediaType{media_type: "Serial"})
Myapp.Repo.insert!(%Myapp.MediaType.MediaType{media_type: "Anime"})
Myapp.Repo.insert!(%Myapp.MediaType.MediaType{media_type: "Cartoon"})
Myapp.Repo.insert!(%Myapp.MediaType.MediaType{media_type: "Documentary"})
Myapp.Repo.insert!(%Myapp.MediaType.MediaType{media_type: "Short Film"})
Myapp.Repo.insert!(%Myapp.MediaType.MediaType{media_type: "Miniseries"})

# Insert Directors (for the media we'll be adding)
Myapp.Repo.insert!(%Myapp.Director.Director{name: "Terry", surname: "Jones"})
Myapp.Repo.insert!(%Myapp.Director.Director{name: "Ryūtarō", surname: "Nakamura"})
Myapp.Repo.insert!(%Myapp.Director.Director{name: "Byron", surname: "Howard"})
Myapp.Repo.insert!(%Myapp.Director.Director{name: "Rich", surname: "Moore"})
Myapp.Repo.insert!(%Myapp.Director.Director{name: "Jared", surname: "Bush"})
Myapp.Repo.insert!(%Myapp.Director.Director{name: "Matt", surname: "Duffer"})
Myapp.Repo.insert!(%Myapp.Director.Director{name: "Ross", surname: "Duffer"})
Myapp.Repo.insert!(%Myapp.Director.Director{name: "Michael", surname: "Schur"})
Myapp.Repo.insert!(%Myapp.Director.Director{name: "Dan", surname: "Goor"})
Myapp.Repo.insert!(%Myapp.Director.Director{name: "Joon Ho", surname: "Bong"})
Myapp.Repo.insert!(%Myapp.Director.Director{name: "Hayao", surname: "Miyazaki"})

# Now get all records for ID lookup
country = Myapp.Repo.all(Myapp.Country.Country)
genre = Myapp.Repo.all(Myapp.Genre.Genre)
director = Myapp.Repo.all(Myapp.Director.Director)
media_type = Myapp.Repo.all(Myapp.MediaType.MediaType)

# Helper module for finding IDs
defmodule SeedHelper do
  def find_id_by_name(records, field, value) do
    case Enum.find(records, fn r -> Map.get(r, field) == value end) do
      nil -> nil
      record -> record.id
    end
  end
end

# Find Country IDs
uk_id = SeedHelper.find_id_by_name(country, :country_name, "United Kingdom")
usa_id = SeedHelper.find_id_by_name(country, :country_name, "United States")
japan_id = SeedHelper.find_id_by_name(country, :country_name, "Japan")
canada_id = SeedHelper.find_id_by_name(country, :country_name, "Canada")
skorea_id = SeedHelper.find_id_by_name(country, :country_name, "South Korea")

# Find Genre IDs
comedy_id = SeedHelper.find_id_by_name(genre, :genre_name, "Comedy")
drama_id = SeedHelper.find_id_by_name(genre, :genre_name, "Drama")
adventure_id = SeedHelper.find_id_by_name(genre, :genre_name, "Adventure")
scifi_id = SeedHelper.find_id_by_name(genre, :genre_name, "Science Fiction")
fantasy_id = SeedHelper.find_id_by_name(genre, :genre_name, "Fantasy")
horror_id = SeedHelper.find_id_by_name(genre, :genre_name, "Horror")
mystery_id = SeedHelper.find_id_by_name(genre, :genre_name, "Mystery")
animation_id = SeedHelper.find_id_by_name(genre, :genre_name, "Animation")
anime_genre_id = SeedHelper.find_id_by_name(genre, :genre_name, "Anime")
crime_id = SeedHelper.find_id_by_name(genre, :genre_name, "Crime")
action_id = SeedHelper.find_id_by_name(genre, :genre_name, "Action")

# Find Media Type IDs
film_id = SeedHelper.find_id_by_name(media_type, :media_type, "Film")
serial_id = SeedHelper.find_id_by_name(media_type, :media_type, "Serial")
anime_type_id = SeedHelper.find_id_by_name(media_type, :media_type, "Anime")
cartoon_id = SeedHelper.find_id_by_name(media_type, :media_type, "Cartoon")

# Find Director IDs
terry_jones_id = SeedHelper.find_id_by_name(director, :surname, "Jones")
nakamura_id = SeedHelper.find_id_by_name(director, :surname, "Nakamura")
howard_id = SeedHelper.find_id_by_name(director, :surname, "Howard")
moore_id = SeedHelper.find_id_by_name(director, :surname, "Moore")
bush_id = SeedHelper.find_id_by_name(director, :surname, "Bush")
matt_duffer_id = SeedHelper.find_id_by_name(director, :surname, "Duffer")
schur_id = SeedHelper.find_id_by_name(director, :surname, "Schur")
goor_id = SeedHelper.find_id_by_name(director, :surname, "Goor")

# Insert Anime: Kino's Journey
Myapp.Repo.insert!(%Myapp.Media.Media{
  title: "Kino's Journey",
  release_date: ~D[2003-04-16],
  description: "Kino, a young adventurer, travels with a talking motorcycle named Hermes, exploring various countries to learn about their cultures and philosophies.",
  img: "/images/posters/kinos_journey.jpg",
  country_id: japan_id,
  genre_id: adventure_id,  # Could also use anime_genre_id depending on your preference
  director_id: nakamura_id,
  media_type_id: anime_type_id
})

# Insert Cartoon: Zootopia
Myapp.Repo.insert!(%Myapp.Media.Media{
  title: "Zootopia",
  release_date: ~D[2016-03-04],
  description: "In a city of anthropomorphic animals, a rookie bunny cop and a cynical con artist fox must work together to uncover a conspiracy.",
  img: "/images/posters/zootopia.jpg",
  country_id: usa_id,
  genre_id: animation_id,  # Could also use comedy_id or adventure_id
  director_id: howard_id,  # Primary director
  media_type_id: cartoon_id  # Using cartoon media type
})

# Insert Serial: Stranger Things
Myapp.Repo.insert!(%Myapp.Media.Media{
  title: "Stranger Things",
  release_date: ~D[2016-07-15],
  description: "When a young boy disappears, his mother, a police chief and his friends must confront terrifying supernatural forces in order to get him back.",
  img: "/images/posters/stranger_things.jpg",
  country_id: usa_id,
  genre_id: drama_id,  # Could also use scifi_id, horror_id, mystery_id
  director_id: matt_duffer_id,  # Using Matt Duffer as primary
  media_type_id: serial_id
})

# Insert Serial: Brooklyn 99
Myapp.Repo.insert!(%Myapp.Media.Media{
  title: "Brooklyn Nine-Nine",
  release_date: ~D[2013-09-17],
  description: "Comedy series following the hilarious cases of an immature but talented NYPD detective in Brooklyn's 99th Precinct.",
  img: "/images/posters/brooklyn_99.jpg",
  country_id: usa_id,
  genre_id: comedy_id,
  director_id: schur_id,  # Creator Michael Schur
  media_type_id: serial_id
})

Myapp.Repo.insert!(%Myapp.Media.Media{
  title: "Spirited Away",
  release_date: ~D[2001-07-20],
  description: "During her family's move to the suburbs, a sullen 10-year-old girl wanders into a world ruled by gods, witches, and spirits.",
  img: "/images/posters/spirited_away.jpg",
  country_id: japan_id,
  genre_id: fantasy_id,
  director_id: SeedHelper.find_id_by_name(director, :surname, "Miyazaki"), 
  media_type_id: anime_type_id
})

Myapp.Repo.insert!(%Myapp.Media.Media{
  title: "Parasite",
  release_date: ~D[2019-05-21],
  description: "A poor family schemes to become employed by a wealthy family by infiltrating their household and posing as unrelated, highly qualified individuals.",
  img: "/images/posters/parasite.jpg",
  country_id: skorea_id,
  genre_id: drama_id,  # Could also use comedy_id, thriller_id
  director_id: SeedHelper.find_id_by_name(director, :surname, "Bong"), 
  media_type_id: film_id
})


