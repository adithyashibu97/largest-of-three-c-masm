; largest.asm - returns the largest of three signed 32-bit integers
; Build as 32-bit (x86) code with MASM (ml.exe)

.386
.MODEL FLAT, C
.CODE

largest3 PROC num1:SDWORD, num2:SDWORD, num3:SDWORD
    mov  eax, num1          ; assume num1 is largest
    cmp  eax, num2
    jge  check3             ; num1 >= num2, keep it
    mov  eax, num2          ; otherwise num2 is larger

check3:
    cmp  eax, num3
    jge  done               ; current largest >= num3, keep it
    mov  eax, num3          ; otherwise num3 is largest

done:
    ret                     ; result returned in EAX
largest3 ENDP

END
