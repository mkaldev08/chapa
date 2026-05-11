funcao busca_linear(vet: Vetor[1..N] de Inteiro; valor: Inteiro): Inteiro
Var
    i: Inteiro
Inicio
    Para i <- 1 Ate N faca
        Se (vet[i] = valor) Entao
            retorne i
        FimSe
    FimPara
    retorne -1
FimFuncao