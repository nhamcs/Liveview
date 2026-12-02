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
end
