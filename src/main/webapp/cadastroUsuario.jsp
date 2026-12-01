
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<jsp:include page="header.jsp" />

<main class="pagina-postagens">
    <div class="container">

        <section class="titulo-pagina">
            <span class="etiqueta">✦ FAÇA PARTE</span>
            <h1>Criar usuário</h1>
            <p>Preencha seus dados para criar sua conta.</p>
        </section>

        <c:if test="${not empty erro}">
            <div class="alert alert-danger">
                <c:out value="${erro}" />
            </div>
        </c:if>

        <div class="formulario-publicacao">

            <div class="cabecalho-formulario">
                <h2>Seus dados</h2>
                <p>Informe os dados abaixo para continuar.</p>
            </div>

            <form action="cadastroUsuario" method="post">

                <div class="mb-3">
                    <label class="form-label" for="nome">Nome</label>
                    <input class="form-control"
                           type="text"
                           id="nome"
                           name="nome"
                           placeholder="Digite seu nome"
                           required>
                </div>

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
                           minlength="6"
                           placeholder="Mínimo de 6 caracteres"
                           required>
                </div>

                <div class="botoes-formulario">
                    <button class="btn btn-primary" type="submit">
                        Criar conta
                    </button>

                    <a class="btn btn-secondary" href="login">
                        Voltar
                    </a>
                </div>

            </form>
        </div>

    </div>
</main>

<jsp:include page="footer.jsp" />

