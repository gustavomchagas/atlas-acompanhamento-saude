# Atlas · Meu acompanhamento

Site responsivo para organizar períodos, aplicações já realizadas, calendário pessoal, exames, diário, medidas e registros de consulta.

## Como funciona agora

Sem configurar o Supabase, o site continua funcionando como antes: os registros ficam no armazenamento local do navegador e não sincronizam entre aparelhos. Use **Dados e backup** para exportar ou importar um arquivo JSON.

## Ativar sincronização criptografada

1. Crie um projeto gratuito no [Supabase](https://supabase.com/).
2. No projeto, abra **SQL Editor**, cole o conteúdo de `supabase-schema.sql` e execute. A tabela tem políticas de acesso por conta; não remova o RLS.
3. Em **Authentication → URL Configuration**, configure como Site URL `https://gustavomchagas.github.io/atlas-acompanhamento-saude/` e inclua esse endereço nas Redirect URLs.
4. Em **Project Settings → API Keys**, copie o Project URL e a **Publishable key**. Não copie a Secret key nem a `service_role`.
5. Coloque os dois valores em `supabase-config.js` nos campos `url` e `publishableKey`. A publishable key é feita para uso público no navegador, mas só use o app depois de executar o SQL com as regras RLS.
6. Publique a alteração do arquivo no repositório do site.
7. Abra **Dados e backup**, crie sua conta Supabase ou entre e escolha uma frase de criptografia longa. Use a mesma frase nos seus aparelhos.

O app cifra os registros no navegador antes de enviá-los. A frase de criptografia não é armazenada; se você esquecê-la, não será possível abrir a cópia da nuvem. Enquanto a página estiver aberta e desbloqueada, novas alterações são enviadas e atualizações da nuvem são verificadas periodicamente. Ao abrir em outro aparelho, entre e sincronize.

## Privacidade e limites

- O arquivo do site é público; nenhum registro pessoal é publicado no GitHub.
- A cópia em nuvem contém texto cifrado. A cópia local deste navegador continua no armazenamento do aparelho.
- O plano gratuito do Supabase pode pausar projetos com pouca atividade e não inclui backups automáticos. Continue exportando backups JSON.
- Nunca coloque uma Secret key ou `service_role` no site.
- O site organiza registros. Não recomenda tratamentos, doses, frequência, exames ou datas.
