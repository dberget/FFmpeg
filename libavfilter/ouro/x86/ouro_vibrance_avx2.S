/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_0:
	.quad	0x3f70101020000000
.LCPI0_3:
	.quad	0x406fe00000000000
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_1:
	.long	0x3f800000
.LCPI0_2:
	.long	0x437f0000
.LCPI0_4:
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_5:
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
.LCPI0_6:
	.quad	0x3f70101020000000
	.quad	0x3f70101020000000
.LCPI0_7:
	.quad	0x406fe00000000000
	.quad	0x406fe00000000000
.LCPI0_8:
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
	.globl	ouro_vibrance_avx2
	.p2align	4
	.type	ouro_vibrance_avx2,@function
ouro_vibrance_avx2:
	testq	%rsi, %rsi
	je	.LBB0_19
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	subq	$424, %rsp
	movq	512(%rsp), %rax
	movq	496(%rsp), %rcx
	movq	480(%rsp), %r9
	movq	464(%rsp), %r10
	vmovsd	(%r10), %xmm0
	vmovaps	%xmm0, -48(%rsp)
	vmovss	8(%r10), %xmm0
	vmovaps	%xmm0, -64(%rsp)
	vmovss	20(%r10), %xmm0
	vmovaps	%xmm0, -80(%rsp)
	vmovsd	12(%r10), %xmm0
	vmovaps	%xmm0, -96(%rsp)
	vmovsd	24(%r10), %xmm0
	vmovaps	%xmm0, -112(%rsp)
	vmovd	32(%r10), %xmm0
	vmovdqa	%xmm0, -128(%rsp)
	xorl	%r10d, %r10d
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%r11d, %r11d
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %rbx
	cmpq	$16, %rsi
	jae	.LBB0_5
	xorl	%r11d, %r11d
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %r11
	andq	%rbx, %r11
	vbroadcastss	-64(%rsp), %ymm0
	vmovups	%ymm0, -32(%rsp)
	vmovaps	-48(%rsp), %xmm0
	vbroadcastss	%xmm0, %ymm1
	vmovups	%ymm1, 384(%rsp)
	vmovshdup	%xmm0, %xmm0
	vbroadcastss	%xmm0, %ymm0
	vmovups	%ymm0, 352(%rsp)
	vmovaps	-112(%rsp), %xmm0
	vbroadcastss	%xmm0, %ymm1
	vmovups	%ymm1, 320(%rsp)
	vmovaps	-96(%rsp), %xmm1
	vbroadcastss	%xmm1, %ymm2
	vmovups	%ymm2, 288(%rsp)
	vmovshdup	%xmm0, %xmm0
	vbroadcastss	%xmm0, %ymm0
	vmovups	%ymm0, 256(%rsp)
	vmovshdup	%xmm1, %xmm0
	vbroadcastss	%xmm0, %ymm0
	vmovups	%ymm0, 224(%rsp)
	vbroadcastss	-128(%rsp), %ymm0
	vmovups	%ymm0, 192(%rsp)
	vbroadcastss	-80(%rsp), %ymm0
	vmovups	%ymm0, 160(%rsp)
	xorl	%r14d, %r14d
	vpbroadcastd	.LCPI0_4(%rip), %ymm0
	vmovdqu	%ymm0, 128(%rsp)
	.p2align	4
.LBB0_6:
	vpmovzxbd	8(%rdi,%r14), %ymm1
	vpmovzxbd	(%rdi,%r14), %ymm2
	vcvtdq2pd	%xmm2, %ymm4
	vextracti128	$1, %ymm2, %xmm2
	vcvtdq2pd	%xmm2, %ymm2
	vcvtdq2pd	%xmm1, %ymm6
	vextracti128	$1, %ymm1, %xmm1
	vcvtdq2pd	%xmm1, %ymm1
	vbroadcastsd	.LCPI0_0(%rip), %ymm10
	vmulpd	%ymm1, %ymm10, %ymm1
	vmulpd	%ymm6, %ymm10, %ymm7
	vmulpd	%ymm2, %ymm10, %ymm6
	vmulpd	%ymm4, %ymm10, %ymm2
	vcvtpd2ps	%ymm2, %xmm2
	vcvtpd2ps	%ymm6, %xmm6
	vcvtpd2ps	%ymm7, %xmm4
	vcvtpd2ps	%ymm1, %xmm12
	vcvtps2pd	%xmm4, %ymm0
	vmovups	%ymm0, 32(%rsp)
	vcvtps2pd	%xmm12, %ymm8
	vcvtps2pd	%xmm2, %ymm9
	vcvtps2pd	%xmm6, %ymm7
	vpmovzxbd	8(%r8,%r14), %ymm1
	vpmovzxbd	(%r8,%r14), %ymm13
	vcvtdq2pd	%xmm13, %ymm14
	vinsertf128	$1, %xmm6, %ymm2, %ymm11
	vextracti128	$1, %ymm13, %xmm2
	vcvtdq2pd	%xmm2, %ymm2
	vinsertf128	$1, %xmm12, %ymm4, %ymm12
	vcvtdq2pd	%xmm1, %ymm4
	vextracti128	$1, %ymm1, %xmm1
	vcvtdq2pd	%xmm1, %ymm1
	vmulpd	%ymm1, %ymm10, %ymm1
	vmulpd	%ymm4, %ymm10, %ymm4
	vmulpd	%ymm2, %ymm10, %ymm2
	vmulpd	%ymm10, %ymm14, %ymm6
	vcvtpd2ps	%ymm6, %xmm15
	vcvtpd2ps	%ymm2, %xmm2
	vcvtpd2ps	%ymm4, %xmm13
	vinsertf128	$1, %xmm2, %ymm15, %ymm4
	vcvtpd2ps	%ymm1, %xmm1
	vinsertf128	$1, %xmm1, %ymm13, %ymm6
	vcvtps2pd	%xmm1, %ymm14
	vcvtps2pd	%xmm15, %ymm1
	vcvtps2pd	%xmm2, %ymm15
	vcmpltps	%ymm11, %ymm4, %ymm5
	vextractf128	$1, %ymm5, %xmm2
	vpmovsxdq	%xmm2, %ymm2
	vblendvpd	%ymm2, %ymm7, %ymm15, %ymm2
	vcmpltps	%ymm4, %ymm11, %ymm0
	vmovups	%ymm4, 96(%rsp)
	vextractf128	$1, %ymm0, %xmm3
	vpmovsxdq	%xmm3, %ymm3
	vblendvpd	%ymm3, %ymm7, %ymm15, %ymm3
	vmovupd	%ymm3, (%rsp)
	vcmpltps	%ymm12, %ymm6, %ymm3
	vextractf128	$1, %ymm3, %xmm15
	vpmovsxdq	%xmm15, %ymm15
	vpmovsxdq	%xmm5, %ymm5
	vblendvpd	%ymm5, %ymm9, %ymm1, %ymm5
	vblendvpd	%ymm15, %ymm8, %ymm14, %ymm15
	vpmovsxdq	%xmm0, %ymm0
	vblendvpd	%ymm0, %ymm9, %ymm1, %ymm1
	vcmpltps	%ymm6, %ymm12, %ymm0
	vmovups	%ymm6, 64(%rsp)
	vextractf128	$1, %ymm0, %xmm9
	vpmovsxdq	%xmm9, %ymm9
	vblendvpd	%ymm9, %ymm8, %ymm14, %ymm8
	vpmovzxbd	8(%rdx,%r14), %ymm9
	vpmovzxbd	(%rdx,%r14), %ymm14
	vcvtps2pd	%xmm13, %ymm13
	vpmovsxdq	%xmm3, %ymm3
	vmovupd	32(%rsp), %ymm7
	vblendvpd	%ymm3, %ymm7, %ymm13, %ymm3
	vpmovsxdq	%xmm0, %ymm0
	vblendvpd	%ymm0, %ymm7, %ymm13, %ymm0
	vcvtdq2pd	%xmm9, %ymm7
	vmulpd	%ymm7, %ymm10, %ymm7
	vcvtpd2ps	%ymm7, %xmm7
	vcvtps2pd	%xmm7, %ymm13
	vmaxpd	%ymm3, %ymm13, %ymm3
	vminpd	%ymm0, %ymm13, %ymm0
	vextracti128	$1, %ymm9, %xmm9
	vcvtdq2pd	%xmm9, %ymm9
	vsubpd	%ymm0, %ymm3, %ymm0
	vmulpd	%ymm10, %ymm9, %ymm3
	vcvtpd2ps	%ymm3, %xmm3
	vinsertf128	$1, %xmm3, %ymm7, %ymm13
	vcvtps2pd	%xmm3, %ymm3
	vmaxpd	%ymm15, %ymm3, %ymm7
	vminpd	%ymm8, %ymm3, %ymm3
	vcvtdq2pd	%xmm14, %ymm8
	vextracti128	$1, %ymm14, %xmm9
	vcvtdq2pd	%xmm9, %ymm9
	vmulpd	%ymm10, %ymm9, %ymm9
	vmulpd	%ymm10, %ymm8, %ymm8
	vcvtpd2ps	%ymm8, %xmm8
	vcvtpd2ps	%ymm9, %xmm9
	vsubpd	%ymm3, %ymm7, %ymm3
	vcvtps2pd	%xmm8, %ymm7
	vmaxpd	%ymm5, %ymm7, %ymm5
	vminpd	%ymm1, %ymm7, %ymm1
	vinsertf128	$1, %xmm9, %ymm8, %ymm14
	vcvtps2pd	%xmm9, %ymm7
	vmaxpd	%ymm2, %ymm7, %ymm2
	vsubpd	%ymm1, %ymm5, %ymm1
	vminpd	(%rsp), %ymm7, %ymm5
	vsubpd	%ymm5, %ymm2, %ymm2
	vcvtpd2ps	%ymm0, %xmm0
	vcvtpd2ps	%ymm3, %xmm3
	vcvtpd2ps	%ymm1, %xmm1
	vcvtpd2ps	%ymm2, %xmm2
	vinsertf128	$1, %xmm3, %ymm0, %ymm10
	vinsertf128	$1, %xmm2, %ymm1, %ymm7
	vmovups	-32(%rsp), %ymm1
	vmulps	%ymm4, %ymm1, %ymm0
	vmulps	%ymm6, %ymm1, %ymm1
	vmovups	384(%rsp), %ymm3
	vmulps	%ymm3, %ymm11, %ymm2
	vaddps	%ymm0, %ymm2, %ymm0
	vmulps	%ymm3, %ymm12, %ymm2
	vaddps	%ymm1, %ymm2, %ymm1
	vmovups	352(%rsp), %ymm3
	vmulps	%ymm3, %ymm13, %ymm2
	vaddps	%ymm1, %ymm2, %ymm8
	vmulps	%ymm3, %ymm14, %ymm1
	vaddps	%ymm0, %ymm1, %ymm9
	vmovups	320(%rsp), %ymm1
	vmulps	%ymm7, %ymm1, %ymm0
	vmulps	%ymm1, %ymm10, %ymm1
	vbroadcastss	.LCPI0_1(%rip), %ymm4
	vaddps	%ymm4, %ymm1, %ymm1
	vaddps	%ymm4, %ymm0, %ymm0
	vmovups	288(%rsp), %ymm2
	vmulps	%ymm0, %ymm2, %ymm0
	vmulps	%ymm1, %ymm2, %ymm1
	vaddps	%ymm4, %ymm1, %ymm1
	vaddps	%ymm4, %ymm0, %ymm0
	vsubps	%ymm8, %ymm12, %ymm2
	vmulps	%ymm1, %ymm2, %ymm1
	vsubps	%ymm9, %ymm11, %ymm2
	vmulps	%ymm0, %ymm2, %ymm0
	vaddps	%ymm1, %ymm8, %ymm1
	vaddps	%ymm0, %ymm9, %ymm0
	vbroadcastss	.LCPI0_2(%rip), %ymm11
	vmulps	%ymm1, %ymm11, %ymm1
	vextractf128	$1, %ymm1, %xmm2
	vcvtps2pd	%xmm2, %ymm2
	vcvtps2pd	%xmm1, %ymm1
	vmulps	%ymm0, %ymm11, %ymm0
	vextractf128	$1, %ymm0, %xmm3
	vcvtps2pd	%xmm3, %ymm3
	vcvtps2pd	%xmm0, %ymm0
	vbroadcastsd	.LCPI0_3(%rip), %ymm12
	vminpd	%ymm12, %ymm0, %ymm0
	vminpd	%ymm12, %ymm3, %ymm3
	vminpd	%ymm12, %ymm1, %ymm1
	vminpd	%ymm12, %ymm2, %ymm2
	vxorpd	%xmm15, %xmm15, %xmm15
	vcmpltpd	%ymm0, %ymm15, %ymm5
	vandpd	%ymm0, %ymm5, %ymm0
	vcmpltpd	%ymm3, %ymm15, %ymm5
	vandpd	%ymm3, %ymm5, %ymm3
	vcmpltpd	%ymm1, %ymm15, %ymm5
	vandpd	%ymm1, %ymm5, %ymm1
	vcmpltpd	%ymm2, %ymm15, %ymm5
	vroundpd	$9, %ymm3, %ymm3
	vroundpd	$9, %ymm0, %ymm0
	vcvttpd2dq	%ymm0, %xmm0
	vcvttpd2dq	%ymm3, %xmm3
	vandpd	%ymm2, %ymm5, %ymm2
	vinsertf128	$1, %xmm3, %ymm0, %ymm0
	vroundpd	$9, %ymm2, %ymm2
	vroundpd	$9, %ymm1, %ymm1
	vcvttpd2dq	%ymm1, %xmm1
	vcvttpd2dq	%ymm2, %xmm2
	vinsertf128	$1, %xmm2, %ymm1, %ymm1
	vmovups	256(%rsp), %ymm3
	vmulps	%ymm7, %ymm3, %ymm2
	vmovupd	128(%rsp), %ymm6
	vandpd	%ymm6, %ymm1, %ymm1
	vandpd	%ymm6, %ymm0, %ymm0
	vpackusdw	%ymm1, %ymm0, %ymm0
	vextracti128	$1, %ymm0, %xmm1
	vpackuswb	%xmm1, %xmm0, %xmm0
	vmulps	%ymm3, %ymm10, %ymm1
	vaddps	%ymm4, %ymm1, %ymm1
	vaddps	%ymm4, %ymm2, %ymm2
	vmovups	224(%rsp), %ymm3
	vmulps	%ymm2, %ymm3, %ymm2
	vmulps	%ymm1, %ymm3, %ymm1
	vaddps	%ymm4, %ymm1, %ymm1
	vaddps	%ymm4, %ymm2, %ymm2
	vpshufd	$216, %xmm0, %xmm0
	vmovdqu	%xmm0, (%r9,%r14)
	vsubps	%ymm8, %ymm13, %ymm0
	vmulps	%ymm1, %ymm0, %ymm0
	vsubps	%ymm9, %ymm14, %ymm1
	vmulps	%ymm2, %ymm1, %ymm1
	vaddps	%ymm0, %ymm8, %ymm0
	vaddps	%ymm1, %ymm9, %ymm1
	vmulps	%ymm0, %ymm11, %ymm0
	vextractf128	$1, %ymm0, %xmm2
	vcvtps2pd	%xmm2, %ymm2
	vcvtps2pd	%xmm0, %ymm0
	vmulps	%ymm1, %ymm11, %ymm1
	vextractf128	$1, %ymm1, %xmm3
	vcvtps2pd	%xmm3, %ymm3
	vcvtps2pd	%xmm1, %ymm1
	vminpd	%ymm12, %ymm1, %ymm1
	vminpd	%ymm12, %ymm3, %ymm3
	vminpd	%ymm12, %ymm0, %ymm0
	vminpd	%ymm12, %ymm2, %ymm2
	vcmpltpd	%ymm1, %ymm15, %ymm5
	vandpd	%ymm1, %ymm5, %ymm1
	vcmpltpd	%ymm3, %ymm15, %ymm5
	vandpd	%ymm3, %ymm5, %ymm3
	vcmpltpd	%ymm0, %ymm15, %ymm5
	vandpd	%ymm0, %ymm5, %ymm0
	vcmpltpd	%ymm2, %ymm15, %ymm5
	vandpd	%ymm2, %ymm5, %ymm2
	vroundpd	$9, %ymm3, %ymm3
	vroundpd	$9, %ymm1, %ymm1
	vcvttpd2dq	%ymm1, %xmm1
	vcvttpd2dq	%ymm3, %xmm3
	vinsertf128	$1, %xmm3, %ymm1, %ymm1
	vroundpd	$9, %ymm0, %ymm0
	vcvttpd2dq	%ymm0, %xmm0
	vroundpd	$9, %ymm2, %ymm2
	vcvttpd2dq	%ymm2, %xmm2
	vinsertf128	$1, %xmm2, %ymm0, %ymm0
	vandpd	%ymm6, %ymm0, %ymm0
	vandpd	%ymm6, %ymm1, %ymm1
	vpackusdw	%ymm0, %ymm1, %ymm0
	vextracti128	$1, %ymm0, %xmm1
	vpackuswb	%xmm1, %xmm0, %xmm0
	vmovups	192(%rsp), %ymm3
	vmulps	%ymm3, %ymm10, %ymm1
	vaddps	%ymm4, %ymm1, %ymm1
	vmovups	160(%rsp), %ymm5
	vmulps	%ymm1, %ymm5, %ymm1
	vaddps	%ymm4, %ymm1, %ymm1
	vmovups	64(%rsp), %ymm2
	vsubps	%ymm8, %ymm2, %ymm2
	vmulps	%ymm1, %ymm2, %ymm1
	vmulps	%ymm7, %ymm3, %ymm2
	vaddps	%ymm4, %ymm2, %ymm2
	vmulps	%ymm2, %ymm5, %ymm2
	vaddps	%ymm4, %ymm2, %ymm2
	vmovups	96(%rsp), %ymm3
	vsubps	%ymm9, %ymm3, %ymm3
	vmulps	%ymm2, %ymm3, %ymm2
	vpshufd	$216, %xmm0, %xmm0
	vaddps	%ymm1, %ymm8, %ymm1
	vaddps	%ymm2, %ymm9, %ymm2
	vmulps	%ymm1, %ymm11, %ymm1
	vextractf128	$1, %ymm1, %xmm3
	vcvtps2pd	%xmm3, %ymm3
	vmulps	%ymm2, %ymm11, %ymm2
	vcvtps2pd	%xmm1, %ymm1
	vextractf128	$1, %ymm2, %xmm4
	vcvtps2pd	%xmm4, %ymm4
	vcvtps2pd	%xmm2, %ymm2
	vmovdqu	%xmm0, (%rcx,%r14)
	vminpd	%ymm12, %ymm2, %ymm0
	vminpd	%ymm12, %ymm4, %ymm2
	vminpd	%ymm12, %ymm1, %ymm1
	vminpd	%ymm12, %ymm3, %ymm3
	vcmpltpd	%ymm0, %ymm15, %ymm4
	vandpd	%ymm0, %ymm4, %ymm0
	vcmpltpd	%ymm2, %ymm15, %ymm4
	vandpd	%ymm2, %ymm4, %ymm2
	vcmpltpd	%ymm1, %ymm15, %ymm4
	vandpd	%ymm1, %ymm4, %ymm1
	vcmpltpd	%ymm3, %ymm15, %ymm4
	vandpd	%ymm3, %ymm4, %ymm3
	vroundpd	$9, %ymm0, %ymm0
	vcvttpd2dq	%ymm0, %xmm0
	vroundpd	$9, %ymm2, %ymm2
	vcvttpd2dq	%ymm2, %xmm2
	vinsertf128	$1, %xmm2, %ymm0, %ymm0
	vroundpd	$9, %ymm3, %ymm2
	vroundpd	$9, %ymm1, %ymm1
	vcvttpd2dq	%ymm1, %xmm1
	vcvttpd2dq	%ymm2, %xmm2
	vinsertf128	$1, %xmm2, %ymm1, %ymm1
	vandpd	%ymm6, %ymm1, %ymm1
	vandpd	%ymm6, %ymm0, %ymm0
	vpackusdw	%ymm1, %ymm0, %ymm0
	vextracti128	$1, %ymm0, %xmm1
	vpackuswb	%xmm1, %xmm0, %xmm0
	vpshufd	$216, %xmm0, %xmm0
	vmovdqu	%xmm0, (%rax,%r14)
	addq	$16, %r14
	cmpq	%r14, %r11
	jne	.LBB0_6
	cmpq	%r11, %rsi
	je	.LBB0_18
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%r11, %r14
	addq	$12, %rbx
	movq	%rbx, %r11
	andq	%rsi, %r11
	vbroadcastss	-64(%rsp), %xmm0
	vmovaps	%xmm0, 96(%rsp)
	vmovaps	-48(%rsp), %xmm0
	vbroadcastss	%xmm0, %xmm1
	vmovaps	%xmm1, 64(%rsp)
	vshufps	$85, %xmm0, %xmm0, %xmm0
	vmovaps	%xmm0, 32(%rsp)
	vmovaps	-112(%rsp), %xmm1
	vbroadcastss	%xmm1, %xmm0
	vmovaps	%xmm0, (%rsp)
	vmovaps	-96(%rsp), %xmm0
	vbroadcastss	%xmm0, %xmm2
	vmovaps	%xmm2, -32(%rsp)
	vshufps	$85, %xmm1, %xmm1, %xmm5
	vshufps	$85, %xmm0, %xmm0, %xmm6
	vbroadcastss	-128(%rsp), %xmm7
	vbroadcastss	-80(%rsp), %xmm8
	vbroadcastsd	.LCPI0_0(%rip), %ymm9
	vbroadcastss	.LCPI0_1(%rip), %xmm10
	vbroadcastss	.LCPI0_2(%rip), %xmm11
	vbroadcastsd	.LCPI0_3(%rip), %ymm12
	vxorpd	%xmm13, %xmm13, %xmm13
	vmovd	.LCPI0_8(%rip), %xmm14
	.p2align	4
.LBB0_10:
	vpmovzxbd	(%rdi,%r14), %xmm0
	vcvtdq2pd	%xmm0, %ymm0
	vmulpd	%ymm0, %ymm9, %ymm0
	vcvtpd2ps	%ymm0, %xmm0
	vcvtps2pd	%xmm0, %ymm1
	vpmovzxbd	(%r8,%r14), %xmm2
	vcvtdq2pd	%xmm2, %ymm2
	vmulpd	%ymm2, %ymm9, %ymm2
	vcvtpd2ps	%ymm2, %xmm15
	vcvtps2pd	%xmm15, %ymm2
	vcmpltps	%xmm0, %xmm15, %xmm3
	vpmovsxdq	%xmm3, %ymm3
	vblendvpd	%ymm3, %ymm1, %ymm2, %ymm4
	vcmpltps	%xmm15, %xmm0, %xmm3
	vpmovsxdq	%xmm3, %ymm3
	vblendvpd	%ymm3, %ymm1, %ymm2, %ymm1
	vpmovzxbd	(%rdx,%r14), %xmm2
	vcvtdq2pd	%xmm2, %ymm2
	vmulpd	%ymm2, %ymm9, %ymm2
	vcvtpd2ps	%ymm2, %xmm3
	vcvtps2pd	%xmm3, %ymm2
	vmaxpd	%ymm4, %ymm2, %ymm4
	vminpd	%ymm1, %ymm2, %ymm1
	vsubpd	%ymm1, %ymm4, %ymm1
	vcvtpd2ps	%ymm1, %xmm2
	vmulps	96(%rsp), %xmm15, %xmm1
	vmulps	64(%rsp), %xmm0, %xmm4
	vaddps	%xmm1, %xmm4, %xmm1
	vmulps	32(%rsp), %xmm3, %xmm4
	vaddps	%xmm1, %xmm4, %xmm1
	vmulps	(%rsp), %xmm2, %xmm4
	vaddps	%xmm4, %xmm10, %xmm4
	vmulps	-32(%rsp), %xmm4, %xmm4
	vaddps	%xmm4, %xmm10, %xmm4
	vsubps	%xmm1, %xmm0, %xmm0
	vmulps	%xmm4, %xmm0, %xmm0
	vaddps	%xmm0, %xmm1, %xmm0
	vmulps	%xmm0, %xmm11, %xmm0
	vcvtps2pd	%xmm0, %ymm0
	vminpd	%ymm12, %ymm0, %ymm0
	vmaxpd	%ymm13, %ymm0, %ymm0
	vroundpd	$9, %ymm0, %ymm0
	vcvttpd2dq	%ymm0, %xmm0
	vpshufb	%xmm14, %xmm0, %xmm0
	vmovd	%xmm0, (%r9,%r14)
	vmulps	%xmm2, %xmm5, %xmm0
	vaddps	%xmm0, %xmm10, %xmm0
	vmulps	%xmm0, %xmm6, %xmm0
	vaddps	%xmm0, %xmm10, %xmm0
	vsubps	%xmm1, %xmm3, %xmm3
	vmulps	%xmm0, %xmm3, %xmm0
	vaddps	%xmm0, %xmm1, %xmm0
	vmulps	%xmm0, %xmm11, %xmm0
	vcvtps2pd	%xmm0, %ymm0
	vminpd	%ymm12, %ymm0, %ymm0
	vmaxpd	%ymm13, %ymm0, %ymm0
	vroundpd	$9, %ymm0, %ymm0
	vcvttpd2dq	%ymm0, %xmm0
	vpshufb	%xmm14, %xmm0, %xmm0
	vmovd	%xmm0, (%rcx,%r14)
	vmulps	%xmm2, %xmm7, %xmm0
	vaddps	%xmm0, %xmm10, %xmm0
	vmulps	%xmm0, %xmm8, %xmm0
	vaddps	%xmm0, %xmm10, %xmm0
	vsubps	%xmm1, %xmm15, %xmm2
	vmulps	%xmm0, %xmm2, %xmm0
	vaddps	%xmm0, %xmm1, %xmm0
	vmulps	%xmm0, %xmm11, %xmm0
	vcvtps2pd	%xmm0, %ymm0
	vminpd	%ymm12, %ymm0, %ymm0
	vmaxpd	%ymm13, %ymm0, %ymm0
	vroundpd	$9, %ymm0, %ymm0
	vcvttpd2dq	%ymm0, %xmm0
	vpshufb	%xmm14, %xmm0, %xmm0
	vmovd	%xmm0, (%rax,%r14)
	addq	$4, %r14
	cmpq	%r14, %r11
	jne	.LBB0_10
	cmpq	%r11, %rsi
	jne	.LBB0_12
.LBB0_18:
	addq	$424, %rsp
	popq	%rbx
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_19:
	vzeroupper
	retq
.LBB0_12:
	vmovddup	.LCPI0_0(%rip), %xmm1
	vbroadcastss	.LCPI0_1(%rip), %xmm2
	vmovss	.LCPI0_1(%rip), %xmm3
	vbroadcastss	.LCPI0_2(%rip), %xmm4
	vmovddup	.LCPI0_3(%rip), %xmm5
	vxorpd	%xmm6, %xmm6, %xmm6
	vmovss	.LCPI0_2(%rip), %xmm7
	vmovsd	.LCPI0_3(%rip), %xmm8
	vxorps	%xmm9, %xmm9, %xmm9
	jmp	.LBB0_13
	.p2align	4
.LBB0_17:
	vminsd	%xmm13, %xmm15, %xmm11
	vsubsd	%xmm11, %xmm0, %xmm0
	vcvtsd2ss	%xmm0, %xmm0, %xmm13
	vmulps	-48(%rsp), %xmm12, %xmm0
	vaddss	%xmm0, %xmm14, %xmm11
	vmovshdup	%xmm0, %xmm0
	vaddss	%xmm0, %xmm11, %xmm11
	vbroadcastss	%xmm13, %xmm0
	vmulps	-112(%rsp), %xmm0, %xmm0
	vaddps	%xmm2, %xmm0, %xmm0
	vmulps	-96(%rsp), %xmm0, %xmm0
	vaddps	%xmm2, %xmm0, %xmm0
	vbroadcastss	%xmm11, %xmm14
	vsubps	%xmm14, %xmm12, %xmm12
	vmulps	%xmm0, %xmm12, %xmm0
	vaddps	%xmm0, %xmm14, %xmm0
	vmulps	%xmm4, %xmm0, %xmm0
	vcvtps2pd	%xmm0, %xmm0
	vminpd	%xmm5, %xmm0, %xmm0
	vroundsd	$9, %xmm0, %xmm0, %xmm12
	vcvttsd2si	%xmm12, %ebx
	vshufpd	$1, %xmm0, %xmm0, %xmm12
	vroundsd	$9, %xmm12, %xmm12, %xmm12
	vcvttsd2si	%xmm12, %ebp
	vmulss	-128(%rsp), %xmm13, %xmm12
	vaddss	%xmm3, %xmm12, %xmm12
	vmulss	-80(%rsp), %xmm12, %xmm12
	vaddss	%xmm3, %xmm12, %xmm12
	vsubss	%xmm11, %xmm10, %xmm10
	vmulss	%xmm12, %xmm10, %xmm10
	vaddss	%xmm10, %xmm11, %xmm10
	vmulss	%xmm7, %xmm10, %xmm10
	vcvtss2sd	%xmm10, %xmm10, %xmm10
	vminsd	%xmm8, %xmm10, %xmm10
	vmaxsd	%xmm9, %xmm10, %xmm10
	vroundsd	$9, %xmm10, %xmm10, %xmm10
	vcvttsd2si	%xmm10, %r14d
	vcmpltpd	%xmm0, %xmm6, %xmm0
	vmovmskpd	%xmm0, %r15d
	testb	$1, %r15b
	cmovel	%r10d, %ebx
	movb	%bl, (%r9,%r11)
	testb	$2, %r15b
	cmovel	%r10d, %ebp
	movb	%bpl, (%rcx,%r11)
	movb	%r14b, (%rax,%r11)
	incq	%r11
	cmpq	%r11, %rsi
	je	.LBB0_18
.LBB0_13:
	movzbl	(%r8,%r11), %ebx
	vxorps	%xmm15, %xmm15, %xmm15
	vcvtsi2sd	%ebx, %xmm15, %xmm0
	vmulsd	.LCPI0_0(%rip), %xmm0, %xmm0
	vcvtsd2ss	%xmm0, %xmm0, %xmm10
	vcvtss2sd	%xmm10, %xmm10, %xmm11
	movzbl	(%rdi,%r11), %ebx
	vmovd	%ebx, %xmm0
	vpinsrb	$4, (%rdx,%r11), %xmm0, %xmm0
	vcvtdq2pd	%xmm0, %xmm0
	vmulpd	%xmm1, %xmm0, %xmm0
	vcvtpd2ps	%xmm0, %xmm12
	vcvtss2sd	%xmm12, %xmm12, %xmm13
	vucomiss	%xmm10, %xmm12
	vmovaps	%xmm13, %xmm0
	ja	.LBB0_15
	vmovaps	%xmm11, %xmm0
.LBB0_15:
	vmovshdup	%xmm12, %xmm14
	vcvtss2sd	%xmm14, %xmm14, %xmm15
	vmulss	-64(%rsp), %xmm10, %xmm14
	vmaxsd	%xmm0, %xmm15, %xmm0
	vucomiss	%xmm12, %xmm10
	ja	.LBB0_17
	vmovaps	%xmm11, %xmm13
	jmp	.LBB0_17
.Lfunc_end0:
	.size	ouro_vibrance_avx2, .Lfunc_end0-ouro_vibrance_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
