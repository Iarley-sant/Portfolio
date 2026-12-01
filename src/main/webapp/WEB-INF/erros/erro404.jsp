<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- Cabeçalho e rodapé são adicionados automaticamente via jsp-property-group (web.xml) --%>
<div class="container container-narrow text-center error-page">
    <span class="eyebrow">Erro 404</span>
    <h1>Página não encontrada</h1>
    <p>A página que você tentou acessar não foi encontrada. Talvez o endereço tenha mudado ou a fragrância já tenha evaporado.</p>
    <a class="btn btn-primary" href="${pageContext.request.contextPath}/">
        Voltar ao início
    </a>
</div>
