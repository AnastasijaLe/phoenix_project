defmodule Myapp.MediaType.MediaType do
  use Ecto.Schema
  import Ecto.Changeset

  schema "media_type" do
    field :media_type, :string
    
    has_many :media, Myapp.Media.Media
  end

  def changeset(media_type, attrs) do
    media_type
    |> cast(attrs, [:type_name])
    |> validate_required([:type_name])
    |> unique_constraint(:type_name)
  end
end