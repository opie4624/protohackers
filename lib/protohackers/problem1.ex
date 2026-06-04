defmodule Protohackers.Problem1 do
  use ThousandIsland.Handler

  require Logger

  @impl ThousandIsland.Handler
  def handle_data(data, socket, state) do
    Logger.debug(data)

    with {:ok, parsed_json} <- Jason.decode(data),
         %{"method" => method, "number" => number} <- parsed_json,
         "isPrime" <- method,
         true <- is_integer(number) do
      ThousandIsland.Socket.send(socket, data)
      {:continue, state}
    else
      err ->
        Logger.error(err)
        ThousandIsland.Socket.send(socket, "ERROR")
        {:close, state}
    end
  end
end
