funcao posicao_insercao(vet: Vetor[1..TAM] de Inteiro; valor: Inteiro): Inteiro
Var
    inicio, fim, meio: Inteiro
Inicio
    inicio <- 1
    fim <- TAM
    Enquanto (inicio <= fim) faca
        meio <- (inicio + fim) \ 2
        Se (vet[meio] = valor) Entao
            retorne meio // O valor já existe, pode ser inserido aqui
        Senao Se (valor < vet[meio]) Entao
            fim <- meio - 1
        Senao
            inicio <- meio + 1
        FimSe
    FimEnquanto
    
    // Se não encontrou, 'inicio' é a posição correta onde ele deve entrar
    retorne inicio
FimFuncao