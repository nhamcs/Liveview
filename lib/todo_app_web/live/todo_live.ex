defmodule TodoAppWeb.TodoLive do
  use TodoAppWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    {:ok, assign(socket, tasks: [], title: "")}
  end

  @impl true
  def handle_event("add_task", %{"title" => title}, socket) do
    title = String.trim(title)

    if title != "" do
      new_task = %{
        id: System.unique_integer([:positive]),
        title: title,
        completed: false
      }

      {:noreply, assign(socket, tasks: socket.assigns.tasks ++ [new_task], title: "")}
    else
      {:noreply, socket}
    end
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="max-w-xl mx-auto mt-10 p-6 bg-white rounded shadow">
      <h1 class="text-2xl font-bold mb-4">Minhas Tarefas (Em Memória)</h1>

      <form phx-submit="add_task" class="flex gap-2 mb-6">
        <input
          type="text"
          name="title"
          value={@title}
          placeholder="Nova tarefa..."
          class="flex-1 border rounded px-3 py-2"
          required
        />
        <button type="submit" class="bg-blue-600 text-white px-4 py-2 rounded">
          Adicionar
        </button>
      </form>

      <ul class="space-y-2">
        <li :for={task <- @tasks} class="p-3 border rounded flex justify-between">
          <span><%= task.title %></span>
        </li>
      </ul>
    </div>
    """
  end
end
