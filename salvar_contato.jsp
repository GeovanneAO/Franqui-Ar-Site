<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    request.setCharacterEncoding("UTF-8");

    String nome = request.getParameter("nome");
    String email = request.getParameter("email");
    String telefone = request.getParameter("telefone");
    String tipo = request.getParameter("tipo");
    String mensagem = request.getParameter("mensagem");

    String url = "jdbc:mysql://localhost:3306/franqui_ar";
    String usuario = "root";
    String senha = "";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conexao = DriverManager.getConnection(url, usuario, senha);

        String sql = "INSERT INTO contatos (nome, email, telefone, tipo, mensagem) VALUES (?, ?, ?, ?, ?)";
        PreparedStatement stmt = conexao.prepareStatement(sql);
        
        stmt.setString(1, nome);
        stmt.setString(2, email);
        stmt.setString(3, telefone);
        stmt.setString(4, tipo);
        stmt.setString(5, mensagem);

        stmt.executeUpdate();
        stmt.close();
        conexao.close();

        // Faz o navegador exibir um alerta de sucesso e voltar para a página de contato
        out.println("<script>");
        out.println("alert('Mensagem enviada e guardada na base de dados com sucesso!');");
        out.println("window.location.href = 'contato.html';");
        out.println("</script>");
        
    } catch (Exception e) {
        // Se der erro, avisa e volta para trás sem perder o que foi digitado
        out.println("<script>");
        out.println("alert('Erro ao guardar na base de dados.');");
        out.println("window.history.back();");
        out.println("</script>");
    }
%>