/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_0:
	.quad	0x7fffffffffffffff
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_1:
	.quad	0x7fffffffffffffff
	.quad	0x7fffffffffffffff
	.text
	.globl	ouro_ckdist8_avx2
	.p2align	4
	.type	ouro_ckdist8_avx2,@function
ouro_ckdist8_avx2:
	testq	%rsi, %rsi
	je	.LBB0_8
	movq	8(%rsp), %rax
	vmovupd	(%r8), %xmm0
	vmovsd	16(%r8), %xmm1
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710652, %rcx
	andq	%rsi, %rcx
	vbroadcastsd	%xmm0, %ymm2
	vpermpd	$85, %ymm0, %ymm3
	vbroadcastsd	%xmm1, %ymm4
	xorl	%r8d, %r8d
	vbroadcastsd	.LCPI0_0(%rip), %ymm5
	.p2align	4
.LBB0_4:
	vpmovzxbd	(%rdi,%r8), %xmm6
	vcvtdq2pd	%xmm6, %ymm6
	vpmovzxbd	(%rdx,%r8), %xmm7
	vcvtdq2pd	%xmm7, %ymm7
	vsubpd	%ymm2, %ymm6, %ymm6
	vsubpd	%ymm3, %ymm7, %ymm7
	vmulpd	%ymm6, %ymm6, %ymm6
	vmulpd	%ymm7, %ymm7, %ymm7
	vaddpd	%ymm7, %ymm6, %ymm6
	vdivpd	%ymm4, %ymm6, %ymm6
	vandpd	%ymm5, %ymm6, %ymm6
	vsqrtpd	%ymm6, %ymm6
	vmovupd	%ymm6, (%rax,%r8,8)
	addq	$4, %r8
	cmpq	%r8, %rcx
	jne	.LBB0_4
	cmpq	%rcx, %rsi
	je	.LBB0_8
.LBB0_6:
	vmovddup	.LCPI0_0(%rip), %xmm2
	.p2align	4
.LBB0_7:
	movzbl	(%rdi,%rcx), %r8d
	vmovd	%r8d, %xmm3
	vpinsrb	$1, (%rdx,%rcx), %xmm3, %xmm3
	vpmovzxbd	%xmm3, %xmm3
	vcvtdq2pd	%xmm3, %xmm3
	vsubpd	%xmm0, %xmm3, %xmm3
	vmulpd	%xmm3, %xmm3, %xmm3
	vshufpd	$1, %xmm3, %xmm3, %xmm4
	vaddsd	%xmm4, %xmm3, %xmm3
	vdivsd	%xmm1, %xmm3, %xmm3
	vandpd	%xmm2, %xmm3, %xmm3
	vsqrtsd	%xmm3, %xmm3, %xmm3
	vmovsd	%xmm3, (%rax,%rcx,8)
	incq	%rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_7
.LBB0_8:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_ckdist8_avx2, .Lfunc_end0-ouro_ckdist8_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
