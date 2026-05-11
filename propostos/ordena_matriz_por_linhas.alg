Algoritmo "ordena_matriz_por_linhas"
Const
    LIN = 5
    COL = 5
Var
    mat: Vetor[1..LIN, 1..COL] de Inteiro
    i, j, k, temp: Inteiro
Inicio
    // Suponha o preenchimento da matriz aqui...

    // Para cada linha i da matriz
    Para i <- 1 Ate LIN faca
        // Aplica o Bubble Sort nos elementos da linha i
        Para j <- 1 Ate COL-1 faca
            Para k <- 1 Ate COL-j faca
                Se (mat[i, k] > mat[i, k+1]) Entao
                    temp <- mat[i, k]
                    mat[i, k] <- mat[i, k+1]
                    mat[i, k+1] <- temp
                FimSe
            FimPara
        FimPara
    FimPara
FimAlgoritmo