# ASCII Art Web

## Description

ASCII Art Web is a web application written in Go that allows users to generate ASCII art from text using different banner styles. Users can enter text into a web form, select a banner style, and see the resulting ASCII art displayed in the browser.

Supported banners:

- shadow  
- standard  
- thinkertoy  

The project demonstrates:

- Building an HTTP server with Go  
- Handling HTML forms  
- Rendering dynamic content using Go templates  
- Clean project structuring using internal packages  
- Dockerizing a Go web application using a multi-stage build  

---

## Authors

- Francis Awuor  
- Samuel Thuku  
- Harrington Kikaya  

---

# ✨ Features

- Generate ASCII art from user input
- Multiple banner styles (standard, shadow, thinkertoy)
- Proper error handling for invalid characters
- Structured Go project using `handlers` and `internal` packages
- Unit tests included
- Dockerized for easy deployment

---

# 🛠 Requirements

- Go 1.24+
- Docker (optional, for containerized setup)
- Web browser

---

# 🚀 Usage (Without Docker)

## 1. Clone the repository

```bash
git clone https://learn.zone01kisumu.ke/git/hakikaya/ascii-art-web-dockerize.git
cd ascii-art-web
```

## 2. Run the server

```bash
go run .
```

Open your browser and go to:

```
http://localhost:8080
```

Enter your text, choose a banner, and click submit to generate ASCII art.

---

# 🐳 Running with Docker

This project uses a **multi-stage Docker build** to produce a lightweight and production-ready image.

## 1. Build the Docker image

From the project root directory:

```bash
docker build -t ascii-art-web .
```

## 2. Run the Docker container

```bash
docker run -p 8080:8080 ascii-art-web
```

Now open your browser and visit:

```
http://localhost:8080
```

---

# 📁 Project Structure

```
ascii-art-web/
│── main.go
│── go.mod
│── Dockerfile
│── README.md
│
├── banners/
│   ├── shadow.txt
│   ├── standard.txt
│   └── thinkertoy.txt
│
├── handlers/
│   ├── ascii.go
│   └── ascii_test.go
│
├── internal/
│   └── ascii/
│       ├── service.go
│       ├── service_test.go
│       └── testdata/
│
└── templates/
    └── index.html
```

---

# ⚙ Implementation Details

## 🧠 How It Works

1. The user submits text through an HTML form.
2. The server reads the selected banner file from the `banners/` directory.
3. The banner file is parsed into a map of `rune → ASCII art pattern`.
4. The input text is converted into ASCII art using this map.
5. The result is rendered dynamically using Go templates.

---

## Algorithm Overview

### 1. Banner Loading

- Load the selected banner file.
- Parse it into a map of `rune → ASCII art lines`.
- Handle file and parsing errors appropriately.

### 2. Text Rendering

- Split the input text by newlines.
- For each line:
  - For each character:
    - Look up the ASCII art in the banner map.
    - Return an error if the character is not supported.
  - Combine each row of the characters to form the ASCII art output.
- Join all rendered lines and write to the response writer.

### 3. Web Server

- Serve HTML templates for the main page and ASCII art display.
- Accept form submissions via `POST /ascii-art`.
- Retrieve input text and banner choice using `r.FormValue`.
- Pass the input to the ASCII generator service.
- Return appropriate HTTP status codes:
  - 200 – Success
  - 400 – Invalid input
  - 404 – Page not found
  - 500 – Internal server error

### 4. Template Rendering

- Go templates dynamically inject:
  - User input  
  - Banner choice  
  - ASCII art results  
- Errors are displayed in the template when they occur.

---

# 🚧 Future Improvements

- Add more banner styles
- Improve UI styling
- Add JSON API endpoint
- Add input validation enhancements
- Deploy to a cloud platform (Render, Railway, etc.)

---

## 📜 License

This project is for educational purposes.
