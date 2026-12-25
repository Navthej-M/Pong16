; including the macros at very start
%include "third-party/SCF16/SCF16/SCF16_Macros.inc"

; main function before main loop
main:
    ; initializing the engine (VERY IMPORTANT
    call        SCF_Init

; main loop
.mainloop:
    ; clearing background with white color
    mov         al, SCF_COLOR_WHITE
    call        SCF_SetColor
    call        SCF_ClearScreen

    .inputs:

    ; managing all inputs...

    .update:

    ; updating states...

    .draw:

    ; drawing objects...

    ; setting color to red
    mov         al, SCF_COLOR_RED
    call        SCF_SetColor

    ; drawing the rectangle
    mov         ax, rect
    call        SCF_DrawFilledRect

    ; rendering and looping
    call        SCF_Render
    jmp         .mainloop

; A 32x32 rectangle at center (x: 144, y: 84, w: 32, h: 32)
rect:
    istruc SCF_Rect
        at SCF_Rect.x, dw 144
        at SCF_Rect.y, dw 84
        at SCF_Rect.w, dw 32
        at SCF_Rect.h, dw 32
    iend

; including the actual engine at very end
%include "third-party/SCF16/SCF16/SCF16.asm"
