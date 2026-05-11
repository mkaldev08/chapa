procedimento busca_binaria_multipla(vet: Vetor[1..TAM] de Inteiro; valor: Inteiro)
Var
    inicio, fim, meio, i: Inteiro
    encontrou: Logico
Inicio
    inicio <- 1
    fim <- TAM
    encontrou <- Falso

    Enquanto (inicio <= fim) faca
        meio <- (inicio + fim) \ 2
        Se (vet[meio] = valor) Entao
            encontrou <- Verdadeiro
            Escreval("Encontrado na posição: ", meio)
            
            // Varre para a esquerda para achar duplicatas
            i <- meio - 1
            Enquanto (i >= 1) E (vet[i] = valor) faca
                Escreval("Encontrado na posição: ", i)
                i <- i - 1
            FimEnquanto
            
            // Varre para a direita para achar duplicatas
            i <- meio + 1
            Enquanto (i <= TAM) E (vet[i] = valor) faca
                Escreval("Encontrado na posição: ", i)
                i <- i + 1
            FimEnquanto
            
            Interrompa // Finaliza pois já achou todas as adjacências
        Senao Se (valor < vet[meio]) Entao
            fim <- meio - 1
        Senao
            inicio <- meio + 1
        FimSe
    FimEnquanto

    Se (Nao encontrou) Entao
        Escreval("Valor não encontrado.")
    FimSe
FimProcedimento