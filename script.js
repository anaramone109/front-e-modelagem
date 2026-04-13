const form = document.getElementById("formCadastro");
const mensagem = document.getElementById("mensagem");

form.addEventListener("submit", function(event) {
  event.preventDefault();
  mensagem.textContent = "Cadastro realizado com sucesso!";
});
