/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	0x34000000
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_1:
	.quad	0x40efffe000000000
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_2:
	.byte	0
	.byte	1
	.byte	4
	.byte	5
	.byte	8
	.byte	9
	.byte	12
	.byte	13
	.byte	8
	.byte	9
	.byte	12
	.byte	13
	.byte	12
	.byte	13
	.byte	14
	.byte	15
.LCPI0_3:
	.quad	0x40efffe000000000
	.quad	0x40efffe000000000
	.text
	.globl	ouro_coltemp16_avx2
	.p2align	4
	.type	ouro_coltemp16_avx2,@function
ouro_coltemp16_avx2:
	testq	%rsi, %rsi
	je	.LBB0_18
	subq	$760, %rsp
	movq	768(%rsp), %rax
	vcvtps2pd	(%rax), %xmm12
	vmovss	8(%rax), %xmm0
	vmovd	12(%rax), %xmm1
	vmovdqa	%xmm1, -80(%rsp)
	vcvtss2sd	%xmm0, %xmm0, %xmm0
	vmovaps	%xmm0, -64(%rsp)
	vmovss	16(%rax), %xmm0
	vmovaps	%xmm0, -96(%rsp)
	vmovss	20(%rax), %xmm0
	vmovaps	%xmm0, -112(%rsp)
	vcvtss2sd	%xmm0, %xmm0, %xmm0
	vmovaps	%xmm0, -128(%rsp)
	xorl	%eax, %eax
	cmpq	$4, %rsi
	vmovupd	%ymm12, 48(%rsp)
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %r9
	vbroadcastsd	%xmm12, %ymm3
	cmpq	$16, %rsi
	vmovupd	%ymm3, 80(%rsp)
	jae	.LBB0_5
	xorl	%ecx, %ecx
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %rcx
	andq	%r9, %rcx
	vbroadcastss	-80(%rsp), %ymm0
	vmovups	%ymm0, -48(%rsp)
	vpermpd	$85, %ymm12, %ymm0
	vmovupd	%ymm0, 240(%rsp)
	vbroadcastsd	-64(%rsp), %ymm0
	vmovups	%ymm0, 208(%rsp)
	vbroadcastss	-96(%rsp), %ymm0
	vmovups	%ymm0, 176(%rsp)
	vbroadcastss	-112(%rsp), %ymm0
	vmovups	%ymm0, 144(%rsp)
	vpbroadcastq	-128(%rsp), %ymm0
	vmovdqu	%ymm0, 112(%rsp)
	leaq	(%rsi,%rsi), %r11
	movabsq	$562949953421280, %r10
	andq	%r11, %r10
	xorl	%r11d, %r11d
	.p2align	4
.LBB0_6:
	vpmovzxwd	(%rdi,%r11), %ymm0
	vpmovzxwd	16(%rdi,%r11), %ymm1
	vextracti128	$1, %ymm1, %xmm2
	vcvtdq2pd	%xmm2, %ymm7
	vcvtdq2pd	%xmm1, %ymm8
	vextracti128	$1, %ymm0, %xmm1
	vcvtdq2pd	%xmm1, %ymm2
	vcvtdq2pd	%xmm0, %ymm4
	vpmovzxwd	(%rdx,%r11), %ymm0
	vextracti128	$1, %ymm0, %xmm1
	vcvtdq2pd	%xmm1, %ymm11
	vcvtdq2pd	%xmm0, %ymm10
	vmulpd	%ymm4, %ymm3, %ymm0
	vmulpd	%ymm2, %ymm3, %ymm1
	vcvtpd2ps	%ymm1, %xmm1
	vcvtpd2ps	%ymm0, %xmm0
	vcvtps2pd	%xmm0, %ymm0
	vcvtps2pd	%xmm1, %ymm1
	vsubpd	%ymm2, %ymm1, %ymm1
	vmovupd	%ymm2, -16(%rsp)
	vsubpd	%ymm4, %ymm0, %ymm0
	vmovupd	%ymm4, 16(%rsp)
	vcvtpd2ps	%ymm0, %xmm0
	vcvtpd2ps	%ymm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm0, %ymm0
	vmovups	-48(%rsp), %ymm12
	vmulps	%ymm0, %ymm12, %ymm0
	vcvtps2pd	%xmm0, %ymm1
	vextractf128	$1, %ymm0, %xmm0
	vcvtps2pd	%xmm0, %ymm0
	vaddpd	%ymm0, %ymm2, %ymm0
	vaddpd	%ymm1, %ymm4, %ymm1
	vcvtpd2ps	%ymm1, %xmm9
	vcvtpd2ps	%ymm0, %xmm1
	vcvtps2pd	%xmm1, %ymm0
	vmovupd	240(%rsp), %ymm5
	vmulpd	%ymm5, %ymm10, %ymm2
	vmulpd	%ymm5, %ymm11, %ymm4
	vcvtpd2ps	%ymm4, %xmm4
	vcvtpd2ps	%ymm2, %xmm2
	vcvtps2pd	%xmm2, %ymm2
	vcvtps2pd	%xmm4, %ymm4
	vsubpd	%ymm11, %ymm4, %ymm4
	vmovupd	%ymm11, 656(%rsp)
	vmovupd	%ymm10, 688(%rsp)
	vsubpd	%ymm10, %ymm2, %ymm2
	vcvtpd2ps	%ymm2, %xmm2
	vcvtpd2ps	%ymm4, %xmm4
	vinsertf128	$1, %xmm4, %ymm2, %ymm2
	vmulps	%ymm2, %ymm12, %ymm2
	vcvtps2pd	%xmm2, %ymm4
	vextractf128	$1, %ymm2, %xmm2
	vcvtps2pd	%xmm2, %ymm2
	vinsertf128	$1, %xmm1, %ymm9, %ymm6
	vaddpd	%ymm4, %ymm10, %ymm1
	vcvtpd2ps	%ymm1, %xmm10
	vaddpd	%ymm2, %ymm11, %ymm1
	vcvtpd2ps	%ymm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm10, %ymm4
	vcvtps2pd	%xmm1, %ymm11
	vmovupd	%ymm4, 720(%rsp)
	vmovupd	%ymm6, 592(%rsp)
	vcmpltps	%ymm4, %ymm6, %ymm1
	vextractf128	$1, %ymm1, %xmm2
	vpmovsxdq	%xmm2, %ymm2
	vblendvpd	%ymm2, %ymm11, %ymm0, %ymm2
	vmovupd	%ymm2, 560(%rsp)
	vcmpltps	%ymm6, %ymm4, %ymm2
	vextractf128	$1, %ymm2, %xmm4
	vpmovsxdq	%xmm4, %ymm4
	vblendvpd	%ymm4, %ymm11, %ymm0, %ymm0
	vmovupd	%ymm0, 528(%rsp)
	vpmovzxwd	16(%rdx,%r11), %ymm0
	vextracti128	$1, %ymm0, %xmm4
	vcvtdq2pd	%xmm4, %ymm6
	vcvtdq2pd	%xmm0, %ymm15
	vcvtps2pd	%xmm9, %ymm0
	vcvtps2pd	%xmm10, %ymm4
	vpmovsxdq	%xmm1, %ymm1
	vblendvpd	%ymm1, %ymm4, %ymm0, %ymm1
	vmovupd	%ymm1, 496(%rsp)
	vpmovsxdq	%xmm2, %ymm1
	vblendvpd	%ymm1, %ymm4, %ymm0, %ymm0
	vmovupd	%ymm0, 464(%rsp)
	vmulpd	%ymm3, %ymm8, %ymm0
	vmulpd	%ymm7, %ymm3, %ymm1
	vcvtpd2ps	%ymm1, %xmm1
	vcvtpd2ps	%ymm0, %xmm0
	vcvtps2pd	%xmm0, %ymm0
	vcvtps2pd	%xmm1, %ymm1
	vsubpd	%ymm7, %ymm1, %ymm1
	vmovupd	%ymm7, 272(%rsp)
	vsubpd	%ymm8, %ymm0, %ymm0
	vmovupd	%ymm8, 304(%rsp)
	vcvtpd2ps	%ymm0, %xmm0
	vcvtpd2ps	%ymm1, %xmm1
	vmulpd	%ymm6, %ymm5, %ymm2
	vcvtpd2ps	%ymm2, %xmm2
	vmulpd	%ymm5, %ymm15, %ymm4
	vcvtpd2ps	%ymm4, %xmm4
	vcvtps2pd	%xmm4, %ymm4
	vcvtps2pd	%xmm2, %ymm2
	vinsertf128	$1, %xmm1, %ymm0, %ymm0
	vsubpd	%ymm15, %ymm4, %ymm1
	vcvtpd2ps	%ymm1, %xmm1
	vsubpd	%ymm6, %ymm2, %ymm2
	vcvtpd2ps	%ymm2, %xmm2
	vinsertf128	$1, %xmm2, %ymm1, %ymm1
	vmulps	%ymm0, %ymm12, %ymm0
	vcvtps2pd	%xmm0, %ymm2
	vextractf128	$1, %ymm0, %xmm0
	vcvtps2pd	%xmm0, %ymm0
	vaddpd	%ymm0, %ymm7, %ymm0
	vaddpd	%ymm2, %ymm8, %ymm2
	vcvtpd2ps	%ymm2, %xmm2
	vcvtpd2ps	%ymm0, %xmm0
	vmulps	%ymm1, %ymm12, %ymm1
	vcvtps2pd	%xmm1, %ymm4
	vextractf128	$1, %ymm1, %xmm1
	vcvtps2pd	%xmm1, %ymm1
	vcvtps2pd	%xmm0, %ymm5
	vinsertf128	$1, %xmm0, %ymm2, %ymm14
	vaddpd	%ymm4, %ymm15, %ymm0
	vcvtpd2ps	%ymm0, %xmm0
	vaddpd	%ymm1, %ymm6, %ymm1
	vcvtpd2ps	%ymm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm0, %ymm3
	vmovupd	%ymm3, 624(%rsp)
	vcvtps2pd	%xmm1, %ymm1
	vcmpltps	%ymm3, %ymm14, %ymm7
	vextractf128	$1, %ymm7, %xmm4
	vpmovsxdq	%xmm4, %ymm4
	vblendvpd	%ymm4, %ymm1, %ymm5, %ymm4
	vmovupd	%ymm4, 432(%rsp)
	vcmpltps	%ymm14, %ymm3, %ymm13
	vextractf128	$1, %ymm13, %xmm12
	vpmovsxdq	%xmm12, %ymm12
	vblendvpd	%ymm12, %ymm1, %ymm5, %ymm1
	vmovupd	%ymm1, 400(%rsp)
	vcvtps2pd	%xmm2, %ymm1
	vcvtps2pd	%xmm0, %ymm0
	vpmovsxdq	%xmm7, %ymm2
	vblendvpd	%ymm2, %ymm0, %ymm1, %ymm2
	vmovupd	%ymm2, 368(%rsp)
	vpmovsxdq	%xmm13, %ymm2
	vblendvpd	%ymm2, %ymm0, %ymm1, %ymm0
	vmovupd	%ymm0, 336(%rsp)
	vpmovzxwd	16(%r8,%r11), %ymm0
	vextracti128	$1, %ymm0, %xmm1
	vcvtdq2pd	%xmm1, %ymm13
	vcvtdq2pd	%xmm0, %ymm1
	vmovupd	208(%rsp), %ymm3
	vmulpd	%ymm3, %ymm13, %ymm0
	vcvtpd2ps	%ymm0, %xmm0
	vmulpd	%ymm1, %ymm3, %ymm2
	vcvtpd2ps	%ymm2, %xmm2
	vcvtps2pd	%xmm2, %ymm2
	vcvtps2pd	%xmm0, %ymm0
	vsubpd	%ymm13, %ymm0, %ymm0
	vsubpd	%ymm1, %ymm2, %ymm2
	vcvtpd2ps	%ymm2, %xmm2
	vcvtpd2ps	%ymm0, %xmm0
	vinsertf128	$1, %xmm0, %ymm2, %ymm8
	vpmovzxwd	(%r8,%r11), %ymm0
	vextracti128	$1, %ymm0, %xmm2
	vcvtdq2pd	%xmm2, %ymm2
	vcvtdq2pd	%xmm0, %ymm0
	vmulpd	%ymm2, %ymm3, %ymm10
	vcvtpd2ps	%ymm10, %xmm10
	vmulpd	%ymm0, %ymm3, %ymm11
	vcvtpd2ps	%ymm11, %xmm11
	vcvtps2pd	%xmm11, %ymm11
	vcvtps2pd	%xmm10, %ymm10
	vsubpd	%ymm2, %ymm10, %ymm10
	vsubpd	%ymm0, %ymm11, %ymm11
	vcvtpd2ps	%ymm11, %xmm11
	vcvtpd2ps	%ymm10, %xmm10
	vinsertf128	$1, %xmm10, %ymm11, %ymm10
	vmovupd	-16(%rsp), %ymm3
	vmovupd	656(%rsp), %ymm4
	vmaxpd	%ymm3, %ymm4, %ymm11
	vminpd	%ymm3, %ymm4, %ymm3
	vmovupd	%ymm3, -16(%rsp)
	vmovupd	16(%rsp), %ymm3
	vmovupd	688(%rsp), %ymm4
	vmaxpd	%ymm3, %ymm4, %ymm9
	vminpd	%ymm3, %ymm4, %ymm7
	vmovupd	272(%rsp), %ymm3
	vmaxpd	%ymm3, %ymm6, %ymm5
	vminpd	%ymm3, %ymm6, %ymm6
	vmovupd	304(%rsp), %ymm12
	vmaxpd	%ymm12, %ymm15, %ymm3
	vminpd	%ymm12, %ymm15, %ymm15
	vmovups	-48(%rsp), %ymm4
	vmulps	%ymm4, %ymm8, %ymm8
	vcvtps2pd	%xmm8, %ymm12
	vaddpd	%ymm1, %ymm12, %ymm12
	vmaxpd	%ymm3, %ymm1, %ymm3
	vminpd	%ymm15, %ymm1, %ymm1
	vaddpd	%ymm1, %ymm3, %ymm1
	vextractf128	$1, %ymm8, %xmm3
	vcvtps2pd	%xmm3, %ymm3
	vaddpd	%ymm3, %ymm13, %ymm3
	vmaxpd	%ymm5, %ymm13, %ymm5
	vminpd	%ymm6, %ymm13, %ymm6
	vaddpd	%ymm6, %ymm5, %ymm13
	vmulps	%ymm4, %ymm10, %ymm6
	vcvtps2pd	%xmm6, %ymm8
	vaddpd	%ymm0, %ymm8, %ymm8
	vmaxpd	%ymm9, %ymm0, %ymm5
	vminpd	%ymm7, %ymm0, %ymm0
	vextractf128	$1, %ymm6, %xmm6
	vcvtps2pd	%xmm6, %ymm6
	vaddpd	%ymm0, %ymm5, %ymm0
	vaddpd	%ymm6, %ymm2, %ymm5
	vmaxpd	%ymm11, %ymm2, %ymm6
	vminpd	-16(%rsp), %ymm2, %ymm2
	vcvtpd2ps	%ymm1, %xmm1
	vcvtpd2ps	%ymm13, %xmm4
	vaddpd	%ymm2, %ymm6, %ymm6
	vinsertf128	$1, %xmm4, %ymm1, %ymm1
	vcvtpd2ps	%ymm12, %xmm2
	vcvtpd2ps	%ymm0, %xmm0
	vcvtpd2ps	%ymm6, %xmm4
	vinsertf128	$1, %xmm4, %ymm0, %ymm0
	vcvtps2pd	%xmm2, %ymm4
	vmaxpd	368(%rsp), %ymm4, %ymm6
	vminpd	336(%rsp), %ymm4, %ymm4
	vaddpd	%ymm4, %ymm6, %ymm6
	vcvtpd2ps	%ymm3, %xmm3
	vcvtps2pd	%xmm3, %ymm4
	vmaxpd	432(%rsp), %ymm4, %ymm7
	vminpd	400(%rsp), %ymm4, %ymm9
	vcvtpd2ps	%ymm8, %xmm4
	vcvtpd2ps	%ymm5, %xmm5
	vaddpd	%ymm7, %ymm9, %ymm7
	vcvtps2pd	%xmm4, %ymm8
	vmaxpd	496(%rsp), %ymm8, %ymm9
	vminpd	464(%rsp), %ymm8, %ymm8
	vaddpd	%ymm8, %ymm9, %ymm8
	vcvtps2pd	%xmm5, %ymm9
	vmaxpd	560(%rsp), %ymm9, %ymm10
	vminpd	528(%rsp), %ymm9, %ymm9
	vaddpd	%ymm9, %ymm10, %ymm9
	vbroadcastss	.LCPI0_0(%rip), %ymm10
	vaddps	%ymm0, %ymm10, %ymm0
	vcvtpd2ps	%ymm6, %xmm6
	vcvtpd2ps	%ymm7, %xmm7
	vaddps	%ymm1, %ymm10, %ymm1
	vinsertf128	$1, %xmm7, %ymm6, %ymm6
	vcvtpd2ps	%ymm8, %xmm7
	vcvtpd2ps	%ymm9, %xmm8
	vinsertf128	$1, %xmm8, %ymm7, %ymm7
	vaddps	%ymm7, %ymm10, %ymm7
	vdivps	%ymm7, %ymm0, %ymm0
	vaddps	%ymm6, %ymm10, %ymm6
	vdivps	%ymm6, %ymm1, %ymm1
	vmovups	592(%rsp), %ymm8
	vmulps	%ymm0, %ymm8, %ymm6
	vmulps	%ymm1, %ymm14, %ymm7
	vsubps	%ymm14, %ymm7, %ymm7
	vsubps	%ymm8, %ymm6, %ymm6
	vmovups	176(%rsp), %ymm12
	vmulps	%ymm6, %ymm12, %ymm6
	vmulps	%ymm7, %ymm12, %ymm7
	vaddps	%ymm7, %ymm14, %ymm7
	vaddps	%ymm6, %ymm8, %ymm6
	vextractf128	$1, %ymm6, %xmm8
	vcvtps2pd	%xmm8, %ymm8
	vcvtps2pd	%xmm7, %ymm9
	vextractf128	$1, %ymm7, %xmm10
	vcvtps2pd	%xmm10, %ymm10
	vmovups	144(%rsp), %ymm13
	vcmpltps	%ymm13, %ymm7, %ymm7
	vextractf128	$1, %ymm7, %xmm11
	vpmovsxdq	%xmm11, %ymm11
	vmovupd	112(%rsp), %ymm14
	vblendvpd	%ymm11, %ymm10, %ymm14, %ymm10
	vcmpltps	%ymm13, %ymm6, %ymm11
	vpmovsxdq	%xmm7, %ymm7
	vblendvpd	%ymm7, %ymm9, %ymm14, %ymm7
	vextractf128	$1, %ymm11, %xmm9
	vpmovsxdq	%xmm9, %ymm9
	vblendvpd	%ymm9, %ymm8, %ymm14, %ymm8
	vcvtps2pd	%xmm6, %ymm6
	vinsertf128	$1, %xmm3, %ymm2, %ymm2
	vpmovsxdq	%xmm11, %ymm3
	vblendvpd	%ymm3, %ymm6, %ymm14, %ymm6
	vinsertf128	$1, %xmm5, %ymm4, %ymm3
	vbroadcastsd	.LCPI0_1(%rip), %ymm11
	vminpd	%ymm11, %ymm6, %ymm4
	vminpd	%ymm11, %ymm8, %ymm5
	vminpd	%ymm11, %ymm7, %ymm6
	vminpd	%ymm11, %ymm10, %ymm7
	vxorpd	%xmm15, %xmm15, %xmm15
	vcmpltpd	%ymm4, %ymm15, %ymm8
	vandpd	%ymm4, %ymm8, %ymm4
	vcmpltpd	%ymm5, %ymm15, %ymm8
	vandpd	%ymm5, %ymm8, %ymm5
	vcmpltpd	%ymm6, %ymm15, %ymm8
	vandpd	%ymm6, %ymm8, %ymm6
	vcmpltpd	%ymm7, %ymm15, %ymm8
	vandpd	%ymm7, %ymm8, %ymm7
	vroundpd	$9, %ymm7, %ymm7
	vroundpd	$9, %ymm5, %ymm5
	vroundpd	$9, %ymm4, %ymm4
	vcvttpd2dq	%ymm4, %xmm4
	vcvttpd2dq	%ymm5, %xmm5
	vroundpd	$9, %ymm6, %ymm6
	vinsertf128	$1, %xmm5, %ymm4, %ymm4
	vcvttpd2dq	%ymm6, %xmm5
	vcvttpd2dq	%ymm7, %xmm6
	vinsertf128	$1, %xmm6, %ymm5, %ymm5
	vpblendw	$170, %ymm15, %ymm5, %ymm5
	vpblendw	$170, %ymm15, %ymm4, %ymm4
	vpackusdw	%ymm5, %ymm4, %ymm4
	vmovups	720(%rsp), %ymm7
	vmulps	%ymm7, %ymm0, %ymm5
	vmovups	624(%rsp), %ymm8
	vmulps	%ymm1, %ymm8, %ymm6
	vsubps	%ymm8, %ymm6, %ymm6
	vsubps	%ymm7, %ymm5, %ymm5
	vmulps	%ymm5, %ymm12, %ymm5
	vmulps	%ymm6, %ymm12, %ymm6
	vaddps	%ymm7, %ymm5, %ymm5
	vextractf128	$1, %ymm5, %xmm7
	vcvtps2pd	%xmm7, %ymm7
	vaddps	%ymm6, %ymm8, %ymm6
	vcvtps2pd	%xmm6, %ymm8
	vextractf128	$1, %ymm6, %xmm9
	vcvtps2pd	%xmm9, %ymm9
	vcmpltps	%ymm13, %ymm6, %ymm6
	vextractf128	$1, %ymm6, %xmm10
	vpmovsxdq	%xmm10, %ymm10
	vblendvpd	%ymm10, %ymm9, %ymm14, %ymm9
	vcmpltps	%ymm13, %ymm5, %ymm10
	vpmovsxdq	%xmm6, %ymm6
	vblendvpd	%ymm6, %ymm8, %ymm14, %ymm6
	vextractf128	$1, %ymm10, %xmm8
	vpmovsxdq	%xmm8, %ymm8
	vblendvpd	%ymm8, %ymm7, %ymm14, %ymm7
	vpermq	$216, %ymm4, %ymm4
	vmovdqu	%ymm4, (%rdi,%r11)
	vcvtps2pd	%xmm5, %ymm4
	vpmovsxdq	%xmm10, %ymm5
	vblendvpd	%ymm5, %ymm4, %ymm14, %ymm4
	vminpd	%ymm11, %ymm4, %ymm4
	vminpd	%ymm11, %ymm7, %ymm5
	vminpd	%ymm11, %ymm6, %ymm6
	vminpd	%ymm11, %ymm9, %ymm7
	vcmpltpd	%ymm4, %ymm15, %ymm8
	vandpd	%ymm4, %ymm8, %ymm4
	vcmpltpd	%ymm5, %ymm15, %ymm8
	vandpd	%ymm5, %ymm8, %ymm5
	vcmpltpd	%ymm6, %ymm15, %ymm8
	vandpd	%ymm6, %ymm8, %ymm6
	vcmpltpd	%ymm7, %ymm15, %ymm8
	vandpd	%ymm7, %ymm8, %ymm7
	vroundpd	$9, %ymm5, %ymm5
	vroundpd	$9, %ymm4, %ymm4
	vcvttpd2dq	%ymm4, %xmm4
	vcvttpd2dq	%ymm5, %xmm5
	vinsertf128	$1, %xmm5, %ymm4, %ymm4
	vroundpd	$9, %ymm6, %ymm5
	vcvttpd2dq	%ymm5, %xmm5
	vroundpd	$9, %ymm7, %ymm6
	vcvttpd2dq	%ymm6, %xmm6
	vinsertf128	$1, %xmm6, %ymm5, %ymm5
	vpblendw	$170, %ymm15, %ymm5, %ymm5
	vpblendw	$170, %ymm15, %ymm4, %ymm4
	vpackusdw	%ymm5, %ymm4, %ymm4
	vmulps	%ymm3, %ymm0, %ymm0
	vmulps	%ymm2, %ymm1, %ymm1
	vsubps	%ymm2, %ymm1, %ymm1
	vsubps	%ymm3, %ymm0, %ymm0
	vmulps	%ymm0, %ymm12, %ymm0
	vmulps	%ymm1, %ymm12, %ymm1
	vaddps	%ymm2, %ymm1, %ymm1
	vaddps	%ymm3, %ymm0, %ymm0
	vextractf128	$1, %ymm0, %xmm2
	vcvtps2pd	%xmm2, %ymm2
	vcvtps2pd	%xmm1, %ymm3
	vpermq	$216, %ymm4, %ymm4
	vextractf128	$1, %ymm1, %xmm5
	vcvtps2pd	%xmm5, %ymm5
	vmovdqu	%ymm4, (%rdx,%r11)
	vcmpltps	%ymm13, %ymm1, %ymm1
	vextractf128	$1, %ymm1, %xmm4
	vpmovsxdq	%xmm4, %ymm4
	vblendvpd	%ymm4, %ymm5, %ymm14, %ymm4
	vcmpltps	%ymm13, %ymm0, %ymm5
	vpmovsxdq	%xmm1, %ymm1
	vblendvpd	%ymm1, %ymm3, %ymm14, %ymm1
	vextractf128	$1, %ymm5, %xmm3
	vpmovsxdq	%xmm3, %ymm3
	vblendvpd	%ymm3, %ymm2, %ymm14, %ymm2
	vcvtps2pd	%xmm0, %ymm0
	vpmovsxdq	%xmm5, %ymm3
	vblendvpd	%ymm3, %ymm0, %ymm14, %ymm0
	vminpd	%ymm11, %ymm0, %ymm0
	vminpd	%ymm11, %ymm2, %ymm2
	vminpd	%ymm11, %ymm1, %ymm1
	vminpd	%ymm11, %ymm4, %ymm3
	vcmpltpd	%ymm0, %ymm15, %ymm4
	vandpd	%ymm0, %ymm4, %ymm0
	vcmpltpd	%ymm2, %ymm15, %ymm4
	vandpd	%ymm2, %ymm4, %ymm2
	vcmpltpd	%ymm1, %ymm15, %ymm4
	vandpd	%ymm1, %ymm4, %ymm1
	vcmpltpd	%ymm3, %ymm15, %ymm4
	vroundpd	$9, %ymm2, %ymm2
	vroundpd	$9, %ymm0, %ymm0
	vcvttpd2dq	%ymm0, %xmm0
	vcvttpd2dq	%ymm2, %xmm2
	vandpd	%ymm3, %ymm4, %ymm3
	vinsertf128	$1, %xmm2, %ymm0, %ymm0
	vroundpd	$9, %ymm3, %ymm2
	vmovupd	80(%rsp), %ymm3
	vroundpd	$9, %ymm1, %ymm1
	vcvttpd2dq	%ymm1, %xmm1
	vcvttpd2dq	%ymm2, %xmm2
	vinsertf128	$1, %xmm2, %ymm1, %ymm1
	vpblendw	$170, %ymm15, %ymm1, %ymm1
	vpblendw	$170, %ymm15, %ymm0, %ymm0
	vpackusdw	%ymm1, %ymm0, %ymm0
	vpermq	$216, %ymm0, %ymm0
	vmovdqu	%ymm0, (%r8,%r11)
	addq	$32, %r11
	cmpq	%r11, %r10
	jne	.LBB0_6
	cmpq	%rcx, %rsi
	vmovupd	48(%rsp), %ymm12
	je	.LBB0_17
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%rcx, %r10
	addq	$12, %r9
	movq	%r9, %rcx
	andq	%rsi, %rcx
	vbroadcastss	-80(%rsp), %xmm0
	vpermpd	$85, %ymm12, %ymm1
	vmovupd	%ymm1, -48(%rsp)
	vpbroadcastq	-64(%rsp), %ymm1
	vmovdqu	%ymm1, 16(%rsp)
	vbroadcastss	-96(%rsp), %xmm3
	vbroadcastss	-112(%rsp), %xmm4
	vbroadcastsd	-128(%rsp), %ymm5
	vbroadcastsd	.LCPI0_1(%rip), %ymm7
	vxorpd	%xmm8, %xmm8, %xmm8
	vmovdqa	.LCPI0_2(%rip), %xmm9
	.p2align	4
.LBB0_10:
	vpmovzxwd	(%rdi,%r10,2), %xmm10
	vcvtdq2pd	%xmm10, %ymm13
	vpmovzxwd	(%rdx,%r10,2), %xmm10
	vcvtdq2pd	%xmm10, %ymm14
	vpmovzxwd	(%r8,%r10,2), %xmm10
	vcvtdq2pd	%xmm10, %ymm12
	vmulpd	80(%rsp), %ymm13, %ymm10
	vcvtpd2ps	%ymm10, %xmm10
	vcvtps2pd	%xmm10, %ymm10
	vsubpd	%ymm13, %ymm10, %ymm10
	vcvtpd2ps	%ymm10, %xmm10
	vmulps	%xmm0, %xmm10, %xmm10
	vcvtps2pd	%xmm10, %ymm10
	vaddpd	%ymm10, %ymm13, %ymm10
	vcvtpd2ps	%ymm10, %xmm11
	vcvtps2pd	%xmm11, %ymm15
	vmulpd	-48(%rsp), %ymm14, %ymm10
	vcvtpd2ps	%ymm10, %xmm10
	vcvtps2pd	%xmm10, %ymm10
	vsubpd	%ymm14, %ymm10, %ymm10
	vcvtpd2ps	%ymm10, %xmm10
	vmulps	%xmm0, %xmm10, %xmm10
	vcvtps2pd	%xmm10, %ymm10
	vaddpd	%ymm10, %ymm14, %ymm10
	vcvtpd2ps	%ymm10, %xmm10
	vcvtps2pd	%xmm10, %ymm1
	vcmpltps	%xmm10, %xmm11, %xmm2
	vpmovsxdq	%xmm2, %ymm2
	vblendvpd	%ymm2, %ymm1, %ymm15, %ymm2
	vcmpltps	%xmm11, %xmm10, %xmm6
	vpmovsxdq	%xmm6, %ymm6
	vblendvpd	%ymm6, %ymm1, %ymm15, %ymm1
	vmulpd	16(%rsp), %ymm12, %ymm6
	vcvtpd2ps	%ymm6, %xmm6
	vcvtps2pd	%xmm6, %ymm6
	vsubpd	%ymm12, %ymm6, %ymm6
	vcvtpd2ps	%ymm6, %xmm6
	vmaxpd	%ymm13, %ymm14, %ymm15
	vminpd	%ymm13, %ymm14, %ymm14
	vmulps	%xmm6, %xmm0, %xmm6
	vcvtps2pd	%xmm6, %ymm6
	vaddpd	%ymm6, %ymm12, %ymm6
	vcvtpd2ps	%ymm6, %xmm13
	vmaxpd	%ymm15, %ymm12, %ymm6
	vminpd	%ymm14, %ymm12, %ymm12
	vaddpd	%ymm6, %ymm12, %ymm6
	vcvtps2pd	%xmm13, %ymm12
	vmaxpd	%ymm2, %ymm12, %ymm2
	vminpd	%ymm1, %ymm12, %ymm1
	vcvtpd2ps	%ymm6, %xmm6
	vaddpd	%ymm1, %ymm2, %ymm1
	vbroadcastss	.LCPI0_0(%rip), %xmm12
	vaddps	%xmm6, %xmm12, %xmm2
	vcvtpd2ps	%ymm1, %xmm1
	vaddps	%xmm1, %xmm12, %xmm1
	vdivps	%xmm1, %xmm2, %xmm1
	vmulps	%xmm1, %xmm11, %xmm2
	vsubps	%xmm11, %xmm2, %xmm2
	vmulps	%xmm2, %xmm3, %xmm2
	vaddps	%xmm2, %xmm11, %xmm2
	vcvtps2pd	%xmm2, %ymm6
	vcmpltps	%xmm4, %xmm2, %xmm2
	vpmovsxdq	%xmm2, %ymm2
	vblendvpd	%ymm2, %ymm6, %ymm5, %ymm2
	vminpd	%ymm7, %ymm2, %ymm2
	vmaxpd	%ymm8, %ymm2, %ymm2
	vroundpd	$9, %ymm2, %ymm2
	vcvttpd2dq	%ymm2, %xmm2
	vpshufb	%xmm9, %xmm2, %xmm2
	vmovq	%xmm2, (%rdi,%r10,2)
	vmulps	%xmm1, %xmm10, %xmm2
	vsubps	%xmm10, %xmm2, %xmm2
	vmulps	%xmm2, %xmm3, %xmm2
	vaddps	%xmm2, %xmm10, %xmm2
	vcvtps2pd	%xmm2, %ymm6
	vcmpltps	%xmm4, %xmm2, %xmm2
	vpmovsxdq	%xmm2, %ymm2
	vblendvpd	%ymm2, %ymm6, %ymm5, %ymm2
	vminpd	%ymm7, %ymm2, %ymm2
	vmaxpd	%ymm8, %ymm2, %ymm2
	vroundpd	$9, %ymm2, %ymm2
	vcvttpd2dq	%ymm2, %xmm2
	vpshufb	%xmm9, %xmm2, %xmm2
	vmovq	%xmm2, (%rdx,%r10,2)
	vmulps	%xmm1, %xmm13, %xmm1
	vsubps	%xmm13, %xmm1, %xmm1
	vmulps	%xmm1, %xmm3, %xmm1
	vaddps	%xmm1, %xmm13, %xmm1
	vcvtps2pd	%xmm1, %ymm2
	vcmpltps	%xmm4, %xmm1, %xmm1
	vpmovsxdq	%xmm1, %ymm1
	vblendvpd	%ymm1, %ymm2, %ymm5, %ymm1
	vminpd	%ymm7, %ymm1, %ymm1
	vmaxpd	%ymm8, %ymm1, %ymm1
	vroundpd	$9, %ymm1, %ymm1
	vcvttpd2dq	%ymm1, %xmm1
	vpshufb	%xmm9, %xmm1, %xmm1
	vmovq	%xmm1, (%r8,%r10,2)
	addq	$4, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_10
	cmpq	%rcx, %rsi
	vmovupd	48(%rsp), %ymm12
	jne	.LBB0_12
.LBB0_17:
	addq	$760, %rsp
.LBB0_18:
	vzeroupper
	retq
.LBB0_12:
	vbroadcastss	-80(%rsp), %xmm0
	vbroadcastss	-96(%rsp), %xmm1
	vbroadcastss	-112(%rsp), %xmm2
	vmovddup	-128(%rsp), %xmm3
	vbroadcastss	.LCPI0_0(%rip), %xmm4
	vmovddup	.LCPI0_1(%rip), %xmm5
	vxorpd	%xmm6, %xmm6, %xmm6
	vmovsd	.LCPI0_1(%rip), %xmm7
	vxorpd	%xmm8, %xmm8, %xmm8
	jmp	.LBB0_13
	.p2align	4
.LBB0_15:
	vmovaps	-128(%rsp), %xmm9
.LBB0_16:
	vminsd	%xmm7, %xmm9, %xmm9
	vmaxsd	%xmm8, %xmm9, %xmm9
	vroundsd	$9, %xmm9, %xmm9, %xmm9
	vcvttsd2si	%xmm9, %r9d
	movw	%r9w, (%r8,%rcx,2)
	incq	%rcx
	cmpq	%rcx, %rsi
	vmovupd	48(%rsp), %ymm12
	je	.LBB0_17
.LBB0_13:
	movzwl	(%r8,%rcx,2), %r9d
	vxorps	%xmm15, %xmm15, %xmm15
	vcvtsi2sd	%r9d, %xmm15, %xmm9
	movzwl	(%rdi,%rcx,2), %r9d
	vmovd	%r9d, %xmm10
	vpinsrw	$2, (%rdx,%rcx,2), %xmm10, %xmm10
	vcvtdq2pd	%xmm10, %xmm11
	vmulpd	%xmm11, %xmm12, %xmm10
	vcvtpd2ps	%xmm10, %xmm10
	vcvtps2pd	%xmm10, %xmm10
	vsubpd	%xmm11, %xmm10, %xmm10
	vcvtpd2ps	%xmm10, %xmm10
	vmulps	%xmm0, %xmm10, %xmm10
	vcvtps2pd	%xmm10, %xmm10
	vaddpd	%xmm10, %xmm11, %xmm10
	vcvtpd2ps	%xmm10, %xmm10
	vcvtss2sd	%xmm10, %xmm10, %xmm12
	vshufps	$225, %xmm10, %xmm10, %xmm13
	vmovshdup	%xmm10, %xmm14
	vcvtss2sd	%xmm14, %xmm14, %xmm14
	vshufpd	$1, %xmm11, %xmm11, %xmm15
	vcmpltpd	%xmm11, %xmm15, %xmm15
	vcmpltps	%xmm10, %xmm13, %xmm13
	vshufpd	$1, %xmm14, %xmm11, %xmm14
	vunpcklpd	%xmm12, %xmm11, %xmm11
	vshufps	$94, %xmm13, %xmm15, %xmm12
	vblendvpd	%xmm12, %xmm14, %xmm11, %xmm12
	vshufps	$4, %xmm13, %xmm15, %xmm13
	vblendvpd	%xmm13, %xmm14, %xmm11, %xmm13
	vmulsd	-64(%rsp), %xmm9, %xmm11
	vcvtsd2ss	%xmm11, %xmm11, %xmm11
	vcvtss2sd	%xmm11, %xmm11, %xmm11
	vsubsd	%xmm9, %xmm11, %xmm11
	vcvtsd2ss	%xmm11, %xmm11, %xmm11
	vmulss	-80(%rsp), %xmm11, %xmm11
	vcvtss2sd	%xmm11, %xmm11, %xmm11
	vaddsd	%xmm11, %xmm9, %xmm11
	vcvtsd2ss	%xmm11, %xmm11, %xmm11
	vcvtss2sd	%xmm11, %xmm11, %xmm14
	vunpcklpd	%xmm14, %xmm9, %xmm9
	vmaxpd	%xmm12, %xmm9, %xmm12
	vminpd	%xmm13, %xmm9, %xmm9
	vaddpd	%xmm9, %xmm12, %xmm9
	vcvtpd2ps	%xmm9, %xmm9
	vaddps	%xmm4, %xmm9, %xmm9
	vmovshdup	%xmm9, %xmm12
	vdivps	%xmm12, %xmm9, %xmm9
	vbroadcastss	%xmm9, %xmm12
	vmulps	%xmm10, %xmm12, %xmm12
	vsubps	%xmm10, %xmm12, %xmm12
	vmulps	%xmm1, %xmm12, %xmm12
	vaddps	%xmm10, %xmm12, %xmm10
	vcvtps2pd	%xmm10, %xmm12
	vcmpltps	%xmm2, %xmm10, %xmm10
	vshufps	$80, %xmm10, %xmm10, %xmm10
	vblendvpd	%xmm10, %xmm12, %xmm3, %xmm10
	vminpd	%xmm5, %xmm10, %xmm10
	vroundsd	$9, %xmm10, %xmm10, %xmm12
	vcvttsd2si	%xmm12, %r9d
	vshufpd	$1, %xmm10, %xmm10, %xmm12
	vroundsd	$9, %xmm12, %xmm12, %xmm12
	vcvttsd2si	%xmm12, %r10d
	vcmpltpd	%xmm10, %xmm6, %xmm10
	vmovmskpd	%xmm10, %r11d
	testb	$1, %r11b
	cmovel	%eax, %r9d
	vmulss	%xmm11, %xmm9, %xmm9
	vsubss	%xmm11, %xmm9, %xmm9
	vmulss	-96(%rsp), %xmm9, %xmm9
	vaddss	%xmm11, %xmm9, %xmm9
	testb	$2, %r11b
	cmovel	%eax, %r10d
	movw	%r9w, (%rdi,%rcx,2)
	movw	%r10w, (%rdx,%rcx,2)
	vmovaps	-112(%rsp), %xmm10
	vucomiss	%xmm9, %xmm10
	jbe	.LBB0_15
	vcvtss2sd	%xmm9, %xmm9, %xmm9
	jmp	.LBB0_16
.Lfunc_end0:
	.size	ouro_coltemp16_avx2, .Lfunc_end0-ouro_coltemp16_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
