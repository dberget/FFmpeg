/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_0:
	.quad	0x3ff0000000000000
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_1:
	.long	0x40400000
	.text
	.globl	ouro_xfstep_avx2
	.p2align	4
	.type	ouro_xfstep_avx2,@function
ouro_xfstep_avx2:
	testq	%rsi, %rsi
	je	.LBB0_8
	vmovss	(%rdx), %xmm0
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%eax, %eax
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %rax
	andq	%rsi, %rax
	vbroadcastss	%xmm0, %ymm1
	leaq	(,%rsi,4), %rdx
	movabsq	$1125899906842592, %rcx
	andq	%rdx, %rcx
	vbroadcastsd	.LCPI0_0(%rip), %ymm2
	xorl	%edx, %edx
	vxorpd	%xmm3, %xmm3, %xmm3
	vbroadcastss	.LCPI0_1(%rip), %ymm4
	.p2align	4
.LBB0_4:
	vaddps	(%rdi,%rdx), %ymm1, %ymm5
	vcvtps2pd	%xmm5, %ymm6
	vextractf128	$1, %ymm5, %xmm5
	vcvtps2pd	%xmm5, %ymm5
	vminpd	%ymm2, %ymm5, %ymm5
	vminpd	%ymm2, %ymm6, %ymm6
	vcmpltpd	%ymm6, %ymm3, %ymm7
	vcmpltpd	%ymm5, %ymm3, %ymm8
	vandpd	%ymm5, %ymm8, %ymm5
	vandpd	%ymm6, %ymm7, %ymm6
	vcvtpd2ps	%ymm6, %xmm6
	vcvtpd2ps	%ymm5, %xmm5
	vinsertf128	$1, %xmm5, %ymm6, %ymm5
	vmulps	%ymm5, %ymm5, %ymm6
	vaddps	%ymm5, %ymm5, %ymm5
	vsubps	%ymm5, %ymm4, %ymm5
	vmulps	%ymm5, %ymm6, %ymm5
	vmovups	%ymm5, (%r8,%rdx)
	addq	$32, %rdx
	cmpq	%rdx, %rcx
	jne	.LBB0_4
	cmpq	%rax, %rsi
	je	.LBB0_8
.LBB0_6:
	vmovsd	.LCPI0_0(%rip), %xmm1
	vxorpd	%xmm2, %xmm2, %xmm2
	vmovss	.LCPI0_1(%rip), %xmm3
	.p2align	4
.LBB0_7:
	vaddss	(%rdi,%rax,4), %xmm0, %xmm4
	vcvtss2sd	%xmm4, %xmm4, %xmm4
	vminsd	%xmm1, %xmm4, %xmm4
	vmaxsd	%xmm2, %xmm4, %xmm4
	vcvtsd2ss	%xmm4, %xmm4, %xmm4
	vmulss	%xmm4, %xmm4, %xmm5
	vaddss	%xmm4, %xmm4, %xmm4
	vsubss	%xmm4, %xmm3, %xmm4
	vmulss	%xmm4, %xmm5, %xmm4
	vmovss	%xmm4, (%r8,%rax,4)
	incq	%rax
	cmpq	%rax, %rsi
	jne	.LBB0_7
.LBB0_8:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_xfstep_avx2, .Lfunc_end0-ouro_xfstep_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
