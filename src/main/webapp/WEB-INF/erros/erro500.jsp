<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- Cabeçalho e rodapé são adicionados automaticamente via jsp-property-group (web.xml) --%>
<div class="container container-narrow text-center error-page">
    <span class="eyebrow">Erro 500</span>
    <h1>Ops! Ocorreu um problema.</h1>
    <p>Não foi possível processar sua solicitação.</p>
    <p>Tente novamente mais tarde.</p>
    <a class="btn btn-primary" href="${pageContext.request.contextPath}/">
        Voltar ao início
    </a>
</div>
