-- ============================================================
-- NEXLOG SAAS — DADOS SIMULADOS (PERFIL EMPRESA SAAS B2B)
-- Simula operação real de suporte de uma SaaS brasileira
-- Cole no Supabase > SQL Editor > Run
-- ============================================================

-- Limpar dados de teste anteriores (opcional)
-- DELETE FROM tickets_nexlog WHERE telefone LIKE '5511900%';
-- DELETE FROM tickets_nexlog WHERE telefone LIKE '5511[0-8]%';

INSERT INTO tickets_nexlog 
  (telefone, categoria, status, prioridade, resumo, sugestao, score_confianca, motivo_transbordo, qtd_interacoes, texto_original, created_at, updated_at)
VALUES

-- ── SEMANA 1 (há 28-22 dias) ──────────────────────────────

-- FAQ / Onboarding
('5521901000001','Atendimento_Geral','resolvido','Baixa',
 'Cliente com dúvida sobre primeiros passos na plataforma',
 'Enviar link do portal de onboarding e vídeos tutoriais',
 3, NULL, 1,
 'Acabei de assinar o plano e não sei por onde começar',
 NOW()-INTERVAL '28 days', NOW()-INTERVAL '28 days'+INTERVAL '2 minutes'),

-- Financeiro - Nota Fiscal de serviço
('5521901000002','Financeiro','resolvido','Baixa',
 'Solicitação de nota fiscal do plano mensal',
 'Nota fiscal disponível no painel > Faturamento > Notas',
 3, NULL, 2,
 'Preciso da nota fiscal do meu plano para dar entrada na contabilidade',
 NOW()-INTERVAL '28 days', NOW()-INTERVAL '28 days'+INTERVAL '3 minutes'),

-- Técnico - Webhook falhando
('5521901000003','Tecnico','resolvido','Alta',
 'Webhook de integração não disparando eventos',
 'Verificar URL do endpoint e reconfigurar segredo de validação',
 3, NULL, 4,
 'Nosso webhook parou de receber eventos desde ontem às 18h',
 NOW()-INTERVAL '27 days', NOW()-INTERVAL '27 days'+INTERVAL '12 minutes'),

-- Transbordo - Churn Risk
('5521901000004','Financeiro','transbordo','Alta',
 'Cliente avalia cancelamento por não ver valor no plano',
 'Escalar para Customer Success para ligação de retenção',
 2, 'Churn risk: cliente não atingiu ativação, avalia cancelar plano Pro', 5,
 'Estou pensando em cancelar, não estou usando nem metade das funcionalidades',
 NOW()-INTERVAL '27 days', NOW()-INTERVAL '27 days'+INTERVAL '4 minutes'),

-- FAQ - Limite do plano
('5521901000005','Atendimento_Geral','resolvido','Baixa',
 'Dúvida sobre limite de usuários no plano atual',
 'Plano Starter: 5 usuários. Plano Pro: ilimitado',
 3, NULL, 1,
 'Quantos usuários posso adicionar no meu plano?',
 NOW()-INTERVAL '26 days', NOW()-INTERVAL '26 days'+INTERVAL '1 minute'),

-- Técnico - Erro de autenticação OAuth
('5521901000006','Tecnico','resolvido','Alta',
 'Token OAuth2 expirado causando falha na integração com CRM',
 'Revogar e reemitir token nas configurações de integrações',
 3, NULL, 3,
 'A integração com nosso CRM parou de funcionar, erro de autenticação',
 NOW()-INTERVAL '26 days', NOW()-INTERVAL '26 days'+INTERVAL '8 minutes'),

-- Financeiro - Upgrade de plano
('5521901000007','Financeiro','resolvido_humano','Media',
 'Cliente solicita upgrade com condição especial',
 'Encaminhar proposta para executivo de contas',
 2, 'Solicitação de upgrade com desconto requer aprovação comercial', 3,
 'Quero fazer upgrade para o plano Enterprise mas preciso de condições especiais',
 NOW()-INTERVAL '25 days', NOW()-INTERVAL '25 days'+INTERVAL '20 minutes'),

-- FAQ - Exportar dados
('5521901000008','Atendimento_Geral','resolvido','Baixa',
 'Como exportar dados para análise externa',
 'Menu Configurações > Exportar Dados > Selecionar formato CSV ou JSON',
 3, NULL, 2,
 'Preciso exportar todos os dados para fazer uma análise no Excel',
 NOW()-INTERVAL '25 days', NOW()-INTERVAL '25 days'+INTERVAL '2 minutes'),

-- Técnico - API Rate Limit
('5521901000009','Tecnico','resolvido','Media',
 'Aplicação do cliente atingindo rate limit da API',
 'Implementar retry com backoff exponencial, considerar upgrade de plano',
 3, NULL, 3,
 'Nossa aplicação está recebendo erro 429 Too Many Requests',
 NOW()-INTERVAL '24 days', NOW()-INTERVAL '24 days'+INTERVAL '7 minutes'),

-- FAQ - Permissões de usuário
('5521901000010','Atendimento_Geral','resolvido','Baixa',
 'Como configurar permissões de acesso por perfil',
 'Configurações > Equipe > Perfis de Acesso > Editar permissões',
 3, NULL, 2,
 'Como faço para que um usuário só veja os dados da equipe dele?',
 NOW()-INTERVAL '24 days', NOW()-INTERVAL '24 days'+INTERVAL '3 minutes'),

-- ── SEMANA 2 (há 21-15 dias) ──────────────────────────────

-- Técnico - Bug crítico em produção
('5521901000011','Tecnico','resolvido_humano','Alta',
 'Bug crítico impedindo geração de relatórios para todos os clientes',
 'Escalar para engenharia com prioridade P0',
 1, 'Bug em produção afetando múltiplos clientes - requer squad de engenharia', 8,
 'URGENTE: não conseguimos gerar nenhum relatório, isso está afetando nossa operação inteira',
 NOW()-INTERVAL '21 days', NOW()-INTERVAL '21 days'+INTERVAL '35 minutes'),

-- Financeiro - Cobrança indevida
('5521901000012','Financeiro','resolvido_humano','Alta',
 'Cliente cobrado após solicitação de cancelamento',
 'Verificar data de cancelamento e emitir estorno',
 2, 'Cobrança após cancelamento requer análise financeira e estorno manual', 4,
 'Cancelei o plano semana passada e fui cobrado novamente hoje',
 NOW()-INTERVAL '21 days', NOW()-INTERVAL '21 days'+INTERVAL '25 minutes'),

-- FAQ - Integração com Zapier
('5521901000013','Atendimento_Geral','resolvido','Baixa',
 'Como integrar plataforma com Zapier',
 'Documentação de integração Zapier disponível em docs.nexlog.com.br/zapier',
 3, NULL, 2,
 'Tem como conectar a plataforma de vocês com o Zapier?',
 NOW()-INTERVAL '20 days', NOW()-INTERVAL '20 days'+INTERVAL '2 minutes'),

-- Técnico - SSO configuração
('5521901000014','Tecnico','resolvido','Media',
 'Configuração de Single Sign-On com Google Workspace',
 'Guiar configuração de SSO via SAML nas configurações da empresa',
 3, NULL, 4,
 'Queremos usar o login do Google na plataforma de vocês',
 NOW()-INTERVAL '20 days', NOW()-INTERVAL '20 days'+INTERVAL '10 minutes'),

-- Transbordo - Cancelamento formal
('5521901000015','Financeiro','transbordo','Alta',
 'Cliente decide cancelar após trial sem conversão',
 'Escalar para CS com histórico de uso e tentativa de retenção',
 2, 'Churn confirmado pós-trial: cliente não converteu, solicita cancelamento formal', 3,
 'O período de teste acabou e decidi não contratar, quero cancelar definitivamente',
 NOW()-INTERVAL '19 days', NOW()-INTERVAL '19 days'+INTERVAL '3 minutes'),

-- FAQ - Relatório de uso
('5521901000016','Atendimento_Geral','resolvido','Baixa',
 'Como acessar métricas de uso da equipe',
 'Dashboard > Analytics > Uso por Usuário',
 3, NULL, 1,
 'Consigo ver quais funcionalidades minha equipe mais usa?',
 NOW()-INTERVAL '19 days', NOW()-INTERVAL '19 days'+INTERVAL '1 minute'),

-- Técnico - Erro de CORS na API
('5521901000017','Tecnico','resolvido','Media',
 'Erro de CORS ao consumir API via frontend',
 'Adicionar domínio do cliente na lista de origens permitidas',
 3, NULL, 3,
 'Estou tendo erro de CORS ao tentar chamar a API do frontend',
 NOW()-INTERVAL '18 days', NOW()-INTERVAL '18 days'+INTERVAL '6 minutes'),

-- Financeiro - Parcelamento do plano anual
('5521901000018','Financeiro','resolvido','Media',
 'Possibilidade de parcelamento do plano anual',
 'Plano anual pode ser parcelado em até 12x no cartão',
 3, NULL, 2,
 'Posso parcelar o plano anual? Qual o desconto comparado ao mensal?',
 NOW()-INTERVAL '18 days', NOW()-INTERVAL '18 days'+INTERVAL '4 minutes'),

-- FAQ - 2FA autenticação
('5521901000019','Atendimento_Geral','resolvido','Baixa',
 'Como ativar autenticação de dois fatores',
 'Perfil > Segurança > Ativar autenticação em dois fatores',
 3, NULL, 1,
 'Como ativo o 2FA na minha conta?',
 NOW()-INTERVAL '17 days', NOW()-INTERVAL '17 days'+INTERVAL '1 minute'),

-- Técnico - Dados não sincronizando
('5521901000020','Tecnico','resolvido','Alta',
 'Sincronização de dados com sistema legado parou',
 'Verificar status do conector e reautenticar integração',
 3, NULL, 5,
 'Os dados do nosso sistema interno pararam de sincronizar com a plataforma',
 NOW()-INTERVAL '17 days', NOW()-INTERVAL '17 days'+INTERVAL '14 minutes'),

-- ── SEMANA 3 (há 14-8 dias) ───────────────────────────────

-- Financeiro - Plano enterprise personalizado
('5521901000021','Financeiro','resolvido_humano','Alta',
 'Empresa de grande porte solicita plano customizado',
 'Transferir para executivo de vendas enterprise',
 2, 'Oportunidade enterprise: cliente com 500+ usuários solicita proposta customizada', 3,
 'Somos uma empresa com mais de 500 funcionários e precisamos de uma proposta especial',
 NOW()-INTERVAL '14 days', NOW()-INTERVAL '14 days'+INTERVAL '18 minutes'),

-- FAQ - API key
('5521901000022','Atendimento_Geral','resolvido','Baixa',
 'Como gerar chave de API para integração',
 'Configurações > API > Gerar nova chave',
 3, NULL, 1,
 'Onde encontro a minha API key?',
 NOW()-INTERVAL '14 days', NOW()-INTERVAL '14 days'+INTERVAL '1 minute'),

-- Técnico - Dashboard lento
('5521901000023','Tecnico','resolvido','Media',
 'Dashboard com latência elevada para contas com muito volume',
 'Aplicar filtros de data para reduzir volume de dados carregados',
 3, NULL, 2,
 'O dashboard está demorando mais de 30 segundos para carregar',
 NOW()-INTERVAL '13 days', NOW()-INTERVAL '13 days'+INTERVAL '5 minutes'),

-- Transbordo - Problema de segurança
('5521901000024','Tecnico','transbordo','Alta',
 'Cliente relata suspeita de acesso não autorizado',
 'Escalar para equipe de segurança imediatamente',
 2, 'Incidente de segurança: acesso suspeito requer investigação do time de SecOps', 4,
 'Percebi acessos na minha conta em horários que não estava usando o sistema',
 NOW()-INTERVAL '13 days', NOW()-INTERVAL '13 days'+INTERVAL '3 minutes'),

-- FAQ - White label
('5521901000025','Atendimento_Geral','resolvido','Baixa',
 'Disponibilidade de versão white label da plataforma',
 'White label disponível apenas no plano Enterprise',
 3, NULL, 2,
 'Vocês têm opção de white label? Quero usar com a minha marca',
 NOW()-INTERVAL '12 days', NOW()-INTERVAL '12 days'+INTERVAL '2 minutes'),

-- Técnico - Migração de dados
('5521901000026','Tecnico','resolvido_humano','Alta',
 'Cliente solicita migração de dados de plataforma concorrente',
 'Agendar call técnico para planejar migração',
 2, 'Migração de dados requer script customizado e acompanhamento técnico especializado', 5,
 'Quero migrar todos os dados da nossa plataforma atual para a Nexlog',
 NOW()-INTERVAL '12 days', NOW()-INTERVAL '12 days'+INTERVAL '30 minutes'),

-- Financeiro - Cancelamento imediato com reembolso
('5521901000027','Financeiro','transbordo','Alta',
 'Cliente solicita cancelamento e reembolso proporcional',
 'Escalar para CS verificar política de reembolso',
 2, 'Solicitação de reembolso proporcional requer aprovação financeira', 4,
 'Quero cancelar agora e receber reembolso dos dias não utilizados',
 NOW()-INTERVAL '11 days', NOW()-INTERVAL '11 days'+INTERVAL '5 minutes'),

-- FAQ - Notificações
('5521901000028','Atendimento_Geral','resolvido','Baixa',
 'Como configurar notificações por email e Slack',
 'Configurações > Notificações > Canais de alerta',
 3, NULL, 2,
 'Como faço para receber alertas no Slack quando algo acontecer?',
 NOW()-INTERVAL '11 days', NOW()-INTERVAL '11 days'+INTERVAL '2 minutes'),

-- Técnico - Erro 401 na API
('5521901000029','Tecnico','resolvido','Media',
 'Requisições API retornando 401 Unauthorized',
 'API key expirou, regenerar nas configurações',
 3, NULL, 2,
 'Toda chamada na API está retornando 401, era funcional ontem',
 NOW()-INTERVAL '10 days', NOW()-INTERVAL '10 days'+INTERVAL '4 minutes'),

-- FAQ - LGPD e dados pessoais
('5521901000030','Atendimento_Geral','resolvido','Baixa',
 'Questionamento sobre conformidade LGPD',
 'Enviar link para política de privacidade e DPA disponível no site',
 3, NULL, 2,
 'A plataforma de vocês é conforme com a LGPD? Onde vejo o DPA?',
 NOW()-INTERVAL '10 days', NOW()-INTERVAL '10 days'+INTERVAL '3 minutes'),

-- ── SEMANA 4 (últimos 7 dias) ─────────────────────────────

-- Financeiro - Nota fiscal pessoa jurídica
('5521901000031','Financeiro','resolvido','Baixa',
 'Solicitação de nota fiscal em nome de CNPJ diferente',
 'Atualizar CNPJ de faturamento em Configurações > Empresa',
 3, NULL, 2,
 'Preciso que a nota fiscal venha no CNPJ da minha matriz, não da filial',
 NOW()-INTERVAL '7 days', NOW()-INTERVAL '7 days'+INTERVAL '3 minutes'),

-- Técnico - Integração com HubSpot
('5521901000032','Tecnico','resolvido','Media',
 'Como integrar Nexlog com HubSpot CRM',
 'Usar conector nativo em Integrações > HubSpot ou via API',
 3, NULL, 3,
 'Preciso sincronizar os dados do Nexlog com nosso HubSpot',
 NOW()-INTERVAL '7 days', NOW()-INTERVAL '7 days'+INTERVAL '8 minutes'),

-- FAQ - Trial expirado
('5521901000033','Atendimento_Geral','resolvido','Media',
 'Cliente com trial expirado solicita extensão',
 'Aprovar 7 dias adicionais de trial via painel de CS',
 3, NULL, 2,
 'Meu período de teste acabou mas ainda não terminei de avaliar a plataforma',
 NOW()-INTERVAL '6 days', NOW()-INTERVAL '6 days'+INTERVAL '4 minutes'),

-- Transbordo - Negociação enterprise
('5521901000034','Financeiro','transbordo','Alta',
 'Lead enterprise solicita POC e contrato personalizado',
 'Passar para executivo de vendas com urgência',
 3, 'Oportunidade enterprise de alto valor: solicita POC e SLA customizado', 3,
 'Somos uma rede com 200 franquias e queremos avaliar a plataforma corporativamente',
 NOW()-INTERVAL '6 days', NOW()-INTERVAL '6 days'+INTERVAL '5 minutes'),

-- Técnico - Erro de encoding
('5521901000035','Tecnico','resolvido','Baixa',
 'Caracteres especiais corrompidos na exportação CSV',
 'Exportar com encoding UTF-8 BOM para compatibilidade com Excel',
 3, NULL, 2,
 'Quando exporto o CSV os acentos aparecem como símbolos estranhos',
 NOW()-INTERVAL '5 days', NOW()-INTERVAL '5 days'+INTERVAL '3 minutes'),

-- Financeiro - Mudança de forma de pagamento
('5521901000036','Financeiro','resolvido','Baixa',
 'Trocar cartão de crédito do plano',
 'Faturamento > Método de pagamento > Atualizar cartão',
 3, NULL, 1,
 'Como troco o cartão de crédito usado para pagar o plano?',
 NOW()-INTERVAL '5 days', NOW()-INTERVAL '5 days'+INTERVAL '1 minute'),

-- FAQ - SLA do suporte
('5521901000037','Atendimento_Geral','resolvido','Baixa',
 'Qual o SLA de resposta do suporte por plano',
 'Starter: 48h | Pro: 24h | Enterprise: 4h com suporte dedicado',
 3, NULL, 1,
 'Qual o tempo de resposta garantido do suporte de vocês?',
 NOW()-INTERVAL '4 days', NOW()-INTERVAL '4 days'+INTERVAL '1 minute'),

-- Técnico - Permissão de IP
('5521901000038','Tecnico','resolvido','Media',
 'Configurar whitelist de IPs para acesso à API',
 'Configurações > API > Restrição de IP > Adicionar faixas permitidas',
 3, NULL, 3,
 'Precisamos restringir o acesso à API apenas aos IPs do nosso escritório',
 NOW()-INTERVAL '4 days', NOW()-INTERVAL '4 days'+INTERVAL '6 minutes'),

-- Financeiro - Downgrade de plano
('5521901000039','Financeiro','resolvido_humano','Media',
 'Cliente solicita downgrade para plano inferior',
 'CS deve tentar retenção antes de processar downgrade',
 2, 'Risco de redução de receita: downgrade requer análise de uso e tentativa de retenção', 4,
 'Quero fazer downgrade para o plano Starter, estou usando pouco o sistema',
 NOW()-INTERVAL '3 days', NOW()-INTERVAL '3 days'+INTERVAL '22 minutes'),

-- FAQ - Backup de dados
('5521901000040','Atendimento_Geral','resolvido','Baixa',
 'Política de backup e retenção de dados',
 'Backup diário automático com retenção de 90 dias incluído em todos os planos',
 3, NULL, 1,
 'Com que frequência os dados são salvos? E por quanto tempo ficam guardados?',
 NOW()-INTERVAL '3 days', NOW()-INTERVAL '3 days'+INTERVAL '1 minute'),

-- Técnico - Bug no mobile
('5521901000041','Tecnico','resolvido','Media',
 'App mobile não sincroniza em rede 4G',
 'Bug conhecido, fix previsto para próximo release em 3 dias',
 3, NULL, 3,
 'O app não atualiza os dados quando estou usando 4G, só funciona no WiFi',
 NOW()-INTERVAL '2 days', NOW()-INTERVAL '2 days'+INTERVAL '5 minutes'),

-- Financeiro - Fatura com valor errado
('5521901000042','Financeiro','resolvido_humano','Alta',
 'Valor cobrado difere do contrato assinado',
 'Verificar contrato e ajustar cobrança manualmente',
 2, 'Divergência de cobrança requer revisão manual do contrato pelo financeiro', 5,
 'O valor da minha fatura está R$200 acima do que foi acordado no contrato',
 NOW()-INTERVAL '2 days', NOW()-INTERVAL '2 days'+INTERVAL '28 minutes'),

-- FAQ - Customização da interface
('5521901000043','Atendimento_Geral','resolvido','Baixa',
 'Possibilidade de customizar campos e formulários',
 'Campos customizados disponíveis no plano Pro e Enterprise',
 3, NULL, 2,
 'Posso criar campos personalizados na plataforma?',
 NOW()-INTERVAL '1 day', NOW()-INTERVAL '1 day'+INTERVAL '2 minutes'),

-- Técnico - Log de auditoria
('5521901000044','Tecnico','resolvido','Media',
 'Como acessar log de auditoria das ações dos usuários',
 'Configurações > Segurança > Log de Auditoria',
 3, NULL, 2,
 'Preciso ver o histórico de tudo que os usuários fizeram na plataforma',
 NOW()-INTERVAL '1 day', NOW()-INTERVAL '1 day'+INTERVAL '4 minutes'),

-- FAQ - Roadmap do produto
('5521901000045','Atendimento_Geral','resolvido','Baixa',
 'Onde acessar roadmap público de features',
 'Roadmap disponível em nexlog.com.br/roadmap - votar em features prioritárias',
 3, NULL, 1,
 'Tem algum lugar onde vejo as funcionalidades que vocês planejam lançar?',
 NOW()-INTERVAL '12 hours', NOW()-INTERVAL '12 hours'+INTERVAL '1 minute');

-- ── Confirmação ───────────────────────────────────────────
SELECT 
  COUNT(*) as total_inserido,
  COUNT(CASE WHEN status = 'resolvido' THEN 1 END) as resolvidos_ia,
  COUNT(CASE WHEN status = 'transbordo' THEN 1 END) as transbordos,
  COUNT(CASE WHEN status = 'resolvido_humano' THEN 1 END) as resolvidos_humano
FROM tickets_nexlog 
WHERE telefone LIKE '5521901%';
