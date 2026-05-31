defmodule BookTracker do
  @moduledoc """
  CLI tool for tracking books read
  Handles Add, List, Find, Update that status of "read" or "unread", Rate only if the book status is "read" and List by status "unread"/"read"
  """

  @doc """
  Add a book with title, author and status of "unread"
  Returns {:ok, "Book added to tracker!"}
  """
  def add(title, author, path \\ "books.json") do
    with {:ok, books} <- BookTracker.Storage.load(path) do
         new_book = %{title: title, author: author, status: "unread", rating: nil}
         updated_book = books ++ [new_book]
         BookTracker.Storage.save(updated_book, path)
         {:ok, "#{title} added to tracker!"}
    else
        {:error, reason} -> {:error, reason}
    end
  end

  @doc """
  Returns a list of all books within your tracker
  """
  def list(path \\ "books.json") do
    BookTracker.Storage.load(path)
  end

  @doc """
  Function can search data by book title
  Returns {:ok, "Book Title not found in tracker. Please add it to your tracker first."} when no error
  """
  def find_title(title, path \\ "books.json") do
    case BookTracker.Storage.load(path) do
      {:ok, books} ->
        case Enum.find(books, fn book -> book["title"] == title end) do
          nil -> {:error, "#{title} not found in tracker. Please add it to your tracker first."}
          book -> {:ok, book}
        end
      {:error, reason} -> {:error, reason}
    end
  end

  @doc """
  # Update the status of a book from "unread" to "read"
  # Returns updated map
  """
  def update_status(title, status, path \\ "books.json") do
    case BookTracker.Storage.load(path) do
      {:ok, books} ->
        book = Enum.find(books, fn book -> book["title"] == title end)
        case book do
          nil -> {:error, "#{title} not found in tracker."}
          _ ->
            updated_books = Enum.map(books, fn book ->
            if book["title"] == title do
            Map.put(book,"status", status)
        else
            book
            end
          end)
          BookTracker.Storage.save(updated_books, path)
          {:ok, "#{title} status updated to #{status}!"}
        end
      {:error, reason} -> {:error, reason}
    end
  end

  @doc """
  # Add a rate of 1-5 to your book, only when status is "read"
  # Returns an error message when  title is not found and when a rating is above 5 and below 1
  """
  def rate(title, rating, path \\ "books.json")
  def rate(title, rating, path) when rating >= 1 and rating <= 5 do
    case BookTracker.Storage.load(path) do
      {:ok, books} ->
        book = Enum.find(books, fn book -> book["title"] == title end)
        case book do
          nil -> {:error, "#{title} not found in tracker."}
          _ -> updated_rate = Enum.map(books, fn book ->
            if book["title"] == title do
              Map.put(book, "rating", rating)
            else
              book
            end
          end)
        BookTracker.Storage.save(updated_rate, path)
        {:ok, "#{rating} out of 5 has been added for #{title}"}
        end
        {:error, reason} -> {:error, reason}
    end
  end
  def rate(_title, _rating, _path) do
    {:error, "Rating must be between 1 and 5"}
  end

  @doc """
  # Returns a list of all books within your tracker that have status of "read" and "unread" separated
  """
  def list_by_status(status, path \\ "books.json") do
    case BookTracker.Storage.load(path) do
      {:ok, books} ->
        filtered_books = Enum.filter(books, fn book -> book["status"] == status end)
        {:ok, filtered_books}
        {:error, reason} -> {:error, reason}
    end
  end
end
