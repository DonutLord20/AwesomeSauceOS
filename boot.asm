[org 0x7c00]
[bits 16]

KERNEL_OFFSET equ 0x1000

start:
    cli
    mov [BOOT_DRIVE], dl
    mov ax, 0
    mov ss, ax
    mov sp, 0x7c00


enable_vga:
	mov ah, 0x00
	mov al, 0x13
	int 0x10
	

enable_a20:
    in al, 0x92
    or al, 00000010b
    out 0x92, al


load_kernel:
    mov ax, 0
	mov es, ax
    mov bx, KERNEL_OFFSET      
    mov dl, [BOOT_DRIVE]

    mov ah, 0x02
    mov al, 5
    mov ch, 0
    mov dh, 0
	mov cl, 0x02
    int 0x13
    jc disk_error



    lgdt [gdt_descriptor]



    mov eax, cr0
    or eax, 1
    mov cr0, eax

    jmp CODE_SEG:init_pm

disk_error:
    jmp $

BOOT_DRIVE:
    db 0



gdt_start:

gdt_null:
    dq 0

gdt_code:
    dw 0xffff
    dw 0
    db 0
    db 10011010b
    db 11001111b
    db 0

gdt_data:
    dw 0xffff
    dw 0
    db 0
    db 10010010b
    db 11001111b
    db 0

gdt_end:

gdt_descriptor:
    dw gdt_end - gdt_start - 1
    dd gdt_start

CODE_SEG equ gdt_code - gdt_start
DATA_SEG equ gdt_data - gdt_start



[bits 32]

init_pm:

    mov ax, DATA_SEG
    mov ds, ax
    mov ss, ax
    mov es, ax
    mov fs, ax
    mov gs, ax

    mov ebp, 0x90000
    mov esp, ebp

    jmp KERNEL_OFFSET

hang:
    jmp hang

times 510-($-$$) db 0
dw 0xaa55