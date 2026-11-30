
<%@ page import="br.com.cinelist.dao.FilmeDAO" %>
<%@ page import="br.com.cinelist.dto.FilmeDTO" %>
<%@ page import="javax.servlet.ServletException" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    request.setCharacterEncoding("UTF-8");

    try {
        String nome = request.getParameter("nome");
        String genero = request.getParameter("genero");
        int ano = Integer.parseInt(request.getParameter("ano"));

        FilmeDTO filme = new FilmeDTO();

        filme.setNome(nome);
        filme.setGenero(genero);
        filme.setAno(ano);

        FilmeDAO dao = new FilmeDAO();
        dao.cadastrar(filme);

        response.sendRedirect("listar.jsp");

    } catch (Exception e) {
        throw new ServletException("Erro ao cadastrar filme.", e);
    }
%>
