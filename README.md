# Lista 2 — Exercícios Flutter

Coleção de 10 projetos Flutter desenvolvidos como exercícios práticos utilizando os componentes:
**Autocomplete, List, ListView, Radio, TabBarView, Calendar (table_calendar), TextField e Checkbox**.

---

## Pré-requisitos

- [Flutter SDK](https://docs.flutter.dev/get-started/install) 3.x ou superior
- Dart 3.x ou superior
- Um emulador Android/iOS ou dispositivo físico conectado

---

## Como executar qualquer exercício

```bash
cd exercicio_XX_nome_do_exercicio
flutter run
```

---

## Exercícios

### Exercício 1 — Lista de Compras
**Pasta:** `exercicio_01_lista_compras/`  
**Componentes:** `TextField`, `ListView`, `Checkbox`

Aplicativo de lista de compras interativa. O usuário pode adicionar itens via `TextField`, visualizá-los em uma `ListView`, marcar cada item como "comprado" usando um `Checkbox` (com tachado visual) e remover itens individualmente com o botão de lixeira.

```bash
cd exercicio_01_lista_compras
flutter run
```

---

### Exercício 2 — Cadastro de Tarefas Diárias
**Pasta:** `exercicio_02_tarefas_diarias/`  
**Componentes:** `TextField`, `Checkbox`, `ListView`, `Radio`

Gerenciador de tarefas com suporte a nome, descrição e prioridade (Baixa / Média / Alta) via botões `Radio`. As tarefas são exibidas em uma `ListView` com indicador colorido de prioridade e `Checkbox` para marcar conclusão.

```bash
cd exercicio_02_tarefas_diarias
flutter run
```

---

### Exercício 3 — Notas Rápidas
**Pasta:** `exercicio_03_notas_rapidas/`  
**Componentes:** `TextField`, `List`, `ListView`

Bloco de notas simples. O usuário escreve um título e um conteúdo (multilinhas) e salva a nota. Os títulos são exibidos em uma `ListView`; ao tocar em um título, um diálogo exibe o conteúdo completo da nota.

```bash
cd exercicio_03_notas_rapidas
flutter run
```

---

### Exercício 4 — Formulário de Feedback
**Pasta:** `exercicio_04_feedback/`  
**Componentes:** `TextField`, `Radio`

Formulário de avaliação de serviço com campos de nome e e-mail, avaliação via `RadioListTile` (Excelente / Bom / Regular / Ruim) e campo multilinhas para comentários. O botão "Enviar Feedback" exibe um diálogo de confirmação com os dados preenchidos.

```bash
cd exercicio_04_feedback
flutter run
```

---

### Exercício 5 — Configurações de Preferência
**Pasta:** `exercicio_05_preferencias/`  
**Componentes:** `Radio`, `TextField`

Tela de configurações com seleção de tema (Claro / Escuro) e idioma (Português / Inglês / Espanhol) via `Radio buttons`, além de um `TextField` para o nome de usuário. Um painel ao final exibe todas as seleções atuais em tempo real.

```bash
cd exercicio_05_preferencias
flutter run
```

---

### Exercício 6 — Pesquisa de Cidades
**Pasta:** `exercicio_06_pesquisa_cidades/`  
**Componentes:** `Autocomplete`, `List`, `TextField`

Busca de cidades brasileiras com `Autocomplete`. Contém uma lista interna com 20 cidades. À medida que o usuário digita, sugestões são filtradas. Ao selecionar uma cidade, ela é exibida em destaque abaixo do campo.

```bash
cd exercicio_06_pesquisa_cidades
flutter run
```

---

### Exercício 7 — Seleção de Países e Capitais
**Pasta:** `exercicio_07_paises_capitais/`  
**Componentes:** `Autocomplete`, `List`, `TextField`

Busca de países via `Autocomplete` com uma lista de 15 países e suas capitais. Ao selecionar um país, a capital correspondente é exibida automaticamente em um `TextField` somente leitura.

```bash
cd exercicio_07_paises_capitais
flutter run
```

---

### Exercício 8 — Agendamento de Eventos Simples
**Pasta:** `exercicio_08_agendamento/`  
**Componentes:** `TableCalendar`, `TextField`, `ListView`  
**Dependência extra:** `table_calendar: ^3.2.0`

Agenda de eventos com calendário interativo (`table_calendar`). O usuário seleciona uma data no calendário, insere o nome e a hora do evento, e os eventos do dia selecionado são listados abaixo. Dias com eventos exibem indicadores no calendário.

```bash
cd exercicio_08_agendamento
flutter run
```

---

### Exercício 9 — Diário Pessoal
**Pasta:** `exercicio_09_diario_pessoal/`  
**Componentes:** `TableCalendar`, `TextField`  
**Dependência extra:** `table_calendar: ^3.2.0`

Diário pessoal com calendário. Ao selecionar uma data, o usuário pode escrever e salvar uma entrada de diário. As entradas são associadas às datas e carregadas automaticamente ao selecionar o dia. Dias com entradas exibem um marcador pontual no calendário.

```bash
cd exercicio_09_diario_pessoal
flutter run
```

---

### Exercício 10 — Catálogo de Produtos por Categoria
**Pasta:** `exercicio_10_catalogo_produtos/`  
**Componentes:** `TabBarView`, `ListView`

Catálogo de produtos organizado em abas por categoria (Eletrônicos, Roupas, Livros) usando `TabBarView`. Cada aba exibe uma `ListView` com cards dos produtos, incluindo nome, descrição e preço. Cada categoria possui 5 produtos de exemplo.

```bash
cd exercicio_10_catalogo_produtos
flutter run
```

---

## Estrutura do Projeto

```
lista-2/
├── README.md
├── exercicio_01_lista_compras/
├── exercicio_02_tarefas_diarias/
├── exercicio_03_notas_rapidas/
├── exercicio_04_feedback/
├── exercicio_05_preferencias/
├── exercicio_06_pesquisa_cidades/
├── exercicio_07_paises_capitais/
├── exercicio_08_agendamento/
├── exercicio_09_diario_pessoal/
└── exercicio_10_catalogo_produtos/
```

---

## Resumo de Componentes por Exercício

| Exercício | TextField | ListView | Checkbox | Radio | Autocomplete | Calendar | TabBarView |
|-----------|:---------:|:--------:|:--------:|:-----:|:------------:|:--------:|:----------:|
| 1 – Lista de Compras | ✓ | ✓ | ✓ | | | | |
| 2 – Tarefas Diárias | ✓ | ✓ | ✓ | ✓ | | | |
| 3 – Notas Rápidas | ✓ | ✓ | | | | | |
| 4 – Formulário de Feedback | ✓ | | | ✓ | | | |
| 5 – Configurações | ✓ | | | ✓ | | | |
| 6 – Pesquisa de Cidades | ✓ | | | | ✓ | | |
| 7 – Países e Capitais | ✓ | | | | ✓ | | |
| 8 – Agendamento | ✓ | ✓ | | | | ✓ | |
| 9 – Diário Pessoal | ✓ | | | | | ✓ | |
| 10 – Catálogo de Produtos | | ✓ | | | | | ✓ |
