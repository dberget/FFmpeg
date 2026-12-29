/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	0x3f800000
.LCPI0_2:
	.long	0x43000000
.LCPI0_4:
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_1:
	.zero	16,128
.LCPI0_5:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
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
.LCPI0_7:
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
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_3:
	.quad	0x406fe00000000000
	.text
	.globl	ouro_hvhold8_avx2
	.p2align	4
	.type	ouro_hvhold8_avx2,@function
ouro_hvhold8_avx2:
	testq	%rsi, %rsi
	je	.LBB0_14
	vmovss	(%r8), %xmm0
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%eax, %eax
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %rcx
	cmpq	$16, %rsi
	jae	.LBB0_5
	xorl	%eax, %eax
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %rax
	andq	%rcx, %rax
	vbroadcastss	%xmm0, %ymm1
	xorl	%r8d, %r8d
	vbroadcastss	.LCPI0_0(%rip), %ymm2
	vxorpd	%xmm3, %xmm3, %xmm3
	vmovdqa	.LCPI0_1(%rip), %xmm4
	vbroadcastss	.LCPI0_2(%rip), %ymm5
	vbroadcastsd	.LCPI0_3(%rip), %ymm6
	vbroadcastss	.LCPI0_4(%rip), %ymm7
	.p2align	4
.LBB0_6:
	vpmovzxbd	8(%rdx,%r8), %ymm8
	vpmovzxbd	(%rdx,%r8), %ymm9
	vcvtdq2pd	%xmm9, %ymm10
	vextracti128	$1, %ymm9, %xmm9
	vcvtdq2pd	%xmm9, %ymm9
	vcvtdq2pd	%xmm8, %ymm11
	vextracti128	$1, %ymm8, %xmm8
	vcvtdq2pd	%xmm8, %ymm8
	vsubpd	%ymm8, %ymm3, %ymm8
	vsubpd	%ymm11, %ymm3, %ymm11
	vsubpd	%ymm9, %ymm3, %ymm9
	vsubpd	%ymm10, %ymm3, %ymm10
	vcvtpd2ps	%ymm10, %xmm10
	vcvtpd2ps	%ymm9, %xmm9
	vcvtpd2ps	%ymm11, %xmm11
	vinsertf128	$1, %xmm9, %ymm10, %ymm9
	vcvtpd2ps	%ymm8, %xmm8
	vinsertf128	$1, %xmm8, %ymm11, %ymm8
	vmulps	%ymm1, %ymm8, %ymm8
	vaddps	%ymm2, %ymm8, %ymm8
	vcvtps2pd	%xmm8, %ymm10
	vmulps	%ymm1, %ymm9, %ymm9
	vextractf128	$1, %ymm8, %xmm8
	vcvtps2pd	%xmm8, %ymm8
	vaddps	%ymm2, %ymm9, %ymm9
	vcvtps2pd	%xmm9, %ymm11
	vextractf128	$1, %ymm9, %xmm9
	vcvtps2pd	%xmm9, %ymm9
	vpxor	(%rdi,%r8), %xmm4, %xmm12
	vpshufd	$238, %xmm12, %xmm13
	vpmovsxbd	%xmm13, %ymm13
	vcvtdq2pd	%xmm13, %ymm14
	vextracti128	$1, %ymm13, %xmm13
	vcvtdq2pd	%xmm13, %ymm13
	vmulpd	%ymm10, %ymm14, %ymm10
	vpmovsxbd	%xmm12, %ymm12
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
	vcmpltpd	%ymm10, %ymm3, %ymm12
	vcmpltpd	%ymm8, %ymm3, %ymm13
	vcmpltpd	%ymm11, %ymm3, %ymm14
	vcmpltpd	%ymm9, %ymm3, %ymm15
	vandpd	%ymm9, %ymm15, %ymm9
	vandpd	%ymm11, %ymm14, %ymm11
	vandpd	%ymm8, %ymm13, %ymm8
	vandpd	%ymm10, %ymm12, %ymm10
	vroundpd	$9, %ymm10, %ymm10
	vroundpd	$9, %ymm11, %ymm11
	vroundpd	$9, %ymm9, %ymm9
	vcvttpd2dq	%ymm9, %xmm9
	vcvttpd2dq	%ymm11, %xmm11
	vroundpd	$9, %ymm8, %ymm8
	vinsertf128	$1, %xmm11, %ymm9, %ymm9
	vcvttpd2dq	%ymm8, %xmm8
	vcvttpd2dq	%ymm10, %xmm10
	vinsertf128	$1, %xmm10, %ymm8, %ymm8
	vandpd	%ymm7, %ymm8, %ymm8
	vandpd	%ymm7, %ymm9, %ymm9
	vpackusdw	%ymm8, %ymm9, %ymm8
	vextracti128	$1, %ymm8, %xmm9
	vpackuswb	%xmm9, %xmm8, %xmm8
	vpshufd	$216, %xmm8, %xmm8
	vmovdqu	%xmm8, (%rdi,%r8)
	addq	$16, %r8
	cmpq	%r8, %rax
	jne	.LBB0_6
	cmpq	%rax, %rsi
	je	.LBB0_14
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%rax, %r8
	addq	$12, %rcx
	movq	%rcx, %rax
	andq	%rsi, %rax
	vbroadcastss	%xmm0, %xmm1
	vxorps	%xmm2, %xmm2, %xmm2
	vbroadcastss	.LCPI0_0(%rip), %xmm3
	vmovdqa	.LCPI0_5(%rip), %xmm4
	vbroadcastss	.LCPI0_2(%rip), %xmm5
	vbroadcastsd	.LCPI0_3(%rip), %ymm6
	vmovd	.LCPI0_7(%rip), %xmm7
	.p2align	4
.LBB0_10:
	vpmovzxbd	(%rdx,%r8), %xmm8
	vcvtdq2pd	%xmm8, %ymm8
	vsubpd	%ymm8, %ymm2, %ymm8
	vcvtpd2ps	%ymm8, %xmm8
	vmulps	%xmm1, %xmm8, %xmm8
	vaddps	%xmm3, %xmm8, %xmm8
	vcvtps2pd	%xmm8, %ymm8
	vmovd	(%rdi,%r8), %xmm9
	vpxor	%xmm4, %xmm9, %xmm9
	vpmovsxbd	%xmm9, %xmm9
	vcvtdq2pd	%xmm9, %ymm9
	vmulpd	%ymm8, %ymm9, %ymm8
	vcvtpd2ps	%ymm8, %xmm8
	vaddps	%xmm5, %xmm8, %xmm8
	vcvtps2pd	%xmm8, %ymm8
	vminpd	%ymm6, %ymm8, %ymm8
	vmaxpd	%ymm2, %ymm8, %ymm8
	vroundpd	$9, %ymm8, %ymm8
	vcvttpd2dq	%ymm8, %xmm8
	vpshufb	%xmm7, %xmm8, %xmm8
	vmovd	%xmm8, (%rdi,%r8)
	addq	$4, %r8
	cmpq	%r8, %rax
	jne	.LBB0_10
	cmpq	%rax, %rsi
	je	.LBB0_14
.LBB0_12:
	vxorps	%xmm1, %xmm1, %xmm1
	vmovss	.LCPI0_0(%rip), %xmm2
	vmovss	.LCPI0_2(%rip), %xmm3
	vmovsd	.LCPI0_3(%rip), %xmm4
	.p2align	4
.LBB0_13:
	movzbl	(%rdx,%rax), %ecx
	vxorps	%xmm12, %xmm12, %xmm12
	vcvtsi2sd	%ecx, %xmm12, %xmm5
	vsubsd	%xmm5, %xmm1, %xmm5
	vcvtsd2ss	%xmm5, %xmm5, %xmm5
	vmulss	%xmm5, %xmm0, %xmm5
	vaddss	%xmm2, %xmm5, %xmm5
	vcvtss2sd	%xmm5, %xmm5, %xmm5
	movzbl	(%rdi,%rax), %ecx
	addb	$-128, %cl
	movsbl	%cl, %ecx
	vxorps	%xmm12, %xmm12, %xmm12
	vcvtsi2sd	%ecx, %xmm12, %xmm6
	vmulsd	%xmm5, %xmm6, %xmm5
	vcvtsd2ss	%xmm5, %xmm5, %xmm5
	vaddss	%xmm3, %xmm5, %xmm5
	vcvtss2sd	%xmm5, %xmm5, %xmm5
	vminsd	%xmm4, %xmm5, %xmm5
	vmaxsd	%xmm1, %xmm5, %xmm5
	vroundsd	$9, %xmm5, %xmm5, %xmm5
	vcvttsd2si	%xmm5, %ecx
	movb	%cl, (%rdi,%rax)
	incq	%rax
	cmpq	%rax, %rsi
	jne	.LBB0_13
.LBB0_14:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_hvhold8_avx2, .Lfunc_end0-ouro_hvhold8_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
