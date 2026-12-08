# Todo List com Elixir e Phoenix LiveView

**Vídeo de Apresentação:** [Assistir à Demonstração Completa](https://drive.google.com/file/d/1gBS49ckdxQ5LXmoJT4EMb5RZSDkfd6Th/view?usp=sharing)

---

## Integrantes da Dupla
- Carla Sofia Santos Ribeiro - Matrícula: 20260001259
- Marcos Davi Taveira de Sousa - Matrícula: 20260001197

---

## Descrição do Projeto
Aplicação web reativa de lista de tarefas (*Todo List*) construída sob o paradigma de **estado no servidor** sobre a máquina virtual BEAM, eliminando a necessidade de uma camada separada de frontend em JavaScript:
- **Elixir & Phoenix LiveView:** Gerenciamento de estado reativo em tempo real via WebSockets (`mount/3`, `handle_event/3` e `to_form/1`).
- **Ecto & SQLite (`ecto_sqlite3`):** Validação de dados via `Ecto.Changeset` e persistência real em disco.
- **DaisyUI & Tailwind CSS:** Estilização de componentes reativos para criação, conclusão (*toggle*) e exclusão (*delete*) de tarefas.

---

## Instruções de Execução

### Pré-requisitos
- **Elixir** 1.14+ e **Erlang/OTP** 25+
- **Node.js** 18+ (para compilação dos assets Tailwind/DaisyUI)

### Passo a passo para rodar localmente

1. **Clonar o repositório:**
   ```bash
   git clone <https://github.com/nhamcs/Liveview.git>
   cd todo_app
