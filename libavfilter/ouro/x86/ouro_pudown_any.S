/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.zero	16,1
.LCPI0_1:
	.zero	16,127
.LCPI0_2:
	.zero	16,64
.LCPI0_3:
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
.LCPI0_4:
	.zero	16,128
.LCPI0_5:
	.short	255
	.short	255
	.short	255
	.short	255
	.zero	2
	.zero	2
	.zero	2
	.zero	2
.LCPI0_6:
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
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.text
	.globl	ouro_pudown_any
	.p2align	4
	.type	ouro_pudown_any,@function
ouro_pudown_any:
	testq	%rsi, %rsi
	je	.LBB0_21
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%eax, %eax
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %rcx
	cmpq	$16, %rsi
	jae	.LBB0_5
	xorl	%eax, %eax
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %rax
	andq	%rcx, %rax
	xorl	%r9d, %r9d
	pxor	%xmm0, %xmm0
	movdqa	.LCPI0_0(%rip), %xmm1
	movdqa	.LCPI0_1(%rip), %xmm2
	movdqa	.LCPI0_2(%rip), %xmm3
	movdqa	.LCPI0_3(%rip), %xmm4
	movdqa	.LCPI0_4(%rip), %xmm5
	.p2align	4
.LBB0_6:
	movdqu	4(%rdx,%r9), %xmm8
	movdqu	8(%rdx,%r9), %xmm6
	movdqu	(%rdi,%r9), %xmm9
	movdqa	%xmm9, %xmm10
	punpckhbw	%xmm0, %xmm10
	punpcklbw	%xmm0, %xmm9
	movdqa	%xmm8, %xmm7
	psrlw	$7, %xmm7
	movdqa	%xmm1, %xmm11
	pand	%xmm8, %xmm11
	pand	%xmm7, %xmm11
	psrlw	$1, %xmm8
	pand	%xmm2, %xmm8
	pxor	%xmm3, %xmm8
	paddb	%xmm11, %xmm8
	psubb	%xmm3, %xmm8
	punpckhbw	%xmm8, %xmm7
	psraw	$8, %xmm7
	paddw	%xmm10, %xmm7
	punpcklbw	%xmm8, %xmm8
	psraw	$8, %xmm8
	paddw	%xmm9, %xmm8
	pmaxsw	%xmm0, %xmm7
	pmaxsw	%xmm0, %xmm8
	pminsw	%xmm4, %xmm8
	pminsw	%xmm4, %xmm7
	movdqa	%xmm6, %xmm9
	psrlw	$7, %xmm9
	movdqa	%xmm1, %xmm10
	pand	%xmm6, %xmm10
	pand	%xmm9, %xmm10
	psrlw	$1, %xmm6
	pand	%xmm2, %xmm6
	pxor	%xmm3, %xmm6
	paddb	%xmm10, %xmm6
	psubb	%xmm3, %xmm6
	punpcklbw	%xmm6, %xmm9
	psraw	$8, %xmm9
	paddw	%xmm8, %xmm9
	punpckhbw	%xmm6, %xmm6
	psraw	$8, %xmm6
	paddw	%xmm7, %xmm6
	packuswb	%xmm6, %xmm9
	pxor	%xmm5, %xmm9
	movdqu	%xmm9, (%r8,%r9)
	addq	$16, %r9
	cmpq	%r9, %rax
	jne	.LBB0_6
	cmpq	%rax, %rsi
	je	.LBB0_21
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%rax, %r9
	addq	$12, %rcx
	movq	%rcx, %rax
	andq	%rsi, %rax
	pxor	%xmm0, %xmm0
	movdqa	.LCPI0_0(%rip), %xmm1
	movdqa	.LCPI0_1(%rip), %xmm2
	movdqa	.LCPI0_2(%rip), %xmm3
	movdqa	.LCPI0_5(%rip), %xmm4
	movdqa	.LCPI0_6(%rip), %xmm5
	.p2align	4
.LBB0_10:
	movd	4(%rdx,%r9), %xmm7
	movd	8(%rdx,%r9), %xmm6
	movd	(%rdi,%r9), %xmm8
	punpcklbw	%xmm0, %xmm8
	movdqa	%xmm7, %xmm9
	psrlw	$7, %xmm9
	movdqa	%xmm1, %xmm10
	pand	%xmm7, %xmm10
	pand	%xmm9, %xmm10
	psrlw	$1, %xmm7
	pand	%xmm2, %xmm7
	pxor	%xmm3, %xmm7
	paddb	%xmm10, %xmm7
	psubb	%xmm3, %xmm7
	punpcklbw	%xmm7, %xmm7
	psraw	$8, %xmm7
	paddw	%xmm8, %xmm7
	pmaxsw	%xmm0, %xmm7
	pminsw	%xmm4, %xmm7
	movdqa	%xmm6, %xmm8
	psrlw	$7, %xmm8
	movdqa	%xmm1, %xmm9
	pand	%xmm6, %xmm9
	pand	%xmm8, %xmm9
	psrlw	$1, %xmm6
	pand	%xmm2, %xmm6
	pxor	%xmm3, %xmm6
	paddb	%xmm9, %xmm6
	psubb	%xmm3, %xmm6
	punpcklbw	%xmm6, %xmm6
	psraw	$8, %xmm6
	paddw	%xmm7, %xmm6
	packuswb	%xmm6, %xmm6
	pxor	%xmm5, %xmm6
	movd	%xmm6, (%r8,%r9)
	addq	$4, %r9
	cmpq	%r9, %rax
	jne	.LBB0_10
.LBB0_11:
	cmpq	%rax, %rsi
	je	.LBB0_21
.LBB0_12:
	movzbl	4(%rdx,%rax), %ecx
	movzbl	(%rdi,%rax), %r9d
	movsbl	%cl, %r10d
	shrl	$7, %ecx
	addl	%ecx, %r10d
	shrl	%r10d
	movsbl	%r10b, %ecx
	addl	%r9d, %ecx
	testw	%cx, %cx
	jg	.LBB0_14
	xorl	%ecx, %ecx
.LBB0_14:
	movswl	%cx, %r9d
	cmpl	$255, %r9d
	jl	.LBB0_16
	movl	$255, %ecx
.LBB0_16:
	movzbl	8(%rdx,%rax), %r9d
	movsbl	%r9b, %r10d
	shrl	$7, %r9d
	addl	%r9d, %r10d
	shrl	%r10d
	movsbl	%r10b, %r9d
	addl	%ecx, %r9d
	testw	%r9w, %r9w
	jg	.LBB0_18
	xorl	%r9d, %r9d
.LBB0_18:
	movswl	%r9w, %ecx
	cmpl	$255, %ecx
	jl	.LBB0_20
	movl	$255, %r9d
.LBB0_20:
	addb	$-128, %r9b
	movb	%r9b, (%r8,%rax)
	incq	%rax
	jmp	.LBB0_11
.LBB0_21:
	retq
.Lfunc_end0:
	.size	ouro_pudown_any, .Lfunc_end0-ouro_pudown_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
