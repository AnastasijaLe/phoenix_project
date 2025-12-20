defmodule Myapp.Media.Media do
  use Ecto.Schema
  import Ecto.Changeset

  schema "media" do
    field :title, :string
    field :release_date, :date
    field :description, :string
    field :img, :string
    
    belongs_to :country, Myapp.Country.Country
    belongs_to :genre, Myapp.Genre.Genre
    belongs_to :director, Myapp.Director.Director
    belongs_to :media_type, Myapp.MediaType.MediaType
    
  end

  def changeset(media, attrs) do
    media
    |> cast(attrs, [:title, :release_date, :description, :img, 
                    :country_id, :genre_id, :director_id, :media_type_id])
    |> validate_required([:title, :country_id, :genre_id, :director_id, :media_type_id])
    |> validate_length(:title, min: 2, max: 200)
    |> validate_length(:description, max: 2000)
    |> assoc_constraint(:country)
    |> assoc_constraint(:genre)
    |> assoc_constraint(:director)
    |> assoc_constraint(:media_type)
  end
end