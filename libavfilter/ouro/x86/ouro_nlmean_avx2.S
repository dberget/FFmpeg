/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	0x3f800000
.LCPI0_1:
	.long	0x3f000000
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_2:
	.quad	0x406fe00000000000
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_3:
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
.LCPI0_4:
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
	.globl	ouro_nlmean_avx2
	.p2align	4
	.type	ouro_nlmean_avx2,@function
ouro_nlmean_avx2:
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
	vbroadcastss	.LCPI0_1(%rip), %xmm1
	vbroadcastsd	.LCPI0_2(%rip), %ymm2
	vxorpd	%xmm3, %xmm3, %xmm3
	vmovd	.LCPI0_4(%rip), %xmm4
	.p2align	4
.LBB0_4:
	vcvtps2pd	(%rdx,%r9,4), %ymm5
	vpmovzxbd	(%r8,%r9), %xmm6
	vcvtdq2pd	%xmm6, %ymm6
	vaddpd	%ymm6, %ymm5, %ymm5
	vcvtpd2ps	%ymm5, %xmm5
	vaddps	(%rdi,%r9,4), %xmm0, %xmm6
	vdivps	%xmm6, %xmm5, %xmm5
	vaddps	%xmm1, %xmm5, %xmm5
	vcvtps2pd	%xmm5, %ymm5
	vminpd	%ymm2, %ymm5, %ymm5
	vmaxpd	%ymm3, %ymm5, %ymm5
	vroundpd	$9, %ymm5, %ymm5
	vcvttpd2dq	%ymm5, %xmm5
	vpshufb	%xmm4, %xmm5, %xmm5
	vmovd	%xmm5, (%rax,%r9)
	addq	$4, %r9
	cmpq	%r9, %rcx
	jne	.LBB0_4
	cmpq	%rcx, %rsi
	je	.LBB0_8
.LBB0_6:
	vmovss	.LCPI0_0(%rip), %xmm0
	vmovss	.LCPI0_1(%rip), %xmm1
	vmovsd	.LCPI0_2(%rip), %xmm2
	vxorpd	%xmm3, %xmm3, %xmm3
	.p2align	4
.LBB0_7:
	vmovss	(%rdx,%rcx,4), %xmm4
	vcvtss2sd	%xmm4, %xmm4, %xmm4
	movzbl	(%r8,%rcx), %r9d
	vcvtsi2sd	%r9d, %xmm15, %xmm5
	vaddsd	%xmm5, %xmm4, %xmm4
	vcvtsd2ss	%xmm4, %xmm4, %xmm4
	vaddss	(%rdi,%rcx,4), %xmm0, %xmm5
	vdivss	%xmm5, %xmm4, %xmm4
	vaddss	%xmm1, %xmm4, %xmm4
	vcvtss2sd	%xmm4, %xmm4, %xmm4
	vminsd	%xmm2, %xmm4, %xmm4
	vmaxsd	%xmm3, %xmm4, %xmm4
	vroundsd	$9, %xmm4, %xmm4, %xmm4
	vcvttsd2si	%xmm4, %r9d
	movb	%r9b, (%rax,%rcx)
	incq	%rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_7
.LBB0_8:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_nlmean_avx2, .Lfunc_end0-ouro_nlmean_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
