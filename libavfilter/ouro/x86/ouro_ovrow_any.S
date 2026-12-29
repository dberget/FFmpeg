/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.long	128
	.long	128
	.long	128
	.long	128
	.text
	.globl	ouro_ovrow_any
	.p2align	4
	.type	ouro_ovrow_any,@function
ouro_ovrow_any:
	testq	%rsi, %rsi
	je	.LBB0_14
	pushq	%rbx
	movq	%r8, %rax
	cmpq	$4, %rsi
	jae	.LBB0_4
	xorl	%ecx, %ecx
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710640, %r8
	cmpq	$16, %rsi
	jae	.LBB0_6
	xorl	%ecx, %ecx
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %rcx
	andq	%r8, %rcx
	xorl	%r9d, %r9d
	pcmpeqd	%xmm0, %xmm0
	pxor	%xmm1, %xmm1
	movdqa	.LCPI0_0(%rip), %xmm2
	.p2align	4
.LBB0_7:
	movdqu	(%rax,%r9), %xmm3
	movdqu	(%rdx,%r9), %xmm5
	movdqa	%xmm5, %xmm7
	pxor	%xmm0, %xmm7
	movdqa	%xmm3, %xmm4
	punpcklbw	%xmm1, %xmm4
	movdqa	%xmm7, %xmm8
	punpcklbw	%xmm1, %xmm8
	pmullw	%xmm4, %xmm8
	movdqa	%xmm8, %xmm9
	punpcklwd	%xmm1, %xmm9
	punpckhwd	%xmm1, %xmm8
	punpckhbw	%xmm1, %xmm3
	punpckhbw	%xmm1, %xmm7
	pmullw	%xmm3, %xmm7
	movdqa	%xmm7, %xmm10
	punpcklwd	%xmm1, %xmm10
	punpckhwd	%xmm1, %xmm7
	movdqu	(%rdi,%r9), %xmm4
	movdqa	%xmm5, %xmm3
	punpcklbw	%xmm1, %xmm3
	movdqa	%xmm4, %xmm6
	punpcklbw	%xmm1, %xmm6
	pmullw	%xmm3, %xmm6
	movdqa	%xmm6, %xmm3
	punpcklwd	%xmm1, %xmm3
	punpckhwd	%xmm1, %xmm6
	punpckhbw	%xmm1, %xmm5
	punpckhbw	%xmm1, %xmm4
	pmullw	%xmm5, %xmm4
	movdqa	%xmm4, %xmm5
	punpcklwd	%xmm1, %xmm5
	punpckhwd	%xmm1, %xmm4
	paddd	%xmm2, %xmm3
	paddd	%xmm9, %xmm3
	paddd	%xmm2, %xmm6
	paddd	%xmm8, %xmm6
	paddd	%xmm2, %xmm5
	paddd	%xmm10, %xmm5
	paddd	%xmm2, %xmm4
	paddd	%xmm7, %xmm4
	movdqa	%xmm4, %xmm7
	pslld	$16, %xmm7
	psrad	$16, %xmm7
	movdqa	%xmm5, %xmm8
	pslld	$16, %xmm8
	psrad	$16, %xmm8
	packssdw	%xmm7, %xmm8
	movdqa	%xmm6, %xmm7
	pslld	$16, %xmm7
	psrad	$16, %xmm7
	movdqa	%xmm3, %xmm9
	pslld	$16, %xmm9
	psrad	$16, %xmm9
	packssdw	%xmm7, %xmm9
	psrld	$8, %xmm6
	psrld	$8, %xmm3
	packssdw	%xmm6, %xmm3
	paddw	%xmm9, %xmm3
	psrld	$8, %xmm4
	psrld	$8, %xmm5
	packssdw	%xmm4, %xmm5
	paddw	%xmm8, %xmm5
	psrlw	$8, %xmm5
	psrlw	$8, %xmm3
	packuswb	%xmm5, %xmm3
	movdqu	%xmm3, (%rax,%r9)
	addq	$16, %r9
	cmpq	%r9, %rcx
	jne	.LBB0_7
	cmpq	%rcx, %rsi
	je	.LBB0_13
	testb	$12, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%rcx, %r9
	addq	$12, %r8
	movq	%r8, %rcx
	andq	%rsi, %rcx
	pcmpeqd	%xmm0, %xmm0
	pxor	%xmm1, %xmm1
	movdqa	.LCPI0_0(%rip), %xmm2
	.p2align	4
.LBB0_11:
	movd	(%rax,%r9), %xmm3
	movd	(%rdx,%r9), %xmm4
	movdqa	%xmm4, %xmm5
	pxor	%xmm0, %xmm5
	punpcklbw	%xmm1, %xmm3
	punpcklbw	%xmm1, %xmm5
	pmullw	%xmm3, %xmm5
	punpcklwd	%xmm1, %xmm5
	movd	(%rdi,%r9), %xmm3
	punpcklbw	%xmm1, %xmm4
	punpcklbw	%xmm1, %xmm3
	pmullw	%xmm4, %xmm3
	punpcklwd	%xmm1, %xmm3
	paddd	%xmm5, %xmm3
	paddd	%xmm2, %xmm3
	pshuflw	$232, %xmm3, %xmm4
	pshufhw	$232, %xmm4, %xmm4
	pshufd	$232, %xmm4, %xmm4
	psrld	$8, %xmm3
	packssdw	%xmm3, %xmm3
	paddw	%xmm4, %xmm3
	psrlw	$8, %xmm3
	packuswb	%xmm3, %xmm3
	movd	%xmm3, (%rax,%r9)
	addq	$4, %r9
	cmpq	%r9, %rcx
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzbl	(%rax,%rcx), %r8d
	movzbl	(%rdx,%rcx), %r9d
	movzbl	(%rdi,%rcx), %r10d
	imull	%r9d, %r10d
	notb	%r9b
	movzbl	%r9b, %r9d
	imull	%r8d, %r9d
	leal	(%r9,%r10), %r8d
	addl	%r10d, %r9d
	addl	$128, %r9d
	shrl	$8, %r9d
	leal	(%r9,%r8), %ebx
	addl	$128, %ebx
	movb	%bh, (%rax,%rcx)
	incq	%rcx
.LBB0_12:
	cmpq	%rcx, %rsi
	jne	.LBB0_3
.LBB0_13:
	popq	%rbx
.LBB0_14:
	retq
.Lfunc_end0:
	.size	ouro_ovrow_any, .Lfunc_end0-ouro_ovrow_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
