/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_0:
	.quad	0x3ff0000000000000
.LCPI0_1:
	.quad	0x406fe00000000000
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_2:
	.byte	0
	.byte	4
	.byte	8
	.byte	12
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_3:
	.byte	0
	.byte	4
	.byte	8
	.byte	12
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.text
	.globl	ouro_hvkey8_avx2
	.p2align	4
	.type	ouro_hvkey8_avx2,@function
ouro_hvkey8_avx2:
	testq	%rsi, %rsi
	je	.LBB0_9
	pushq	%rax
	movq	32(%rsp), %rax
	movq	16(%rsp), %rcx
	vmovss	(%rcx), %xmm0
	vmovss	4(%rcx), %xmm10
	vcvtss2sd	%xmm0, %xmm0, %xmm11
	vmovss	8(%rcx), %xmm12
	vmovss	12(%rcx), %xmm3
	vmovss	16(%rcx), %xmm13
	vmovss	20(%rcx), %xmm14
	vmulss	%xmm12, %xmm12, %xmm0
	vmulss	%xmm3, %xmm3, %xmm1
	vmulss	%xmm1, %xmm0, %xmm15
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %rcx
	andq	%rsi, %rcx
	vmovaps	%xmm11, -64(%rsp)
	vbroadcastsd	%xmm11, %ymm7
	vmovaps	%xmm10, -48(%rsp)
	vbroadcastss	%xmm10, %ymm0
	vmovups	%ymm0, -32(%rsp)
	vbroadcastss	%xmm3, %ymm9
	vmovaps	%xmm15, -128(%rsp)
	vbroadcastss	%xmm15, %ymm10
	vmovaps	%xmm12, -80(%rsp)
	vbroadcastss	%xmm12, %ymm11
	vmovaps	%xmm13, -96(%rsp)
	vbroadcastss	%xmm13, %ymm12
	vmovaps	%xmm14, -112(%rsp)
	vbroadcastss	%xmm14, %ymm13
	xorl	%r9d, %r9d
	vbroadcastsd	.LCPI0_0(%rip), %ymm14
	vxorps	%xmm15, %xmm15, %xmm15
	vbroadcastsd	.LCPI0_1(%rip), %ymm0
	vmovd	.LCPI0_3(%rip), %xmm1
	.p2align	4
.LBB0_4:
	vpmovzxbd	(%rdi,%r9), %ymm4
	vmovups	(%rdx,%r9,4), %ymm5
	vcvtdq2pd	%xmm4, %ymm6
	vextracti128	$1, %ymm4, %xmm4
	vcvtdq2pd	%xmm4, %ymm4
	vmulpd	%ymm4, %ymm7, %ymm4
	vmulpd	%ymm6, %ymm7, %ymm6
	vcvtpd2ps	%ymm6, %xmm6
	vcvtpd2ps	%ymm4, %xmm4
	vinsertf128	$1, %xmm4, %ymm6, %ymm4
	vaddps	-32(%rsp), %ymm4, %ymm4
	vsubps	%ymm9, %ymm4, %ymm6
	vmulps	%ymm5, %ymm5, %ymm2
	vmulps	%ymm4, %ymm4, %ymm8
	vmulps	%ymm2, %ymm8, %ymm2
	vaddps	%ymm2, %ymm10, %ymm2
	vaddps	%ymm5, %ymm5, %ymm5
	vmulps	%ymm4, %ymm5, %ymm4
	vmulps	%ymm4, %ymm11, %ymm4
	vmulps	%ymm4, %ymm9, %ymm4
	vsubps	%ymm4, %ymm15, %ymm4
	vmulps	(%r8,%r9,4), %ymm4, %ymm4
	vaddps	%ymm4, %ymm2, %ymm2
	vmulps	%ymm6, %ymm6, %ymm4
	vaddps	%ymm2, %ymm4, %ymm2
	vcvtps2pd	%xmm2, %ymm4
	vextractf128	$1, %ymm2, %xmm2
	vcvtps2pd	%xmm2, %ymm2
	vcmpltpd	%ymm2, %ymm15, %ymm5
	vcmpltpd	%ymm4, %ymm15, %ymm6
	vandpd	%ymm2, %ymm5, %ymm2
	vsqrtpd	%ymm2, %ymm2
	vandpd	%ymm4, %ymm6, %ymm4
	vsqrtpd	%ymm4, %ymm4
	vcvtpd2ps	%ymm4, %xmm4
	vcvtpd2ps	%ymm2, %xmm2
	vinsertf128	$1, %xmm2, %ymm4, %ymm2
	vsubps	%ymm12, %ymm2, %ymm2
	vdivps	%ymm13, %ymm2, %ymm2
	vextractf128	$1, %ymm2, %xmm4
	vcvtps2pd	%xmm4, %ymm4
	vcvtps2pd	%xmm2, %ymm2
	vminpd	%ymm14, %ymm2, %ymm2
	vminpd	%ymm14, %ymm4, %ymm4
	vcmpltpd	%ymm4, %ymm15, %ymm5
	vcmpltpd	%ymm2, %ymm15, %ymm6
	vandpd	%ymm2, %ymm6, %ymm2
	vandpd	%ymm4, %ymm5, %ymm4
	vmulpd	%ymm0, %ymm4, %ymm4
	vmulpd	%ymm0, %ymm2, %ymm2
	vcvtpd2ps	%ymm2, %xmm2
	vcvtpd2ps	%ymm4, %xmm4
	vcvtps2pd	%xmm4, %ymm4
	vcvtps2pd	%xmm2, %ymm2
	vminpd	%ymm0, %ymm2, %ymm2
	vminpd	%ymm0, %ymm4, %ymm4
	vcmpltpd	%ymm4, %ymm15, %ymm5
	vcmpltpd	%ymm2, %ymm15, %ymm6
	vandpd	%ymm2, %ymm6, %ymm2
	vandpd	%ymm4, %ymm5, %ymm4
	vroundpd	$9, %ymm4, %ymm4
	vroundpd	$9, %ymm2, %ymm2
	vcvttpd2dq	%ymm2, %xmm2
	vcvttpd2dq	%ymm4, %xmm4
	vpshufb	%xmm1, %xmm4, %xmm4
	vpshufb	%xmm1, %xmm2, %xmm2
	vpunpckldq	%xmm4, %xmm2, %xmm2
	vmovq	%xmm2, (%rax,%r9)
	addq	$8, %r9
	cmpq	%r9, %rcx
	jne	.LBB0_4
	cmpq	%rcx, %rsi
	vmovaps	-48(%rsp), %xmm10
	vmovaps	-64(%rsp), %xmm11
	vmovaps	-80(%rsp), %xmm12
	vmovaps	-96(%rsp), %xmm13
	vmovaps	-112(%rsp), %xmm14
	vmovaps	-128(%rsp), %xmm15
	je	.LBB0_8
.LBB0_6:
	vxorpd	%xmm0, %xmm0, %xmm0
	vpxor	%xmm1, %xmm1, %xmm1
	vmovsd	.LCPI0_0(%rip), %xmm7
	vmovsd	.LCPI0_1(%rip), %xmm8
	.p2align	4
.LBB0_7:
	movzbl	(%rdi,%rcx), %r9d
	vxorps	%xmm9, %xmm9, %xmm9
	vcvtsi2sd	%r9d, %xmm9, %xmm2
	vmulsd	%xmm2, %xmm11, %xmm2
	vcvtsd2ss	%xmm2, %xmm2, %xmm2
	vmovss	(%rdx,%rcx,4), %xmm4
	vaddss	%xmm2, %xmm10, %xmm2
	vsubss	%xmm3, %xmm2, %xmm5
	vmulss	%xmm4, %xmm4, %xmm6
	vmulss	%xmm2, %xmm2, %xmm9
	vmulss	%xmm6, %xmm9, %xmm6
	vaddss	%xmm6, %xmm15, %xmm6
	vaddss	%xmm4, %xmm4, %xmm4
	vmulss	%xmm2, %xmm4, %xmm2
	vmulss	%xmm2, %xmm12, %xmm2
	vmulss	%xmm2, %xmm3, %xmm2
	vsubss	%xmm2, %xmm0, %xmm2
	vmulss	(%r8,%rcx,4), %xmm2, %xmm2
	vaddss	%xmm2, %xmm6, %xmm2
	vmulss	%xmm5, %xmm5, %xmm4
	vaddss	%xmm2, %xmm4, %xmm2
	vcvtss2sd	%xmm2, %xmm2, %xmm2
	vmaxsd	%xmm1, %xmm2, %xmm2
	vsqrtsd	%xmm2, %xmm2, %xmm2
	vcvtsd2ss	%xmm2, %xmm2, %xmm2
	vsubss	%xmm13, %xmm2, %xmm2
	vdivss	%xmm14, %xmm2, %xmm2
	vcvtss2sd	%xmm2, %xmm2, %xmm2
	vminsd	%xmm7, %xmm2, %xmm2
	vmaxsd	%xmm1, %xmm2, %xmm2
	vmulsd	%xmm2, %xmm8, %xmm2
	vcvtsd2ss	%xmm2, %xmm2, %xmm2
	vcvtss2sd	%xmm2, %xmm2, %xmm2
	vminsd	%xmm8, %xmm2, %xmm2
	vmaxsd	%xmm1, %xmm2, %xmm2
	vroundsd	$9, %xmm2, %xmm2, %xmm2
	vcvttsd2si	%xmm2, %r9d
	movb	%r9b, (%rax,%rcx)
	incq	%rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_7
.LBB0_8:
	addq	$8, %rsp
.LBB0_9:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_hvkey8_avx2, .Lfunc_end0-ouro_hvkey8_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
