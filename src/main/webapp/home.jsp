
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<jsp:include page="header.jsp" />

<main class="pagina-inicial">
    <div class="container">

        <section class="hero-inicial">
            <span class="etiqueta">✦ UM ESPAÇO PARA COMPARTILHAR</span>

            <h1>Ideias ganham vida quando são compartilhadas.</h1>

            <p>
                Explore publicações, conheça projetos e descubra
                diferentes ideias em um espaço feito para compartilhar
                criatividade e conhecimento.
            </p>

            <div class="botoes-formulario">
                <a href="postagens" class="btn btn-primary">
                    Explorar publicações
                </a>

                <a href="listaProjeto" class="btn btn-secondary">
                    Conhecer projetos
                </a>
            </div>
        </section>

        <section class="secao-destaques">
            <div class="titulo-pagina">
                <h2>Explore o espaço</h2>
                <p>Encontre diferentes formas de participar.</p>
            </div>

            <div class="grade-postagens">

                <article class="card-postagem">
                    <div class="conteudo-postagem">
                        <span class="etiqueta">01 · PUBLICAÇÕES</span>
                        <h3>Compartilhe ideias</h3>
                        <p>
                            Acompanhe conteúdos e descubra
                            novas publicações.
                        </p>
                        <a href="postagens">Ver publicações →</a>
                    </div>
                </article>

                <article class="card-postagem">
                    <div class="conteudo-postagem">
                        <span class="etiqueta">02 · PROJETOS</span>
                        <h3>Descubra projetos</h3>
                        <p>
                            Conheça trabalhos, propostas e
                            tecnologias utilizadas.
                        </p>
                        <a href="listaProjeto">Explorar projetos →</a>
                    </div>
                </article>

                <article class="card-postagem">
                    <div class="conteudo-postagem">
                        <span class="etiqueta">03 · COMUNIDADE</span>
                        <h3>Faça parte</h3>
                        <p>
                            Crie sua conta e participe
                            compartilhando suas ideias.
                        </p>
                        <a href="cadastroUsuario">Criar conta →</a>
                    </div>
                </article>

            </div>
        </section>

    </div>
</main>

<jsp:include page="footer.jsp" />
