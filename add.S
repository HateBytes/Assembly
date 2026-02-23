;Brandt Baars
;2/23/26
;Lab2

#
# Global data (x1, x2, and x3)
#
    .data
    .comm x1,1
    .global x1
    .comm x2,1
    .global x2
    .comm x3,1
    .global x3

#
# Program code (addition function)
#
    .text
    .global addition
addition:

    ; Lets turn on this LED
    ldi R18, 0b00100000
    out 0x04, R18 

    lds  r18, x1
    lds  r19, x2
    lds  r20, x3
    
    ; (x1 + 1)
    inc  r18            ; r18 = x1 + 1

    ; 2 * (x1 + 1) using repeated add
    mov  r21, r18       ; r21 = (x1 + 1)
    add  r21, r18       ; r21 = 2 * (x1 + 1)

    ; (x2 - 1)
    dec  r19            ; r19 = x2 - 1

    ; (x3 - 3)
    dec  r20            ; r20 = x3 - 1
    dec  r20            ; r20 = x3 - 2
    dec  r20            ; r20 = x3 - 3

    ; x3 = 2*(x1+1) + (x2-1) + (x3-3)
    add  r21, r19       ; r21 = 2*(x1+1) + (x2-1)
    add  r21, r20       ; r21 = 2*(x1+1) + (x2-1) + (x3-3)

    sts  x3, r21        ; store result into x3
    ret
    
