/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.short	65281
	.short	65281
	.short	65281
	.short	65281
	.short	65281
	.short	65281
	.short	65281
	.short	65281
.LCPI0_1:
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
.LCPI0_2:
	.short	510
	.short	510
	.short	510
	.short	510
	.short	510
	.short	510
	.short	510
	.short	510
.LCPI0_3:
	.short	65281
	.short	65281
	.short	65281
	.short	65281
	.short	0
	.short	0
	.short	0
	.short	0
.LCPI0_4:
	.short	510
	.short	510
	.short	510
	.short	510
	.zero	2
	.zero	2
	.zero	2
	.zero	2
.LCPI0_5:
	.short	65281
	.short	65281
	.short	0
	.short	0
	.short	0
	.short	0
	.short	0
	.short	0
.LCPI0_6:
	.zero	16,129
.LCPI0_7:
	.zero	16,1
.LCPI0_8:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_9:
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.text
	.globl	ouro_scscale_any
	.p2align	4
	.type	ouro_scscale_any,@function
ouro_scscale_any:
	pushq	%rbp
	pushq	%r14
	pushq	%rbx
	movq	48(%rsp), %rax
	movl	(%rax), %r9d
	cmpq	$4, %r9
	ja	.LBB0_72
	movq	64(%rsp), %rax
	movq	32(%rsp), %rcx
	leaq	.LJTI0_0(%rip), %r10
	movslq	(%r10,%r9,4), %r11
	addq	%r10, %r11
	jmpq	*%r11
.LBB0_2:
	testq	%rsi, %rsi
	je	.LBB0_72
	xorl	%r9d, %r9d
	cmpq	$8, %rsi
	jae	.LBB0_5
	xorl	%r10d, %r10d
	jmp	.LBB0_14
.LBB0_59:
	testq	%rsi, %rsi
	jne	.LBB0_60
	jmp	.LBB0_72
.LBB0_28:
	testq	%rsi, %rsi
	je	.LBB0_72
	xorl	%ecx, %ecx
	cmpq	$8, %rsi
	jae	.LBB0_31
	xorl	%r9d, %r9d
	jmp	.LBB0_40
.LBB0_41:
	testq	%rsi, %rsi
	je	.LBB0_72
	cmpq	$4, %rsi
	jae	.LBB0_44
	xorl	%ecx, %ecx
	jmp	.LBB0_53
.LBB0_15:
	testq	%rsi, %rsi
	je	.LBB0_72
	xorl	%r9d, %r9d
	cmpq	$8, %rsi
	jae	.LBB0_18
	xorl	%r10d, %r10d
	jmp	.LBB0_27
.LBB0_31:
	movabsq	$281474976710624, %r10
	cmpq	$32, %rsi
	jae	.LBB0_33
	xorl	%r9d, %r9d
	jmp	.LBB0_37
.LBB0_44:
	movabsq	$281474976710624, %r10
	cmpq	$16, %rsi
	jae	.LBB0_46
	xorl	%ecx, %ecx
	jmp	.LBB0_50
.LBB0_5:
	movabsq	$281474976710624, %r11
	cmpq	$32, %rsi
	jae	.LBB0_7
	xorl	%r10d, %r10d
	jmp	.LBB0_11
.LBB0_18:
	movabsq	$281474976710624, %r11
	cmpq	$32, %rsi
	jae	.LBB0_20
	xorl	%r10d, %r10d
	jmp	.LBB0_24
.LBB0_33:
	movq	%rsi, %r9
	andq	%r10, %r9
	xorl	%r11d, %r11d
	movdqa	.LCPI0_6(%rip), %xmm0
	movdqa	.LCPI0_7(%rip), %xmm1
	.p2align	4
.LBB0_34:
	movdqu	(%rdi,%r11), %xmm2
	movdqu	16(%rdi,%r11), %xmm3
	movdqu	(%rdx,%r11), %xmm4
	pminub	%xmm2, %xmm4
	movdqu	16(%rdx,%r11), %xmm2
	pminub	%xmm3, %xmm2
	movdqu	(%r8,%r11), %xmm3
	pminub	%xmm4, %xmm3
	movdqu	16(%r8,%r11), %xmm4
	pminub	%xmm2, %xmm4
	movdqa	%xmm3, %xmm2
	pmaxub	%xmm0, %xmm2
	pcmpeqb	%xmm3, %xmm2
	movdqa	%xmm4, %xmm5
	pmaxub	%xmm0, %xmm5
	pcmpeqb	%xmm4, %xmm5
	paddb	%xmm3, %xmm3
	paddb	%xmm4, %xmm4
	por	%xmm1, %xmm3
	pand	%xmm2, %xmm3
	por	%xmm1, %xmm4
	pand	%xmm5, %xmm4
	movdqu	%xmm3, (%rax,%r11)
	movdqu	%xmm4, 16(%rax,%r11)
	addq	$32, %r11
	cmpq	%r11, %r9
	jne	.LBB0_34
	cmpq	%r9, %rsi
	je	.LBB0_72
	testb	$24, %sil
	je	.LBB0_40
.LBB0_37:
	movq	%r9, %r11
	addq	$24, %r10
	movq	%r10, %r9
	andq	%rsi, %r9
	movdqa	.LCPI0_8(%rip), %xmm0
	movdqa	.LCPI0_9(%rip), %xmm1
	.p2align	4
.LBB0_38:
	movq	(%rdi,%r11), %xmm2
	movq	(%rdx,%r11), %xmm3
	pminub	%xmm2, %xmm3
	movq	(%r8,%r11), %xmm2
	pminub	%xmm3, %xmm2
	movdqa	%xmm2, %xmm3
	pminub	%xmm0, %xmm3
	pcmpeqb	%xmm2, %xmm3
	paddb	%xmm2, %xmm2
	por	%xmm1, %xmm2
	pandn	%xmm2, %xmm3
	movq	%xmm3, (%rax,%r11)
	addq	$8, %r11
	cmpq	%r11, %r9
	jne	.LBB0_38
	jmp	.LBB0_39
.LBB0_46:
	leaq	16(%r10), %rcx
	andq	%rsi, %rcx
	xorl	%r11d, %r11d
	pxor	%xmm0, %xmm0
	pcmpeqd	%xmm1, %xmm1
	movdqa	.LCPI0_0(%rip), %xmm2
	movdqa	.LCPI0_1(%rip), %xmm3
	movdqa	.LCPI0_2(%rip), %xmm4
	.p2align	4
.LBB0_47:
	movdqu	(%rdi,%r11), %xmm7
	movdqu	(%rdx,%r11), %xmm5
	movdqu	(%r8,%r11), %xmm8
	movdqa	%xmm7, %xmm6
	pminub	%xmm5, %xmm6
	pminub	%xmm8, %xmm6
	pmaxub	%xmm5, %xmm7
	pmaxub	%xmm8, %xmm7
	movdqa	%xmm7, %xmm8
	pcmpeqb	%xmm0, %xmm8
	movdqa	%xmm6, %xmm5
	pcmpeqb	%xmm1, %xmm5
	por	%xmm8, %xmm5
	movdqa	%xmm7, %xmm8
	punpckhbw	%xmm0, %xmm8
	punpcklbw	%xmm0, %xmm7
	paddw	%xmm7, %xmm7
	paddw	%xmm8, %xmm8
	movdqa	%xmm3, %xmm9
	psubw	%xmm7, %xmm9
	paddw	%xmm2, %xmm7
	pmaxsw	%xmm9, %xmm7
	movdqa	%xmm3, %xmm9
	psubw	%xmm8, %xmm9
	paddw	%xmm2, %xmm8
	pmaxsw	%xmm9, %xmm8
	movdqa	%xmm6, %xmm9
	punpckhbw	%xmm0, %xmm9
	punpcklbw	%xmm0, %xmm6
	paddw	%xmm6, %xmm6
	paddw	%xmm9, %xmm9
	movdqa	%xmm3, %xmm10
	psubw	%xmm6, %xmm10
	paddw	%xmm2, %xmm6
	pmaxsw	%xmm10, %xmm6
	paddw	%xmm7, %xmm6
	movdqa	%xmm3, %xmm7
	psubw	%xmm9, %xmm7
	paddw	%xmm2, %xmm9
	pmaxsw	%xmm7, %xmm9
	paddw	%xmm8, %xmm9
	movdqa	%xmm4, %xmm7
	psubw	%xmm6, %xmm7
	movdqa	%xmm4, %xmm6
	psubw	%xmm9, %xmm6
	psrlw	$1, %xmm6
	psrlw	$1, %xmm7
	packuswb	%xmm6, %xmm7
	pandn	%xmm7, %xmm5
	movdqu	%xmm5, (%rax,%r11)
	addq	$16, %r11
	cmpq	%r11, %rcx
	jne	.LBB0_47
	cmpq	%rcx, %rsi
	je	.LBB0_58
	testb	$12, %sil
	je	.LBB0_53
.LBB0_50:
	movq	%rcx, %r11
	addq	$28, %r10
	movq	%r10, %rcx
	andq	%rsi, %rcx
	pxor	%xmm0, %xmm0
	pcmpeqd	%xmm1, %xmm1
	movq	.LCPI0_3(%rip), %xmm2
	movdqa	.LCPI0_4(%rip), %xmm3
	.p2align	4
.LBB0_51:
	movd	(%rdi,%r11), %xmm6
	movd	(%rdx,%r11), %xmm4
	movd	(%r8,%r11), %xmm7
	movdqa	%xmm6, %xmm5
	pminub	%xmm4, %xmm5
	pminub	%xmm7, %xmm5
	pmaxub	%xmm4, %xmm6
	pmaxub	%xmm7, %xmm6
	movdqa	%xmm6, %xmm7
	pcmpeqb	%xmm0, %xmm7
	movdqa	%xmm5, %xmm4
	pcmpeqb	%xmm1, %xmm4
	por	%xmm7, %xmm4
	punpcklbw	%xmm0, %xmm6
	paddw	%xmm6, %xmm6
	paddw	%xmm2, %xmm6
	pxor	%xmm7, %xmm7
	psubw	%xmm6, %xmm7
	pmaxsw	%xmm6, %xmm7
	punpcklbw	%xmm0, %xmm5
	paddw	%xmm5, %xmm5
	paddw	%xmm2, %xmm5
	pxor	%xmm6, %xmm6
	psubw	%xmm5, %xmm6
	pmaxsw	%xmm5, %xmm6
	paddw	%xmm7, %xmm6
	movdqa	%xmm3, %xmm5
	psubw	%xmm6, %xmm5
	psrlw	$1, %xmm5
	packuswb	%xmm5, %xmm5
	pandn	%xmm5, %xmm4
	movd	%xmm4, (%rax,%r11)
	addq	$4, %r11
	cmpq	%r11, %rcx
	jne	.LBB0_51
	cmpq	%rcx, %rsi
	je	.LBB0_58
.LBB0_53:
	pxor	%xmm0, %xmm0
	movd	.LCPI0_5(%rip), %xmm1
	jmp	.LBB0_54
	.p2align	4
.LBB0_56:
	movzbl	%r11b, %r11d
	movzbl	%r10b, %r10d
	shll	$8, %r10d
	orl	%r11d, %r10d
	movd	%r10d, %xmm2
	punpcklwd	%xmm0, %xmm2
	pxor	%xmm3, %xmm3
	movss	%xmm2, %xmm3
	punpcklbw	%xmm0, %xmm3
	paddw	%xmm3, %xmm3
	paddw	%xmm1, %xmm3
	pxor	%xmm2, %xmm2
	psubw	%xmm3, %xmm2
	pmaxsw	%xmm3, %xmm2
	movdqa	%xmm2, %xmm3
	psrld	$16, %xmm3
	paddw	%xmm2, %xmm3
	movd	%xmm3, %r11d
	movl	$510, %r10d
	subl	%r11d, %r10d
	shrl	%r10d
	movb	%r10b, (%rax,%rcx)
	incq	%rcx
	cmpq	%rcx, %rsi
	je	.LBB0_58
.LBB0_54:
	movzbl	(%rdi,%rcx), %ebx
	movzbl	(%rdx,%rcx), %r10d
	cmpb	%r10b, %bl
	movl	%r10d, %r11d
	cmovbl	%ebx, %r11d
	movzbl	(%r8,%rcx), %ebp
	cmoval	%ebx, %r10d
	cmpb	%bpl, %r11b
	cmovael	%ebp, %r11d
	cmpb	%bpl, %r10b
	cmovbel	%ebp, %r10d
	testb	%r10b, %r10b
	sete	%bl
	cmpb	$-1, %r11b
	sete	%bpl
	orb	%bl, %bpl
	je	.LBB0_56
	xorl	%r10d, %r10d
	movb	%r10b, (%rax,%rcx)
	incq	%rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_54
.LBB0_58:
	cmpl	$4, %r9d
	jne	.LBB0_72
.LBB0_60:
	xorl	%ecx, %ecx
	cmpq	$8, %rsi
	jae	.LBB0_63
	xorl	%r9d, %r9d
	jmp	.LBB0_62
.LBB0_63:
	movabsq	$281474976710624, %r10
	cmpq	$32, %rsi
	jae	.LBB0_65
	xorl	%r9d, %r9d
	jmp	.LBB0_69
.LBB0_65:
	movq	%rsi, %r9
	andq	%r10, %r9
	xorl	%r11d, %r11d
	pcmpeqd	%xmm0, %xmm0
	.p2align	4
.LBB0_66:
	movdqu	(%rdi,%r11), %xmm1
	movdqu	16(%rdi,%r11), %xmm2
	movdqu	(%rdx,%r11), %xmm3
	pmaxub	%xmm1, %xmm3
	movdqu	16(%rdx,%r11), %xmm1
	pmaxub	%xmm2, %xmm1
	movdqu	(%r8,%r11), %xmm2
	pmaxub	%xmm3, %xmm2
	movdqu	16(%r8,%r11), %xmm3
	pmaxub	%xmm1, %xmm3
	movdqa	%xmm2, %xmm1
	paddb	%xmm2, %xmm1
	movdqa	%xmm3, %xmm4
	paddb	%xmm3, %xmm4
	pcmpgtb	%xmm0, %xmm2
	pandn	%xmm2, %xmm1
	pcmpgtb	%xmm0, %xmm3
	pandn	%xmm3, %xmm4
	movdqu	%xmm1, (%rax,%r11)
	movdqu	%xmm4, 16(%rax,%r11)
	addq	$32, %r11
	cmpq	%r11, %r9
	jne	.LBB0_66
	cmpq	%r9, %rsi
	je	.LBB0_72
	testb	$24, %sil
	je	.LBB0_62
.LBB0_69:
	movq	%r9, %r11
	addq	$24, %r10
	movq	%r10, %r9
	andq	%rsi, %r9
	pcmpeqd	%xmm0, %xmm0
	.p2align	4
.LBB0_70:
	movq	(%rdi,%r11), %xmm1
	movq	(%rdx,%r11), %xmm2
	pmaxub	%xmm1, %xmm2
	movq	(%r8,%r11), %xmm1
	pmaxub	%xmm2, %xmm1
	pxor	%xmm2, %xmm2
	pcmpgtb	%xmm1, %xmm2
	paddb	%xmm1, %xmm1
	por	%xmm2, %xmm1
	pxor	%xmm0, %xmm1
	movq	%xmm1, (%rax,%r11)
	addq	$8, %r11
	cmpq	%r11, %r9
	jne	.LBB0_70
	jmp	.LBB0_71
.LBB0_7:
	movq	%rsi, %r10
	andq	%r11, %r10
	xorl	%ebx, %ebx
	.p2align	4
.LBB0_8:
	movdqu	(%rdi,%rbx), %xmm0
	movdqu	16(%rdi,%rbx), %xmm1
	movdqu	(%rdx,%rbx), %xmm2
	movdqu	16(%rdx,%rbx), %xmm3
	movdqu	(%r8,%rbx), %xmm4
	movdqu	16(%r8,%rbx), %xmm5
	movdqa	%xmm0, %xmm6
	pmaxub	%xmm2, %xmm6
	movdqa	%xmm1, %xmm7
	pmaxub	%xmm3, %xmm7
	movdqa	%xmm6, %xmm8
	pmaxub	%xmm4, %xmm8
	movdqa	%xmm7, %xmm9
	pmaxub	%xmm5, %xmm9
	pminub	%xmm2, %xmm0
	pminub	%xmm3, %xmm1
	pminub	%xmm4, %xmm6
	pmaxub	%xmm0, %xmm6
	pminub	%xmm5, %xmm7
	pmaxub	%xmm1, %xmm7
	movdqu	(%rcx,%rbx), %xmm0
	movdqu	16(%rcx,%rbx), %xmm1
	pcmpeqb	%xmm8, %xmm0
	pcmpeqb	%xmm9, %xmm1
	psubb	%xmm6, %xmm8
	pand	%xmm0, %xmm8
	psubb	%xmm7, %xmm9
	pand	%xmm1, %xmm9
	movdqu	%xmm8, (%rax,%rbx)
	movdqu	%xmm9, 16(%rax,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r10
	jne	.LBB0_8
	cmpq	%r10, %rsi
	je	.LBB0_72
	testb	$24, %sil
	je	.LBB0_14
.LBB0_11:
	movq	%r10, %rbx
	addq	$24, %r11
	movq	%r11, %r10
	andq	%rsi, %r10
	.p2align	4
.LBB0_12:
	movq	(%rdi,%rbx), %xmm0
	movq	(%rdx,%rbx), %xmm1
	movq	(%r8,%rbx), %xmm2
	movdqa	%xmm0, %xmm3
	pmaxub	%xmm1, %xmm3
	movdqa	%xmm3, %xmm4
	pmaxub	%xmm2, %xmm4
	pminub	%xmm1, %xmm0
	pminub	%xmm2, %xmm3
	pmaxub	%xmm0, %xmm3
	movq	(%rcx,%rbx), %xmm0
	pcmpeqb	%xmm4, %xmm0
	psubb	%xmm3, %xmm4
	pand	%xmm0, %xmm4
	movq	%xmm4, (%rax,%rbx)
	addq	$8, %rbx
	cmpq	%rbx, %r10
	jne	.LBB0_12
	jmp	.LBB0_13
.LBB0_20:
	movq	%rsi, %r10
	andq	%r11, %r10
	xorl	%ebx, %ebx
	.p2align	4
.LBB0_21:
	movdqu	(%rdi,%rbx), %xmm0
	movdqu	16(%rdi,%rbx), %xmm1
	movdqu	(%rdx,%rbx), %xmm2
	movdqu	16(%rdx,%rbx), %xmm3
	movdqu	(%r8,%rbx), %xmm4
	movdqu	16(%r8,%rbx), %xmm5
	movdqa	%xmm0, %xmm6
	pminub	%xmm2, %xmm6
	movdqa	%xmm1, %xmm7
	pminub	%xmm3, %xmm7
	pmaxub	%xmm2, %xmm0
	pminub	%xmm4, %xmm0
	pmaxub	%xmm6, %xmm0
	pminub	%xmm4, %xmm6
	pmaxub	%xmm3, %xmm1
	pminub	%xmm5, %xmm1
	pmaxub	%xmm7, %xmm1
	pminub	%xmm5, %xmm7
	movdqu	(%rcx,%rbx), %xmm2
	movdqu	16(%rcx,%rbx), %xmm3
	pcmpeqb	%xmm6, %xmm2
	pcmpeqb	%xmm7, %xmm3
	psubb	%xmm6, %xmm0
	pand	%xmm2, %xmm0
	psubb	%xmm7, %xmm1
	pand	%xmm3, %xmm1
	movdqu	%xmm0, (%rax,%rbx)
	movdqu	%xmm1, 16(%rax,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r10
	jne	.LBB0_21
	cmpq	%r10, %rsi
	je	.LBB0_72
	testb	$24, %sil
	je	.LBB0_27
.LBB0_24:
	movq	%r10, %rbx
	addq	$24, %r11
	movq	%r11, %r10
	andq	%rsi, %r10
	.p2align	4
.LBB0_25:
	movq	(%rdi,%rbx), %xmm0
	movq	(%rdx,%rbx), %xmm1
	movq	(%r8,%rbx), %xmm2
	movdqa	%xmm0, %xmm3
	pminub	%xmm1, %xmm3
	pmaxub	%xmm1, %xmm0
	pminub	%xmm2, %xmm0
	pmaxub	%xmm3, %xmm0
	pminub	%xmm2, %xmm3
	movq	(%rcx,%rbx), %xmm1
	pcmpeqb	%xmm3, %xmm1
	psubb	%xmm3, %xmm0
	pand	%xmm1, %xmm0
	movq	%xmm0, (%rax,%rbx)
	addq	$8, %rbx
	cmpq	%rbx, %r10
	jne	.LBB0_25
	jmp	.LBB0_26
.LBB0_13:
	cmpq	%r10, %rsi
	je	.LBB0_72
.LBB0_14:
	movzbl	(%rdi,%r10), %r11d
	movzbl	(%rdx,%r10), %ebx
	cmpb	%bl, %r11b
	movl	%ebx, %ebp
	cmoval	%r11d, %ebp
	movzbl	(%r8,%r10), %r14d
	cmovbl	%r11d, %ebx
	cmpb	%r14b, %bpl
	movl	%r14d, %r11d
	cmoval	%ebp, %r11d
	cmovael	%r14d, %ebp
	cmpb	%bpl, %bl
	cmoval	%ebx, %ebp
	movl	%r11d, %ebx
	subb	%bpl, %bl
	cmpb	%r11b, (%rcx,%r10)
	movzbl	%bl, %r11d
	cmovnel	%r9d, %r11d
	movb	%r11b, (%rax,%r10)
	incq	%r10
	jmp	.LBB0_13
.LBB0_26:
	cmpq	%r10, %rsi
	je	.LBB0_72
.LBB0_27:
	movzbl	(%rdi,%r10), %r11d
	movzbl	(%rdx,%r10), %ebx
	cmpb	%bl, %r11b
	movl	%ebx, %ebp
	cmovbl	%r11d, %ebp
	movzbl	(%r8,%r10), %r14d
	cmoval	%r11d, %ebx
	cmpb	%r14b, %bpl
	movl	%r14d, %r11d
	cmovbl	%ebp, %r11d
	cmpb	%r14b, %bl
	cmovael	%r14d, %ebx
	cmpb	%bl, %bpl
	cmoval	%ebp, %ebx
	subb	%r11b, %bl
	cmpb	%r11b, (%rcx,%r10)
	movzbl	%bl, %r11d
	cmovnel	%r9d, %r11d
	movb	%r11b, (%rax,%r10)
	incq	%r10
	jmp	.LBB0_26
.LBB0_39:
	cmpq	%r9, %rsi
	je	.LBB0_72
.LBB0_40:
	movzbl	(%rdi,%r9), %r10d
	movzbl	(%rdx,%r9), %r11d
	cmpb	%r11b, %r10b
	cmovbl	%r10d, %r11d
	movzbl	(%r8,%r9), %r10d
	cmpb	%r10b, %r11b
	cmovael	%r10d, %r11d
	leal	(%r11,%r11), %r10d
	incb	%r10b
	cmpb	$-127, %r11b
	movzbl	%r10b, %r10d
	cmovbl	%ecx, %r10d
	movb	%r10b, (%rax,%r9)
	incq	%r9
	jmp	.LBB0_39
.LBB0_62:
	movzbl	(%rdi,%r9), %r10d
	movzbl	(%rdx,%r9), %r11d
	cmpb	%r11b, %r10b
	cmoval	%r10d, %r11d
	movzbl	(%r8,%r9), %r10d
	cmpb	%r10b, %r11b
	cmovbel	%r10d, %r11d
	leal	(%r11,%r11), %r10d
	notb	%r10b
	testb	%r11b, %r11b
	movzbl	%r10b, %r10d
	cmovsl	%ecx, %r10d
	movb	%r10b, (%rax,%r9)
	incq	%r9
.LBB0_71:
	cmpq	%r9, %rsi
	jne	.LBB0_62
.LBB0_72:
	popq	%rbx
	popq	%r14
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_scscale_any, .Lfunc_end0-ouro_scscale_any
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.LJTI0_0:
	.long	.LBB0_2-.LJTI0_0
	.long	.LBB0_15-.LJTI0_0
	.long	.LBB0_28-.LJTI0_0
	.long	.LBB0_41-.LJTI0_0
	.long	.LBB0_59-.LJTI0_0
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
