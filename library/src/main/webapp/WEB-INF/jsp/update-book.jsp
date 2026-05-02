<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Book</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
    <div class="container animate-fade-in" style="max-width: 600px;">
        <h1>Update Book</h1>

        <div class="glass-panel">
            <form action="/save" method="post">
                <!-- Hidden ID field for update -->
                <input type="hidden" name="id" value="${book.id}">

                <div class="form-group">
                    <label for="title">Book Title</label>
                    <input type="text" id="title" name="title" value="${book.title}" required>
                </div>

                <div class="form-group">
                    <label for="genre">Genre</label>
                    <input type="text" id="genre" name="genre" value="${book.genre}" required>
                </div>

                <div class="form-group">
                    <label for="publicationYear">Publication Year</label>
                    <input type="number" id="publicationYear" name="publicationYear" value="${book.publicationYear}" required min="1000" max="2100">
                </div>

                <div class="form-group">
                    <label for="author">Author</label>
                    <select id="author" name="author.id" required>
                        <c:forEach var="auth" items="${authors}">
                            <option value="${auth.id}" <c:if test="${auth.id == book.author.id}">selected</c:if>>
                                ${auth.name}
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <div style="display: flex; gap: 1rem; margin-top: 2rem;">
                    <button type="submit" class="btn btn-primary" style="flex: 1;">Update Book</button>
                    <a href="/" class="btn btn-secondary" style="flex: 1;">Cancel</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
