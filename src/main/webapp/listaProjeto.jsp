
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.Projeto" %>

<jsp:include page="header.jsp" />

<main class="pagina-postagens">
    <div class="container">

        <section class="titulo-pagina">
            <span class="etiqueta">✦ IDEIAS EM CONSTRUÇÃO</span>
            <h1>Projetos cadastrados</h1>
            <p>Conheça, organize e acompanhe os projetos da comunidade.</p>
        </section>

        <% if (session.getAttribute("successMessage") != null) { %>
            <div class="alert alert-success">
                <%= session.getAttribute("successMessage") %>
            </div>
            <% session.removeAttribute("successMessage"); %>
        <% } %>

        <% if (session.getAttribute("errorMessage") != null) { %>
            <div class="alert alert-danger">
                <%= session.getAttribute("errorMessage") %>
            </div>
            <% session.removeAttribute("errorMessage"); %>
        <% } %>

        <%
            List<?> listaprojt =
                (List<?>) request.getAttribute("listarProjeto");
        %>

        <% if (listaprojt == null || listaprojt.isEmpty()) { %>

            <div class="estado-vazio">
                <span>✧</span>
                <h2>Nenhum projeto cadastrado</h2>
                <p>Os projetos cadastrados aparecerão aqui.</p>
            </div>

        <% } else { %>

            <div class="tabela-container">
                <table class="table tabela-publicacoes">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Título</th>
                            <th>Descrição</th>
                            <th class="text-center">Ações</th>
                        </tr>
                    </thead>

                    <tbody>
                        <% for (Object item : listaprojt) {
                            Projeto projeto = (Projeto) item;
                        %>
                            <tr>
                                <td><%= projeto.getId() %></td>

                                <td>
                                    <strong><%= projeto.getTitulo() %></strong>
                                </td>

                                <td><%= projeto.getDescricao() %></td>

                                <td>
                                    <div class="acoes-publicacao">

                                        <a href="selecaoProjeto?id=<%= projeto.getId() %>"
                                           class="btn btn-sm btn-primary">
                                            Editar
                                        </a>

                                        <button type="button"
                                                class="btn btn-sm btn-danger"
                                                onclick="confirmDelete(<%= projeto.getId() %>)">
                                            Excluir
                                        </button>

                                    </div>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>

        <% } %>

    </div>
</main>

<div class="modal fade"
     id="confirmDeleteModal"
     tabindex="-1"
     role="dialog"
     aria-labelledby="confirmDeleteModalLabel"
     aria-hidden="true">

    <div class="modal-dialog" role="document">
        <div class="modal-content">

            <div class="modal-header">
                <h5 class="modal-title" id="confirmDeleteModalLabel">
                    Confirmar exclusão
                </h5>

                <button type="button"
                        class="btn-close"
                        data-bs-dismiss="modal"
                        aria-label="Fechar">
                </button>
            </div>

            <div class="modal-body">
                Tem certeza de que deseja excluir este projeto?
            </div>

            <div class="modal-footer">
                <button type="button"
                        class="btn btn-secondary"
                        data-bs-dismiss="modal">
                    Cancelar
                </button>

                <button type="button"
                        class="btn btn-danger"
                        id="confirmDeleteButton">
                    Excluir
                </button>
            </div>

        </div>
    </div>
</div>

<script src="assets/js/confirmacao.js"></script>

<jsp:include page="footer.jsp" />
