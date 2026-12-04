<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Mensagens Recebidas | Franqui-Ar</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f7f6;
            color: #333;
            margin: 0;
            padding: 30px;
        }
        .container {
            max-width: 1100px;
            margin: 0 auto;
            background: #fff;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
        }
        .topo {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            border-bottom: 2px solid #4CAF50;
            padding-bottom: 15px;
        }
        h1 {
            margin: 0;
            color: #1b3b2b;
            font-size: 24px;
        }
        .btn-voltar {
            background-color: #4CAF50;
            color: white;
            text-decoration: none;
            padding: 10px 18px;
            border-radius: 5px;
            font-weight: bold;
            font-size: 14px;
        }
        .btn-voltar:hover {
            background-color: #439a46;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }
        th, td {
            padding: 12px 15px;
            text-align: left;
            border-bottom: 1px solid #ddd;
            font-size: 14px;
        }
        th {
            background-color: #1b3b2b;
            color: white;
        }
        tr:hover {
            background-color: #f1f8f4;
        }
        .vazio {
            text-align: center;
            padding: 30px;
            color: #777;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="topo">
        <h1>FRANQUI-AR | Mensagens de Contato</h1>
        <a href="contato.html" class="btn-voltar">← Voltar ao Formulário</a>
    </div>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Nome</th>
                <th>E-mail</th>
                <th>Telefone</th>
                <th>Tipo de Projeto</th>
                <th>Mensagem</th>
                <th>Data de Envio</th>
            </tr>
        </thead>
        <tbody>
            <%
                String url = "jdbc:mysql://localhost:3306/franqui_ar";
                String usuario = "root";
                String senha = "";

                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection conexao = DriverManager.getConnection(url, usuario, senha);
                    
                    // Busca as mensagens mais recentes primeiro
                    String sql = "SELECT * FROM contatos ORDER BY id DESC";
                    PreparedStatement stmt = conexao.prepareStatement(sql);
                    ResultSet rs = stmt.executeQuery();

                    boolean temRegistros = false;

                    while (rs.next()) {
                        temRegistros = true;
            %>
                        <tr>
                            <td><%= rs.getInt("id") %></td>
                            <td><strong><%= rs.getString("nome") %></strong></td>
                            <td><%= rs.getString("email") %></td>
                            <td><%= rs.getString("telefone") %></td>
                            <td><%= rs.getString("tipo") %></td>
                            <td><%= rs.getString("mensagem") %></td>
                            <td><%= rs.getTimestamp("data_envio") %></td>
                        </tr>
            <%
                    }

                    if (!temRegistros) {
            %>
                        <tr>
                            <td colspan="7" class="vazio">Nenhuma mensagem recebida até o momento.</td>
                        </tr>
            <%
                    }

                    rs.close();
                    stmt.close();
                    conexao.close();
                } catch (Exception e) {
            %>
                    <tr>
                        <td colspan="7" style="color: red;">Erro ao carregar mensagens: <%= e.getMessage() %></td>
                    </tr>
            <%
                }
            %>
        </tbody>
    </table>
</div>

</body>
</html>