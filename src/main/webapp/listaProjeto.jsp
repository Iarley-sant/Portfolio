<%@ page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="model.Projeto"%>
<jsp:include page="header.jsp" />

<div class="container">
    <% if (session.getAttribute("successMessage") != null) { %>
        <div class="alert alert-success">
            <%= session.getAttribute("successMessage") %>
            <% session.removeAttribute("successMessage"); %>
        </div>
    <% } %>
    
    <% if (session.getAttribute("errorMessage") != null) { %>
        <div class="alert alert-danger">
            <%= session.getAttribute("errorMessage") %>
            <% session.removeAttribute("errorMessage"); %>
        </div>
    <% } %>

    <h1>Lista de Projetos Cadastrados</h1>
    <div class="card-grid">
            <%  
                 if (request.getAttribute("listarProjeto") != null) {
                    List<?> listaprojt = (List<?>) request.getAttribute("listarProjeto");
                    for (int i = 0; i < listaprojt.size(); i++) {
                        Projeto projeto = (Projeto) listaprojt.get(i);
            %>
            <article class="perfume-card">
                <div class="perfume-card__media">
                    <img class="is-placeholder" src="assets/img/frasco.svg" alt="" loading="lazy">
                </div>
                <div class="perfume-card__body">
                    <span class="perfume-card__num">Nº <%= projeto.getId() %></span>
                    <h2 class="perfume-card__title"><%= projeto.getTitulo() %></h2>
                    <p class="perfume-card__text"><%= projeto.getDescricao() %></p>
                    <div class="perfume-card__actions">
                        <a class="btn btn-primary btn-sm" href="selecaoProjeto?id=<%= projeto.getId() %>">Editar</a>
                        <button type="button" class="btn btn-danger btn-sm" onclick="confirmDelete(<%= projeto.getId() %>)">Excluir</button>
                    </div>
                </div>
            </article>
            <%        
                    }
                }
            %>  
    </div>
</div>

<!-- Modal de Confirmação de Exclusão -->
<div class="modal fade" id="confirmDeleteModal" tabindex="-1" role="dialog" aria-labelledby="confirmDeleteModalLabel" aria-hidden="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="confirmDeleteModalLabel">Confirmar Exclusão</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>

            </div>
            <div class="modal-body">
                Tem certeza de que deseja excluir este projeto?
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                <button type="button" class="btn btn-danger" id="confirmDeleteButton">Excluir</button>
            </div>
        </div>
    </div>
</div>

<script src="assets/js/confirmacao.js"></script>
<jsp:include page="footer.jsp" />