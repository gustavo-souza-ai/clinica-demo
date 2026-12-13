# Agente de atendimento para clínica odontológica (demo)

> Projeto de demonstração com clínica FICTÍCIA. Nenhum dado real é usado.

## Problema
Clínicas perdem pacientes por demora na resposta no WhatsApp, faltas e orçamentos sem follow-up.

## Solução (o que o agente faz)
- Responde dúvidas a partir de uma base de conhecimento (RAG) e cita a fonte.
- Consulta horários e marca consulta no Google Agenda.
- Envia lembrete de consulta e follow-up de orçamento (templates aprovados).
- Passa para um humano quando a dúvida é clínica ou o paciente pede.

## Arquitetura
(diagrama + 1 parágrafo: WhatsApp Cloud API -> n8n -> Claude Haiku + Supabase (pgvector) + Google Calendar)

## Como rodar
1. Pré-requisitos (Docker, contas, chaves) ...
2. Copie .env.example e preencha localmente (nunca suba o .env).
3. Rode o SQL de supabase/schema.sql.
4. Importe os workflows de n8n/workflows/.
5. Configure o webhook na Meta ...

## Limitações
- Número de teste da Meta; não é produção.
- Modelo pode errar; há casos de teste em evals/ com a taxa de acerto atual.
- Sem integração com prontuário.

## Segurança e LGPD
Sem dados reais; chaves fora do repositório; em produção, contrato de operador e coleta mínima.