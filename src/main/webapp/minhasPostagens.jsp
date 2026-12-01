
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="model.Postagem" %>

<jsp:include page="header.jsp" />

<main class="pagina-postagens">
    <div class="container">

        <section class="titulo-pagina">
            <span class="etiqueta">✦ SEU ESPAÇO</span>
            <h1>Minhas postagens</h1>
            <p>Organize suas publicações e continue compartilhando suas ideias.</p>
        </section>

        <% if (session.getAttribute("successMessage") != null) { %>
            <div class="alert alert-success">
                <%= session.getAttribute("successMessage") %>
            </div>
            <% session.removeAttribute("successMessage"); %>
        <% } %>

        <div class="area-nova-postagem">
            <div>
                <h2>Suas publicações</h2>
                <p>Acompanhe e gerencie seus conteúdos.</p>
            </div>

            <a class="btn btn-primary" href="novaPostagem">
                + Nova postagem
            </a>
        </div>

        <% List<Postagem> postagens =
            (List<Postagem>) request.getAttribute("postagens"); %>

        <% if (postagens == null || postagens.isEmpty()) { %>

            <div class="estado-vazio">
                <span>✧</span>
                <h2>Você ainda não publicou nada</h2>
                <p>Que tal compartilhar sua primeira ideia?</p>
                <a href="novaPostagem" class="btn btn-primary">
                    Criar publicação
                </a>
            </div>

        <% } else { %>

            <div class="tabela-container">
                <table class="table tabela-publicacoes">
                    <thead>
                        <tr>
                            <th>Título</th>
                            <th>Data de publicação</th>
                            <th>Status</th>
                            <th>Ações</th>
                        </tr>
                    </thead>

                    <tbody>
                        <% for (Postagem postagem : postagens) { %>
                            <tr>
                                <td>
                                    <strong><%= postagem.getTitulo() %></strong>
                                </td>

                                <td>
                                    <%= new SimpleDateFormat("dd/MM/yyyy HH:mm")
                                        .format(postagem.getDataPublicacao()) %>
                                </td>

                                <td>
                                    <span class="status-publicacao">
                                        <%= postagem.getStatus() %>
                                    </span>
                                </td>

                                <td>
                                    <div class="acoes-publicacao">

                                        <a class="btn btn-sm btn-primary"
                                           href="editarPostagem?id=<%= postagem.getId() %>">
                                            Editar
                                        </a>

                                        <form
                                            id="formExcluirPostagem<%= postagem.getId() %>"
                                            action="excluirPostagem"
                                            method="post"
                                            class="form-excluir">

                                            <input type="hidden"
                                                   name="id"
                                                   value="<%= postagem.getId() %>">

                                            <button class="btn btn-sm btn-danger"
                                                    type="button"
                                                    onclick="confirmDeletePostagem(<%= postagem.getId() %>)">
                                                Excluir
                                            </button>
                                        </form>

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
     id="confirmDeletePostagemModal"
     tabindex="-1"
     role="dialog"
     aria-labelledby="confirmDeletePostagemModalLabel"
     aria-hidden="true">

    <div class="modal-dialog" role="document">
        <div class="modal-content">

            <div class="modal-header">
                <h5 class="modal-title" id="confirmDeletePostagemModalLabel">
                    Confirmar exclusão
                </h5>

                <button type="button"
                        class="btn-close"
                        data-bs-dismiss="modal"
                        aria-label="Fechar">
                </button>
            </div>

            <div class="modal-body">
                Tem certeza de que deseja excluir esta postagem?
            </div>

            <div class="modal-footer">
                <button type="button"
                        class="btn btn-secondary"
                        data-bs-dismiss="modal">
                    Cancelar
                </button>

                <button type="button"
                        class="btn btn-danger"
                        id="confirmDeletePostagemButton">
                    Excluir
                </button>
            </div>

        </div>
    </div>
</div>

<script src="assets/js/confirmacao.js"></script>

<jsp:include page="footer.jsp" />
