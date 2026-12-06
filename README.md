# Quiz Bíblico — Celular Android

Passatempo Bíblico: perguntas dos 66 livros da Bíblia para jogar no celular, com o versículo e o aprendizado de cada resposta.

[![📱 Baixar para Android](https://img.shields.io/badge/%F0%9F%93%B1%20Baixar%20para%20Android-QuizBiblico.apk-6200EE?style=for-the-badge)](https://github.com/RomuloCSR/quiz-biblico-celular-android-apk/releases/latest/download/QuizBiblico.apk)

## 📱 [Baixar para Android (toque aqui)](https://github.com/RomuloCSR/quiz-biblico-celular-android-apk/releases/latest/download/QuizBiblico.apk)

**Grátis • Sem anúncios • Funciona sem internet • Não pede nenhuma permissão**

## Instalar em 3 passos

1. No celular, toque em **Baixar para Android** acima. O arquivo `QuizBiblico.apk` é baixado.
2. Abra o arquivo baixado (pela notificação ou pela pasta *Downloads*).
3. Se o Android pedir, toque em **Configurações** → **Permitir desta fonte** → **Instalar**.

Depois é só tocar no ícone **Quiz Bíblico** na tela do celular.

> **Aviso de segurança:** se aparecer o aviso do Google Play Protect, toque em **Mais detalhes** e depois em **Instalar sem análise**.
> O Android mostra esse aviso para todo app que não vem da Play Store. Não quer dizer que o app tenha problema:
> ele não pede nenhuma permissão, não usa internet e todo o código está aberto nesta página.

> Já tem o Quiz Bíblico? Baixe e instale de novo por cima. Não precisa desinstalar e o seu progresso continua.

Precisa de Android 7 ou mais novo.

## O que o app faz

- **1.338 perguntas** dos 66 livros da Bíblia.
- Jogue no **Geral**, no **Antigo Testamento**, no **Novo Testamento** ou **por livro**.
- 3 respostas e uma certa. Na dúvida, a **dica** mostra o versículo.
- Depois de responder, leia o **versículo** e o **aprendizado**.
- As perguntas não se repetem até saírem todas.
- **Placar** no fim de cada rodada e um próximo desafio, sempre um pouco maior.
- Cores e modo **claro ou escuro**. Botão **Indicar o app** para enviar pelo WhatsApp.
- Base: **Bíblia Almeida ARC-1911 · Versão 11/2026**.
- Grátis, sem anúncios, sem cadastro, sem coleta de dados e funciona sem internet.

## Links

- Site do projeto: [biblialivre.app.br/quiz-biblico](https://www.biblialivre.app.br/quiz-biblico/)
- Quiz Bíblico para computador Windows: [quiz-biblico-windows-app](https://github.com/RomuloCSR/quiz-biblico-windows-app)
- Quiz Bíblico para computador Linux: [quiz-biblico-aplicativo-linux](https://github.com/RomuloCSR/quiz-biblico-aplicativo-linux)
- Versões anteriores: aba [Releases](https://github.com/RomuloCSR/quiz-biblico-celular-android-apk/releases)

Doação espontânea para a obra via PIX: `21980934118`

---

## Para o desenvolvedor

Tudo o que o app precisa está neste repositório:

| Pasta | O que é |
|---|---|
| `ui/` | a tela do quiz (HTML, CSS, JS); `ui/dados/perguntas.js` é gerado |
| `perguntas/livros/` | as perguntas, um JSON por livro (fonte dos dados) |
| `android/` | o app Android (Kotlin + WebView) e o script `montar-apk.sh` |
| `ferramentas/` | gerar e conferir os dados, gerar os ícones, teste do sorteio |

Precisa (no WSL Ubuntu ou Linux): Python 3, rsync, JDK 17 e o Android SDK em `~/android-sdk` (build-tools 34.0.0).

Na raiz do repositório, no PowerShell:

```
wsl -e sh -c "python3 -B ferramentas/gerar_dados_ui.py && python3 -B ferramentas/conferir_dados_ui.py"
wsl -e bash android/montar-apk.sh
```

O primeiro comando tem que terminar com `RESULTADO: OK, iguais`. O segundo gera `release-1.0/QuizBiblico.apk`
(fora do git), assinado com a chave debug padrão do Android SDK, e mostra a conferência (`apksigner`, `aapt`) e o SHA-256.

- Ícones: `powershell -ExecutionPolicy Bypass -File ferramentas\gerar-icones.ps1` (desenho em `ui/icone.svg`, precisa do Edge).
- Teste do sorteio: abra `ferramentas/teste-sorteio.html` no navegador.
- Versão: `versionCode` e `versionName` em `android/app/build.gradle.kts`.

Licença: [LICENSE](LICENSE).
