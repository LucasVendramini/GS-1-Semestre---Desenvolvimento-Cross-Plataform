# AegisOrbitApp 🌊🛰️

**Ecossistema de Monitoramento Oceanográfico por Altimetria de Satélite e Alerta de Inundações Costeiras.**

Projeto desenvolvido para a Global Solution, focado na mitigação de riscos climáticos e conscientização sobre a aceleração da elevação do nível do mar.

---

## 📖 Explicação do Projeto

A dinâmica dos oceanos mundiais tem sofrido alterações sem precedentes devido ao aquecimento global, com a elevação média do nível do mar acelerando para mais de **4 mm/ano** na última década. Este fenômeno impõe um desafio crítico às populações e infraestruturas costeiras.

O **AegisOrbitApp** é um aplicativo de disseminação pública que atua como uma plataforma de microserviços. Ele consolida dados espaciais de altimetria (através dos satélites da série Jason) e telemetria *in-situ* de marégrafos terrestres para providenciar:
* Monitoramento em tempo real do nível dos oceanos.
* Alertas ambientais segmentados por nível de risco (Alto, Médio, Crítico).
* Projeções de vulnerabilidade de inundação para as próximas décadas (até 2050).
* Planos de ação civis recomendados pela Defesa Civil.

---

## 🔄 Fluxo do Aplicativo (Telas)

Abaixo está o fluxo de navegação e a demonstração das interfaces do aplicativo.

### 1. Tela de Splash (Splash Screen)
A tela inicial exibe o logotipo do aplicativo e realiza o pré-carregamento simulado das informações antes de direcionar o usuário automaticamente.

![Splash Screen](./assets/images/tela_splash.png)

### 2. Tela de Introdução (Onboarding)
Uma sequência interativa de cartões informativos que explicam o avanço acelerado do mar e o funcionamento do monitoramento via satélite. O usuário pode avançar, voltar e iniciar o app.

![Tela de Introdução 1](./assets/images/tela_bem_vindo.png)
![Tela de Introdução 2](./assets/images/tela_tecnologia.png)
![Tela de Introdução 3](./assets/images/tela_acao_prevencao.png)

### 3. Visão Global (Global Overview Screen)
A primeira aba da navegação principal. Exibe estatísticas consolidadas sobre a elevação média global e o status operacional dos sensores in-situ e satélites.

![Visão Global](./assets/images/tela_visao_global.png)

### 4. Alertas Ambientais (Alert List Screen)
A segunda aba apresenta uma lista dinâmica de regiões monitoradas. Inclui um filtro interativo (Segmented Button) para classificar os alertas por gravidade (Todos, Altos, Críticos).

![Alertas](./assets/images/tela_alertas.png)

### 5. Detalhes da Região (Region Detail Screen)
Acessada ao clicar em um alerta específico. Exibe as taxas exatas de elevação em mm/ano, descrições técnicas das anomalias e as projeções de risco para a região até 2050.

![Detalhes da Região 1](./assets/images/tela_detalhes_baixada.png)
![Detalhes da Região 2](./assets/images/tela_detalhes_recife.png)
![Detalhes da Região 3](./assets/images/tela_detalhes_rio.png)

### 6. Prevenção e Ação (Safety Action Screen)
A terceira aba da navegação consolida as instruções e planos de evacuação oficiais fornecidos pela Defesa Civil e órgãos de socorro.

![Prevenção e Ação](./assets/images/tela_prevencao_acao.png)

---

## 🛠️ Tecnologias Utilizadas
* **Framework:** Flutter
* **Linguagem:** Dart
* **Arquitetura:** Componentização visual, gerenciamento de estado via `StatefulWidget` e navegação baseada em rotas (`MaterialPageRoute` e `BottomNavigationBar`).

---

## 🎥 Pitch do Projeto
Assista ao vídeo pitch de apresentação do AegisOrbit com a explicação da Global Solution:
* [(https://youtu.be/couV5j9pcKk?feature=shared)]

---
*Desenvolvido para a Global Solution.*