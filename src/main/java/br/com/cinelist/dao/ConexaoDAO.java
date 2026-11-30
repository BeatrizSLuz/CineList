
package br.com.cinelist.dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class ConexaoDAO {

    public Connection conectar() throws Exception {

        String url = "jdbc:mysql://localhost:3306/cinelist";
        String usuario = "root";
        String senha = "Estrogonofe123";

        Class.forName("com.mysql.cj.jdbc.Driver");

        return DriverManager.getConnection(
                url, usuario, senha
        );
    }
}
