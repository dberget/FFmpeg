/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_gfin16_any
	.p2align	4
	.type	ouro_gfin16_any,@function
ouro_gfin16_any:
	testq	%rsi, %rsi
	je	.LBB0_7
	movq	8(%rsp), %rax
	movss	(%rdx), %xmm0
	cvtss2sd	%xmm0, %xmm0
	cmpq	$4, %rsi
	jae	.LBB0_4
	xorl	%ecx, %ecx
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710652, %rcx
	andq	%rsi, %rcx
	movaps	%xmm0, %xmm1
	movlhps	%xmm0, %xmm1
	leaq	(%rsi,%rsi), %r9
	movabsq	$562949953421304, %rdx
	andq	%r9, %rdx
	xorl	%r9d, %r9d
	pxor	%xmm2, %xmm2
	.p2align	4
.LBB0_5:
	movq	(%rdi,%r9), %xmm3
	punpcklwd	%xmm2, %xmm3
	cvtdq2pd	%xmm3, %xmm4
	pshufd	$238, %xmm3, %xmm3
	cvtdq2pd	%xmm3, %xmm3
	divpd	%xmm1, %xmm3
	divpd	%xmm1, %xmm4
	cvtpd2ps	%xmm4, %xmm4
	cvtpd2ps	%xmm3, %xmm3
	unpcklpd	%xmm3, %xmm4
	movupd	%xmm4, (%r8,%r9,2)
	mulps	%xmm4, %xmm4
	movups	%xmm4, (%rax,%r9,2)
	addq	$8, %r9
	cmpq	%r9, %rdx
	jne	.LBB0_5
	jmp	.LBB0_6
.LBB0_3:
	movzwl	(%rdi,%rcx,2), %edx
	xorps	%xmm1, %xmm1
	cvtsi2sd	%edx, %xmm1
	divsd	%xmm0, %xmm1
	cvtsd2ss	%xmm1, %xmm1
	movss	%xmm1, (%r8,%rcx,4)
	mulss	%xmm1, %xmm1
	movss	%xmm1, (%rax,%rcx,4)
	incq	%rcx
.LBB0_6:
	cmpq	%rcx, %rsi
	jne	.LBB0_3
.LBB0_7:
	retq
.Lfunc_end0:
	.size	ouro_gfin16_any, .Lfunc_end0-ouro_gfin16_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
