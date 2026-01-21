.intel_syntax noprefix
.text
.code16
.globl _start

_start:
  mov ah, 0x09 
  mov dx, offset msg
  int 0x21

  mov ah, 0x4C
  int 0x21

.data
msg:
  # Must end with '$' when using 0x09 syscall in DOS
  .ascii "Hello, world!\r\n$"
