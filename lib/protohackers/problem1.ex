defmodule Protohackers.Problem1 do
  use ThousandIsland.Handler

  require Logger

  @impl ThousandIsland.Handler
  def handle_data(data, socket, state) do
    {:ok, peer} = ThousandIsland.Socket.peername(socket)
    Logger.debug(log_helper(peer, data))

    with {:ok, parsed_json} <- Jason.decode(data),
         %{"method" => method, "number" => number} <- parsed_json,
         "isPrime" <- method,
         true <- is_integer(number) do
      ThousandIsland.Socket.send(socket, data)
      {:continue, state}
    else
      err ->
        Logger.error(log_helper(peer, err))
        ThousandIsland.Socket.send(socket, "ERROR")
        {:close, state}
    end
  end

  defp log_helper({remote_address, port}, message), do: "#{remote_address}:#{port} #{message}"
end
