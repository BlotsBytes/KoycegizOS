
; ==========================================
; KöyceğizOS - Version 0.1
; Köyceğiz'in yerli ve milli işletim sistemi
; Sıfırdan yazılmıştır!
; ==========================================

BITS 16
ORG 0x7C00

start:
    ; Registerları belirt
    cli

    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00

    sti

    ; Hoşgeldin iletisi
    mov si, banner
    call print_string

    ; Input aldığını göster
    mov si, prompt
    call print_string

; ==========================================
; KLAVYE INPUT
; ==========================================

keyboard_loop:

    xor ah, ah
    int 0x16

    ; Özel tuşları yoksay
    cmp al, 0
    je keyboard_loop

    ; Tuş bas
    cmp al, 13
    je new_line

    ; Özel karakterleri yoksay
    cmp al, 0x20
    jb keyboard_loop

    cmp al, 0x7E
    ja keyboard_loop

    ; Basılan tuşları göster
    mov ah, 0x0E
    mov bx, 0x0007
    int 0x10

    jmp keyboard_loop

new_line:

    ; satır başı
    mov ah, 0x0E
    mov al, 13
    mov bx, 0x0007
    int 0x10

    ; yeni satır
    mov ah, 0x0E
    mov al, 10
    int 0x10

    ; tekrar input al
    mov si, prompt
    call print_string

    jmp keyboard_loop

; ==========================================
; YAZIYLA SONUÇ FONKSİYONU
; ==========================================

print_string:

    lodsb

    test al, al
    jz .done

    push si

    mov ah, 0x0E
    mov bx, 0x0007
    int 0x10

    pop si

    jmp print_string

.done:
    ret

; ==========================================
; VERİ 
; ==========================================

banner db 'KoycegizOSa hosgeldiniz!', 13, 10
       db 'Koycegizin yerli ve milli isletim sistemi, v0.1.', 13, 10
       db 'Asagi bir seyler yaziniz:', 13, 10, 0

prompt db '> ', 0

; ==========================================
; BOOT KISMI
; ==========================================

times 510-($-$$) db 0
dw 0xAA55


times 1474560-($-$$) db 0
