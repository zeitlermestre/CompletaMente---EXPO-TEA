# CREDENTIALS — Referência de Credenciais

> ⚠️ **ATENÇÃO:** Este arquivo está no `.gitignore` e NUNCA deve ser commitado.  
> Contém referências a segredos do projeto. Guarde com segurança.

---

## APIs e Serviços

| Serviço | Variável de Ambiente | Onde Obter | Responsável |
|---------|---------------------|------------|-------------|
| [Serviço] | `API_KEY_SERVICO` | [URL/instrução] | [Nome] |
| [Banco de Dados] | `DATABASE_URL` | [URL/instrução] | [Nome] |
| [Claude/Anthropic] | `ANTHROPIC_API_KEY` | console.anthropic.com | [Nome] |

---

## Arquivo .env (modelo)

```env
# Copie este modelo para .env e preencha os valores reais
ANTHROPIC_API_KEY=sk-ant-...
DATABASE_URL=postgresql://...
API_KEY_SERVICO=...
```

---

## Acesso a Ambientes

| Ambiente | URL | Acesso |
|----------|-----|--------|
| Dev | [URL] | [Como acessar] |
| Staging | [URL] | [Como acessar] |
| Produção | [URL] | [Como acessar] |

---

## Gestão de Segredos

- Segredos reais ficam no gerenciador: [1Password / AWS Secrets / etc]
- Rotação de chaves: [frequência]
- Responsável pela segurança: [Nome]
