
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<jsp:include page="header.jsp" />

<main class="pagina-postagens">
    <div class="container">

        <section class="titulo-pagina">
            <span class="etiqueta">✦ ATUALIZE SUAS IDEIAS</span>
            <h1>Edição de projetos</h1>
            <p>Faça alterações nas informações do seu projeto.</p>
        </section>

        <div class="formulario-publicacao">

            <div class="cabecalho-formulario">
                <h2>Informações do projeto</h2>
                <p>Edite os campos que deseja atualizar.</p>
            </div>

            <form action="editarProjeto" method="post">

                <input type="hidden"
                       id="id"
                       name="id"
                       value="<%= request.getAttribute("id") %>">

                <div class="mb-3">
                    <label for="titulo" class="form-label">Título</label>
                    <input type="text"
                           class="form-control"
                           id="titulo"
                           name="titulo"
                           value="<%= request.getAttribute("titulo") %>"
                           required>
                </div>

                <div class="mb-3">
                    <label for="descricao" class="form-label">Descrição</label>
                    <textarea class="form-control"
                              id="descricao"
                              name="descricao"
                              rows="4"
                              required><%= request.getAttribute("descricao") %></textarea>
                </div>

                <div class="mb-3">
                    <label for="link" class="form-label">Link</label>
                    <input type="text"
                           class="form-control"
                           id="link"
                           name="link"
                           value="<%= request.getAttribute("link") %>"
                           required>
                </div>

                <div class="mb-3">
                    <label for="tecnologias" class="form-label">Tecnologias</label>
                    <input type="text"
                           class="form-control"
                           id="tecnologias"
                           name="tecnologias"
                           value="<%= request.getAttribute("tecnologias") %>"
                           required>
                </div>

                <div class="mb-3">
                    <label for="data" class="form-label">Data</label>
                    <input type="date"
                           class="form-control"
                           id="data"
                           name="data"
                           value="<%= request.getAttribute("data_criacao") %>"
                           required>
                </div>

                <div class="botoes-formulario">
                    <button type="submit" class="btn btn-primary">
                        Salvar alterações
                    </button>

                    <a href="listaProjeto" class="btn btn-secondary">
                        Cancelar
                    </a>
                </div>

            </form>
        </div>

    </div>
</main>

<jsp:include page="footer.jsp" />
