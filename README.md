# Documento descritivo do sistema HealthBridgeTriad

**Disciplina:** Paradigmas de Linguagens de Programação - UFCG
**Projeto:** HealthBridge Triad  
**Alunos:** Gutemberg Matos, Italo Amorim, João Pedro Campos, Lucas Henrique, Breno Costa

---

## 1. Membros e suas atividades

João Pedro Campos foi responsável pela modelagem e aplicação de conceitos no modelo do HealthBridge Triad.
Gutemberg Matos foi responsável pelo desenvolvimento e aplicação dos conceitos estudados em sala de aula para criar o sistema HealthBrige Triad.
Ítalo Amorim e Breno Costa foram responsáveis por gravar, editar e finalizar a apresentação em vídeo acerca do projeto.
Lucas Henrique foi responsável por escrever este documento explicando como cada conceito aprendido foi aplicado em nosso projeto.
Além disso, Ítalo Amorim, Breno Costa, João Pedro Campos e Lucas Henrique foram também responsáveis pela revisão do código.

## 2. Sobre o projeto

O projeto _HealthBridge Triad_ foi desenvolvido com o objetivo de demonstrar, de forma prática, a aplicação dos principais conceitos aprendidos em sala de aula sobre o paradigma funcional, utilizando a linguagem Haskell. O sistema conta com três modelos de usuários, Pacientes, Médicos e Laboratórios. O modelo discutido na apresentação em vídeo orientou a definição dos tipos e dos fluxos de estado do sistema.

---

## 3. Imutabilidade

Um dos princípios centrais do projeto e do paradigma funcional é a **imutabilidade**. Nesse conceito, valores dos dados não são alterados, mas sim feitos uma nova versão.

Exemplo: a atualização do estado de um exame não altera o exame original, mas retorna uma nova instância com o status modificado.

No projeto, este conceito pode ser visto sendo aplicado da seguinte forma:
Na função `avancarStatus`, ao invés de "alterarmos" o valor do status do exame, é retornado um novo valor, de acordo com o caso apresentado. O valor anterior se mantém o mesmo, mostrando imutabilidade.


---

## 4. Funções Puras

Podemos ver funções puras na maior parte do projeto, que são funções que não dependem de estado externo e não produzem efeitos colaterais. Funcionam sempre com base apenas nos parâmetros passados e devem sempre retornar o mesmo resultado para a mesma entrada.

No projeto, podemos ver exemplos de funções puras sendo aplicadas em: 
- `validarNome` - Baseado na string passada, retorna sucesso ou erro na validação do nome
- `criarPaciente` - Cria um paciente baseado no id e na string passada. Note que, mesmo tendo uma chamada de função pura dentro de sua definição, esta função ainda é pura.
- `avancarStatus` - Baseado no exame recebido, analisa seu status e retorna o novo status, sem efeito colateral e sem depender de estado externo.



---

## 5. Tipos Algébricos e Segurança de Tipo

O conceito de tipos algébricos também está presente no projeto, garantindo que os tipos e estados sejam válidos e seguros.

Exemplo: Em `Usuario`, possuímos três diferentes definições de Tipo (`Paciente`,  `Medico` e `Laboratorio`), enquanto que em `StatusExame` definimos explicitamente todos os estados possíveis (`Requisitado`, `Agendado`, `Realizado`, `Analisado`).

Assim, apenas tipos e combinações válidas de dados são permitidos pelo compilador, e todo `pattern matching` é verificado em tempo de compilação.



---

## 6. Polimorfismo

O conceito de **polimorfismo de inclusão** também pode ser visto sendo aplicado no projeto por meio de *typeclass*, aonde `Autenticavel` se torna um "guarda-chuva" para que diferentes tipos possam ser autenticados. No projeto, também pode ser visto que, para cada subtipo de `Usuario`, é implementada uma autenticação específica em `Autenticavel`



---

## 7. Funções de Ordem Superior

Um exemplo de aplicação de **funções de ordem superior** pode ser visto em `processarExames` aonde utilizamos `map` para aplicar uma transformação em uma lista de exames recebida, sendo essa função o retorno da própria `processarExames`. Outro exemplo que pode ser mais claro sobre a aplicação de **funções de ordem superior** é `rankingPor`. Nela, recebemos uma função de critério, uma propriedade de uma **função de ordem superior**.



---

## 8. Closures

Na mesma função `rankingPor`, temos a aplicação de **closures**. Capturamos os critérios (captura de dados do contexto) e os utilizamos para gerar os diferentes rankings dos usuários.

---

## 9. Gerenciamento de Estado com State Monad

Para a aplicação de `State Monad`, temos um banco de usuários, representado como um estado imutável, e as funções `adicionarUsuario` e `listarUsuarios` para operar no banco sem efeitos colaterais reais. Assim, conseguimos demonstrar mudança de estado de forma controlada aplicando `State Monad`.



---

## 10. Controle Explícito de Efeitos Colaterais (IO)

Isolamos todas as operações de `IO` na `main`, assim, garantimos que o restante do sistema permaneça isolado dos efeitos colaterais do uso de `IO` e permaneça focado no âmbito funcional. Assim, nosso código apresenta diferenciação clara de *Business Logic* e *IO*
