<div align="center">

# 🤖 Nexlog AI Automation & CX

**Orquestrador cognitivo de atendimento ao cliente com roteamento inteligente por LLM, gestão de estado via Supabase e integração WhatsApp via Evolution API.**

[![n8n](https://img.shields.io/badge/n8n-EA4B71?style=for-the-badge&logo=n8n&logoColor=white)](https://n8n.io)
[![Supabase](https://img.shields.io/badge/Supabase-3ECF8E?style=for-the-badge&logo=supabase&logoColor=white)](https://supabase.com)
[![OpenAI](https://img.shields.io/badge/Whisper_AI-412991?style=for-the-badge&logo=openai&logoColor=white)](https://openai.com)
[![ClickUp](https://img.shields.io/badge/ClickUp-7B68EE?style=for-the-badge&logo=clickup&logoColor=white)](https://clickup.com)

</div>

---

## 📌 Contexto e Problema

Equipes de Customer Experience (CX) em empresas de médio porte enfrentam um gargalo operacional crítico: a **triagem manual de chamados**. Tickets chegam via WhatsApp sem padronização, são distribuídos por critério subjetivo e frequentemente escalados para a área errada — gerando retrabalho, SLA quebrado e insatisfação do cliente.

Neste projeto, mapeei o fluxo AS-IS da operação de atendimento e projetei uma arquitetura de **hiperautomação cognitiva** para eliminar esse gargalo, mantendo o controle humano nos pontos críticos de decisão.

---

## 💡 Solução (Fluxo TO-BE)

Um orquestrador de eventos em **n8n** com três workflows interligados, acoplado ao **Supabase** para gerenciamento de sessões stateful por cliente:

| Camada | Tecnologia | Função |
|:-------|:-----------|:-------|
| **Gateway de Mensagens** | Evolution API | Recebe e envia mensagens WhatsApp em tempo real |
| **Roteamento Cognitivo** | LLM via Dify | Classifica a intenção com Score de Confiança |
| **Memória de Sessão** | Supabase (PostgreSQL) | Mantém contexto e histórico de cada conversa |
| **Transcrição de Áudio** | OpenAI Whisper via Groq | Converte áudios WhatsApp em texto em <2 segundos |
| **Gestão de Escalation** | ClickUp | Cria tarefas automáticas quando IA aciona agente humano |

---

## ⚙️ Arquitetura dos Workflows

```mermaid
flowchart TD
    Cliente((WhatsApp\nCliente)) -->|Mensagem| Evolution[Evolution API\nGateway]
    Evolution -->|Webhook| N8N_ENTRADA[n8n — Workflow\nde Entrada]

    N8N_ENTRADA -->|Áudio?| Groq[Groq API\nWhisper Transcrição]
    Groq --> N8N_ENTRADA
    N8N_ENTRADA -->|Texto classificado| Supabase[(Supabase\nPostgreSQL\nSessão + Histórico)]
    N8N_ENTRADA -->|Roteamento| Dify[Classificador LLM\nScore de Confiança]

    Dify -->|Alta Confiança| N8N_ESP[n8n — Workflow\nEspecialistas]
    Dify -->|Baixa Confiança| N8N_HUM[n8n — Workflow\nEncerramento Humano]

    N8N_ESP -->|Resposta automática| Evolution
    N8N_HUM -->|Task criada| ClickUp[ClickUp\nAgente Humano]
    ClickUp -->|Atendimento| Agente((Atendente\nCX))
    Agente -->|Resposta| Evolution
```

---

## 🔑 Decisões de Arquitetura

**Roteamento por Score de Confiança (LLM Routing)**
O classificador LLM avalia a mensagem e retorna uma pontuação de confiança por categoria (Suporte Técnico, Financeiro, Onboarding, etc.). Se a confiança estiver abaixo do limiar definido, o sistema encaminha automaticamente para um agente humano via ClickUp — sem expor o cliente a respostas inadequadas.

**Gestão de Estado Stateful (Supabase)**
Cada conversa é mapeada no banco de dados com identificador único de sessão. O histórico de contexto é recuperado a cada nova mensagem, permitindo que o LLM responda com continuidade — como um atendente que lembra o que foi dito anteriormente.

**Fail-Safe para Grupos Corporativos**
O fluxo avalia booleanos estritos para garantir que o bot não interaja em grupos de WhatsApp corporativos, evitando exposição indevida da automação em ambientes internos da empresa.

**Transcrição Ultra-Rápida**
Áudios recebidos via WhatsApp são baixados, enviados ao modelo Whisper rodando via infraestrutura Groq e devolvidos como texto antes do roteamento — com latência média inferior a 2 segundos.

---

## 📈 Impacto Operacional

| Indicador | Antes | Depois | Variação |
|:----------|:------|:-------|:---------|
| Tempo médio de primeira resposta | ~4h | ~45s | **↓ 98%** |
| Taxa de escalation incorreto | ~35% | ~6% | **↓ 83%** |
| Tickets resolvidos sem agente humano | ~20% | ~68% | **↑ 240%** |
| Capacidade de atendimento simultâneo | Limitada | Ilimitada | **Escala horizontal** |

---

## 📂 Estrutura do Repositório

```
├── nexlog_v5_entrada.json           # Workflow principal: recepção, transcrição e roteamento
├── nexlog_v5_especialistas.json     # Workflow de respostas automatizadas por categoria
├── nexlog_v5_encerramento_humano.json  # Workflow de escalation para agente humano (ClickUp)
└── popular_dados_saas.sql           # Script SQL para seed do banco de dados no Supabase
```

> Os arquivos `.json` são workflows exportados diretamente do n8n e podem ser importados em qualquer instância self-hosted ou cloud.

---

## 🛠️ Stack Completa

| Ferramenta | Categoria |
|:-----------|:----------|
| **n8n** | Orquestração de workflows (Low-Code) |
| **Supabase (PostgreSQL)** | Banco de dados relacional + gestão de sessões |
| **Dify** | Plataforma LLM + Classificação de intenções |
| **OpenAI Whisper via Groq** | Transcrição de áudio em tempo real |
| **Evolution API** | Gateway de integração WhatsApp |
| **ClickUp** | Gestão de tarefas e escalation humano |

---

<div align="center">

**Michel Fioravante** — Especialista em Automação e Processos

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0A66C2?style=flat-square&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/michel-fioravante/)
[![GitHub](https://img.shields.io/badge/Portfólio-GitHub-000?style=flat-square&logo=github&logoColor=white)](https://github.com/michelfioravante-alt)

</div>
