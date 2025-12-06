<!-- src/main/webapp/WEB-INF/jsp/note-form.jsp -->

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${note.id == null ? 'Add New Note' : 'Edit Note'}</title>
    <style>
        body { font-family: Arial, sans-serif; }
        form { max-width: 600px; }
        label { display: block; margin: 10px 0 5px; }
        input, textarea { width: 100%; padding: 8px; }
        button { margin-top: 10px; padding: 10px; }
    </style>
</head>
<body>
    <h1>${note.id == null ? 'Add New Note' : 'Edit Note'}</h1>
    <form:form action="/save" method="post" modelAttribute="note">
        <form:hidden path="id" />
        <label for="title">Title:</label>
        <form:input path="title" id="title" required="required" />
        
        <label for="content">Content:</label>
        <form:textarea path="content" id="content" rows="5" />
        
        <button type="submit">Save</button>
    </form:form>
    <a href="/">Back to List</a>
</body>
</html>