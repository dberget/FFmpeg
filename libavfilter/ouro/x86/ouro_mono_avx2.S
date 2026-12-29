/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_0:
	.quad	0x3f70101020000000
.LCPI0_8:
	.quad	0x406fe00000000000
.LCPI0_9:
	.quad	0x4160000000000000
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_1:
	.byte	153
	.byte	153
	.byte	153
	.byte	153
	.byte	153
	.byte	153
	.byte	153
	.byte	153
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_10:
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
.LCPI0_11:
	.zero	16,255
.LCPI0_12:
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
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_2:
	.long	0x3f800000
.LCPI0_3:
	.long	0x3ecccccc
.LCPI0_4:
	.long	0x40400000
.LCPI0_5:
	.long	0x3f19999a
.LCPI0_6:
	.long	0xbf800000
.LCPI0_7:
	.long	0x437f0000
	.text
	.globl	ouro_mono_avx2
	.p2align	4
	.type	ouro_mono_avx2,@function
ouro_mono_avx2:
	testq	%rsi, %rsi
	je	.LBB0_11
	vmovss	(%r8), %xmm0
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%eax, %eax
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %rax
	andq	%rsi, %rax
	vbroadcastss	%xmm0, %ymm1
	xorl	%ecx, %ecx
	vbroadcastsd	.LCPI0_0(%rip), %ymm2
	vbroadcastss	.LCPI0_2(%rip), %ymm5
	vbroadcastss	.LCPI0_5(%rip), %ymm8
	vbroadcastss	.LCPI0_6(%rip), %ymm9
	vbroadcastss	.LCPI0_7(%rip), %ymm10
	vbroadcastsd	.LCPI0_8(%rip), %ymm11
	vxorpd	%xmm12, %xmm12, %xmm12
	vbroadcastsd	.LCPI0_9(%rip), %ymm13
	vmovd	.LCPI0_12(%rip), %xmm14
	.p2align	4
.LBB0_4:
	vmovq	(%rdi,%rcx), %xmm15
	vpmovzxbd	%xmm15, %ymm3
	vcvtdq2pd	%xmm3, %ymm4
	vextracti128	$1, %ymm3, %xmm3
	vcvtdq2pd	%xmm3, %ymm3
	vmulpd	%ymm2, %ymm3, %ymm3
	vmulpd	%ymm2, %ymm4, %ymm4
	vcvtpd2ps	%ymm4, %xmm4
	vcvtpd2ps	%ymm3, %xmm3
	vinsertf128	$1, %xmm3, %ymm4, %ymm3
	vpmaxub	.LCPI0_1(%rip), %xmm15, %xmm4
	vsubps	%ymm3, %ymm5, %ymm6
	vbroadcastss	.LCPI0_3(%rip), %ymm7
	vdivps	%ymm7, %ymm6, %ymm6
	vpcmpeqb	%xmm4, %xmm15, %xmm4
	vmulps	%ymm6, %ymm6, %ymm15
	vaddps	%ymm6, %ymm6, %ymm6
	vbroadcastss	.LCPI0_4(%rip), %ymm7
	vsubps	%ymm6, %ymm7, %ymm6
	vmulps	%ymm6, %ymm15, %ymm6
	vdivps	%ymm8, %ymm3, %ymm15
	vpxor	.LCPI0_11(%rip), %xmm4, %xmm4
	vpmovsxbd	%xmm4, %ymm4
	vaddps	%ymm9, %ymm15, %ymm15
	vmulps	%ymm15, %ymm15, %ymm15
	vsubps	%ymm15, %ymm5, %ymm15
	vblendvps	%ymm4, %ymm15, %ymm6, %ymm4
	vsubps	%ymm4, %ymm5, %ymm6
	vmulps	%ymm6, %ymm1, %ymm6
	vaddps	%ymm6, %ymm4, %ymm4
	vmulps	(%rdx,%rcx,4), %ymm4, %ymm6
	vsubps	%ymm4, %ymm5, %ymm4
	vmulps	%ymm3, %ymm6, %ymm6
	vmulps	%ymm3, %ymm4, %ymm3
	vaddps	%ymm3, %ymm6, %ymm3
	vmulps	%ymm3, %ymm10, %ymm3
	vextractf128	$1, %ymm3, %xmm4
	vcvtps2pd	%xmm4, %ymm4
	vcvtps2pd	%xmm3, %ymm3
	vcmpltpd	%ymm4, %ymm12, %ymm6
	vandpd	%ymm4, %ymm6, %ymm4
	vcmpltpd	%ymm3, %ymm12, %ymm6
	vandpd	%ymm3, %ymm6, %ymm3
	vminpd	%ymm11, %ymm3, %ymm3
	vminpd	%ymm11, %ymm4, %ymm4
	vaddpd	%ymm4, %ymm13, %ymm4
	vaddpd	%ymm3, %ymm13, %ymm3
	vcvtpd2ps	%ymm3, %xmm3
	vcvtpd2ps	%ymm4, %xmm4
	vpshufb	%xmm14, %xmm4, %xmm4
	vpshufb	%xmm14, %xmm3, %xmm3
	vpunpckldq	%xmm4, %xmm3, %xmm3
	vmovq	%xmm3, (%rdi,%rcx)
	addq	$8, %rcx
	cmpq	%rcx, %rax
	jne	.LBB0_4
	cmpq	%rax, %rsi
	jne	.LBB0_6
.LBB0_11:
	vzeroupper
	retq
.LBB0_6:
	vmovsd	.LCPI0_0(%rip), %xmm1
	vmovss	.LCPI0_5(%rip), %xmm2
	vmovss	.LCPI0_6(%rip), %xmm3
	vmovss	.LCPI0_2(%rip), %xmm4
	vmovss	.LCPI0_3(%rip), %xmm5
	vmovss	.LCPI0_4(%rip), %xmm6
	vmovss	.LCPI0_7(%rip), %xmm7
	vxorps	%xmm8, %xmm8, %xmm8
	vmovsd	.LCPI0_8(%rip), %xmm9
	vmovsd	.LCPI0_9(%rip), %xmm10
	jmp	.LBB0_7
	.p2align	4
.LBB0_9:
	vmulss	%xmm13, %xmm13, %xmm12
	vaddss	%xmm13, %xmm13, %xmm13
	vsubss	%xmm13, %xmm6, %xmm13
	vmulss	%xmm13, %xmm12, %xmm12
.LBB0_10:
	vsubss	%xmm12, %xmm4, %xmm13
	vmulss	%xmm0, %xmm13, %xmm13
	vaddss	%xmm13, %xmm12, %xmm12
	vmulss	(%rdx,%rax,4), %xmm12, %xmm13
	vsubss	%xmm12, %xmm4, %xmm12
	vmulss	%xmm11, %xmm13, %xmm13
	vmulss	%xmm11, %xmm12, %xmm11
	vaddss	%xmm11, %xmm13, %xmm11
	vmulss	%xmm7, %xmm11, %xmm11
	vcvtss2sd	%xmm11, %xmm11, %xmm11
	vmaxsd	%xmm8, %xmm11, %xmm11
	vminsd	%xmm9, %xmm11, %xmm11
	vaddsd	%xmm10, %xmm11, %xmm11
	vcvtsd2ss	%xmm11, %xmm11, %xmm11
	vmovd	%xmm11, %ecx
	movb	%cl, (%rdi,%rax)
	incq	%rax
	cmpq	%rax, %rsi
	je	.LBB0_11
.LBB0_7:
	movzbl	(%rdi,%rax), %ecx
	vxorps	%xmm14, %xmm14, %xmm14
	vcvtsi2sd	%ecx, %xmm14, %xmm11
	vmulsd	%xmm1, %xmm11, %xmm11
	vcvtsd2ss	%xmm11, %xmm11, %xmm11
	vdivss	%xmm2, %xmm11, %xmm12
	vaddss	%xmm3, %xmm12, %xmm12
	vsubss	%xmm11, %xmm4, %xmm13
	vdivss	%xmm5, %xmm13, %xmm13
	cmpb	$-103, %cl
	jae	.LBB0_9
	vmulss	%xmm12, %xmm12, %xmm12
	vsubss	%xmm12, %xmm4, %xmm12
	jmp	.LBB0_10
.Lfunc_end0:
	.size	ouro_mono_avx2, .Lfunc_end0-ouro_mono_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
