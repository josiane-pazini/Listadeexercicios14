*** Settings ***
Library    AppiumLibrary

*** Variables ***
${APP}    C:/Users/Usuário/Downloads/Calculator_8.4 (503542421)_APKPure.apk
${APPIUM_SERVER}    http://127.0.0.1:4723
${PLATFORM_NAME}    Android
${PLATFORM_VERSION}    15
${DEVICE_NAME}      emulator5553
${APP_PACKAGE}      com.google.android.calculator
${APP_ACTIVITY}     com.android.calculator2.Calculator
${AUTOMATION_NAME}    UiAutomator2

${DISPLAY_RESULT}   accessibility_id=formula

*** Keywords ***
Limpar Se Necessario

    Run Keyword And Ignore Error    Click Element    id=com.google.android.calculator:id/clr

Abrir Calculadora
    Open Application
    ...    ${APPIUM_SERVER}
    ...    platformName=${PLATFORM_NAME}
    ...    platformVersion=${PLATFORM_VERSION}
    ...    deviceName=${DEVICE_NAME}
    ...    appPackage=${APP_PACKAGE}
    ...    appActivity=${APP_ACTIVITY}
    ...    automationName=${AUTOMATION_NAME}
    ...    noReset=true
    ...    skipDeviceInitialization=true
    ...    skipUnlock=true
    ...    adbExecTimeout=60000
    ...    newCommandTimeout=120
    Wait Until Element Is Visible    ${DISPLAY_RESULT}    30s
    Log    Calculadora aberta.
    Limpar Se Necessario

Clicar Número
    [Arguments]    ${numero}

    Click Element    id=com.google.android.calculator:id/digit_${numero}

Clicar Operador
    [Arguments]    ${operador}

    Click Element    accessibility_id=${operador}

Identificar Número
    [Arguments]    ${numero}

    ${locator}=    Set Variable    accessibility_id=${numero}
    RETURN    ${locator}

Identificar Operador
    [Arguments]    ${operador}
    ${locator}=    Set Variable    accessibility_id=${operador}
    RETURN    ${locator}

Obter Resultado
    ${resultado}    Get Text    ${DISPLAY_RESULT}
    RETURN    ${resultado}