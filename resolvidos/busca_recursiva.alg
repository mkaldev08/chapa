funcao busca_recursiva(vet: Vetor[1..TAM] de Inteiro; ini, fim, val: Inteiro): Inteiro
Var
    meio: Inteiro
Inicio
    Se (ini > fim) Entao
        retorne -1
    FimSe
    meio <- (ini + fim) \ 2
    Se (vet[meio] = val) Entao
        retorne meio
    Senao Se (val < vet[meio]) Entao
        retorne busca_recursiva(vet, ini, meio - 1, val)
    Senao
        retorne busca_recursiva(vet, meio + 1, fim, val)
    FimSe
FimFuncao