/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	2147483647
	.text
	.globl	ouro_vgqian_avx2
	.p2align	4
	.type	ouro_vgqian_avx2,@function
ouro_vgqian_avx2:
	testq	%rsi, %rsi
	je	.LBB0_10
	movl	(%rdx), %eax
	vmovss	4(%rdx), %xmm0
	vmovss	8(%rdx), %xmm1
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %rcx
	andq	%rsi, %rcx
	vmovd	%eax, %xmm2
	vpbroadcastd	%xmm2, %ymm2
	vbroadcastss	%xmm1, %ymm3
	vbroadcastss	%xmm0, %ymm4
	leaq	(,%rsi,4), %r8
	movabsq	$1125899906842592, %rdx
	andq	%r8, %rdx
	xorl	%r8d, %r8d
	vbroadcastss	.LCPI0_0(%rip), %ymm5
	.p2align	4
.LBB0_4:
	vmovups	(%rdi,%r8), %ymm6
	vandps	%ymm5, %ymm6, %ymm7
	vmulps	%ymm6, %ymm6, %ymm8
	vsubps	%ymm3, %ymm8, %ymm9
	vdivps	%ymm8, %ymm9, %ymm8
	vpminud	%ymm2, %ymm7, %ymm9
	vpcmpeqd	%ymm7, %ymm9, %ymm7
	vblendvps	%ymm7, %ymm4, %ymm8, %ymm7
	vmulps	%ymm6, %ymm7, %ymm6
	vmovups	%ymm6, (%rdi,%r8)
	addq	$32, %r8
	cmpq	%r8, %rdx
	jne	.LBB0_4
.LBB0_5:
	cmpq	%rcx, %rsi
	je	.LBB0_10
.LBB0_6:
	movl	(%rdi,%rcx,4), %edx
	vmovd	%edx, %xmm2
	andl	$2147483647, %edx
	cmpl	%eax, %edx
	ja	.LBB0_7
	vmovaps	%xmm0, %xmm3
	jmp	.LBB0_9
.LBB0_7:
	vmulss	%xmm2, %xmm2, %xmm3
	vsubss	%xmm1, %xmm3, %xmm4
	vdivss	%xmm3, %xmm4, %xmm3
.LBB0_9:
	vmulss	%xmm2, %xmm3, %xmm2
	vmovss	%xmm2, (%rdi,%rcx,4)
	incq	%rcx
	jmp	.LBB0_5
.LBB0_10:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_vgqian_avx2, .Lfunc_end0-ouro_vgqian_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
