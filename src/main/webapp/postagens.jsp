
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="model.Postagem" %>

<jsp:include page="header.jsp" />

<main class="pagina-postagens">
    <div class="container">

        <section class="titulo-pagina">
            <span class="etiqueta">✦ NOSSA COMUNIDADE</span>
            <h1>Notícias e artigos</h1>
            <p>Ideias, novidades e conhecimentos compartilhados por nossa comunidade.</p>
        </section>

        <% List<Postagem> postagens =
            (List<Postagem>) request.getAttribute("postagens"); %>

        <% if (postagens == null || postagens.isEmpty()) { %>

            <div class="estado-vazio">
                <span>✧</span>
                <h2>Nenhuma publicação por enquanto</h2>
                <p>Em breve, novas ideias estarão por aqui!</p>
            </div>

        <% } else { %>

            <section class="grade-postagens">

                <% for (Postagem postagem : postagens) { %>

                    <article class="card-postagem">

                        <% if (postagem.getImagem() != null
                               && !postagem.getImagem().isEmpty()) { %>

                            <img class="imagem-postagem"
                                 src="<%= postagem.getImagem() %>"
                                 alt="Imagem da postagem">

                        <% } %>

                        <div class="conteudo-postagem">

                            <span class="etiqueta">PUBLICAÇÃO</span>

                            <h2><%= postagem.getTitulo() %></h2>

                            <p class="texto-postagem">
                                <%= postagem.getConteudo() %>
                            </p>

                            <div class="informacoes-postagem">
                                <span>
                                    Por <strong><%= postagem.getAutorNome() %></strong>
                                </span>

                                <span>
                                    <%= new SimpleDateFormat("dd/MM/yyyy HH:mm")
                                        .format(postagem.getDataPublicacao()) %>
                                </span>
                            </div>

                        </div>
                    </article>

                <% } %>

            </section>

        <% } %>

    </div>
</main>

<jsp:include page="footer.jsp" />
