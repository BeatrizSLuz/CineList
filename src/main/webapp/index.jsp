
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>CineList - Início</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="container">

    <h1>🎬 CineList</h1>
    <p class="subtitulo">Seu catálogo de filmes</p>

    <div class="card">

        <h2>Cadastrar novo filme</h2>

        <form action="salvar.jsp" method="post">

            <label>Nome do filme:</label>
            <input type="text" name="nome" required>

            <label>Gênero:</label>
            <input type="text" name="genero" required>

            <label>Ano de lançamento:</label>
            <input type="number" name="ano"
                   min="1888" max="2100" required>

            <button type="submit">Cadastrar filme</button>

        </form>

        <a href="listar.jsp" class="link">
            Ver filmes cadastrados
        </a>

    </div>

</div>

</body>
</html>
