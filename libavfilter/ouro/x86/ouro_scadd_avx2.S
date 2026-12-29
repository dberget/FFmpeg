/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_0:
	.quad	0x3f70101020000000
.LCPI0_4:
	.quad	0x416fffffe0000000
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_1:
	.long	0x3f800000
.LCPI0_2:
	.long	0x80000000
.LCPI0_3:
	.long	0x4b400000
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_5:
	.byte	0
	.byte	1
	.byte	4
	.byte	5
	.byte	8
	.byte	9
	.byte	12
	.byte	13
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_6:
	.byte	0
	.byte	1
	.byte	4
	.byte	5
	.byte	8
	.byte	9
	.byte	12
	.byte	13
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.text
	.globl	ouro_scadd_avx2
	.p2align	4
	.type	ouro_scadd_avx2,@function
ouro_scadd_avx2:
	movq	24(%rsp), %rax
	movq	8(%rsp), %rcx
	vmovss	(%r8), %xmm0
	cmpl	$0, (%rcx)
	je	.LBB0_15
	testq	%rsi, %rsi
	je	.LBB0_29
	cmpq	$3, %rsi
	ja	.LBB0_6
	xorl	%ecx, %ecx
	jmp	.LBB0_4
.LBB0_15:
	testq	%rsi, %rsi
	je	.LBB0_29
	cmpq	$4, %rsi
	jae	.LBB0_18
	xorl	%ecx, %ecx
	jmp	.LBB0_27
.LBB0_6:
	movabsq	$281474976710640, %r8
	cmpq	$16, %rsi
	jae	.LBB0_8
	xorl	%ecx, %ecx
	jmp	.LBB0_12
.LBB0_18:
	movabsq	$281474976710640, %r8
	cmpq	$16, %rsi
	jae	.LBB0_20
	xorl	%ecx, %ecx
	jmp	.LBB0_24
.LBB0_8:
	movq	%rsi, %rcx
	andq	%r8, %rcx
	vbroadcastss	%xmm0, %ymm1
	vbroadcastsd	.LCPI0_0(%rip), %ymm2
	vbroadcastss	.LCPI0_1(%rip), %ymm3
	vbroadcastss	.LCPI0_2(%rip), %ymm4
	vbroadcastss	.LCPI0_3(%rip), %ymm5
	xorl	%r9d, %r9d
	vbroadcastsd	.LCPI0_4(%rip), %ymm6
	vxorpd	%xmm7, %xmm7, %xmm7
	.p2align	4
.LBB0_9:
	vpmovzxbd	8(%rdi,%r9), %ymm8
	vpmovzxbd	(%rdi,%r9), %ymm9
	vcvtdq2pd	%xmm9, %ymm10
	vextracti128	$1, %ymm9, %xmm9
	vcvtdq2pd	%xmm9, %ymm9
	vcvtdq2pd	%xmm8, %ymm11
	vextracti128	$1, %ymm8, %xmm8
	vcvtdq2pd	%xmm8, %ymm8
	vmulpd	%ymm2, %ymm8, %ymm8
	vmulpd	%ymm2, %ymm9, %ymm9
	vmulpd	%ymm2, %ymm10, %ymm10
	vcvtpd2ps	%ymm10, %xmm10
	vcvtpd2ps	%ymm9, %xmm9
	vmulpd	%ymm2, %ymm11, %ymm11
	vinsertf128	$1, %xmm9, %ymm10, %ymm9
	vcvtpd2ps	%ymm11, %xmm10
	vcvtpd2ps	%ymm8, %xmm8
	vinsertf128	$1, %xmm8, %ymm10, %ymm8
	vsubps	%ymm8, %ymm3, %ymm10
	vsubps	%ymm9, %ymm3, %ymm11
	vxorps	%ymm4, %ymm8, %ymm8
	vxorps	%ymm4, %ymm9, %ymm9
	vmulps	%ymm1, %ymm11, %ymm12
	vmulps	%ymm1, %ymm10, %ymm13
	vminps	%ymm10, %ymm13, %ymm10
	vmaxps	%ymm8, %ymm10, %ymm8
	vminps	%ymm11, %ymm12, %ymm10
	vmaxps	%ymm9, %ymm10, %ymm9
	vcvtps2pd	%xmm8, %ymm10
	vextractf128	$1, %ymm8, %xmm8
	vcvtps2pd	%xmm8, %ymm8
	vcvtps2pd	%xmm9, %ymm11
	vextractf128	$1, %ymm9, %xmm9
	vcvtps2pd	%xmm9, %ymm9
	vpmovzxbd	(%rdx,%r9), %ymm12
	vpmovzxbd	8(%rdx,%r9), %ymm13
	vcvtdq2pd	%xmm13, %ymm14
	vmulpd	%ymm10, %ymm14, %ymm10
	vextracti128	$1, %ymm13, %xmm13
	vcvtdq2pd	%xmm13, %ymm13
	vcvtdq2pd	%xmm12, %ymm14
	vmulpd	%ymm8, %ymm13, %ymm8
	vextracti128	$1, %ymm12, %xmm12
	vcvtdq2pd	%xmm12, %ymm12
	vmulpd	%ymm11, %ymm14, %ymm11
	vmulpd	%ymm9, %ymm12, %ymm9
	vcvtpd2ps	%ymm10, %xmm10
	vcvtpd2ps	%ymm8, %xmm8
	vcvtpd2ps	%ymm11, %xmm11
	vinsertf128	$1, %xmm8, %ymm10, %ymm8
	vcvtpd2ps	%ymm9, %xmm9
	vinsertf128	$1, %xmm9, %ymm11, %ymm9
	vaddps	%ymm5, %ymm8, %ymm8
	vextractf128	$1, %ymm8, %xmm10
	vcvtps2pd	%xmm10, %ymm10
	vaddps	%ymm5, %ymm9, %ymm9
	vcvtps2pd	%xmm8, %ymm8
	vextractf128	$1, %ymm9, %xmm11
	vcvtps2pd	%xmm11, %ymm11
	vcvtps2pd	%xmm9, %ymm9
	vminpd	%ymm6, %ymm9, %ymm9
	vminpd	%ymm6, %ymm11, %ymm11
	vminpd	%ymm6, %ymm8, %ymm8
	vminpd	%ymm6, %ymm10, %ymm10
	vcmpltpd	%ymm10, %ymm7, %ymm12
	vcmpltpd	%ymm8, %ymm7, %ymm13
	vcmpltpd	%ymm11, %ymm7, %ymm14
	vcmpltpd	%ymm9, %ymm7, %ymm15
	vandpd	%ymm9, %ymm15, %ymm9
	vandpd	%ymm11, %ymm14, %ymm11
	vandpd	%ymm8, %ymm13, %ymm8
	vandpd	%ymm10, %ymm12, %ymm10
	vroundpd	$9, %ymm10, %ymm10
	vroundpd	$9, %ymm8, %ymm8
	vroundpd	$9, %ymm11, %ymm11
	vroundpd	$9, %ymm9, %ymm9
	vcvttpd2dq	%ymm9, %xmm9
	vcvttpd2dq	%ymm11, %xmm11
	vcvttpd2dq	%ymm8, %xmm8
	vcvttpd2dq	%ymm10, %xmm10
	vinsertf128	$1, %xmm11, %ymm9, %ymm9
	vinsertf128	$1, %xmm10, %ymm8, %ymm8
	vpblendw	$170, %ymm7, %ymm8, %ymm8
	vpblendw	$170, %ymm7, %ymm9, %ymm9
	vpackusdw	%ymm8, %ymm9, %ymm8
	vpermq	$216, %ymm8, %ymm8
	vpaddw	(%rax,%r9,2), %ymm8, %ymm8
	vmovdqu	%ymm8, (%rax,%r9,2)
	addq	$16, %r9
	cmpq	%r9, %rcx
	jne	.LBB0_9
	cmpq	%rcx, %rsi
	je	.LBB0_29
	testb	$12, %sil
	je	.LBB0_4
.LBB0_12:
	movq	%rcx, %r9
	addq	$12, %r8
	movq	%r8, %rcx
	andq	%rsi, %rcx
	vbroadcastss	%xmm0, %xmm1
	vbroadcastsd	.LCPI0_0(%rip), %ymm2
	vbroadcastss	.LCPI0_1(%rip), %xmm3
	vbroadcastss	.LCPI0_2(%rip), %xmm4
	vbroadcastss	.LCPI0_3(%rip), %xmm5
	vbroadcastsd	.LCPI0_4(%rip), %ymm6
	vxorpd	%xmm7, %xmm7, %xmm7
	vmovq	.LCPI0_6(%rip), %xmm8
	.p2align	4
.LBB0_13:
	vpmovzxbd	(%rdi,%r9), %xmm9
	vcvtdq2pd	%xmm9, %ymm9
	vmulpd	%ymm2, %ymm9, %ymm9
	vcvtpd2ps	%ymm9, %xmm9
	vsubps	%xmm9, %xmm3, %xmm10
	vxorps	%xmm4, %xmm9, %xmm9
	vmulps	%xmm1, %xmm10, %xmm11
	vminps	%xmm10, %xmm11, %xmm10
	vmaxps	%xmm9, %xmm10, %xmm9
	vcvtps2pd	%xmm9, %ymm9
	vmovq	(%rax,%r9,2), %xmm10
	vpmovzxbd	(%rdx,%r9), %xmm11
	vcvtdq2pd	%xmm11, %ymm11
	vmulpd	%ymm9, %ymm11, %ymm9
	vcvtpd2ps	%ymm9, %xmm9
	vaddps	%xmm5, %xmm9, %xmm9
	vcvtps2pd	%xmm9, %ymm9
	vminpd	%ymm6, %ymm9, %ymm9
	vmaxpd	%ymm7, %ymm9, %ymm9
	vroundpd	$9, %ymm9, %ymm9
	vcvttpd2dq	%ymm9, %xmm9
	vpshufb	%xmm8, %xmm9, %xmm9
	vpaddw	%xmm9, %xmm10, %xmm9
	vmovq	%xmm9, (%rax,%r9,2)
	addq	$4, %r9
	cmpq	%r9, %rcx
	jne	.LBB0_13
	cmpq	%rcx, %rsi
	je	.LBB0_29
.LBB0_4:
	vmovsd	.LCPI0_0(%rip), %xmm1
	vbroadcastss	.LCPI0_2(%rip), %xmm2
	vmovss	.LCPI0_1(%rip), %xmm3
	vmovss	.LCPI0_3(%rip), %xmm4
	vmovsd	.LCPI0_4(%rip), %xmm5
	vxorpd	%xmm6, %xmm6, %xmm6
	.p2align	4
.LBB0_5:
	movzbl	(%rdi,%rcx), %r8d
	vxorps	%xmm12, %xmm12, %xmm12
	vcvtsi2sd	%r8d, %xmm12, %xmm7
	vmulsd	%xmm1, %xmm7, %xmm7
	vcvtsd2ss	%xmm7, %xmm7, %xmm7
	vsubss	%xmm7, %xmm3, %xmm8
	vxorps	%xmm2, %xmm7, %xmm7
	vmulss	%xmm0, %xmm8, %xmm9
	vminss	%xmm8, %xmm9, %xmm8
	vmaxss	%xmm7, %xmm8, %xmm7
	vcvtss2sd	%xmm7, %xmm7, %xmm7
	movzbl	(%rdx,%rcx), %r8d
	vxorps	%xmm12, %xmm12, %xmm12
	vcvtsi2sd	%r8d, %xmm12, %xmm8
	vmulsd	%xmm7, %xmm8, %xmm7
	vcvtsd2ss	%xmm7, %xmm7, %xmm7
	vaddss	%xmm4, %xmm7, %xmm7
	vcvtss2sd	%xmm7, %xmm7, %xmm7
	vminsd	%xmm5, %xmm7, %xmm7
	vmaxsd	%xmm6, %xmm7, %xmm7
	vroundsd	$9, %xmm7, %xmm7, %xmm7
	vcvttsd2si	%xmm7, %r8d
	addw	%r8w, (%rax,%rcx,2)
	incq	%rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_5
	jmp	.LBB0_29
.LBB0_20:
	movq	%rsi, %rcx
	andq	%r8, %rcx
	vbroadcastss	%xmm0, %ymm1
	vbroadcastsd	.LCPI0_0(%rip), %ymm2
	vbroadcastss	.LCPI0_2(%rip), %ymm3
	vbroadcastss	.LCPI0_1(%rip), %ymm4
	vbroadcastss	.LCPI0_3(%rip), %ymm5
	xorl	%r9d, %r9d
	vbroadcastsd	.LCPI0_4(%rip), %ymm6
	vxorpd	%xmm7, %xmm7, %xmm7
	.p2align	4
.LBB0_21:
	vpmovzxbd	8(%rdi,%r9), %ymm8
	vpmovzxbd	(%rdi,%r9), %ymm9
	vcvtdq2pd	%xmm9, %ymm10
	vextracti128	$1, %ymm9, %xmm9
	vcvtdq2pd	%xmm9, %ymm9
	vcvtdq2pd	%xmm8, %ymm11
	vextracti128	$1, %ymm8, %xmm8
	vcvtdq2pd	%xmm8, %ymm8
	vmulpd	%ymm2, %ymm8, %ymm8
	vmulpd	%ymm2, %ymm11, %ymm11
	vmulpd	%ymm2, %ymm10, %ymm10
	vcvtpd2ps	%ymm10, %xmm10
	vmulpd	%ymm2, %ymm9, %ymm9
	vcvtpd2ps	%ymm9, %xmm9
	vinsertf128	$1, %xmm9, %ymm10, %ymm9
	vcvtpd2ps	%ymm11, %xmm10
	vcvtpd2ps	%ymm8, %xmm8
	vinsertf128	$1, %xmm8, %ymm10, %ymm8
	vxorpd	%ymm3, %ymm8, %ymm10
	vxorpd	%ymm3, %ymm9, %ymm11
	vsubps	%ymm9, %ymm4, %ymm9
	vsubps	%ymm8, %ymm4, %ymm8
	vminps	%ymm8, %ymm1, %ymm8
	vmaxps	%ymm10, %ymm8, %ymm8
	vminps	%ymm9, %ymm1, %ymm9
	vmaxps	%ymm11, %ymm9, %ymm9
	vcvtps2pd	%xmm8, %ymm10
	vextractf128	$1, %ymm8, %xmm8
	vcvtps2pd	%xmm8, %ymm8
	vcvtps2pd	%xmm9, %ymm11
	vextractf128	$1, %ymm9, %xmm9
	vcvtps2pd	%xmm9, %ymm9
	vpmovzxbd	(%rdx,%r9), %ymm12
	vpmovzxbd	8(%rdx,%r9), %ymm13
	vcvtdq2pd	%xmm13, %ymm14
	vmulpd	%ymm10, %ymm14, %ymm10
	vextracti128	$1, %ymm13, %xmm13
	vcvtdq2pd	%xmm13, %ymm13
	vcvtdq2pd	%xmm12, %ymm14
	vmulpd	%ymm8, %ymm13, %ymm8
	vextracti128	$1, %ymm12, %xmm12
	vcvtdq2pd	%xmm12, %ymm12
	vmulpd	%ymm11, %ymm14, %ymm11
	vmulpd	%ymm9, %ymm12, %ymm9
	vcvtpd2ps	%ymm10, %xmm10
	vcvtpd2ps	%ymm8, %xmm8
	vcvtpd2ps	%ymm11, %xmm11
	vinsertf128	$1, %xmm8, %ymm10, %ymm8
	vcvtpd2ps	%ymm9, %xmm9
	vinsertf128	$1, %xmm9, %ymm11, %ymm9
	vaddps	%ymm5, %ymm8, %ymm8
	vextractf128	$1, %ymm8, %xmm10
	vcvtps2pd	%xmm10, %ymm10
	vaddps	%ymm5, %ymm9, %ymm9
	vcvtps2pd	%xmm8, %ymm8
	vextractf128	$1, %ymm9, %xmm11
	vcvtps2pd	%xmm11, %ymm11
	vcvtps2pd	%xmm9, %ymm9
	vminpd	%ymm6, %ymm9, %ymm9
	vminpd	%ymm6, %ymm11, %ymm11
	vminpd	%ymm6, %ymm8, %ymm8
	vminpd	%ymm6, %ymm10, %ymm10
	vcmpltpd	%ymm10, %ymm7, %ymm12
	vcmpltpd	%ymm8, %ymm7, %ymm13
	vcmpltpd	%ymm11, %ymm7, %ymm14
	vcmpltpd	%ymm9, %ymm7, %ymm15
	vandpd	%ymm9, %ymm15, %ymm9
	vandpd	%ymm11, %ymm14, %ymm11
	vandpd	%ymm8, %ymm13, %ymm8
	vandpd	%ymm10, %ymm12, %ymm10
	vroundpd	$9, %ymm10, %ymm10
	vroundpd	$9, %ymm8, %ymm8
	vroundpd	$9, %ymm11, %ymm11
	vroundpd	$9, %ymm9, %ymm9
	vcvttpd2dq	%ymm9, %xmm9
	vcvttpd2dq	%ymm11, %xmm11
	vcvttpd2dq	%ymm8, %xmm8
	vcvttpd2dq	%ymm10, %xmm10
	vinsertf128	$1, %xmm11, %ymm9, %ymm9
	vinsertf128	$1, %xmm10, %ymm8, %ymm8
	vpblendw	$170, %ymm7, %ymm8, %ymm8
	vpblendw	$170, %ymm7, %ymm9, %ymm9
	vpackusdw	%ymm8, %ymm9, %ymm8
	vpermq	$216, %ymm8, %ymm8
	vpaddw	(%rax,%r9,2), %ymm8, %ymm8
	vmovdqu	%ymm8, (%rax,%r9,2)
	addq	$16, %r9
	cmpq	%r9, %rcx
	jne	.LBB0_21
	cmpq	%rcx, %rsi
	je	.LBB0_29
	testb	$12, %sil
	je	.LBB0_27
.LBB0_24:
	movq	%rcx, %r9
	addq	$12, %r8
	movq	%r8, %rcx
	andq	%rsi, %rcx
	vbroadcastss	%xmm0, %xmm1
	vbroadcastsd	.LCPI0_0(%rip), %ymm2
	vbroadcastss	.LCPI0_2(%rip), %xmm3
	vbroadcastss	.LCPI0_1(%rip), %xmm4
	vbroadcastss	.LCPI0_3(%rip), %xmm5
	vbroadcastsd	.LCPI0_4(%rip), %ymm6
	vxorpd	%xmm7, %xmm7, %xmm7
	vmovq	.LCPI0_6(%rip), %xmm8
	.p2align	4
.LBB0_25:
	vpmovzxbd	(%rdi,%r9), %xmm9
	vcvtdq2pd	%xmm9, %ymm9
	vmulpd	%ymm2, %ymm9, %ymm9
	vcvtpd2ps	%ymm9, %xmm9
	vxorpd	%xmm3, %xmm9, %xmm10
	vsubps	%xmm9, %xmm4, %xmm9
	vminps	%xmm9, %xmm1, %xmm9
	vmaxps	%xmm10, %xmm9, %xmm9
	vcvtps2pd	%xmm9, %ymm9
	vmovq	(%rax,%r9,2), %xmm10
	vpmovzxbd	(%rdx,%r9), %xmm11
	vcvtdq2pd	%xmm11, %ymm11
	vmulpd	%ymm9, %ymm11, %ymm9
	vcvtpd2ps	%ymm9, %xmm9
	vaddps	%xmm5, %xmm9, %xmm9
	vcvtps2pd	%xmm9, %ymm9
	vminpd	%ymm6, %ymm9, %ymm9
	vmaxpd	%ymm7, %ymm9, %ymm9
	vroundpd	$9, %ymm9, %ymm9
	vcvttpd2dq	%ymm9, %xmm9
	vpshufb	%xmm8, %xmm9, %xmm9
	vpaddw	%xmm9, %xmm10, %xmm9
	vmovq	%xmm9, (%rax,%r9,2)
	addq	$4, %r9
	cmpq	%r9, %rcx
	jne	.LBB0_25
	cmpq	%rcx, %rsi
	je	.LBB0_29
.LBB0_27:
	vmovsd	.LCPI0_0(%rip), %xmm1
	vbroadcastss	.LCPI0_2(%rip), %xmm2
	vmovss	.LCPI0_1(%rip), %xmm3
	vmovss	.LCPI0_3(%rip), %xmm4
	vmovsd	.LCPI0_4(%rip), %xmm5
	vxorpd	%xmm6, %xmm6, %xmm6
	.p2align	4
.LBB0_28:
	movzbl	(%rdi,%rcx), %r8d
	vxorps	%xmm12, %xmm12, %xmm12
	vcvtsi2sd	%r8d, %xmm12, %xmm7
	vmulsd	%xmm1, %xmm7, %xmm7
	vcvtsd2ss	%xmm7, %xmm7, %xmm7
	vxorps	%xmm2, %xmm7, %xmm8
	vsubss	%xmm7, %xmm3, %xmm7
	vminss	%xmm7, %xmm0, %xmm7
	vmaxss	%xmm8, %xmm7, %xmm7
	vcvtss2sd	%xmm7, %xmm7, %xmm7
	movzbl	(%rdx,%rcx), %r8d
	vxorps	%xmm12, %xmm12, %xmm12
	vcvtsi2sd	%r8d, %xmm12, %xmm8
	vmulsd	%xmm7, %xmm8, %xmm7
	vcvtsd2ss	%xmm7, %xmm7, %xmm7
	vaddss	%xmm4, %xmm7, %xmm7
	vcvtss2sd	%xmm7, %xmm7, %xmm7
	vminsd	%xmm5, %xmm7, %xmm7
	vmaxsd	%xmm6, %xmm7, %xmm7
	vroundsd	$9, %xmm7, %xmm7, %xmm7
	vcvttsd2si	%xmm7, %r8d
	addw	%r8w, (%rax,%rcx,2)
	incq	%rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_28
.LBB0_29:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_scadd_avx2, .Lfunc_end0-ouro_scadd_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
