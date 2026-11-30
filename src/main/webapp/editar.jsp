
<%@ page import="br.com.cinelist.dao.FilmeDAO" %>
<%@ page import="br.com.cinelist.dto.FilmeDTO" %>
<%@ page import="javax.servlet.ServletException" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    int id = Integer.parseInt(request.getParameter("id"));

    FilmeDAO dao = new FilmeDAO();
    FilmeDTO filme;

    try {
        filme = dao.buscarPorId(id);
    } catch (Exception e) {
        throw new ServletException("Erro ao buscar filme.", e);
    }

    if (filme == null) {
        response.sendRedirect("listar.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Editar filme</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="container">

    <h1>Editar filme</h1>

    <div class="card">

        <form action="atualizar.jsp" method="post">

            <input type="hidden" name="id"
                   value="<%= filme.getId() %>">

            <label>Nome do filme:</label>
            <input type="text" name="nome"
                   value="<%= filme.getNome() %>" required>

            <label>Gênero:</label>
            <input type="text" name="genero"
                   value="<%= filme.getGenero() %>" required>

            <label>Ano de lançamento:</label>
            <input type="number" name="ano"
                   value="<%= filme.getAno() %>"
                   min="1888" max="2100" required>

            <button type="submit">Salvar alterações</button>

        </form>

        <a href="listar.jsp" class="link">
            Cancelar
        </a>

    </div>

</div>

</body>
</html>
