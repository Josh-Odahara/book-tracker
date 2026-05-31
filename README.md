# BookTracker
A CLI tool built with ELixir for managing a personal reading list. 

## Features
- Add books with title, author and reading status
- List all books in your collection
- Find a book by title
- Update reading status (unread/read)
- Rate books 1-5 after reading
- Filter books by read or unread status

## Tech Stack
- Elixir
- JSON (JSON parsing)
- ExUnit (testing)

## Running the project
- mix deps.get
- iex.bat -S mix

## Example Usage
BookTracker.add("TITLE", "AUTHOR") 
BookTracker.list()
BookTracker.find_title("TITLE")
BookTracker.update_status("TITLE", "read")
BookTracker.rate("TITLE", 5)
BookTracker.list_by_status("read")
