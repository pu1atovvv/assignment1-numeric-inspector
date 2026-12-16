MULTIPLIER equ 3                

section .data                  
    byte_value     db 0x2A               
    word_value     dw 0x1234               
    dword_value    dd 0x12345678           
    qword_value    dq 0x1122334455667788   
    first_number   dq 125                   
    second_number  dq 8                     
    signed_number  dq -37                

section .bss                    
    byte_copy      resq 1      
    word_copy      resq 1
    dword_copy     resq 1
    qword_copy     resq 1
    first_copy     resq 1
    second_copy    resq 1
    add_result     resq 1      
    sub_result     resq 1       
    mul_result     resq 1       
    div_quotient   resq 1      
    div_remainder  resq 1      
    signed_result  resq 1      
    const_result   resq 1       

section .text
global main
main:
    mov rbp, rsp                        

    movzx rax, byte [byte_value]        
    movzx rbx, word [word_value]        
    mov   ecx, [dword_value]           
    mov   rdx, [qword_value]          
    mov   rsi, [first_number]         
    mov   rdi, [second_number]          

    mov [byte_copy],   rax
    mov [word_copy],   rbx
    mov [dword_copy],  rcx
    mov [qword_copy],  rdx
    mov [first_copy],  rsi
    mov [second_copy], rdi
    xor rax, rax
    ret
