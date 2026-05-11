Algoritmo "insertion_sort_deslocamentos"
Const
    TAM = 10
Var
    v: Vetor[1..TAM] de Inteiro
    i, j, chave, deslocamentos: Inteiro
Inicio
    // Suponha a leitura do vetor v aqui...
    deslocamentos <- 0

    Para i <- 2 Ate TAM faca
        chave <- v[i]
        j <- i - 1
        Enquanto (j >= 1) E (v[j] > chave) faca
            v[j+1] <- v[j]  // Desloca para a direita
            deslocamentos <- deslocamentos + 1
            j <- j - 1
        FimEnquanto
        v[j+1] <- chave
    FimPara

    Escreval("Número total de deslocamentos: ", deslocamentos)
FimAlgoritmo