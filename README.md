# ItemDex

Aplicação Flutter desenvolvida no âmbito da unidade curricular de **Desenvolvimento de Aplicações Móveis II (DAM2)** — 2026/27.

## Tema
**Gestão de Colecionáveis** — aplicação para criar e consultar uma lista pessoal de colecionáveis (vinis, jogos, figuras, entre outros), permitindo registar o nome, a categoria e o estado de conservação de cada item.

## Membros
* **João Caló** — nº **40240417**

## Estado Atual (Checkpoint — 4 de dezembro)
* Aplicação Flutter a correr no Chrome sem erros de compilação.
* Código já organizado em subpastas dentro de `lib/` (`models/` e `screens/`).
* Ecrã principal (`HomeScreen`) com listagem de itens em memória (`ListView.builder`) e estado vazio informativo.
* Navegação funcional entre 2 ecrãs com `Navigator.push` e `Navigator.pop`.
* Formulário de adição (`AddItemScreen`) com campos de texto, seleção de estado de conservação, aviso caso o nome esteja vazio e atualização da lista com `setState`.

## Próximos Passos (Entrega Final)
* Ecrã de detalhe ao tocar num item da lista (passagem de dados pelo construtor).
* Persistência de dados local com `shared_preferences`.

## Como correr o projeto
```bash
flutter pub get
flutter run -d chrome
```