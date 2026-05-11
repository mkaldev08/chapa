// Procedimento para intercalar dois subvetores ordenados
procedimento merge(var vet: Vetor[1..TAM] de Inteiro; ini, meio, fim: Inteiro)
Var
    aux: Vetor[1..TAM] de Inteiro
    i, j, k: Inteiro
Inicio
    // Copia os elementos para o vetor auxiliar
    Para i <- ini Ate fim faca
        aux[i] <- vet[i]
    FimPara

    i <- ini
    j <- meio + 1
    k <- ini

    // Mescla as duas metades
    Enquanto (i <= meio) E (j <= fim) faca
        Se (aux[i] <= aux[j]) Entao
            vet[k] <- aux[i]
            i <- i + 1
        Senao
            vet[k] <- aux[j]
            j <- j + 1
        FimSe
        k <- k + 1
    FimEnquanto

    // Copia o resto da primeira metade (se houver)
    Enquanto (i <= meio) faca
        vet[k] <- aux[i]
        i <- i + 1
        k <- k + 1
    FimEnquanto
FimProcedimento

// Procedimento recursivo principal
procedimento merge_sort(var vet: Vetor[1..TAM] de Inteiro; ini, fim: Inteiro)
Var
    meio: Inteiro
Inicio
    Se (ini < fim) Entao
        meio <- (ini + fim) \ 2
        merge_sort(vet, ini, meio)         // Ordena metade esquerda
        merge_sort(vet, meio + 1, fim)     // Ordena metade direita
        merge(vet, ini, meio, fim)         // Intercala as metades
    FimSe
FimProcedimento