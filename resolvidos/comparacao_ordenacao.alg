Algoritmo "comparacao_ordenacao_completo"
Const
    TAM = 10
Var
    v1, v2, v3: Vetor[1..TAM] de Inteiro
    i: Inteiro

procedimento bubble_sort(var vet: Vetor[1..TAM] de Inteiro)
Var
    i, j, temp: Inteiro
Inicio
    Para i <- 1 Ate TAM-1 faca
        Para j <- 1 Ate TAM-i faca
            Se (vet[j] > vet[j+1]) Entao
                temp <- vet[j]
                vet[j] <- vet[j+1]
                vet[j+1] <- temp
            FimSe
        FimPara
    FimPara
FimProcedimento


procedimento selection_sort(var vet: Vetor[1..TAM] de Inteiro)
Var
    i, j, min, temp: Inteiro
Inicio
    Para i <- 1 Ate TAM-1 faca
        min <- i
        Para j <- i+1 Ate TAM faca
            Se (vet[j] < vet[min]) Entao
                min <- j
            FimSe
        FimPara
        temp <- vet[i]
        vet[i] <- vet[min]
        vet[min] <- temp
    FimPara
FimProcedimento

procedimento insertion_sort(var vet: Vetor[1..TAM] de Inteiro)
Var
    i, j, chave: Inteiro
Inicio
    Para i <- 2 Ate TAM faca
        chave <- vet[i]
        j <- i - 1
        Enquanto (j >= 1) E (vet[j] > chave) faca
            vet[j+1] <- vet[j]
            j <- j - 1
        FimEnquanto
        vet[j+1] <- chave
    FimPara
FimProcedimento

Inicio
    // Gerar dados iguais para todos os vetores (Ordem Inversa: 10, 9, 8...)
    Para i <- 1 Ate TAM faca
        v1[i] <- TAM - i + 1
        v2[i] <- v1[i]
        v3[i] <- v1[i]
    FimPara

    Escreval("Ordenando vetores inicialmente decrescentes...")
    
    bubble_sort(v1)
    selection_sort(v2)
    insertion_sort(v3)

    Escreval("Resultados após ordenação:")
    
    Escreva("Bubble Sort: ")
    Para i <- 1 Ate TAM faca Escreva(v1[i], " ") FimPara
    Escreval("")
    
    Escreva("Selection Sort: ")
    Para i <- 1 Ate TAM faca Escreva(v2[i], " ") FimPara
    Escreval("")
    
    Escreva("Insertion Sort: ")
    Para i <- 1 Ate TAM faca Escreva(v3[i], " ") FimPara
    Escreval("")

FimAlgoritmo