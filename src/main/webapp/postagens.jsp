<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="model.Postagem" %>
<jsp:include page="header.jsp" />

<div class="container">
    <h1>Notícias e artigos</h1>
    <p class="post-lead">Publicações da comunidade.</p>
    <% List<Postagem> postagens = (List<Postagem>) request.getAttribute("postagens"); %>
    
    <% if (postagens == null || postagens.isEmpty()) { %>
        <div class="alert alert-info">Ainda não existem publicações.</div>
    <% } %>
    
    <div class="post-grid">
    <% if (postagens != null) { for (Postagem postagem : postagens) { %>
        <article class="perfume-card post-card">
            <div class="perfume-card__media">
            <% if (postagem.getImagem() != null) { %>
                <img src="<%= postagem.getImagem() %>" alt="Imagem da postagem">
            <% } else { %>
                <img class="is-placeholder" src="assets/img/frasco.svg" alt="" loading="lazy">
            <% } %>
            </div>
            <div class="perfume-card__body">
                <h2 class="perfume-card__title"><%= postagem.getTitulo() %></h2>
                <p class="perfume-card__text"><%= postagem.getConteudo() %></p>
                <small class="perfume-card__meta">Publicado por <strong><%= postagem.getAutorNome() %></strong> em
                    <%= new SimpleDateFormat("dd/MM/yyyy HH:mm").format(postagem.getDataPublicacao()) %>
                </small>
            </div>
        </article>
    <% } } %>
    </div>
</div>
<jsp:include page="footer.jsp" />
