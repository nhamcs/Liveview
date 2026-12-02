defmodule TodoAppWeb.TodoLive do
  use TodoAppWeb, :live_view
  alias TodoApp.Todos
  alias TodoApp.Todos.Task

  @impl true
  def mount(_params, _session, socket) do
    changeset = Todos.change_task(%Task{})
    {:ok, assign(socket, tasks: Todos.list_tasks(), form: to_form(changeset))}
  end

  @impl true
  def handle_event("validate", %{"task" => task_params}, socket) do
    changeset =
      %Task{}
      |> Todos.change_task(task_params)
      |> Map.put(:action, :validate)

    {:noreply, assign(socket, form: to_form(changeset))}
  end

  @impl true
  def handle_event("save", %{"task" => task_params}, socket) do
    case Todos.create_task(task_params) do
      {:ok, _task} ->
        changeset = Todos.change_task(%Task{})
        {:noreply, assign(socket, tasks: Todos.list_tasks(), form: to_form(changeset))}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end


  @impl true
  def render(assigns) do
    ~H"""
    <div class="max-w-xl mx-auto mt-10 p-6">
      <h1 class="text-2xl font-bold mb-4">Minhas Tarefas (SQLite + Ecto)</h1>

      <.form for={@form} phx-change="validate" phx-submit="save" class="flex gap-2 mb-6">
        <div class="flex-1">
          <.input field={@form[:title]} type="text" placeholder="Digite uma tarefa..." />
        </div>
        <button type="submit" class="bg-blue-600 text-white px-4 py-2 rounded h-10 mt-2">
          Adicionar
        </button>
      </.form>

      <ul class="space-y-2">
        <li :for={task <- @tasks} class="p-3 border rounded flex justify-between">
          <span><%= task.title %></span>
        </li>
      </ul>
    </div>
    """
  end
end
