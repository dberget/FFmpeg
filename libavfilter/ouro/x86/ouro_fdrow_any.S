/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.text
	.globl	ouro_fdrow_any
	.p2align	4
	.type	ouro_fdrow_any,@function
ouro_fdrow_any:
	testq	%rsi, %rsi
	je	.LBB0_13
	movl	(%rdx), %eax
	movl	4(%rdx), %ecx
	cmpq	$4, %rsi
	jae	.LBB0_4
	xorl	%edx, %edx
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710640, %r8
	movd	%eax, %xmm0
	movd	%ecx, %xmm1
	cmpq	$16, %rsi
	jae	.LBB0_6
	xorl	%edx, %edx
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %rdx
	andq	%r8, %rdx
	pshufd	$0, %xmm0, %xmm2
	pshufd	$0, %xmm1, %xmm3
	xorl	%r9d, %r9d
	pxor	%xmm4, %xmm4
	pshufd	$245, %xmm2, %xmm5
	movdqa	.LCPI0_0(%rip), %xmm6
	.p2align	4
.LBB0_7:
	movdqu	(%rdi,%r9), %xmm8
	movdqa	%xmm8, %xmm11
	punpckhbw	%xmm4, %xmm11
	movdqa	%xmm11, %xmm10
	punpckhwd	%xmm4, %xmm10
	punpcklwd	%xmm4, %xmm11
	punpcklbw	%xmm4, %xmm8
	movdqa	%xmm8, %xmm9
	punpckhwd	%xmm4, %xmm9
	punpcklwd	%xmm4, %xmm8
	movdqa	%xmm2, %xmm7
	pmuludq	%xmm8, %xmm7
	pshufd	$232, %xmm7, %xmm7
	pshufd	$245, %xmm8, %xmm8
	pmuludq	%xmm5, %xmm8
	pshufd	$232, %xmm8, %xmm8
	punpckldq	%xmm8, %xmm7
	movdqa	%xmm2, %xmm8
	pmuludq	%xmm9, %xmm8
	pshufd	$232, %xmm8, %xmm8
	pshufd	$245, %xmm9, %xmm9
	pmuludq	%xmm5, %xmm9
	pshufd	$232, %xmm9, %xmm9
	punpckldq	%xmm9, %xmm8
	movdqa	%xmm2, %xmm9
	pmuludq	%xmm11, %xmm9
	pshufd	$232, %xmm9, %xmm9
	pshufd	$245, %xmm11, %xmm11
	pmuludq	%xmm5, %xmm11
	pshufd	$232, %xmm11, %xmm11
	punpckldq	%xmm11, %xmm9
	movdqa	%xmm2, %xmm11
	pmuludq	%xmm10, %xmm11
	pshufd	$232, %xmm11, %xmm11
	pshufd	$245, %xmm10, %xmm10
	pmuludq	%xmm5, %xmm10
	pshufd	$232, %xmm10, %xmm10
	punpckldq	%xmm10, %xmm11
	paddd	%xmm3, %xmm11
	paddd	%xmm3, %xmm9
	paddd	%xmm3, %xmm8
	paddd	%xmm3, %xmm7
	psrld	$16, %xmm7
	psrld	$16, %xmm8
	psrld	$16, %xmm9
	psrld	$16, %xmm11
	pand	%xmm6, %xmm11
	pand	%xmm6, %xmm9
	packuswb	%xmm11, %xmm9
	pand	%xmm6, %xmm8
	pand	%xmm6, %xmm7
	packuswb	%xmm8, %xmm7
	packuswb	%xmm9, %xmm7
	movdqu	%xmm7, (%rdi,%r9)
	addq	$16, %r9
	cmpq	%r9, %rdx
	jne	.LBB0_7
	cmpq	%rdx, %rsi
	je	.LBB0_13
	testb	$12, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%rdx, %r9
	addq	$12, %r8
	movq	%r8, %rdx
	andq	%rsi, %rdx
	pshufd	$0, %xmm0, %xmm0
	pshufd	$0, %xmm1, %xmm1
	pxor	%xmm2, %xmm2
	pshufd	$245, %xmm0, %xmm3
	movdqa	.LCPI0_0(%rip), %xmm4
	.p2align	4
.LBB0_11:
	movd	(%rdi,%r9), %xmm5
	punpcklbw	%xmm2, %xmm5
	punpcklwd	%xmm2, %xmm5
	movdqa	%xmm0, %xmm6
	pmuludq	%xmm5, %xmm6
	pshufd	$232, %xmm6, %xmm6
	pshufd	$245, %xmm5, %xmm5
	pmuludq	%xmm3, %xmm5
	pshufd	$232, %xmm5, %xmm5
	punpckldq	%xmm5, %xmm6
	paddd	%xmm1, %xmm6
	psrld	$16, %xmm6
	pand	%xmm4, %xmm6
	packuswb	%xmm6, %xmm6
	packuswb	%xmm6, %xmm6
	movd	%xmm6, (%rdi,%r9)
	addq	$4, %r9
	cmpq	%r9, %rdx
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzbl	(%rdi,%rdx), %r8d
	imull	%eax, %r8d
	addl	%ecx, %r8d
	shrl	$16, %r8d
	movb	%r8b, (%rdi,%rdx)
	incq	%rdx
.LBB0_12:
	cmpq	%rdx, %rsi
	jne	.LBB0_3
.LBB0_13:
	retq
.Lfunc_end0:
	.size	ouro_fdrow_any, .Lfunc_end0-ouro_fdrow_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
