defmodule Myapp.Country.Country do
  use Ecto.Schema
  import Ecto.Changeset

  schema "country" do
    field :country_name, :string
    has_many :media, Myapp.Media.Media
  end

  def changeset(country, attrs) do
    country
    |> cast(attrs, [:country_name])
    |> validate_required([:country_name])
    |> validate_length(:country_name, min: 2, max: 100)
    |> unique_constraint(:country_name)
  end
end