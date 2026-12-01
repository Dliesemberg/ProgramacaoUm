
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Postagem" %>

<%
    Postagem postagem = (Postagem) request.getAttribute("postagem");

    if (postagem == null) {
        response.sendRedirect("minhasPostagens");
        return;
    }
%>

<jsp:include page="header.jsp" />

<main class="pagina-postagens">
    <div class="container">

        <section class="titulo-pagina">
            <span class="etiqueta">✦ SEU ESPAÇO</span>
            <h1>Editar postagem</h1>
            <p>Atualize seu conteúdo e deixe sua publicação ainda melhor.</p>
        </section>

        <div class="formulario-publicacao">

            <div class="cabecalho-formulario">
                <h2>Edite sua publicação</h2>
                <p>Faça as alterações necessárias nos campos abaixo.</p>
            </div>

            <form action="editarPostagem"
                  method="post"
                  enctype="multipart/form-data">

                <input type="hidden"
                       name="id"
                       value="<%= postagem.getId() %>">

                <div class="mb-4">
                    <label class="form-label" for="titulo">
                        Título da publicação
                    </label>

                    <input class="form-control"
                           type="text"
                           id="titulo"
                           name="titulo"
                           maxlength="180"
                           value="<%= postagem.getTitulo() %>"
                           required>
                </div>

                <div class="mb-4">
                    <label class="form-label" for="conteudo">
                        Conteúdo
                    </label>

                    <textarea class="form-control"
                              id="conteudo"
                              name="conteudo"
                              rows="9"
                              required><%= postagem.getConteudo() %></textarea>
                </div>

                <div class="mb-4">
                    <label class="form-label" for="imagem">
                        Nova imagem
                    </label>

                    <input class="form-control"
                           type="file"
                           id="imagem"
                           name="imagem"
                           accept=".jpg,.jpeg,.png,.gif">

                    <small class="texto-ajuda">
                        Formatos aceitos: JPG, PNG ou GIF.
                        Se não quiser trocar a imagem, deixe o campo vazio.
                    </small>
                </div>

                <div class="botoes-formulario">
                    <button class="btn btn-primary" type="submit">
                        Salvar alterações →
                    </button>

                    <a class="btn btn-secondary" href="minhasPostagens">
                        Cancelar
                    </a>
                </div>

            </form>
        </div>

    </div>
</main>

<jsp:include page="footer.jsp" />
