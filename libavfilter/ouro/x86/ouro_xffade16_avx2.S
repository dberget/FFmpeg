/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_0:
	.quad	0x40efffe000000000
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_1:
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
.LCPI0_2:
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
	.globl	ouro_xffade16_avx2
	.p2align	4
	.type	ouro_xffade16_avx2,@function
ouro_xffade16_avx2:
	testq	%rsi, %rsi
	je	.LBB0_14
	movq	8(%rsp), %rax
	vcvtps2pd	(%r8), %xmm0
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %r8
	vbroadcastsd	%xmm0, %ymm1
	cmpq	$16, %rsi
	jae	.LBB0_5
	xorl	%ecx, %ecx
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %rcx
	andq	%r8, %rcx
	vpermpd	$85, %ymm0, %ymm2
	leaq	(%rsi,%rsi), %r10
	movabsq	$562949953421280, %r9
	andq	%r10, %r9
	xorl	%r10d, %r10d
	vbroadcastsd	.LCPI0_0(%rip), %ymm3
	vxorpd	%xmm4, %xmm4, %xmm4
	.p2align	4
.LBB0_6:
	vpmovzxwd	16(%rdi,%r10), %ymm5
	vpmovzxwd	(%rdi,%r10), %ymm6
	vcvtdq2pd	%xmm6, %ymm7
	vextracti128	$1, %ymm6, %xmm6
	vcvtdq2pd	%xmm6, %ymm6
	vcvtdq2pd	%xmm5, %ymm8
	vextracti128	$1, %ymm5, %xmm5
	vcvtdq2pd	%xmm5, %ymm5
	vpmovzxwd	16(%rdx,%r10), %ymm9
	vpmovzxwd	(%rdx,%r10), %ymm10
	vcvtdq2pd	%xmm10, %ymm11
	vextracti128	$1, %ymm10, %xmm10
	vcvtdq2pd	%xmm10, %ymm10
	vcvtdq2pd	%xmm9, %ymm12
	vextracti128	$1, %ymm9, %xmm9
	vcvtdq2pd	%xmm9, %ymm9
	vmulpd	%ymm2, %ymm12, %ymm12
	vmulpd	%ymm2, %ymm10, %ymm10
	vmulpd	%ymm2, %ymm11, %ymm11
	vcvtpd2ps	%ymm11, %xmm11
	vcvtpd2ps	%ymm10, %xmm10
	vcvtpd2ps	%ymm12, %xmm12
	vmulpd	%ymm2, %ymm9, %ymm9
	vcvtpd2ps	%ymm9, %xmm9
	vmulpd	%ymm5, %ymm1, %ymm5
	vmulpd	%ymm1, %ymm8, %ymm8
	vmulpd	%ymm7, %ymm1, %ymm7
	vcvtpd2ps	%ymm7, %xmm7
	vmulpd	%ymm6, %ymm1, %ymm6
	vcvtpd2ps	%ymm6, %xmm6
	vaddps	%xmm6, %xmm10, %xmm6
	vcvtpd2ps	%ymm8, %xmm8
	vcvtpd2ps	%ymm5, %xmm5
	vaddps	%xmm12, %xmm8, %xmm8
	vaddps	%xmm5, %xmm9, %xmm5
	vcvtps2pd	%xmm5, %ymm5
	vcvtps2pd	%xmm8, %ymm8
	vcvtps2pd	%xmm6, %ymm6
	vaddps	%xmm7, %xmm11, %xmm7
	vcvtps2pd	%xmm7, %ymm7
	vminpd	%ymm3, %ymm7, %ymm7
	vminpd	%ymm3, %ymm6, %ymm6
	vminpd	%ymm3, %ymm8, %ymm8
	vminpd	%ymm3, %ymm5, %ymm5
	vcmpltpd	%ymm5, %ymm4, %ymm9
	vcmpltpd	%ymm8, %ymm4, %ymm10
	vcmpltpd	%ymm6, %ymm4, %ymm11
	vcmpltpd	%ymm7, %ymm4, %ymm12
	vandpd	%ymm7, %ymm12, %ymm7
	vandpd	%ymm6, %ymm11, %ymm6
	vandpd	%ymm8, %ymm10, %ymm8
	vandpd	%ymm5, %ymm9, %ymm5
	vroundpd	$9, %ymm5, %ymm5
	vroundpd	$9, %ymm8, %ymm8
	vroundpd	$9, %ymm7, %ymm7
	vcvttpd2dq	%ymm7, %xmm7
	vroundpd	$9, %ymm6, %ymm6
	vcvttpd2dq	%ymm6, %xmm6
	vinsertf128	$1, %xmm6, %ymm7, %ymm6
	vcvttpd2dq	%ymm8, %xmm7
	vcvttpd2dq	%ymm5, %xmm5
	vinsertf128	$1, %xmm5, %ymm7, %ymm5
	vpblendw	$170, %ymm4, %ymm5, %ymm5
	vpblendw	$170, %ymm4, %ymm6, %ymm6
	vpackusdw	%ymm5, %ymm6, %ymm5
	vpermq	$216, %ymm5, %ymm5
	vmovdqu	%ymm5, (%rax,%r10)
	addq	$32, %r10
	cmpq	%r10, %r9
	jne	.LBB0_6
	cmpq	%rcx, %rsi
	je	.LBB0_14
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%rcx, %r9
	addq	$12, %r8
	movq	%r8, %rcx
	andq	%rsi, %rcx
	vpermpd	$85, %ymm0, %ymm2
	vbroadcastsd	.LCPI0_0(%rip), %ymm3
	vxorpd	%xmm4, %xmm4, %xmm4
	vmovq	.LCPI0_2(%rip), %xmm5
	.p2align	4
.LBB0_10:
	vpmovzxwd	(%rdi,%r9,2), %xmm6
	vcvtdq2pd	%xmm6, %ymm6
	vpmovzxwd	(%rdx,%r9,2), %xmm7
	vcvtdq2pd	%xmm7, %ymm7
	vmulpd	%ymm7, %ymm2, %ymm7
	vcvtpd2ps	%ymm7, %xmm7
	vmulpd	%ymm6, %ymm1, %ymm6
	vcvtpd2ps	%ymm6, %xmm6
	vaddps	%xmm7, %xmm6, %xmm6
	vcvtps2pd	%xmm6, %ymm6
	vminpd	%ymm3, %ymm6, %ymm6
	vmaxpd	%ymm4, %ymm6, %ymm6
	vroundpd	$9, %ymm6, %ymm6
	vcvttpd2dq	%ymm6, %xmm6
	vpshufb	%xmm5, %xmm6, %xmm6
	vmovq	%xmm6, (%rax,%r9,2)
	addq	$4, %r9
	cmpq	%r9, %rcx
	jne	.LBB0_10
	cmpq	%rcx, %rsi
	je	.LBB0_14
.LBB0_12:
	vmovsd	.LCPI0_0(%rip), %xmm1
	vxorpd	%xmm2, %xmm2, %xmm2
	.p2align	4
.LBB0_13:
	movzwl	(%rdi,%rcx,2), %r8d
	vmovd	%r8d, %xmm3
	vpinsrw	$1, (%rdx,%rcx,2), %xmm3, %xmm3
	vpmovzxwd	%xmm3, %xmm3
	vcvtdq2pd	%xmm3, %xmm3
	vmulpd	%xmm3, %xmm0, %xmm3
	vcvtpd2ps	%xmm3, %xmm3
	vmovshdup	%xmm3, %xmm4
	vaddss	%xmm3, %xmm4, %xmm3
	vcvtss2sd	%xmm3, %xmm3, %xmm3
	vminsd	%xmm1, %xmm3, %xmm3
	vmaxsd	%xmm2, %xmm3, %xmm3
	vroundsd	$9, %xmm3, %xmm3, %xmm3
	vcvttsd2si	%xmm3, %r8d
	movw	%r8w, (%rax,%rcx,2)
	incq	%rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_13
.LBB0_14:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_xffade16_avx2, .Lfunc_end0-ouro_xffade16_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
