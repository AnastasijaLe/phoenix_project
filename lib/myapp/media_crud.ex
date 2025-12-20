defmodule Myapp.MediaCrud do
  import Ecto.Query, warn: false
  alias Myapp.Repo
  alias Myapp.Media.Media
  alias Myapp.Country.Country
  alias Myapp.Genre.Genre
  alias Myapp.MediaType.MediaType
  alias Myapp.Director.Director

  def list_media do
    Repo.all(from m in Media, 
      preload: [:country, :genre, :media_type, :director])
  end

  def get_media!(id) do
    Repo.get!(Media, id)
    |> Repo.preload([:country, :genre, :media_type, :director])
  end

  def create_media(attrs \\ %{}) do
    %Media{}
    |> Media.changeset(attrs)
    |> Repo.insert()
  end

  def update_media(%Media{} = media, attrs) do
    media
    |> Media.changeset(attrs)
    |> Repo.update()
  end

  def delete_media(%Media{} = media) do
    Repo.delete(media)
  end

  def change_media(%Media{} = media, attrs \\ %{}) do
    Media.changeset(media, attrs)
  end

  def list_countries do
    Repo.all(Country)
  end

  def list_genres do
    Repo.all(Genre)
  end

  def list_media_types do
    Repo.all(MediaType)
  end

  def list_directors do
    Repo.all(Director)
  end
end