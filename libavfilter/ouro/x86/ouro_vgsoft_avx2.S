/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	2147483647
.LCPI0_1:
	.long	2147483648
	.text
	.globl	ouro_vgsoft_avx2
	.p2align	4
	.type	ouro_vgsoft_avx2,@function
ouro_vgsoft_avx2:
	testq	%rsi, %rsi
	je	.LBB0_13
	movl	(%rdx), %eax
	vmovss	4(%rdx), %xmm0
	vmovss	8(%rdx), %xmm1
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%ecx, %ecx
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710624, %rdx
	vmovd	%eax, %xmm2
	cmpq	$32, %rsi
	jae	.LBB0_6
	xorl	%ecx, %ecx
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %rcx
	andq	%rdx, %rcx
	vpbroadcastd	%xmm2, %ymm3
	vbroadcastss	%xmm0, %ymm4
	vbroadcastss	%xmm1, %ymm5
	leaq	(,%rsi,4), %r9
	movabsq	$1125899906842496, %r8
	andq	%r9, %r8
	xorl	%r9d, %r9d
	vpbroadcastd	.LCPI0_0(%rip), %ymm6
	vpbroadcastd	.LCPI0_1(%rip), %ymm7
	.p2align	4
.LBB0_7:
	vmovdqu	(%rdi,%r9), %ymm10
	vmovdqu	32(%rdi,%r9), %ymm11
	vmovdqu	64(%rdi,%r9), %ymm9
	vmovdqu	96(%rdi,%r9), %ymm8
	vpand	%ymm6, %ymm10, %ymm12
	vpminud	%ymm3, %ymm12, %ymm13
	vpcmpeqd	%ymm13, %ymm12, %ymm13
	vsubps	%ymm5, %ymm12, %ymm12
	vpand	%ymm7, %ymm10, %ymm14
	vpxor	%ymm12, %ymm14, %ymm12
	vpand	%ymm6, %ymm11, %ymm14
	vmulps	%ymm4, %ymm10, %ymm10
	vblendvps	%ymm13, %ymm10, %ymm12, %ymm10
	vpminud	%ymm3, %ymm14, %ymm12
	vpcmpeqd	%ymm12, %ymm14, %ymm12
	vmulps	%ymm4, %ymm11, %ymm13
	vsubps	%ymm5, %ymm14, %ymm14
	vpand	%ymm7, %ymm11, %ymm11
	vpxor	%ymm14, %ymm11, %ymm11
	vblendvps	%ymm12, %ymm13, %ymm11, %ymm11
	vpand	%ymm6, %ymm9, %ymm12
	vpminud	%ymm3, %ymm12, %ymm13
	vpcmpeqd	%ymm13, %ymm12, %ymm13
	vsubps	%ymm5, %ymm12, %ymm12
	vpand	%ymm7, %ymm9, %ymm14
	vpxor	%ymm12, %ymm14, %ymm12
	vpand	%ymm6, %ymm8, %ymm14
	vmulps	%ymm4, %ymm9, %ymm9
	vblendvps	%ymm13, %ymm9, %ymm12, %ymm9
	vpminud	%ymm3, %ymm14, %ymm12
	vpcmpeqd	%ymm12, %ymm14, %ymm12
	vsubps	%ymm5, %ymm14, %ymm13
	vpand	%ymm7, %ymm8, %ymm14
	vpxor	%ymm13, %ymm14, %ymm13
	vmulps	%ymm4, %ymm8, %ymm8
	vblendvps	%ymm12, %ymm8, %ymm13, %ymm8
	vmovups	%ymm10, (%rdi,%r9)
	vmovups	%ymm11, 32(%rdi,%r9)
	vmovups	%ymm9, 64(%rdi,%r9)
	vmovups	%ymm8, 96(%rdi,%r9)
	subq	$-128, %r9
	cmpq	%r9, %r8
	jne	.LBB0_7
	cmpq	%rcx, %rsi
	je	.LBB0_13
	testb	$24, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%rcx, %r8
	addq	$24, %rdx
	movq	%rdx, %rcx
	andq	%rsi, %rcx
	vpbroadcastd	%xmm2, %ymm2
	vbroadcastss	%xmm0, %ymm3
	vbroadcastss	%xmm1, %ymm4
	vpbroadcastd	.LCPI0_0(%rip), %ymm5
	vbroadcastss	.LCPI0_1(%rip), %ymm6
	.p2align	4
.LBB0_11:
	vmovdqu	(%rdi,%r8,4), %ymm7
	vpand	%ymm5, %ymm7, %ymm8
	vpminud	%ymm2, %ymm8, %ymm9
	vpcmpeqd	%ymm9, %ymm8, %ymm9
	vmulps	%ymm7, %ymm3, %ymm10
	vsubps	%ymm4, %ymm8, %ymm8
	vandps	%ymm6, %ymm7, %ymm7
	vxorps	%ymm7, %ymm8, %ymm7
	vblendvps	%ymm9, %ymm10, %ymm7, %ymm7
	vmovups	%ymm7, (%rdi,%r8,4)
	addq	$8, %r8
	cmpq	%r8, %rcx
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movl	(%rdi,%rcx,4), %edx
	movl	%edx, %r8d
	andl	$2147483647, %r8d
	vmovd	%r8d, %xmm2
	vsubss	%xmm1, %xmm2, %xmm2
	vmovd	%xmm2, %r9d
	vmovd	%edx, %xmm2
	andl	$-2147483648, %edx
	xorl	%r9d, %edx
	cmpl	%eax, %r8d
	vmulss	%xmm2, %xmm0, %xmm2
	vmovd	%xmm2, %r8d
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
	.size	ouro_vgsoft_avx2, .Lfunc_end0-ouro_vgsoft_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
