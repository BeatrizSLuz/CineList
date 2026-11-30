
package br.com.cinelist.dao;

import br.com.cinelist.dto.FilmeDTO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class FilmeDAO {

    // CADASTRAR FILME
    public void cadastrar(FilmeDTO filme) throws Exception {

        String sql = "INSERT INTO filmes (nome, genero, ano) VALUES (?, ?, ?)";

        try (Connection con = new ConexaoDAO().conectar();
             PreparedStatement stmt = con.prepareStatement(sql)) {

            stmt.setString(1, filme.getNome());
            stmt.setString(2, filme.getGenero());
            stmt.setInt(3, filme.getAno());

            stmt.executeUpdate();
        }
    }

    // LISTAR FILMES
    public ArrayList<FilmeDTO> listar() throws Exception {

        ArrayList<FilmeDTO> lista = new ArrayList<>();

        String sql = "SELECT * FROM filmes";

        try (Connection con = new ConexaoDAO().conectar();
             PreparedStatement stmt = con.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {

                FilmeDTO filme = new FilmeDTO();

                filme.setId(rs.getInt("id"));
                filme.setNome(rs.getString("nome"));
                filme.setGenero(rs.getString("genero"));
                filme.setAno(rs.getInt("ano"));

                lista.add(filme);
            }
        }

        return lista;
    }

    // BUSCAR FILME PELO ID
    public FilmeDTO buscarPorId(int id) throws Exception {

        String sql = "SELECT * FROM filmes WHERE id = ?";

        try (Connection con = new ConexaoDAO().conectar();
             PreparedStatement stmt = con.prepareStatement(sql)) {

            stmt.setInt(1, id);

            try (ResultSet rs = stmt.executeQuery()) {

                if (rs.next()) {

                    FilmeDTO filme = new FilmeDTO();

                    filme.setId(rs.getInt("id"));
                    filme.setNome(rs.getString("nome"));
                    filme.setGenero(rs.getString("genero"));
                    filme.setAno(rs.getInt("ano"));

                    return filme;
                }
            }
        }

        return null;
    }

    // ATUALIZAR FILME
    public void atualizar(FilmeDTO filme) throws Exception {

        String sql = "UPDATE filmes SET nome = ?, genero = ?, ano = ? WHERE id = ?";

        try (Connection con = new ConexaoDAO().conectar();
             PreparedStatement stmt = con.prepareStatement(sql)) {

            stmt.setString(1, filme.getNome());
            stmt.setString(2, filme.getGenero());
            stmt.setInt(3, filme.getAno());
            stmt.setInt(4, filme.getId());

            stmt.executeUpdate();
        }
    }

    // EXCLUIR FILME
    public void excluir(int id) throws Exception {

        String sql = "DELETE FROM filmes WHERE id = ?";

        try (Connection con = new ConexaoDAO().conectar();
             PreparedStatement stmt = con.prepareStatement(sql)) {

            stmt.setInt(1, id);

            stmt.executeUpdate();
        }
    }
}
