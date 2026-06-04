defmodule Protohackers.Problem1 do
  use ThousandIsland.Handler

  require Logger

  @impl ThousandIsland.Handler
  def handle_data(data, socket, state) do
    {:ok, peer} = ThousandIsland.Socket.peername(socket)
    Logger.debug(log_helper(peer, "Got request: #{data}"))

    Logger.debug(log_helper(peer, inspect(state)))

    with {:ok, parsed_json} <- Jason.decode(data),
         %{"method" => method, "number" => number} <- parsed_json,
         "isPrime" <- method,
         true <- is_number(number) do
      response = %{"method" => method, "prime" => is_prime?(number)}
      json_response = Jason.encode!(response) <> "\n"
      Logger.debug(log_helper(peer, "Sending response: #{json_response}"))
      ThousandIsland.Socket.send(socket, json_response)
      {:continue, state}
    else
      err ->
        Logger.error(log_helper(peer, err))
        ThousandIsland.Socket.send(socket, "ERROR" <> "\n")
        {:close, state}
    end
  end

  def is_prime?(n) when n in [2, 3], do: true

  def is_prime?(n) when n > 1 and is_integer(n) do
    floored_sqrt =
      :math.sqrt(n)
      |> Float.floor()
      |> round

    !Enum.any?(2..floored_sqrt, &(rem(n, &1) == 0))
  end

  def is_prime?(_), do: false

  defp log_helper({remote_address_octets, port}, message) do
    remote_address = :inet_parse.ntoa(remote_address_octets) |> to_string()
    "#{remote_address}:#{port} #{message}"
  end
end
