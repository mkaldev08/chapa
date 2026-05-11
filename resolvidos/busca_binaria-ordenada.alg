
funcao busca_binaria(vet: Vetor[1..N] de Inteiro; valor: Inteiro): Inteiro
Var
    inicio, fim, meio: Inteiro
Inicio
    inicio <- 1
    fim <- N
    Enquanto (inicio <= fim) faca
        meio <- (inicio + fim) \ 2
        Se (vet[meio] = valor) Entao
            retorne meio
        Senao Se (valor < vet[meio]) Entao
            fim <- meio - 1
        Senao
            inicio <- meio + 1
        FimSe
    FimEnquanto
    retorne -1
FimFuncao

Inicio
    // Vetor já ordenado
    Para i <- 1 Ate TAM faca
        v[i] <- i * 2  // 2, 4, 6, ..., 30
    FimPara

    Escreva("Digite o valor a buscar: ")
    Leia(valor)
    pos <- busca_binaria(v, valor)

    Se (pos <> -1) Entao
        Escreval("Valor encontrado na posição ", pos)
    Senao
        Escreval("Valor não encontrado")
    FimSe
FimAlgoritmo