/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	0x358637bd
	.text
	.globl	ouro_tmmobius_avx2
	.p2align	4
	.type	ouro_tmmobius_avx2,@function
ouro_tmmobius_avx2:
	testq	%rsi, %rsi
	je	.LBB0_12
	pushq	%rbx
	movq	64(%rsp), %r9
	movq	48(%rsp), %rcx
	movq	32(%rsp), %rax
	movq	16(%rsp), %r10
	vmovss	(%r10), %xmm0
	vmovss	4(%r10), %xmm9
	vmovsd	8(%r10), %xmm2
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%r10d, %r10d
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %r10
	andq	%rsi, %r10
	vbroadcastss	%xmm2, %ymm3
	vmovaps	%xmm9, -16(%rsp)
	vbroadcastss	%xmm9, %ymm4
	vmovshdup	%xmm2, %xmm5
	vbroadcastss	%xmm5, %ymm5
	vbroadcastss	%xmm0, %ymm6
	leaq	(,%rsi,4), %rbx
	movabsq	$1125899906842592, %r11
	andq	%rbx, %r11
	xorl	%ebx, %ebx
	vbroadcastss	.LCPI0_0(%rip), %ymm7
	.p2align	4
.LBB0_4:
	vmovups	(%rdi,%rbx), %ymm8
	vmovups	(%rdx,%rbx), %ymm9
	vmaxps	%ymm8, %ymm9, %ymm10
	vmovups	(%r8,%rbx), %ymm11
	vmaxps	%ymm10, %ymm11, %ymm10
	vmaxps	%ymm7, %ymm10, %ymm10
	vextractf128	$1, %ymm10, %xmm12
	vcvtps2pd	%xmm12, %ymm12
	vcvtps2pd	%xmm10, %ymm13
	vaddps	%ymm3, %ymm10, %ymm14
	vmulps	%ymm4, %ymm14, %ymm14
	vaddps	%ymm5, %ymm10, %ymm15
	vdivps	%ymm15, %ymm14, %ymm14
	vextractf128	$1, %ymm14, %xmm15
	vcvtps2pd	%xmm15, %ymm15
	vcvtps2pd	%xmm14, %ymm14
	vcmpltps	%ymm10, %ymm6, %ymm10
	vextractf128	$1, %ymm10, %xmm1
	vpmovsxdq	%xmm1, %ymm1
	vpmovsxdq	%xmm10, %ymm10
	vblendvpd	%ymm10, %ymm14, %ymm13, %ymm10
	vblendvpd	%ymm1, %ymm15, %ymm12, %ymm1
	vdivpd	%ymm12, %ymm1, %ymm1
	vdivpd	%ymm13, %ymm10, %ymm10
	vcvtpd2ps	%ymm10, %xmm10
	vcvtpd2ps	%ymm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm10, %ymm1
	vmulps	%ymm1, %ymm8, %ymm8
	vmovups	%ymm8, (%rax,%rbx)
	vmulps	%ymm1, %ymm9, %ymm8
	vmovups	%ymm8, (%rcx,%rbx)
	vmulps	%ymm1, %ymm11, %ymm1
	vmovups	%ymm1, (%r9,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r11
	jne	.LBB0_4
	cmpq	%r10, %rsi
	vmovaps	-16(%rsp), %xmm9
	jne	.LBB0_6
.LBB0_11:
	popq	%rbx
.LBB0_12:
	vzeroupper
	retq
.LBB0_6:
	subq	%r10, %rsi
	leaq	(%r9,%r10,4), %r9
	leaq	(%rcx,%r10,4), %rcx
	leaq	(%rax,%r10,4), %rax
	leaq	(%r8,%r10,4), %r8
	leaq	(%rdx,%r10,4), %rdx
	leaq	(%rdi,%r10,4), %rdi
	xorl	%r10d, %r10d
	vmovss	.LCPI0_0(%rip), %xmm3
	jmp	.LBB0_7
	.p2align	4
.LBB0_9:
	vmovaps	%xmm7, %xmm8
.LBB0_10:
	vdivsd	%xmm7, %xmm8, %xmm1
	vcvtsd2ss	%xmm1, %xmm1, %xmm1
	vmulss	%xmm1, %xmm6, %xmm6
	vmovss	%xmm6, (%rax,%r10,4)
	vmulss	%xmm1, %xmm4, %xmm4
	vmovss	%xmm4, (%rcx,%r10,4)
	vmulss	%xmm1, %xmm5, %xmm1
	vmovss	%xmm1, (%r9,%r10,4)
	incq	%r10
	cmpq	%r10, %rsi
	je	.LBB0_11
.LBB0_7:
	vmovss	(%rdi,%r10,4), %xmm6
	vmovss	(%rdx,%r10,4), %xmm4
	vmaxss	%xmm6, %xmm4, %xmm1
	vmovss	(%r8,%r10,4), %xmm5
	vmaxss	%xmm1, %xmm5, %xmm1
	vmaxss	%xmm3, %xmm1, %xmm8
	vcvtss2sd	%xmm8, %xmm8, %xmm7
	vucomiss	%xmm0, %xmm8
	jbe	.LBB0_9
	vbroadcastss	%xmm8, %xmm1
	vaddps	%xmm1, %xmm2, %xmm1
	vmulss	%xmm1, %xmm9, %xmm8
	vmovshdup	%xmm1, %xmm1
	vdivss	%xmm1, %xmm8, %xmm1
	vcvtss2sd	%xmm1, %xmm1, %xmm8
	jmp	.LBB0_10
.Lfunc_end0:
	.size	ouro_tmmobius_avx2, .Lfunc_end0-ouro_tmmobius_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
