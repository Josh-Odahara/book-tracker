defmodule BookTrackerTest do
  use ExUnit.Case
  doctest BookTracker

  @test_path "test_books.json"

  setup do
    File.write(@test_path, "[]")
    on_exit(fn -> File.rm(@test_path) end)
    :ok
  end

  test "add/2 adds a book title and author to your book collection" do
    result = BookTracker.add("1984", "George Orwell", @test_path)
    assert result == {:ok, "1984 added to tracker!"}
    {:ok, books} = BookTracker.list(@test_path)
    assert length(books) == 1
  end

  test "list/1 shows a list of all books in your tracker" do
    result = BookTracker.add("1984", "George Orwell", @test_path)
    assert result == {:ok, "1984 added to tracker!"}
    {:ok, books} = BookTracker.list(@test_path)
    assert length(books) == 1
  end

  test "find_title/2 finds the book map via the title value" do
    BookTracker.add("1984", "George Orwell", @test_path)
    found = BookTracker.find_title("1984", @test_path)
    assert found == {:ok, %{"title" => "1984", "author" => "George Orwell", "rating" => nil, "status" => "unread"}}
  end

  test "find_title/2 returns an error message when the title is not found" do
    assert BookTracker.find_title("title", @test_path) == {:error, "title not found in tracker. Please add it to your tracker first."}
  end

  test "update_status/3 updates a book's status" do
    BookTracker.add("1984", "George Orwell", @test_path)
    result = BookTracker.update_status("1984", "read", @test_path)
    assert result == {:ok, "1984 status updated to read!"}
    {:ok, book} =
      BookTracker.find_title("1984", @test_path)
      assert book["status"] == "read"
  end

  test "update_status/3 returns an error message when a title is not found" do
    assert BookTracker.update_status("title", "author", @test_path) == {:error, "title not found in tracker."}
  end

  test "rate/3 leaves a rating of 1-5 on a book" do
    BookTracker.add("1984", "George Orwell", @test_path)
    BookTracker.rate("1984", "read", @test_path)
    result = BookTracker.rate("1984", 5, @test_path)
    assert result == {:ok, "5 out of 5 has been added for 1984"}
    {:ok, book} =
      BookTracker.find_title("1984", @test_path)
      assert book["rating"] == 5
  end

  test "rate/3 returns an error message when a title is not found" do
  assert BookTracker.rate("1984", 5, @test_path) == {:error, "1984 not found in tracker."}
 end

 test "rate/3 returns an error message when a rating is below 1 or above 5" do
   assert BookTracker.rate("1984", 6, @test_path) == {:error, "Rating must be between 1 and 5"}
 end

  test "list_by_status/2 lists read books" do
    BookTracker.add("1984", "George Orwell", @test_path)
    result = BookTracker.list_by_status("read", @test_path)
    assert result == {:ok, []}
  end

  test "list_by_status/2 gives an empty list if nothing is found with that status" do
    BookTracker.add("1984", "George Orwell", @test_path)
    result = BookTracker.list_by_status("_", @test_path)
    assert result == {:ok, []}
  end

end
