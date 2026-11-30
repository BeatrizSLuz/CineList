
<%@ page import="java.util.ArrayList" %>
<%@ page import="javax.servlet.ServletException" %>
<%@ page import="br.com.cinelist.dao.FilmeDAO" %>
<%@ page import="br.com.cinelist.dto.FilmeDTO" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    FilmeDAO dao = new FilmeDAO();
    ArrayList<FilmeDTO> filmes;

    try {
        filmes = dao.listar();
    } catch (Exception e) {
        throw new ServletException("Erro ao listar filmes.", e);
    }
%>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>CineList - Filmes</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="container">

    <h1>🎬 Filmes cadastrados</h1>

    <div class="card">

        <% if (filmes.isEmpty()) { %>

            <p>Nenhum filme cadastrado ainda.</p>

        <% } else { %>

            <% for (FilmeDTO filme : filmes) { %>

                <div class="filme">

                    <h2><%= filme.getNome() %></h2>

                    <p>Gênero: <%= filme.getGenero() %></p>

                    <p>Ano: <%= filme.getAno() %></p>

                    <a class="botao editar"
                       href="editar.jsp?id=<%= filme.getId() %>">
                        Editar
                    </a>

                    <a class="botao excluir"
                       href="excluir.jsp?id=<%= filme.getId() %>"
                       onclick="return confirm('Deseja excluir este filme?')">
                        Excluir
                    </a>

                </div>

            <% } %>

        <% } %>

        <a href="index.jsp" class="link">
            Voltar ao início
        </a>

    </div>

</div>

</body>
</html>
