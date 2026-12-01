<%@ page pageEncoding="UTF-8" %>
<%
    // Descobre a página atual apenas para destacar o item ativo do menu.
    String __uri = (String) request.getAttribute("jakarta.servlet.forward.request_uri");
    if (__uri == null) { __uri = request.getRequestURI(); }
    if (__uri == null) { __uri = ""; }
    int __sc = __uri.indexOf(';');
    if (__sc >= 0) { __uri = __uri.substring(0, __sc); }
    String __pg = __uri.substring(__uri.lastIndexOf('/') + 1);
    if (__pg.endsWith(".jsp")) { __pg = __pg.substring(0, __pg.length() - 4); }
    if (__pg.isEmpty()) { __pg = "index"; }
%>
<!doctype html>
<html lang="pt-br">
    <head>
        <title>Maison Âmbar · Perfumaria</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta name="theme-color" content="#3b2a20">
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,400;0,500;0,600;1,400;1,500&family=Jost:wght@300;400;500;600&display=swap" rel="stylesheet">
        <script src="assets/js/jquery-3.7.1.min.js" type="text/javascript"></script>
        <script src="assets/js/bootstrap.bundle.min.js" type="text/javascript"></script>
        <link href="assets/css/bootstrap.min.css" rel="stylesheet" type="text/css"/>
        <link rel="stylesheet" href="assets/css/estilos.css"/>
        <link rel="icon" href="assets/img/favicon.svg" type="image/svg+xml">
    </head>
    <body>
        <header class="site-header">
            <div class="container">
                <nav class="navbar navbar-expand-lg">
                    <a class="navbar-brand brand" href="index" aria-label="Maison Âmbar – página inicial">
                        <svg class="brand__mark" viewBox="0 0 40 40" aria-hidden="true">
                            <rect x="15" y="3" width="10" height="7" rx="1.5" fill="currentColor"/>
                            <rect x="17.5" y="10" width="5" height="4" fill="currentColor" opacity=".55"/>
                            <rect x="9" y="14" width="22" height="23" rx="6" fill="none" stroke="currentColor" stroke-width="1.6"/>
                            <path d="M11.5 26 Q16 23 20 26 T28.5 26 V31 a3.5 3.5 0 0 1 -3.5 3.5 H15 a3.5 3.5 0 0 1 -3.5 -3.5 Z" fill="currentColor" opacity=".35"/>
                        </svg>
                        <span class="brand__text">
                            <span class="brand__name">Maison Âmbar</span>
                            <span class="brand__tag">Perfumaria</span>
                        </span>
                    </a>
                    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNavDropdown" aria-controls="navbarNavDropdown" aria-expanded="false" aria-label="Abrir menu">
                        <span class="navbar-toggler-icon"></span>
                    </button>
                    <div class="collapse navbar-collapse" id="navbarNavDropdown">
                        <ul class="navbar-nav ms-lg-auto align-items-lg-center">
                            <% if (session.getAttribute("usuarioLogado") == null) { %>
                                <li class="nav-item">
                                    <a class="nav-link<%= "index".equals(__pg) ? " active" : "" %>" href="index">Início</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link<%= "home".equals(__pg) ? " active" : "" %>" href="home">Home</a>
                                </li>
                                <li class="nav-item">
                                    <a class="nav-link<%= "contatos".equals(__pg) ? " active" : "" %>" href="contatos">Contatos</a>
                                </li>
                            <% } %>
                            <li class="nav-item">
                                <a class="nav-link<%= "postagens".equals(__pg) ? " active" : "" %>" href="postagens">Notícias e artigos</a>
                            </li>
                            <li class="nav-item dropdown">
                                <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                                    Opções
                                </a>
                                <ul class="dropdown-menu dropdown-menu-lg-end">
                                    <% if (session.getAttribute("usuarioLogado") != null) { %>
                                        <li><a class="dropdown-item" href="cadastroProjeto">Inserir Projetos</a></li>
                                        <li><a class="dropdown-item" href="listaProjeto">Listar Projetos</a></li>
                                        <li><hr class="dropdown-divider"></li>
                                    <% } %>
                                    <% if (session.getAttribute("usuarioLogado") != null) { %>
                                        <li><a class="dropdown-item" href="minhasPostagens">Minhas postagens</a></li>
                                        <li><a class="dropdown-item" href="logout">Sair</a></li>
                                    <% } else { %>
                                        <li><a class="dropdown-item" href="login">Iniciar Sessão</a></li>
                                    <% } %>
                                </ul>
                            </li>
                        </ul>
                    </div>
                </nav>
            </div>
        </header>
        <main class="site-main">
