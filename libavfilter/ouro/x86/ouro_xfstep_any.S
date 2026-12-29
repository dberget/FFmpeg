/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.quad	0x3ff0000000000000
	.quad	0x3ff0000000000000
.LCPI0_1:
	.long	0x40400000
	.long	0x40400000
	.long	0x40400000
	.long	0x40400000
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_2:
	.quad	0x3ff0000000000000
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_3:
	.long	0x40400000
	.text
	.globl	ouro_xfstep_any
	.p2align	4
	.type	ouro_xfstep_any,@function
ouro_xfstep_any:
	testq	%rsi, %rsi
	je	.LBB0_8
	movss	(%rdx), %xmm0
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%eax, %eax
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710652, %rax
	andq	%rsi, %rax
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	leaq	(,%rsi,4), %rdx
	movabsq	$1125899906842608, %rcx
	andq	%rdx, %rcx
	xorl	%edx, %edx
	movapd	.LCPI0_0(%rip), %xmm2
	movaps	.LCPI0_1(%rip), %xmm3
	.p2align	4
.LBB0_4:
	movups	(%rdi,%rdx), %xmm4
	addps	%xmm1, %xmm4
	cvtps2pd	%xmm4, %xmm5
	movhlps	%xmm4, %xmm4
	cvtps2pd	%xmm4, %xmm4
	minpd	%xmm2, %xmm4
	minpd	%xmm2, %xmm5
	xorpd	%xmm6, %xmm6
	cmpltpd	%xmm5, %xmm6
	xorpd	%xmm7, %xmm7
	cmpltpd	%xmm4, %xmm7
	andpd	%xmm4, %xmm7
	andpd	%xmm5, %xmm6
	cvtpd2ps	%xmm6, %xmm4
	cvtpd2ps	%xmm7, %xmm5
	unpcklpd	%xmm5, %xmm4
	movapd	%xmm4, %xmm5
	mulps	%xmm4, %xmm5
	addps	%xmm4, %xmm4
	movaps	%xmm3, %xmm6
	subps	%xmm4, %xmm6
	mulps	%xmm5, %xmm6
	movups	%xmm6, (%r8,%rdx)
	addq	$16, %rdx
	cmpq	%rdx, %rcx
	jne	.LBB0_4
	cmpq	%rax, %rsi
	je	.LBB0_8
.LBB0_6:
	movsd	.LCPI0_2(%rip), %xmm1
	xorpd	%xmm2, %xmm2
	movss	.LCPI0_3(%rip), %xmm3
	.p2align	4
.LBB0_7:
	movss	(%rdi,%rax,4), %xmm4
	addss	%xmm0, %xmm4
	cvtss2sd	%xmm4, %xmm4
	minsd	%xmm1, %xmm4
	maxsd	%xmm2, %xmm4
	cvtsd2ss	%xmm4, %xmm4
	movaps	%xmm4, %xmm5
	mulss	%xmm4, %xmm5
	addss	%xmm4, %xmm4
	movaps	%xmm3, %xmm6
	subss	%xmm4, %xmm6
	mulss	%xmm5, %xmm6
	movss	%xmm6, (%r8,%rax,4)
	incq	%rax
	cmpq	%rax, %rsi
	jne	.LBB0_7
.LBB0_8:
	retq
.Lfunc_end0:
	.size	ouro_xfstep_any, .Lfunc_end0-ouro_xfstep_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
