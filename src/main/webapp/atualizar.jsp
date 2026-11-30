
<%@ page import="br.com.cinelist.dao.FilmeDAO" %>
<%@ page import="br.com.cinelist.dto.FilmeDTO" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    request.setCharacterEncoding("UTF-8");

    try {
        int id = Integer.parseInt(request.getParameter("id"));
        String nome = request.getParameter("nome");
        String genero = request.getParameter("genero");
        int ano = Integer.parseInt(request.getParameter("ano"));

        FilmeDTO filme = new FilmeDTO();

        filme.setId(id);
        filme.setNome(nome);
        filme.setGenero(genero);
        filme.setAno(ano);

        FilmeDAO dao = new FilmeDAO();

        dao.atualizar(filme);

        response.sendRedirect("listar.jsp");

    } catch (Exception e) {
        throw new ServletException("Erro ao atualizar filme.", e);
    }
%>
<%@ page import="javax.servlet.ServletException" %>