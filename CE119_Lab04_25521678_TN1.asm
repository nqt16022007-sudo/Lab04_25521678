# CE119 Lab04 - TN1: add_flags (tong, C + 2V) cho 5 cap, MSSV 25521678 (d = 8)
        .data
pairs:  .word 0x7FFFFFFF, 0x00000001
        .word 0xFFFFFFFF, 0x00000001
        .word 0x80000000, 0x80000000
        .word 0x00000001, 0x00000002
        .word 0x5A5A5A5A, 0xA5A5A5A6      # P(8)

        .text
        .globl main
main:
        la   $s0, pairs
        li   $s1, 5
t1_loop:
        lw   $a0, 0($s0)
        lw   $a1, 4($s0)
        jal  add_flags
        move $a0, $v0            # tong
        move $a1, $v1            # ma co = C + 2V
        jal  print_pair
        addi $s0, $s0, 8
        addi $s1, $s1, -1
        bne  $s1, $zero, t1_loop
        li   $v0, 10
        syscall

#---------------------------------------------
# add_flags: cong hai so 32 bit va tinh co C, V (khong dung lenh nhanh)
# vao: $a0 = a, $a1 = b
# ra : $v0 = a + b (32 bit thap), $v1 = C + 2*V
# dung: $t0-$t2
#---------------------------------------------
add_flags:
        addu $v0, $a0, $a1       # tong 32 bit, khong bao loi
        sltu $t0, $v0, $a0       # C = 1 khi tong (khong dau) nho hon a
        xor  $t1, $a0, $v0       # bit 31 = 1 khi dau cua a khac dau tong
        xor  $t2, $a1, $v0       # bit 31 = 1 khi dau cua b khac dau tong
        and  $t1, $t1, $t2       # ca hai khac dau tong -> tran co dau
        srl  $t1, $t1, 31        # V
        sll  $t1, $t1, 1         # 2V
        or   $v1, $t0, $t1       # C + 2V
        jr   $ra

#---------------------------------------------
# print_pair (cap san): in $a0 va $a1 dang hex, cach nhau dau cach, roi xuong dong
# vao: $a0, $a1 ; dung: $t9, $v0 ; khong goi thu tuc khac
#---------------------------------------------
print_pair:
    move $t9, $a1
    li   $v0, 34            # in so nguyen dang hex
    syscall
    li   $a0, 32            # dau cach
    li   $v0, 11
    syscall
    move $a0, $t9
    li   $v0, 34
    syscall
    li   $a0, 10            # xuong dong
    li   $v0, 11
    syscall
    jr   $ra
