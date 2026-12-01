<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<%-- Referenciada no web.xml (java.lang.Exception); cabeçalho/rodapé vêm do jsp-property-group --%>
<div class="container container-narrow text-center error-page">
    <span class="eyebrow">Algo saiu do esperado</span>
    <h1>Ops! Ocorreu um problema.</h1>
    <p>Não foi possível concluir sua solicitação. Tente novamente em instantes.</p>
    <a class="btn btn-primary" href="${pageContext.request.contextPath}/">
        Voltar ao início
    </a>
</div>
