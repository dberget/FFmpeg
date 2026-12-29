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
	.globl	ouro_vgqian_any
	.p2align	4
	.type	ouro_vgqian_any,@function
ouro_vgqian_any:
	testq	%rsi, %rsi
	je	.LBB0_10
	movl	(%rdx), %eax
	movss	4(%rdx), %xmm0
	movss	8(%rdx), %xmm1
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710652, %rcx
	andq	%rsi, %rcx
	movd	%eax, %xmm2
	pshufd	$0, %xmm2, %xmm2
	movaps	%xmm1, %xmm3
	shufps	$0, %xmm1, %xmm3
	movaps	%xmm0, %xmm4
	shufps	$0, %xmm0, %xmm4
	leaq	(,%rsi,4), %r8
	movabsq	$1125899906842608, %rdx
	andq	%r8, %rdx
	xorl	%r8d, %r8d
	movdqa	.LCPI0_0(%rip), %xmm5
	pxor	%xmm5, %xmm2
	.p2align	4
.LBB0_4:
	movdqu	(%rdi,%r8), %xmm6
	movdqa	%xmm6, %xmm7
	por	%xmm5, %xmm7
	pcmpgtd	%xmm2, %xmm7
	movdqa	%xmm6, %xmm8
	mulps	%xmm6, %xmm8
	movaps	%xmm8, %xmm9
	subps	%xmm3, %xmm9
	divps	%xmm8, %xmm9
	andps	%xmm7, %xmm9
	andnps	%xmm4, %xmm7
	orps	%xmm9, %xmm7
	mulps	%xmm6, %xmm7
	movups	%xmm7, (%rdi,%r8)
	addq	$16, %r8
	cmpq	%r8, %rdx
	jne	.LBB0_4
.LBB0_5:
	cmpq	%rcx, %rsi
	je	.LBB0_10
.LBB0_6:
	movl	(%rdi,%rcx,4), %edx
	movd	%edx, %xmm2
	andl	$2147483647, %edx
	cmpl	%eax, %edx
	ja	.LBB0_7
	movaps	%xmm0, %xmm3
	jmp	.LBB0_9
.LBB0_7:
	movdqa	%xmm2, %xmm4
	mulss	%xmm2, %xmm4
	movaps	%xmm4, %xmm3
	subss	%xmm1, %xmm3
	divss	%xmm4, %xmm3
.LBB0_9:
	mulss	%xmm2, %xmm3
	movss	%xmm3, (%rdi,%rcx,4)
	incq	%rcx
	jmp	.LBB0_5
.LBB0_10:
	retq
.Lfunc_end0:
	.size	ouro_vgqian_any, .Lfunc_end0-ouro_vgqian_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
