/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	0x3f800000
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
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
	.globl	ouro_xfmix8_avx2
	.p2align	4
	.type	ouro_xfmix8_avx2,@function
ouro_xfmix8_avx2:
	testq	%rsi, %rsi
	je	.LBB0_8
	movq	8(%rsp), %rax
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710652, %rcx
	andq	%rsi, %rcx
	xorl	%r9d, %r9d
	vbroadcastss	.LCPI0_0(%rip), %xmm0
	vbroadcastsd	.LCPI0_1(%rip), %ymm1
	vxorpd	%xmm2, %xmm2, %xmm2
	vmovd	.LCPI0_3(%rip), %xmm3
	.p2align	4
.LBB0_4:
	vpmovzxbd	(%rdi,%r9), %xmm4
	vcvtdq2pd	%xmm4, %ymm4
	vmovups	(%r8,%r9,4), %xmm5
	vcvtps2pd	%xmm5, %ymm6
	vmulpd	%ymm6, %ymm4, %ymm4
	vpmovzxbd	(%rdx,%r9), %xmm6
	vcvtdq2pd	%xmm6, %ymm6
	vsubps	%xmm5, %xmm0, %xmm5
	vcvtps2pd	%xmm5, %ymm5
	vmulpd	%ymm5, %ymm6, %ymm5
	vcvtpd2ps	%ymm5, %xmm5
	vcvtpd2ps	%ymm4, %xmm4
	vaddps	%xmm5, %xmm4, %xmm4
	vcvtps2pd	%xmm4, %ymm4
	vminpd	%ymm1, %ymm4, %ymm4
	vmaxpd	%ymm2, %ymm4, %ymm4
	vroundpd	$9, %ymm4, %ymm4
	vcvttpd2dq	%ymm4, %xmm4
	vpshufb	%xmm3, %xmm4, %xmm4
	vmovd	%xmm4, (%rax,%r9)
	addq	$4, %r9
	cmpq	%r9, %rcx
	jne	.LBB0_4
	cmpq	%rcx, %rsi
	je	.LBB0_8
.LBB0_6:
	vmovss	.LCPI0_0(%rip), %xmm0
	vmovsd	.LCPI0_1(%rip), %xmm1
	vxorpd	%xmm2, %xmm2, %xmm2
	.p2align	4
.LBB0_7:
	movzbl	(%rdi,%rcx), %r9d
	vcvtsi2sd	%r9d, %xmm15, %xmm3
	vmovss	(%r8,%rcx,4), %xmm4
	vcvtss2sd	%xmm4, %xmm4, %xmm5
	vmulsd	%xmm5, %xmm3, %xmm3
	movzbl	(%rdx,%rcx), %r9d
	vcvtsi2sd	%r9d, %xmm15, %xmm5
	vsubss	%xmm4, %xmm0, %xmm4
	vcvtss2sd	%xmm4, %xmm4, %xmm4
	vmulsd	%xmm4, %xmm5, %xmm4
	vcvtsd2ss	%xmm4, %xmm4, %xmm4
	vcvtsd2ss	%xmm3, %xmm3, %xmm3
	vaddss	%xmm4, %xmm3, %xmm3
	vcvtss2sd	%xmm3, %xmm3, %xmm3
	vminsd	%xmm1, %xmm3, %xmm3
	vmaxsd	%xmm2, %xmm3, %xmm3
	vroundsd	$9, %xmm3, %xmm3, %xmm3
	vcvttsd2si	%xmm3, %r9d
	movb	%r9b, (%rax,%rcx)
	incq	%rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_7
.LBB0_8:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_xfmix8_avx2, .Lfunc_end0-ouro_xfmix8_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
