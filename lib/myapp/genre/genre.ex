defmodule Myapp.Genre.Genre do
  use Ecto.Schema
  import Ecto.Changeset

  schema "genre" do
    field :genre_name, :string
    
    has_many :media, Myapp.Media.Media
    
  end

  def changeset(genre, attrs) do
    genre
    |> cast(attrs, [:genre_name])
    |> validate_required([:genre_name])
    |> validate_length(:genre_name, min: 2, max: 100)
    |> unique_constraint(:genre_name)
  end
end