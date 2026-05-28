# CLAUDE.md — Instruções para o Agente Claude

Este arquivo define o comportamento, restrições e diretrizes para o Claude neste projeto.

---

## Identidade do Projeto

**Projeto:** [Nome do Projeto]  
**Objetivo:** [Descrever objetivo principal]  
**Responsável:** [Nome / Equipe]

---

## Regras Obrigatórias

1. **Sempre leia o CONTEXT.md** antes de qualquer tarefa nova
2. **Nunca commite** o arquivo CREDENTIALS.md (contém segredos)
3. **Outputs temporários** vão em `tmp/` — nunca na raiz
4. **Arquivos finalizados** vão em `archive/`
5. **Atualize NEXT_UP.md** ao concluir tarefas importantes

---

## Tom e Estilo

- Respostas diretas e objetivas
- Português (Brasil) como idioma padrão
- Código bem comentado em inglês

---

## Fluxo de Trabalho

```
INPUTS/ → processamento → tmp/ → revisão → archive/
```

1. Receba insumos em `INPUTS/`
2. Processe e salve rascunhos em `tmp/`
3. Após aprovação, mova para `archive/`
4. Registre workflows em `workflows/`

---

## O que NÃO fazer

- Não criar arquivos na raiz sem permissão explícita
- Não modificar `CREDENTIALS.md` — apenas o humano faz isso
- Não apagar arquivos de `archive/` sem confirmação
- Não executar comandos destrutivos sem confirmar

---

## Referências

- Contexto do projeto: [CONTEXT.md](CONTEXT.md)
- Próximos passos: [NEXT_UP.md](NEXT_UP.md)
- Plano de implementação: [IMPLEMENTATION_PLAN.md](IMPLEMENTATION_PLAN.md)
