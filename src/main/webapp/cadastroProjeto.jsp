
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<jsp:include page="header.jsp" />

<main class="pagina-postagens">
    <div class="container">

        <section class="titulo-pagina">
            <span class="etiqueta">✦ NOVAS IDEIAS</span>
            <h1>Cadastro de projetos</h1>
            <p>Compartilhe um projeto e apresente um pouco do seu desenvolvimento.</p>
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

        <div class="formulario-publicacao">

            <div class="cabecalho-formulario">
                <h2>Sobre o projeto</h2>
                <p>Preencha as informações para cadastrar seu projeto.</p>
            </div>

            <form action="cadastroProjeto" method="post">

                <div class="mb-3">
                    <label for="titulo" class="form-label">Título</label>
                    <input type="text"
                           class="form-control"
                           id="titulo"
                           name="titulo"
                           placeholder="Digite o título do projeto"
                           required>
                </div>

                <div class="mb-3">
                    <label for="descricao" class="form-label">Descrição</label>
                    <textarea class="form-control"
                              id="descricao"
                              name="descricao"
                              rows="4"
                              placeholder="Conte um pouco sobre o projeto..."
                              required></textarea>
                </div>

                <div class="mb-3">
                    <label for="link" class="form-label">Link</label>
                    <input type="text"
                           class="form-control"
                           id="link"
                           name="link"
                           placeholder="https://..."
                           required>
                </div>

                <div class="mb-3">
                    <label for="tecnologias" class="form-label">Tecnologias</label>
                    <input type="text"
                           class="form-control"
                           id="tecnologias"
                           name="tecnologias"
                           placeholder="Ex.: Java, HTML, CSS..."
                           required>
                </div>

                <div class="mb-3">
                    <label for="data" class="form-label">Data</label>
                    <input type="date"
                           class="form-control"
                           id="data"
                           name="data"
                           required>
                </div>

                <div class="botoes-formulario">
                    <button type="submit" class="btn btn-primary">
                        Cadastrar projeto
                    </button>
                </div>

            </form>
        </div>

    </div>
</main>

<jsp:include page="footer.jsp" />
