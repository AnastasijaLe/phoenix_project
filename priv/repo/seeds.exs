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

country = Myapp.Repo.all(Myapp.Country.Country)
genre = Myapp.Repo.all(Myapp.Genre.Genre)
director = Myapp.Repo.all(Myapp.Director.Director)
media_type = Myapp.Repo.all(Myapp.MediaType.MediaType)

# find IDs by name
defmodule SeedHelper do
  def find_id_by_name(records, field, value) do
    case Enum.find(records, fn r -> Map.get(r, field) == value end) do
      nil -> nil
      record -> record.id
    end
  end
end

uk_id = SeedHelper.find_id_by_name(country, :country_name, "United Kingdom")
comedy_id = SeedHelper.find_id_by_name(genre, :genre_name, "Comedy")
terry_jones_id = SeedHelper.find_id_by_name(director, :surname, "Jones")  # Assuming Terry Jones exists
film_id = SeedHelper.find_id_by_name(media_type, :media_type, "Film")

# insert media
Myapp.Repo.insert!(%Myapp.Media.Media{
  title: "Monty Python's Life of Brian",
  release_date: ~D[1979-08-17],
  description: "Born on the original Christmas in the stable next door to Jesus, Brian of Nazareth spends his life being mistaken for a messiah.",
  img: "/images/posters/life_of_brian.jpg",
  country_id: uk_id,
  genre_id: comedy_id,
  director_id: terry_jones_id,
  media_type_id: film_id
})


