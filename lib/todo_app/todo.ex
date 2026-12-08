defmodule TodoApp.Todos do
  import Ecto.Query
  alias TodoApp.Repo
  alias TodoApp.Todos.Task

  def list_tasks do
    Repo.all(from t in Task, order_by: [asc: t.inserted_at])
  end

  def create_task(attrs \\ %{}) do
    %Task{}
    |> Task.changeset(attrs)
    |> Repo.insert()
  end

  def change_task(%Task{} = task, attrs \\ %{}) do
    Task.changeset(task, attrs)
  end

  def get_task!(id), do: Repo.get!(Task, id)

  def toggle_task(%Task{} = task) do
    task
    |> Task.changeset(%{completed: !task.completed})
    |> Repo.update()
  end

  def delete_task(%Task{} = task) do
    Repo.delete(task)
  end
end
