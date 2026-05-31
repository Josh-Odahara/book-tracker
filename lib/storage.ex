defmodule BookTracker.Storage do
  @moduledoc """
  Save and Load logic for book tracker
  """
  @doc """
  Reading the contents of books.json
  Decoding the contents of the JSON file and returning the content
  """
  def load(path \\ "books.json") do
   with {:ok, contents} <- File.read(path),
        {:ok, books} <- Jason.decode(contents) do
        {:ok, books}
    else
      {:error, :enoent} -> {:ok, []}
      {:error, reason} -> {:error, "#{reason} not found."}
    end
  end

  @doc """
  This will save your books and encode it back to JSON
  Will return with "Tracker Saved!"
  """
  def save(books, path \\ "books.json") do
    # Encode a files and creates/updates books.json with a return of {:ok, "Book saved!"}
    # Error clause with reason
    with {:ok, json} <- Jason.encode(books, pretty: true),
    :ok <- File.write(path, json) do
      {:ok, "Book saved!"}
    else
      {:error, reason} -> {:error, reason}
    end
  end
end
