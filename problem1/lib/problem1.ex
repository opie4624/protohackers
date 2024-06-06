defmodule Problem1 do
  require Logger
  
  def accept(port) do
    {:ok, socket} = :gen_tcp.listen(port, [:binary, packet: :line, active: false, reuseaddr: true])
    Logger.info("Accepting connections on port #{port}")
    loop_acceptor(socket)
  end
  
  defp loop_acceptor(socket) do
    {:ok, client} = :gen_tcp.accept(socket)
    {:ok, pid} = Task.Supervisor.start_child(Problem1.TaskSupervisor, fn -> serve(client) end)

    :ok = :gen_tcp.controlling_process(client, pid)
    
    loop_acceptor(socket)
  end
  
  defp serve(socket) do
    case :gen_tcp.recv(socket, 0) do
      {:ok, data} ->
        with {:ok, %{"method" => method, "number" => number}} = Jason.decode(data)
        do

          Logger.debug("Received: #{data}")
          Logger.debug("Number: #{number}")
          
          case method do
            "isPrime" ->
              Logger.debug("IsPrime? #{is_prime?(number)}")
              response = generate_prime_response(number)
              Logger.debug("Response: #{response}")
              :gen_tcp.send(socket, response <> "\n")

            _ ->
              Logger.debug("Sending error response")
                :gen_tcp.send(socket, Jason.encode!(%{"method" => method, "error" => true}) <> "\n")
          end
        else
          _ -> :gen_tcp.send(socket, Jason.encode!(%{"error" => true}) <> "\m")
        end
    
        serve(socket)
        
      {:error, :closed} -> :gen_tcp.shutdown(socket, :read_write)
    end
  end

  defp generate_prime_response(number) when is_integer(number) do
    Jason.encode!(%{"method" => "isPrime", "prime" => is_prime?(number)})
  end
  
  defp generate_prime_response(_), do: Jason.encode!(%{"method" => "isPrime", "error" => true})

  defp is_prime?(n) when n in [2, 3], do: true
  defp is_prime?(n) when n>1 do
    floored_sqrt = :math.sqrt(n)
    |> Float.floor
    |> round
    !Enum.any?(2..floored_sqrt, &(rem(n, &1) == 0))
  end
  defp is_prime?(_), do: false
end
