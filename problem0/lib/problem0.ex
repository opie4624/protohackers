defmodule Problem0 do
  require Logger

  def accept(port) do
defmodule DemoWeb.PageLive do
  use DemoWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(number: 0)
     |> assign(form: to_form(%{}))}
  end

  def render(assigns) do
    ~H"""
    <%= @number %> <br />
    <.button phx-click="sub">--</.button>
    <.button phx-click="add">++</.button>

    <.simple_form for={@form} phx-submit="adding_more">
      <.input field={@form[:add_amount]} value="5"/>
      <.button>Add more</.button>
    </.simple_form>
    """
  end

  def handle_event("add", _params, socket) do
    {:noreply,
     socket
     |> assign(number: socket.assigns.number + 1)}
  end

  def handle_event("sub", _params, socket) do
    {:noreply,
     socket
     |> assign(number: socket.assigns.number - 1)}
  end

  def handle_event("adding_more", %{"add_amount" => added_amount}, socket) do
    {:noreply, socket
     |> assign(number: socket.assigns.number + String.to_integer(added_amount))}
  end
end
defmodule DemoWeb.PageLive do
  use DemoWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(number: 0)
     |> assign(form: to_form(%{}))}
  end

  def render(assigns) do
    ~H"""
    <%= @number %> <br />
    <.button phx-click="sub">--</.button>
    <.button phx-click="add">++</.button>

    <.simple_form for={@form} phx-submit="adding_more">
    <.input field={@form[:add_amount]} value="5"/>
    <.button>Add more</.button>
    </.simple_form>
    """
  end

  def handle_event("add", _params, socket) do
    {:noreply,
     socket
     |> assign(number: socket.assigns.number + 1)}
  end

  def handle_event("sub", _params, socket) do
    {:noreply,
     socket
     |> assign(number: socket.assigns.number - 1)}
  end

  def handle_event("adding_more", %{"add_amount" => added_amount}, socket) do
    {:noreply, socket
    |> assign(number: socket.assigns.number + String.to_integer(added_amount))}
  end
end
defmodule DemoWeb.PageLive do
  use DemoWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(number: 0)
     |> assign(form: to_form(%{}))}
  end

  def render(assigns) do
    ~H"""
    <%= @number %> <br />
    <.button phx-click="sub">--</.button>
    <.button phx-click="add">++</.button>

    <.simple_form for={@form} phx-submit="adding_more">
    <.input field={@form[:add_amount]} value="5"/>
    <.button>Add more</.button>
    </.simple_form>
    """
  end

  def handle_event("add", _params, socket) do
    {:noreply,
     socket
     |> assign(number: socket.assigns.number + 1)}
  end

  def handle_event("sub", _params, socket) do
    {:noreply,
     socket
     |> assign(number: socket.assigns.number - 1)}
  end

  def handle_event("adding_more", %{"add_amount" => added_amount}, socket) do
    {:noreply, socket
    |> assign(number: socket.assigns.number + String.to_integer(added_amount))}
  end
end
defmodule DemoWeb.PageLive do
  use DemoWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(number: 0)
     |> assign(form: to_form(%{}))}
  end

  def render(assigns) do
    ~H"""
    <%= @number %> <br />
    <.button phx-click="sub">--</.button>
    <.button phx-click="add">++</.button>

    <.simple_form for={@form} phx-submit="adding_more">
    <.input field={@form[:add_amount]} value="5"/>
    <.button>Add more</.button>
    </.simple_form>
    """
  end

  def handle_event("add", _params, socket) do
    {:noreply,
     socket
     |> assign(number: socket.assigns.number + 1)}
  end

  def handle_event("sub", _params, socket) do
    {:noreply,
     socket
     |> assign(number: socket.assigns.number - 1)}
  end

  def handle_event("adding_more", %{"add_amount" => added_amount}, socket) do
    {:noreply, socket
    |> assign(number: socket.assigns.number + String.to_integer(added_amount))}
  end
end
defmodule DemoWeb.PageLive do
  use DemoWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok,
     socket
     |> assign(number: 0)
     |> assign(form: to_form(%{}))}
  end

  def render(assigns) do
    ~H"""
    <%= @number %> <br />
    <.button phx-click="sub">--</.button>
    <.button phx-click="add">++</.button>

    <.simple_form for={@form} phx-submit="adding_more">
    <.input field={@form[:add_amount]} value="5"/>
    <.button>Add more</.button>
    </.simple_form>
    """
  end

  def handle_event("add", _params, socket) do
    {:noreply,
     socket
     |> assign(number: socket.assigns.number + 1)}
  end

  def handle_event("sub", _params, socket) do
    {:noreply,
     socket
     |> assign(number: socket.assigns.number - 1)}
  end

  def handle_event("adding_more", %{"add_amount" => added_amount}, socket) do
    {:noreply, socket
    |> assign(number: socket.assigns.number + String.to_integer(added_amount))}
  end
end
    {:ok, socket} = :gen_tcp.listen(port, [:binary, packet: :raw, active: false, reuseaddr: true])
    Logger.info("Accepting connecctions on port #{port}")
    loop_acceptor(socket)
  end

  defp loop_acceptor(socket) do
    {:ok, client} = :gen_tcp.accept(socket)
    {:ok, pid} = Task.Supervisor.start_child(Problem0.TaskSupervisor, fn -> serve(client) end)
    :ok = :gen_tcp.controlling_process(client, pid)
    loop_acceptor(socket)
  end

  defp serve(socket) do
    socket
    |> read_line()
    |> write_line(socket)

    serve(socket)
  end

  defp read_line(socket) do
    {:ok, data} = :gen_tcp.recv(socket, 0)
    data
  end

  defp write_line(line, socket) do
    :gen_tcp.send(socket, line)
  end
end
