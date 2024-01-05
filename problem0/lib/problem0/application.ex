defmodule Problem0.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      {Task.Supervisor, name: Problem0.TaskSupervisor},
      {Task, fn -> Problem0.accept(listen_port()) end}
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Problem0.Supervisor]
    Supervisor.start_link(children, opts)
  end

  defp listen_port, do:
    Application.fetch_env!(:problem0, :listen_port)
end
