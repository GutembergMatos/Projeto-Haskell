-- =========================================================
-- HealthBridge Triad
-- Projeto didático de Programação Funcional em Haskell
-- Alunos: Gutemberg Matos, Italo Amorim, João Pedro Campos, Lucas Henrique, Breno Costa
-- =========================================================

import Control.Monad.State
import Data.List (sortOn)

-- =========================================================
-- 1. TIPOS ALGÉBRICOS E TYPE SAFETY
-- =========================================================

type Nome = String
type Id   = Int

-- Usuários do sistema
data Usuario
    = Paciente Id Nome
    | Medico Id Nome String        -- especialidade
    | Laboratorio Id Nome
    deriving (Show, Eq)

-- =========================================================
-- 2. POLIMORFISMO DE INCLUSÃO (TYPECLASS)
-- =========================================================

-- Typeclass define comportamento comum
class Autenticavel a where
    autenticar :: a -> String -> Bool

-- Implementação polimórfica
instance Autenticavel Usuario where
    autenticar (Paciente _ _) senha   = senha == "paciente123"
    autenticar (Medico _ _ _) senha   = senha == "medico123"
    autenticar (Laboratorio _ _) senha = senha == "lab123"

-- =========================================================
-- 3. VALIDAÇÃO PARAMETRIZADA (Either)
-- =========================================================

validarNome :: String -> Either String String
validarNome nome
    | null nome = Left "Erro: nome vazio"
    | otherwise = Right nome

criarPaciente :: Id -> String -> Either String Usuario
criarPaciente id nome = do
    nomeValido <- validarNome nome
    return (Paciente id nomeValido)

-- =========================================================
-- 4. MÁQUINA DE ESTADOS – EXAME
-- =========================================================

data StatusExame
    = Requisitado
    | Agendado
    | Realizado
    | Analisado
    deriving (Show, Eq)

data Exame = Exame
    { exameId :: Id
    , status  :: StatusExame
    } deriving (Show)

-- Transição controlada de estados
avancarStatus :: Exame -> Either String Exame
avancarStatus exame =
    case status exame of
        Requisitado -> Right exame { status = Agendado }
        Agendado    -> Right exame { status = Realizado }
        Realizado   -> Right exame { status = Analisado }
        Analisado   -> Left "Exame já finalizado"

-- =========================================================
-- 5. PROCESSAMENTO EM LOTE (FUNÇÕES DE ORDEM SUPERIOR)
-- =========================================================

processarExames :: [Exame] -> [Either String Exame]
processarExames = map avancarStatus

-- =========================================================
-- 6. CLOSURES E FUNÇÕES DE ORDEM SUPERIOR
-- =========================================================

-- Gera ranking com critério capturado (closure)
rankingPor :: (Usuario -> Int) -> [Usuario] -> [Usuario]
rankingPor criterio usuarios =
    reverse (sortOn criterio usuarios)

criterioMedico :: Usuario -> Int
criterioMedico (Medico _ _ _) = 1
criterioMedico _              = 0

-- =========================================================
-- 7. GERENCIAMENTO DE ESTADO IMUTÁVEL (STATE MONAD)
-- =========================================================

type BancoUsuarios = [Usuario]

adicionarUsuario :: Usuario -> State BancoUsuarios ()
adicionarUsuario usuario =
    modify (usuario :)

listarUsuarios :: State BancoUsuarios [Usuario]
listarUsuarios = get

-- =========================================================
-- 8. IO – CONTROLE EXPLÍCITO DE EFEITOS COLATERAIS
-- =========================================================

main :: IO ()
main = do
    putStrLn "=== HealthBridge Triad ==="

    -- Autenticação
    let medico = Medico 1 "Dr. João" "Cardiologia"
    putStrLn "Autenticando médico:"
    print (autenticar medico "medico123")

    -- Validação
    putStrLn "\nCriando paciente:"
    print (criarPaciente 2 "Maria")

    -- Máquina de estados
    let exame = Exame 100 Requisitado
    putStrLn "\nAvançando exame:"
    print (avancarStatus exame)

    -- Processamento em lote
    let exames = [exame, Exame 101 Agendado]
    putStrLn "\nProcessamento em lote:"
    print (processarExames exames)

    -- Ranking
    let usuarios =
            [ Paciente 1 "Ana"
            , medico
            , Laboratorio 3 "LabX"
            ]
    putStrLn "\nRanking de médicos:"
    print (rankingPor criterioMedico usuarios)

    -- Estado com State Monad
    let bancoFinal = execState
            (do adicionarUsuario medico
                adicionarUsuario (Paciente 2 "Carlos"))
            []
    putStrLn "\nBanco de usuários:"
    print bancoFinal
