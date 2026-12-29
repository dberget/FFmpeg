/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_hvhard8_avx2
	.p2align	4
	.type	ouro_hvhard8_avx2,@function
ouro_hvhard8_avx2:
	testq	%rsi, %rsi
	je	.LBB0_8
	movq	24(%rsp), %rax
	movq	8(%rsp), %rcx
	vmovss	(%rcx), %xmm0
	vcvtss2sd	%xmm0, %xmm0, %xmm11
	vmovss	4(%rcx), %xmm12
	vmovss	8(%rcx), %xmm2
	vmovss	12(%rcx), %xmm3
	vmovss	16(%rcx), %xmm4
	vmulss	%xmm2, %xmm2, %xmm5
	vmulss	%xmm3, %xmm3, %xmm6
	vmulss	%xmm6, %xmm5, %xmm5
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %rcx
	andq	%rsi, %rcx
	vmovaps	%xmm11, -24(%rsp)
	vbroadcastsd	%xmm11, %ymm6
	vmovaps	%xmm12, -40(%rsp)
	vbroadcastss	%xmm12, %ymm7
	vbroadcastss	%xmm3, %ymm8
	vbroadcastss	%xmm5, %ymm9
	vbroadcastss	%xmm2, %ymm10
	vbroadcastss	%xmm4, %ymm11
	xorl	%r9d, %r9d
	vxorps	%xmm12, %xmm12, %xmm12
	.p2align	4
.LBB0_4:
	vpmovzxbd	(%rdi,%r9), %ymm13
	vmovups	(%rdx,%r9,4), %ymm14
	vcvtdq2pd	%xmm13, %ymm15
	vextracti128	$1, %ymm13, %xmm13
	vcvtdq2pd	%xmm13, %ymm13
	vmulpd	%ymm6, %ymm13, %ymm13
	vmulpd	%ymm6, %ymm15, %ymm15
	vcvtpd2ps	%ymm15, %xmm15
	vcvtpd2ps	%ymm13, %xmm13
	vinsertf128	$1, %xmm13, %ymm15, %ymm13
	vaddps	%ymm7, %ymm13, %ymm13
	vsubps	%ymm8, %ymm13, %ymm15
	vmulps	%ymm14, %ymm14, %ymm0
	vmulps	%ymm13, %ymm13, %ymm1
	vmulps	%ymm1, %ymm0, %ymm0
	vaddps	%ymm0, %ymm9, %ymm0
	vaddps	%ymm14, %ymm14, %ymm1
	vmulps	%ymm1, %ymm13, %ymm1
	vmulps	%ymm1, %ymm10, %ymm1
	vmulps	%ymm1, %ymm8, %ymm1
	vsubps	%ymm1, %ymm12, %ymm1
	vmulps	(%r8,%r9,4), %ymm1, %ymm1
	vaddps	%ymm1, %ymm0, %ymm0
	vmulps	%ymm15, %ymm15, %ymm1
	vaddps	%ymm0, %ymm1, %ymm0
	vcvtps2pd	%xmm0, %ymm1
	vextractf128	$1, %ymm0, %xmm0
	vcvtps2pd	%xmm0, %ymm0
	vcmpltpd	%ymm0, %ymm12, %ymm13
	vcmpltpd	%ymm1, %ymm12, %ymm14
	vandpd	%ymm0, %ymm13, %ymm0
	vsqrtpd	%ymm0, %ymm0
	vandpd	%ymm1, %ymm14, %ymm1
	vsqrtpd	%ymm1, %ymm1
	vcvtpd2ps	%ymm1, %xmm1
	vcvtpd2ps	%ymm0, %xmm0
	vinsertf128	$1, %xmm0, %ymm1, %ymm0
	vcmpnltps	%ymm11, %ymm0, %ymm0
	vextractf128	$1, %ymm0, %xmm1
	vpackssdw	%xmm1, %xmm0, %xmm0
	vpacksswb	%xmm0, %xmm0, %xmm0
	vmovq	%xmm0, (%rax,%r9)
	addq	$8, %r9
	cmpq	%r9, %rcx
	jne	.LBB0_4
	cmpq	%rcx, %rsi
	vmovaps	-24(%rsp), %xmm11
	vmovaps	-40(%rsp), %xmm12
	je	.LBB0_8
.LBB0_6:
	vxorps	%xmm6, %xmm6, %xmm6
	vxorps	%xmm7, %xmm7, %xmm7
	.p2align	4
.LBB0_7:
	vmovss	(%rdx,%rcx,4), %xmm0
	movzbl	(%rdi,%rcx), %r9d
	vxorps	%xmm15, %xmm15, %xmm15
	vcvtsi2sd	%r9d, %xmm15, %xmm1
	vmulsd	%xmm1, %xmm11, %xmm1
	vcvtsd2ss	%xmm1, %xmm1, %xmm1
	vaddss	%xmm1, %xmm12, %xmm1
	vsubss	%xmm3, %xmm1, %xmm8
	vmulss	%xmm0, %xmm0, %xmm9
	vmulss	%xmm1, %xmm1, %xmm10
	vmulss	%xmm10, %xmm9, %xmm9
	vaddss	%xmm5, %xmm9, %xmm9
	vaddss	%xmm0, %xmm0, %xmm0
	vmulss	%xmm1, %xmm0, %xmm0
	vmulss	%xmm0, %xmm2, %xmm0
	vmulss	%xmm0, %xmm3, %xmm0
	vsubss	%xmm0, %xmm6, %xmm0
	vmulss	(%r8,%rcx,4), %xmm0, %xmm0
	vaddss	%xmm0, %xmm9, %xmm0
	vmulss	%xmm8, %xmm8, %xmm1
	vaddss	%xmm0, %xmm1, %xmm0
	vcvtss2sd	%xmm0, %xmm0, %xmm0
	vmaxsd	%xmm7, %xmm0, %xmm0
	vsqrtsd	%xmm0, %xmm0, %xmm0
	vcvtsd2ss	%xmm0, %xmm0, %xmm0
	vucomiss	%xmm0, %xmm4
	setbe	%r9b
	negb	%r9b
	movb	%r9b, (%rax,%rcx)
	incq	%rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_7
.LBB0_8:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_hvhard8_avx2, .Lfunc_end0-ouro_hvhard8_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
