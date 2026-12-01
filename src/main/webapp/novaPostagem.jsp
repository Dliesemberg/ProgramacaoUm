
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<jsp:include page="header.jsp" />

<main class="pagina-postagens">
    <div class="container">

        <section class="titulo-pagina">
            <span class="etiqueta">✦ COMPARTILHE SUAS IDEIAS</span>
            <h1>Nova postagem</h1>
            <p>Transforme suas ideias em conteúdo e compartilhe com a comunidade.</p>
        </section>

        <div class="formulario-publicacao">

            <div class="cabecalho-formulario">
                <h2>Conte sua história</h2>
                <p>Preencha as informações abaixo para criar sua publicação.</p>
            </div>

            <form action="novaPostagem"
                  method="post"
                  enctype="multipart/form-data">

                <div class="mb-4">
                    <label class="form-label" for="titulo">
                        Título da publicação
                    </label>

                    <input class="form-control"
                           type="text"
                           id="titulo"
                           name="titulo"
                           maxlength="180"
                           placeholder="Escreva um título interessante..."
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
                              placeholder="Comece a escrever sua publicação..."
                              required></textarea>
                </div>

                <div class="mb-4">
                    <label class="form-label" for="imagem">
                        Imagem da publicação
                    </label>

                    <input class="form-control"
                           type="file"
                           id="imagem"
                           name="imagem"
                           accept=".jpg,.jpeg,.png,.gif">

                    <small class="texto-ajuda">
                        Formatos aceitos: JPG, PNG ou GIF.
                    </small>
                </div>

                <div class="botoes-formulario">
                    <button class="btn btn-primary" type="submit">
                        Publicar conteúdo →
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
