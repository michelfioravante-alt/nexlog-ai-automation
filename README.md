# 🚀 Nexlog AI Automation & CX

![n8n](https://img.shields.io/badge/n8n-FF6D5W?style=for-the-badge&logo=n8n&logoColor=white)
![Supabase](https://img.shields.io/badge/Supabase-3ECF8E?style=for-the-badge&logo=supabase&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)
![OpenAI Whisper](https://img.shields.io/badge/Whisper_AI-412991?style=for-the-badge&logo=openai&logoColor=white)
![ClickUp](https://img.shields.io/badge/ClickUp-7B68EE?style=for-the-badge&logo=clickup&logoColor=white)

Este repositório contém a arquitetura de **Hiperautomação Cognitiva** e roteamento inteligente de chamados Nível 1 para o setor de atendimento ao cliente da Nexlog.

## 🎯 O Problema
Antes da automação, a equipe de CX sofria com gargalos na triagem de tickets, tempos de resposta altos (SLA quebrado) e dependência de gestão manual via planilhas. O transbordo de chamados para áreas específicas (Técnico, Financeiro, Onboarding) demorava horas.

## 💡 A Solução (TO-BE)
Construímos um orquestrador de eventos em **n8n** acoplado ao **Supabase** para gerenciar sessões stateful.
- **Roteamento Inteligente:** LLMs classificam a intenção do cliente com um *Score de Confiança*.
- **Transbordo Automático:** Se a IA tem baixa confiança no tema (ex: financeiro avançado), o chamado vira uma task no ClickUp, acionando um agente humano imediatamente.
- **Transcrição de Áudio:** Áudios no WhatsApp (Evolution API) são baixados e transcritos utilizando OpenAI Whisper rodando de forma ultra-rápida via Groq.
- **Engenharia Fail-Safe:** O fluxo avalia booleanos estritos para impedir que o bot interaja erroneamente em grupos de WhatsApp corporativos.

## 🏗️ Diagrama de Arquitetura

```mermaid
flowchart TD
    %% Entidades Externas
    Cliente((WhatsApp\nCliente))
    Agente((Atendente\nClickUp))
    
    %% Sistemas Auxiliares
    Evolution[Evolution API\nGateway WhatsApp]
    Groq[Groq API\nWhisper]
    Dify[Classificador IA\nLLM Especialista]
    Supabase[(Supabase\nPostgreSQL)]
    ClickUp[ClickUp\nGestão de Tickets]
    
    %% Workflows n8n
    subgraph n8n_Core [n8n - Motor de Orquestração]
        WF_Entrada[nexlog_v5_entrada]
        WF_Especialistas[nexlog_v5_especialistas]
        WF_Encerramento[nexlog_v5_encerramento]
    end

    %% Fluxo de Recebimento
    Cliente -- Mensagem/Áudio --> Evolution
    Evolution -- Webhook --> WF_Entrada
    
    %% Tratamento de Áudio
    WF_Entrada -- Baixa Binário --> Evolution
    WF_Entrada -- Envia Áudio --> Groq
    Groq -- Retorna Transcrição --> WF_Entrada
    
    %% Fluxo de Estado e IA
    WF_Entrada -- Atualiza Sessão --> Supabase
    WF_Entrada -- Payload --> WF_Especialistas
    WF_Especialistas -- Analisa Intenção --> Dify
    Dify -- Retorna Score (1-5) --> WF_Especialistas
    
    %% Roteamento
    WF_Especialistas -- Score Alto --> Evolution
    WF_Especialistas -- Score Baixo (Transbordo) --> ClickUp
    WF_Especialistas -- Salva Ticket --> Supabase
    
    %% Handoff Humano
    Agente -- Resolve Task --> ClickUp
    ClickUp -- Webhook --> WF_Encerramento
    WF_Encerramento -- Resposta Final --> Evolution
    Evolution -- Notifica --> Cliente

    %% Estilização
    classDef api fill:#412991,stroke:#fff,stroke-width:2px,color:#fff
    classDef n8n fill:#FF6D5W,stroke:#fff,stroke-width:2px,color:#fff
    classDef db fill:#3ECF8E,stroke:#fff,stroke-width:2px,color:#fff
    classDef clickup fill:#7B68EE,stroke:#fff,stroke-width:2px,color:#fff
    
    class Groq,Dify api
    class Supabase db
    class ClickUp clickup
    class WF_Entrada,WF_Especialistas,WF_Encerramento n8n
```

## ⚙️ Como usar este repositório

Os fluxos (Workflows) estão exportados em formato JSON prontos para serem importados no seu n8n.
As credenciais foram limpas por razões de segurança. Para testar localmente:

1. Importe os workflows (`.json`) para a sua instância do n8n.
2. Adicione as suas credenciais (*Supabase, ClickUp, Groq e Autenticação de Header/Bearer*).
3. No arquivo `popular_dados_saas.sql`, você pode rodar as queries diretamente no Editor SQL do seu Supabase para criar a massa de dados que alimenta os dashboards e mantém o histórico de conversas simulado.

## 📊 Arquitetura de Múltiplos Fluxos
* **`nexlog_v5_entrada.json`**: Triagem principal. Filtra grupos, detecta tipo de mídia, baixa áudios, transcreve via Whisper e encaminha para especialistas.
* **`nexlog_v5_especialistas.json`**: Workflow onde atuam as IAs especialistas (FAQ, Financeiro, Técnico). Elas calculam o Score de Confiança e, se necessário, roteiam para o ClickUp.
* **`nexlog_v5_encerramento_humano.json`**: Fluxo que monitora tarefas fechadas pelo atendente humano no ClickUp e dispara a resposta final de volta ao WhatsApp do cliente.

---
*Construído com foco em Process Engineering e Automação Low-Code.*
