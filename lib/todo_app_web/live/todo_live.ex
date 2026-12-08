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
  def handle_event("toggle_complete", %{"id" => id}, socket) do
    task = Todos.get_task!(id)
    {:ok, _updated} = Todos.toggle_task(task)
    {:noreply, assign(socket, tasks: Todos.list_tasks())}
  end

  @impl true
  def handle_event("delete", %{"id" => id}, socket) do
    task = Todos.get_task!(id)
    {:ok, _deleted} = Todos.delete_task(task)
    {:noreply, assign(socket, tasks: Todos.list_tasks())}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="min-h-screen bg-base-200 py-10 px-4">
      <div class="card max-w-xl mx-auto bg-base-100 shadow-xl">
        <div class="card-body">
          <h1 class="card-title text-2xl justify-center mb-4">📝 Todo List - Elixir LiveView</h1>

          <.form for={@form} phx-change="validate" phx-submit="save" class="flex gap-2 mb-6">
            <div class="flex-1">
              <.input
                field={@form[:title]}
                type="text"
                placeholder="O que precisa ser feito?"
                class="input input-bordered w-full"
              />
            </div>
            <button type="submit" class="btn btn-primary mt-2">
              Adicionar
            </button>
          </.form>

          <div :if={@tasks == []} class="text-center text-base-content/60 py-6">
            Nenhuma tarefa cadastrada ainda.
          </div>

          <ul class="space-y-3">
            <li
              :for={task <- @tasks}
              class="flex items-center justify-between p-3 rounded-lg bg-base-200"
            >
              <div class="flex items-center gap-3">
                <input
                  type="checkbox"
                  checked={task.completed}
                  phx-click="toggle_complete"
                  phx-value-id={task.id}
                  class="checkbox checkbox-primary"
                />
                <span class={if task.completed, do: "line-through opacity-50", else: "font-medium"}>
                  <%= task.title %>
                </span>
              </div>

              <button
                phx-click="delete"
                phx-value-id={task.id}
                class="btn btn-error btn-xs text-white"
              >
                Excluir
              </button>
            </li>
          </ul>
        </div>
      </div>
    </div>
    """
  end
end
