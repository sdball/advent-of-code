defmodule Aoc.Input do
  @moduledoc """
  Puzzle inputs, cached at `inputs/YYYY/DD.txt`.

  The `inputs/` directory is gitignored: the Advent of Code author asks that
  inputs not be published.

  A missing input is downloaded once, then read from disk. Downloading needs
  your adventofcode.com `session` cookie, taken from the first of:

    * the `AOC_SESSION` environment variable
    * the file `~/.config/aoc/session`

  The site asks automated tools to identify themselves; set `AOC_USER_AGENT`
  to something with a way to contact you (e.g. your repo URL).
  """

  @root Path.expand("../../inputs", __DIR__)

  def root, do: @root

  def path(year, day), do: Path.join([root(), "#{year}", "#{pad(day)}.txt"])

  def exists?(year, day), do: File.exists?(path(year, day))

  @doc "Reads the input for a puzzle, downloading it first if it isn't cached."
  def read!(year, day) do
    unless exists?(year, day), do: fetch!(year, day)
    File.read!(path(year, day))
  end

  @doc "Downloads and caches the input for a puzzle. Never re-downloads a cached input."
  def fetch!(year, day) do
    path = path(year, day)

    if File.exists?(path) do
      path
    else
      ensure_unlocked!(year, day)
      body = get!("/#{year}/day/#{day}/input", "#{year} day #{day} input")
      File.mkdir_p!(Path.dirname(path))
      File.write!(path, body)
      path
    end
  end

  @doc false
  # GET an adventofcode.com path with the session cookie; raises on failure.
  def get!(path, what) do
    response =
      Req.get!("https://adventofcode.com" <> path,
        headers: [cookie: "session=#{session!()}", user_agent: user_agent()],
        redirect: false,
        retry: false
      )

    case response do
      %{status: 200, body: body} ->
        body

      %{status: status, body: body} ->
        raise "could not fetch #{what} (HTTP #{status}): #{String.slice(to_string(body), 0, 200)}"
    end
  end

  @doc "When the puzzle for `year`/`day` unlocks: midnight US Eastern (UTC-5)."
  def unlocks_at(year, day) do
    DateTime.new!(Date.new!(year, 12, day), ~T[05:00:00], "Etc/UTC")
  end

  def unlocked?(year, day), do: DateTime.compare(DateTime.utc_now(), unlocks_at(year, day)) != :lt

  @doc false
  def ensure_unlocked!(year, day) do
    unless unlocked?(year, day) do
      raise "#{year} day #{day} unlocks at #{unlocks_at(year, day)}; not fetching yet"
    end
  end

  defp session! do
    session_file = Path.expand("~/.config/aoc/session")

    cond do
      (session = System.get_env("AOC_SESSION")) not in [nil, ""] ->
        String.trim(session)

      File.exists?(session_file) ->
        session_file |> File.read!() |> String.trim()

      true ->
        raise """
        no Advent of Code session found.

        Log in to adventofcode.com, copy the value of the `session` cookie, and either
        export AOC_SESSION=... or save it to ~/.config/aoc/session
        """
    end
  end

  defp user_agent, do: System.get_env("AOC_USER_AGENT", "elixir-aoc-input-cache (Req)")

  defp pad(day), do: day |> Integer.to_string() |> String.pad_leading(2, "0")
end
