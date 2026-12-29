/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	2147483647
	.text
	.globl	ouro_vghard_avx2
	.p2align	4
	.type	ouro_vghard_avx2,@function
ouro_vghard_avx2:
	testq	%rsi, %rsi
	je	.LBB0_13
	movl	(%rdx), %eax
	vmovss	4(%rdx), %xmm0
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%ecx, %ecx
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710624, %rdx
	vmovd	%eax, %xmm1
	cmpq	$32, %rsi
	jae	.LBB0_6
	xorl	%ecx, %ecx
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %rcx
	andq	%rdx, %rcx
	vmovdqa	%xmm1, -24(%rsp)
	vpbroadcastd	%xmm1, %ymm2
	vbroadcastss	%xmm0, %ymm3
	leaq	(,%rsi,4), %r9
	movabsq	$1125899906842496, %r8
	andq	%r9, %r8
	xorl	%r9d, %r9d
	vpbroadcastd	.LCPI0_0(%rip), %ymm4
	.p2align	4
.LBB0_7:
	vmovdqu	(%rdi,%r9), %ymm5
	vmovdqu	32(%rdi,%r9), %ymm6
	vmovdqu	64(%rdi,%r9), %ymm7
	vmovdqu	96(%rdi,%r9), %ymm8
	vpand	%ymm4, %ymm5, %ymm9
	vpand	%ymm4, %ymm6, %ymm10
	vpand	%ymm4, %ymm7, %ymm11
	vpand	%ymm4, %ymm8, %ymm12
	vpminud	%ymm2, %ymm9, %ymm13
	vpcmpeqd	%ymm13, %ymm9, %ymm9
	vpminud	%ymm2, %ymm10, %ymm13
	vpcmpeqd	%ymm13, %ymm10, %ymm10
	vpminud	%ymm2, %ymm11, %ymm13
	vpcmpeqd	%ymm13, %ymm11, %ymm11
	vpminud	%ymm2, %ymm12, %ymm13
	vpcmpeqd	%ymm13, %ymm12, %ymm12
	vmulps	%ymm5, %ymm3, %ymm13
	vmulps	%ymm6, %ymm3, %ymm14
	vmulps	%ymm7, %ymm3, %ymm15
	vmulps	%ymm3, %ymm8, %ymm1
	vblendvps	%ymm9, %ymm13, %ymm5, %ymm5
	vblendvps	%ymm10, %ymm14, %ymm6, %ymm6
	vblendvps	%ymm11, %ymm15, %ymm7, %ymm7
	vblendvps	%ymm12, %ymm1, %ymm8, %ymm1
	vmovups	%ymm5, (%rdi,%r9)
	vmovups	%ymm6, 32(%rdi,%r9)
	vmovups	%ymm7, 64(%rdi,%r9)
	vmovups	%ymm1, 96(%rdi,%r9)
	subq	$-128, %r9
	cmpq	%r9, %r8
	jne	.LBB0_7
	cmpq	%rcx, %rsi
	vmovdqa	-24(%rsp), %xmm1
	je	.LBB0_13
	testb	$24, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%rcx, %r8
	addq	$24, %rdx
	movq	%rdx, %rcx
	andq	%rsi, %rcx
	vpbroadcastd	%xmm1, %ymm1
	vbroadcastss	%xmm0, %ymm2
	vpbroadcastd	.LCPI0_0(%rip), %ymm3
	.p2align	4
.LBB0_11:
	vmovdqu	(%rdi,%r8,4), %ymm4
	vpand	%ymm3, %ymm4, %ymm5
	vpminud	%ymm1, %ymm5, %ymm6
	vpcmpeqd	%ymm6, %ymm5, %ymm5
	vmulps	%ymm4, %ymm2, %ymm6
	vblendvps	%ymm5, %ymm6, %ymm4, %ymm4
	vmovups	%ymm4, (%rdi,%r8,4)
	addq	$8, %r8
	cmpq	%r8, %rcx
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movl	(%rdi,%rcx,4), %edx
	movl	%edx, %r8d
	andl	$2147483647, %r8d
	cmpl	%eax, %r8d
	vmovd	%edx, %xmm1
	vmulss	%xmm1, %xmm0, %xmm1
	vmovd	%xmm1, %r8d
	cmoval	%edx, %r8d
	movl	%r8d, (%rdi,%rcx,4)
	incq	%rcx
.LBB0_12:
	cmpq	%rcx, %rsi
	jne	.LBB0_3
.LBB0_13:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_vghard_avx2, .Lfunc_end0-ouro_vghard_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
