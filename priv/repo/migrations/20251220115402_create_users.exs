defmodule Myapp.Repo.Migrations.CreateUsers do
  use Ecto.Migration

  def change do
	create table(:country) do
		add :country_name, :string
	end

	create table(:genre) do
		add :genre_name, :string
	end
	
	create table(:director) do
		add :name, :string
		add :surname, :string
	end

	create table(:media_type) do
		add :media_type, :string
	end

	create table(:media) do
		add :title, :string 
		add :release_date, :date
		add :description, :text
		add :img, :string

		# foreign keys 
		add :country_id, references(:country, on_delete: :nilify_all)
     		add :genre_id, references(:genre, on_delete: :nilify_all)
      		add :director_id, references(:director, on_delete: :nilify_all)
      		add :media_type_id, references(:media_type, on_delete: :nilify_all)
	end

	create index(:country, [:country_name], unique: true)
    	create index(:genre, [:genre_name], unique: true)
   	create index(:director, [:name, :surname])
    	create index(:media_type, [:media_type], unique: true)
    
    	create index(:media, [:country_id])
   	create index(:media, [:genre_id])
    	create index(:media, [:director_id])
    	create index(:media, [:media_type_id])
    	
	create unique_index(:media, [:title], name: :media_title_unique)
  end
end
