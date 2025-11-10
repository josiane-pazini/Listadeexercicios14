*** Settings ***
Library           AppiumLibrary
Suite Setup       Abrir Calculadora
Resource         ../../resources/calculadora_keywords.robot
Suite Teardown    Close Application

*** Test Cases ***

TC01 - Soma com 2 numeros
    ${btn2}=    Identificar Número    2
    Click Element    ${btn2}

    ${btnPlus}=    Identificar Operador    plus
    Click Element    ${btnPlus}

    ${btn6}=    Identificar Número    6
    Click Element    ${btn6}

    ${btnEquals}=    Identificar Operador    equals
    Click Element    ${btnEquals}

    ${display}=    Obter Resultado
    Log    Resultado da operação: ${display}

    ${btnClear}=    Identificar Operador    clear
    Click Element    ${btnClear}

TC02 - Subtracao com 2 numeros
    ${btn1}=    Identificar Número    1
    Click Element    ${btn1}

    ${btn0}=    Identificar Número    0
    Click Element    ${btn0}

    ${btnMinus}=    Identificar Operador    minus
    Click Element    ${btnMinus}

    ${btn3}=    Identificar Número    3
    Click Element    ${btn3}

    ${btnEquals}=    Identificar Operador    equals
    Click Element    ${btnEquals}

    ${display}=    Obter Resultado
    Log    Resultado da operação: ${display}

    ${btnClear}=    Identificar Operador    clear
    Click Element    ${btnClear}

TC03 - Multiplicacao com 2 numeros
    ${btn5}=    Identificar Número    5
    Click Element    ${btn5}

    ${btnMultiply}=    Identificar Operador    multiply
    Click Element    ${btnMultiply}

    ${btn4}=    Identificar Número    4
    Click Element    ${btn4}

    ${btnEquals}=    Identificar Operador    equals
    Click Element    ${btnEquals}

    ${display}=    Obter Resultado
    Log    Resultado da operação: ${display}

    ${btnClear}=    Identificar Operador    clear
    Click Element    ${btnClear}

TC04 - Divisao com 2 numeros
    ${btn4}=    Identificar Número    4
    Click Element    ${btn4}

    ${btnDivide}=    Identificar Operador    divide
    Click Element    ${btnDivide}

    ${btn2}=    Identificar Número    2
    Click Element    ${btn2}

    ${btnEquals}=    Identificar Operador    equals
    Click Element    ${btnEquals}

    ${display}=    Obter Resultado
    Log    Resultado da operação: ${display}
    
    ${btnClear}=    Identificar Operador    clear
    Click Element    ${btnClear}



