
<%@ page import="br.com.cinelist.dao.FilmeDAO" %>
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    try {
        int id = Integer.parseInt(request.getParameter("id"));

        FilmeDAO dao = new FilmeDAO();

        dao.excluir(id);

        response.sendRedirect("listar.jsp");

    } catch (Exception e) {
        throw new ServletException("Erro ao excluir filme.", e);
    }
%>
<%@ page import="javax.servlet.ServletException" %>