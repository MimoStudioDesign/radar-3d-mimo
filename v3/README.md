# Radar 3D Mimo V3 — instalação inicial
A V2 continua disponível em /radar-3d-mimo/. A V3 fica em /radar-3d-mimo/v3/.
1. Crie um projeto Supabase no plano gratuito.
2. Execute schema.sql no SQL Editor uma única vez.
3. Em Authentication > Users, crie os dois usuários; desabilite novos cadastros públicos nas configurações de autenticação.
4. Adicione os UUIDs dos usuários à tabela radar_members pelo SQL Editor (exemplo comentado no schema).
5. Configure config.js com Project URL e Publishable key. Nunca publique senha do banco, secret key ou service_role.
6. Teste login autorizado, usuário não autorizado, acesso anônimo, gravação, leitura em outro aparelho e conflito de edição.
A sessão é mantida somente em memória e exige novo login após recarregar. O banco usa RLS; o HTML é público. Dados da V2 não são migrados automaticamente. A V3 inicial inclui custos, oportunidades e buscas; Ads, anúncios e importação ainda ficam na V2. Não use dados reais até concluir os testes.