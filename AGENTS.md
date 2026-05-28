# AGENTS

Define os agentes de IA utilizados neste projeto, seus papéis e responsabilidades.

---

## Agente Principal

**Nome:** [Nome do Agente]  
**Modelo:** claude-sonnet-4-6 (ou especificar)  
**Papel:** [Descrever responsabilidade principal]

---

## Habilidades (.agents-skills/)

Liste as skills disponíveis para os agentes:

| Skill | Arquivo | Descrição |
|-------|---------|-----------|
| [nome-skill] | .agents-skills/nome-skill.md | [O que faz] |

---

## Regras de Colaboração entre Agentes

- Agentes devem sempre consultar o CONTEXT.md antes de iniciar tarefas
- Outputs intermediários vão em `tmp/`
- Resultados finais aprovados vão em `archive/`
- Workflows orquestrados ficam em `workflows/`

---

## Escalação

Se um agente não conseguir resolver uma tarefa, deve:
1. Registrar o bloqueio em INTERNAL_NOTES.md
2. Adicionar item em NEXT_UP.md
3. Notificar o responsável humano
