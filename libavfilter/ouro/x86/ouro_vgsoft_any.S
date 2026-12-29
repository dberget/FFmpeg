/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.long	2147483647
	.long	2147483647
	.long	2147483647
	.long	2147483647
.LCPI0_1:
	.long	2147483648
	.long	2147483648
	.long	2147483648
	.long	2147483648
	.text
	.globl	ouro_vgsoft_any
	.p2align	4
	.type	ouro_vgsoft_any,@function
ouro_vgsoft_any:
	testq	%rsi, %rsi
	je	.LBB0_7
	movl	(%rdx), %eax
	movss	4(%rdx), %xmm0
	movss	8(%rdx), %xmm1
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%ecx, %ecx
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710648, %rcx
	andq	%rsi, %rcx
	movd	%eax, %xmm2
	pshufd	$0, %xmm2, %xmm2
	movaps	%xmm0, %xmm3
	shufps	$0, %xmm0, %xmm3
	movaps	%xmm1, %xmm4
	shufps	$0, %xmm1, %xmm4
	leaq	(,%rsi,4), %r8
	movabsq	$1125899906842592, %rdx
	andq	%r8, %rdx
	xorl	%r8d, %r8d
	movdqa	.LCPI0_0(%rip), %xmm5
	movdqa	.LCPI0_1(%rip), %xmm6
	pxor	%xmm6, %xmm2
	.p2align	4
.LBB0_5:
	movdqu	(%rdi,%r8), %xmm9
	movdqu	16(%rdi,%r8), %xmm7
	movdqa	%xmm9, %xmm11
	pand	%xmm5, %xmm11
	movdqa	%xmm7, %xmm12
	pand	%xmm5, %xmm12
	movdqa	%xmm11, %xmm8
	por	%xmm6, %xmm8
	pcmpgtd	%xmm2, %xmm8
	movdqa	%xmm12, %xmm10
	por	%xmm6, %xmm10
	pcmpgtd	%xmm2, %xmm10
	movaps	%xmm3, %xmm13
	mulps	%xmm9, %xmm13
	movaps	%xmm3, %xmm14
	mulps	%xmm7, %xmm14
	subps	%xmm4, %xmm11
	subps	%xmm4, %xmm12
	pand	%xmm6, %xmm9
	pxor	%xmm11, %xmm9
	pand	%xmm6, %xmm7
	pxor	%xmm12, %xmm7
	pand	%xmm8, %xmm9
	pandn	%xmm13, %xmm8
	por	%xmm9, %xmm8
	pand	%xmm10, %xmm7
	pandn	%xmm14, %xmm10
	por	%xmm7, %xmm10
	movdqu	%xmm8, (%rdi,%r8)
	movdqu	%xmm10, 16(%rdi,%r8)
	addq	$32, %r8
	cmpq	%r8, %rdx
	jne	.LBB0_5
	jmp	.LBB0_6
.LBB0_3:
	movl	(%rdi,%rcx,4), %edx
	movl	%edx, %r8d
	andl	$2147483647, %r8d
	movd	%r8d, %xmm2
	subss	%xmm1, %xmm2
	movd	%xmm2, %r9d
	movd	%edx, %xmm2
	andl	$-2147483648, %edx
	xorl	%r9d, %edx
	cmpl	%eax, %r8d
	mulss	%xmm0, %xmm2
	movd	%xmm2, %r8d
	cmoval	%edx, %r8d
	movl	%r8d, (%rdi,%rcx,4)
	incq	%rcx
.LBB0_6:
	cmpq	%rcx, %rsi
	jne	.LBB0_3
.LBB0_7:
	retq
.Lfunc_end0:
	.size	ouro_vgsoft_any, .Lfunc_end0-ouro_vgsoft_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
