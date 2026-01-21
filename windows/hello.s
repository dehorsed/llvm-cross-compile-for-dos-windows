    .intel_syntax noprefix

    .global mainCRTStartup
    .extern MessageBoxA, ExitProcess

    .section .text
mainCRTStartup:
    sub rsp, 40

    # MessageBoxA(NULL, text, caption, MB_OK)
    xor     ecx,    ecx             # hWnd = NULL
    lea     rdx,    [rip + text]    # lpText
    lea     r8,     [rip + caption] # lpCaption
    xor     r9d,    r9d             # uType = MB_OK (0)
    call    MessageBoxA

    # ExitProcess(0)
    xor     ecx,    ecx             # uExitCode = 0
    call    ExitProcess

    .section .data
text:
    .asciz "Hello, world!"
caption:
    .asciz "Hello window"
