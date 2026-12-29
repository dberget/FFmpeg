/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.long	2147483648
	.long	2147483648
	.long	2147483648
	.long	2147483648
	.text
	.globl	ouro_vghard_any
	.p2align	4
	.type	ouro_vghard_any,@function
ouro_vghard_any:
	testq	%rsi, %rsi
	je	.LBB0_7
	movl	(%rdx), %eax
	movss	4(%rdx), %xmm0
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%ecx, %ecx
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710648, %rcx
	andq	%rsi, %rcx
	movd	%eax, %xmm1
	pshufd	$0, %xmm1, %xmm1
	movaps	%xmm0, %xmm2
	shufps	$0, %xmm0, %xmm2
	leaq	(,%rsi,4), %r8
	movabsq	$1125899906842592, %rdx
	andq	%r8, %rdx
	xorl	%r8d, %r8d
	movdqa	.LCPI0_0(%rip), %xmm3
	pxor	%xmm3, %xmm1
	.p2align	4
.LBB0_5:
	movdqu	(%rdi,%r8), %xmm4
	movdqu	16(%rdi,%r8), %xmm5
	movdqa	%xmm4, %xmm6
	por	%xmm3, %xmm6
	pcmpgtd	%xmm1, %xmm6
	movdqa	%xmm5, %xmm7
	por	%xmm3, %xmm7
	pcmpgtd	%xmm1, %xmm7
	movaps	%xmm2, %xmm8
	mulps	%xmm4, %xmm8
	movaps	%xmm2, %xmm9
	mulps	%xmm5, %xmm9
	pand	%xmm6, %xmm4
	pandn	%xmm8, %xmm6
	por	%xmm4, %xmm6
	pand	%xmm7, %xmm5
	pandn	%xmm9, %xmm7
	por	%xmm5, %xmm7
	movdqu	%xmm6, (%rdi,%r8)
	movdqu	%xmm7, 16(%rdi,%r8)
	addq	$32, %r8
	cmpq	%r8, %rdx
	jne	.LBB0_5
	jmp	.LBB0_6
.LBB0_3:
	movl	(%rdi,%rcx,4), %edx
	movl	%edx, %r8d
	andl	$2147483647, %r8d
	cmpl	%eax, %r8d
	movd	%edx, %xmm1
	mulss	%xmm0, %xmm1
	movd	%xmm1, %r8d
	cmoval	%edx, %r8d
	movl	%r8d, (%rdi,%rcx,4)
	incq	%rcx
.LBB0_6:
	cmpq	%rcx, %rsi
	jne	.LBB0_3
.LBB0_7:
	retq
.Lfunc_end0:
	.size	ouro_vghard_any, .Lfunc_end0-ouro_vghard_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
