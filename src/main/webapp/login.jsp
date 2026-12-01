
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<jsp:include page="header.jsp" />

<main class="pagina-postagens">
    <div class="container">

        <section class="titulo-pagina">
            <span class="etiqueta">✦ QUE BOM TER VOCÊ AQUI</span>
            <h1>Bem-vindo de volta!</h1>
            <p>Entre na sua conta para continuar acompanhando os projetos e publicações.</p>
        </section>

        <% if (session.getAttribute("successMessage") != null) { %>
            <div class="alert alert-success">
                <%= session.getAttribute("successMessage") %>
            </div>
            <% session.removeAttribute("successMessage"); %>
        <% } %>

        <% if (request.getAttribute("erro") != null) { %>
            <div class="alert alert-danger">
                <%= request.getAttribute("erro") %>
            </div>
        <% } %>

        <div class="formulario-publicacao">

            <div class="cabecalho-formulario">
                <h2>Entrar na conta</h2>
                <p>Informe seu e-mail e sua senha.</p>
            </div>

            <form action="login" method="post">

                <div class="mb-3">
                    <label class="form-label" for="email">E-mail</label>
                    <input class="form-control"
                           type="email"
                           id="email"
                           name="email"
                           placeholder="seuemail@exemplo.com"
                           required>
                </div>

                <div class="mb-3">
                    <label class="form-label" for="senha">Senha</label>
                    <input class="form-control"
                           type="password"
                           id="senha"
                           name="senha"
                           placeholder="Digite sua senha"
                           required>
                </div>

                <div class="botoes-formulario">
                    <button class="btn btn-primary" type="submit">
                        Entrar
                    </button>

                    <a class="btn btn-secondary" href="cadastroUsuario">
                        Criar usuário
                    </a>
                </div>

            </form>
        </div>

    </div>
</main>

<jsp:include page="footer.jsp" />
