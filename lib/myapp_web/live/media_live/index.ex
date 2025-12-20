defmodule MyappWeb.MediaLive.Index do
  use MyappWeb, :live_view

  alias Myapp.MediaCrud
  alias Myapp.Media.Media

  @impl true
  def mount(_params, _session, socket) do
    # Subscribe to real-time updates
    if connected?(socket) do
      MyappWeb.Endpoint.subscribe("media_updates")
    end

    {:ok, 
      socket
      |> assign(:page_title, "Media Library")
      |> assign(:media_list, MediaCrud.list_media())
      |> assign(:search_query, "")
      |> assign(:countries, MediaCrud.list_countries())
      |> assign(:genres, MediaCrud.list_genres())
      |> assign(:media_types, MediaCrud.list_media_types())
      |> assign(:directors, MediaCrud.list_directors())
      |> assign(:edit_id, nil)
    }
  end

  @impl true
  def handle_params(params, _url, socket) do
    {:noreply, apply_action(socket, socket.assigns.live_action, params)}
  end

  defp apply_action(socket, :edit, %{"id" => id}) do
    media = MediaCrud.get_media!(id)
    socket
    |> assign(:page_title, "Edit Media")
    |> assign(:edit_id, id)
    |> assign(:editing_media, media)
  end

  defp apply_action(socket, :index, _params) do
    socket
    |> assign(:page_title, "Media Library")
    |> assign(:edit_id, nil)
    |> assign(:editing_media, nil)
  end

  @impl true
  def handle_event("search", %{"query" => query}, socket) do
    filtered_media = if String.trim(query) != "" do
      MediaCrud.list_media()
      |> Enum.filter(fn media ->
        String.downcase(media.title) =~ String.downcase(query) ||
        (media.description && String.downcase(media.description) =~ String.downcase(query))
      end)
    else
      MediaCrud.list_media()
    end

    {:noreply,
      socket
      |> assign(:media_list, filtered_media)
      |> assign(:search_query, query)
    }
  end

  @impl true
  def handle_event("save", %{"media" => media_params}, socket) do
    case MediaCrud.create_media(media_params) do
      {:ok, media} ->
        # Broadcast to all connected users
        MyappWeb.Endpoint.broadcast("media_updates", "media_created", 
          %{media: MediaCrud.get_media!(media.id)}
        )
        
        {:noreply,
          socket
          |> put_flash(:info, "Media created successfully!")
          |> assign(:media_list, MediaCrud.list_media())}
      
      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, socket |> put_flash(:error, "Failed to create media")}
    end
  end

  @impl true
  def handle_event("update", %{"id" => id, "media" => media_params}, socket) do
    media = MediaCrud.get_media!(id)
    
    case MediaCrud.update_media(media, media_params) do
      {:ok, updated_media} ->
        # Broadcast update to all users
        MyappWeb.Endpoint.broadcast("media_updates", "media_updated", 
          %{media: MediaCrud.get_media!(updated_media.id)}
        )
        
        {:noreply,
          socket
          |> put_flash(:info, "Media updated successfully!")
          |> assign(:media_list, MediaCrud.list_media())
          |> assign(:edit_id, nil)
          |> assign(:editing_media, nil)}
      
      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, socket |> put_flash(:error, "Failed to update media")}
    end
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    media = MediaCrud.get_media!(id)
    {:ok, _} = MediaCrud.delete_media(media)
    
    # Broadcast deletion to all users
    MyappWeb.Endpoint.broadcast("media_updates", "media_deleted", %{id: id})
    
    {:noreply,
      socket
      |> put_flash(:info, "Media deleted successfully!")
      |> assign(:media_list, MediaCrud.list_media())
    }
  end

  @impl true
  def handle_event("start_edit", %{"id" => id}, socket) do
    media = MediaCrud.get_media!(id)
    {:noreply,
      socket
      |> assign(:edit_id, id)
      |> assign(:editing_media, media)
    }
  end

  @impl true
  def handle_event("cancel_edit", _, socket) do
    {:noreply,
      socket
      |> assign(:edit_id, nil)
      |> assign(:editing_media, nil)
    }
  end

  # Real-time update handlers
  @impl true
  def handle_info(%{topic: "media_updates", event: "media_created", payload: payload}, socket) do
    media_list = [payload.media | socket.assigns.media_list]
    
    {:noreply,
      socket
      |> put_flash(:info, "New media added by another user: #{payload.media.title}")
      |> assign(:media_list, media_list)
    }
  end

  @impl true
  def handle_info(%{topic: "media_updates", event: "media_updated", payload: payload}, socket) do
    media_list = Enum.map(socket.assigns.media_list, fn media ->
      if media.id == payload.media.id, do: payload.media, else: media
    end)
    
    {:noreply,
      socket
      |> put_flash(:info, "Media updated by another user: #{payload.media.title}")
      |> assign(:media_list, media_list)
      |> assign(:edit_id, nil)
      |> assign(:editing_media, nil)
    }
  end

  @impl true
  def handle_info(%{topic: "media_updates", event: "media_deleted", payload: payload}, socket) do
    media_list = Enum.reject(socket.assigns.media_list, fn media -> media.id == payload.id end)
    
    {:noreply,
      socket
      |> put_flash(:info, "Media was deleted by another user")
      |> assign(:media_list, media_list)
      |> assign(:edit_id, nil)
      |> assign(:editing_media, nil)
    }
  end
end