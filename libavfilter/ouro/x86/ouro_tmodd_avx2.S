/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	2139095040
	.text
	.globl	ouro_tmodd_avx2
	.p2align	4
	.type	ouro_tmodd_avx2,@function
ouro_tmodd_avx2:
	testq	%rsi, %rsi
	je	.LBB0_1
	cmpq	$4, %rsi
	jae	.LBB0_5
	xorl	%eax, %eax
	xorl	%r8d, %r8d
	jmp	.LBB0_4
.LBB0_1:
	xorl	%r8d, %r8d
	movl	%r8d, (%rdx)
	retq
.LBB0_5:
	movabsq	$281474976710624, %rcx
	cmpq	$32, %rsi
	jae	.LBB0_7
	xorl	%eax, %eax
	xorl	%r8d, %r8d
	jmp	.LBB0_11
.LBB0_7:
	movq	%rsi, %rax
	andq	%rcx, %rax
	leaq	(,%rsi,4), %r9
	movabsq	$1125899906842496, %r8
	andq	%r9, %r8
	vpxor	%xmm0, %xmm0, %xmm0
	vpbroadcastd	.LCPI0_0(%rip), %ymm1
	xorl	%r9d, %r9d
	vpxor	%xmm2, %xmm2, %xmm2
	vpxor	%xmm3, %xmm3, %xmm3
	vpxor	%xmm4, %xmm4, %xmm4
	.p2align	4
.LBB0_8:
	vpand	(%rdi,%r9), %ymm1, %ymm5
	vpand	32(%rdi,%r9), %ymm1, %ymm6
	vpand	64(%rdi,%r9), %ymm1, %ymm7
	vpand	96(%rdi,%r9), %ymm1, %ymm8
	vpcmpeqd	%ymm1, %ymm5, %ymm5
	vpsubd	%ymm5, %ymm0, %ymm0
	vpcmpeqd	%ymm1, %ymm6, %ymm5
	vpsubd	%ymm5, %ymm2, %ymm2
	vpcmpeqd	%ymm1, %ymm7, %ymm5
	vpsubd	%ymm5, %ymm3, %ymm3
	vpcmpeqd	%ymm1, %ymm8, %ymm5
	vpsubd	%ymm5, %ymm4, %ymm4
	subq	$-128, %r9
	cmpq	%r9, %r8
	jne	.LBB0_8
	vpaddd	%ymm0, %ymm2, %ymm0
	vpaddd	%ymm3, %ymm4, %ymm1
	vpaddd	%ymm0, %ymm1, %ymm0
	vextracti128	$1, %ymm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vpshufd	$238, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vpshufd	$85, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vmovd	%xmm0, %r8d
	cmpq	%rax, %rsi
	je	.LBB0_15
	testb	$28, %sil
	je	.LBB0_4
.LBB0_11:
	movq	%rax, %r9
	addq	$28, %rcx
	movq	%rcx, %rax
	andq	%rsi, %rax
	vmovd	%r8d, %xmm0
	vpbroadcastd	.LCPI0_0(%rip), %xmm1
	.p2align	4
.LBB0_12:
	vpand	(%rdi,%r9,4), %xmm1, %xmm2
	vpcmpeqd	%xmm1, %xmm2, %xmm2
	vpsubd	%xmm2, %xmm0, %xmm0
	addq	$4, %r9
	cmpq	%r9, %rax
	jne	.LBB0_12
	vpshufd	$238, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vpshufd	$85, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vmovd	%xmm0, %r8d
	jmp	.LBB0_14
.LBB0_4:
	movl	(%rdi,%rax,4), %ecx
	notl	%ecx
	andl	$2139095040, %ecx
	cmpl	$1, %ecx
	adcl	$0, %r8d
	incq	%rax
.LBB0_14:
	cmpq	%rax, %rsi
	jne	.LBB0_4
.LBB0_15:
	movl	%r8d, (%rdx)
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_tmodd_avx2, .Lfunc_end0-ouro_tmodd_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
