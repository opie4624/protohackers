defmodule Problem1.MixProject do
  use Mix.Project

  def project do
    [
      app: :problem1,
      version: "0.1.0",
      elixir: "~> 1.16",
      start_permanent: Mix.env() == :prod,
      deps: deps()
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      extra_applications: [:logger],
      mod: {Problem1.Application, []},
      env: [listen_port: 4040]
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:thousand_island, "~> 1.0"},
      {:jason, "~> 1.4"}
    ]
  end
end
