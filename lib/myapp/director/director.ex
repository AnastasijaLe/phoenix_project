defmodule Myapp.Director.Director do
  use Ecto.Schema
  import Ecto.Changeset

  schema "director" do
    field :name, :string
    field :surname, :string
    
    has_many :media, Myapp.Media.Media
  end

  def changeset(director, attrs) do
    director
    |> cast(attrs, [:name, :surname])
    |> validate_required([:name, :surname])
    |> validate_length(:name, min: 2, max: 100)
    |> validate_length(:surname, min: 2, max: 100)
  end
end