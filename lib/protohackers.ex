defmodule Protohackers do
  @moduledoc """
  Documentation for `Protohackers`.
  """

  def listen_port(), do: base_port()
  def listen_port(x), do: base_port() + x

  defp base_port(), do: Application.fetch_env!(:protohackers, :base_port)
end
