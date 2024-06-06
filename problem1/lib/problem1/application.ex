defmodule Problem1.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      {Task.Supervisor, name: Problem1.TaskSupervisor},
      {Task, fn -> Problem1.accept(listen_port()) end}
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Problem1.Supervisor]
    Supervisor.start_link(children, opts)
  end
  
  defp listen_port, do:
    Application.fetch_env!(:problem1, :listen_port)
end
