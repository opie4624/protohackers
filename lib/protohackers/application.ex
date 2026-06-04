defmodule Protohackers.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      {ThousandIsland, port: Protohackers.listen_port(0), handler_module: Protohackers.Problem0},
      {ThousandIsland,
       port: Protohackers.listen_port(1),
       handler_module: Protohackers.Problem1,
       transport_options: [packet: :line, packet_size: 1024 * 100]}
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Protohackers.Supervisor]
    Supervisor.start_link(children, opts)
  end
end
