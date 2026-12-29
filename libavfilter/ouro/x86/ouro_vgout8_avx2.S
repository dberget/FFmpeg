/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	0x3f000000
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
.LCPI0_5:
	.byte	0
	.byte	4
	.byte	8
	.byte	12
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
	.text
	.globl	ouro_vgout8_avx2
	.p2align	4
	.type	ouro_vgout8_avx2,@function
ouro_vgout8_avx2:
	testq	%rsi, %rsi
	je	.LBB0_14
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
	xorl	%r8d, %r8d
	vbroadcastsd	.LCPI0_1(%rip), %ymm0
	vbroadcastss	.LCPI0_0(%rip), %xmm1
	vxorpd	%xmm2, %xmm2, %xmm2
	vmovd	.LCPI0_4(%rip), %xmm3
	vmovq	.LCPI0_5(%rip), %xmm4
	.p2align	4
.LBB0_6:
	vaddps	(%rdi,%r8,4), %xmm1, %xmm5
	vaddps	16(%rdi,%r8,4), %xmm1, %xmm6
	vaddps	32(%rdi,%r8,4), %xmm1, %xmm7
	vaddps	48(%rdi,%r8,4), %xmm1, %xmm8
	vcvtps2pd	%xmm5, %ymm5
	vcvtps2pd	%xmm6, %ymm6
	vcvtps2pd	%xmm7, %ymm7
	vcvtps2pd	%xmm8, %ymm8
	vminpd	%ymm0, %ymm5, %ymm5
	vminpd	%ymm0, %ymm6, %ymm6
	vminpd	%ymm0, %ymm7, %ymm7
	vminpd	%ymm0, %ymm8, %ymm8
	vmaxpd	%ymm2, %ymm5, %ymm5
	vmaxpd	%ymm2, %ymm6, %ymm6
	vmaxpd	%ymm2, %ymm7, %ymm7
	vmaxpd	%ymm2, %ymm8, %ymm8
	vroundpd	$9, %ymm5, %ymm5
	vroundpd	$9, %ymm6, %ymm6
	vroundpd	$9, %ymm7, %ymm7
	vroundpd	$9, %ymm8, %ymm8
	vcvttpd2dq	%ymm5, %xmm5
	vcvttpd2dq	%ymm6, %xmm6
	vcvttpd2dq	%ymm7, %xmm7
	vcvttpd2dq	%ymm8, %xmm8
	vpshufb	%xmm3, %xmm5, %xmm5
	vpshufb	%xmm3, %xmm6, %xmm6
	vpunpckldq	%xmm6, %xmm5, %xmm5
	vpshufb	%xmm4, %xmm8, %xmm6
	vpshufb	%xmm4, %xmm7, %xmm7
	vpunpckldq	%xmm6, %xmm7, %xmm6
	vpblendd	$12, %xmm6, %xmm5, %xmm5
	vmovdqu	%xmm5, (%rdx,%r8)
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
	vbroadcastss	.LCPI0_0(%rip), %xmm0
	vbroadcastsd	.LCPI0_1(%rip), %ymm1
	vxorpd	%xmm2, %xmm2, %xmm2
	vmovd	.LCPI0_4(%rip), %xmm3
	.p2align	4
.LBB0_10:
	vaddps	(%rdi,%r8,4), %xmm0, %xmm4
	vcvtps2pd	%xmm4, %ymm4
	vminpd	%ymm1, %ymm4, %ymm4
	vmaxpd	%ymm2, %ymm4, %ymm4
	vroundpd	$9, %ymm4, %ymm4
	vcvttpd2dq	%ymm4, %xmm4
	vpshufb	%xmm3, %xmm4, %xmm4
	vmovd	%xmm4, (%rdx,%r8)
	addq	$4, %r8
	cmpq	%r8, %rax
	jne	.LBB0_10
	cmpq	%rax, %rsi
	je	.LBB0_14
.LBB0_12:
	vmovss	.LCPI0_0(%rip), %xmm0
	vmovsd	.LCPI0_1(%rip), %xmm1
	vxorpd	%xmm2, %xmm2, %xmm2
	.p2align	4
.LBB0_13:
	vaddss	(%rdi,%rax,4), %xmm0, %xmm3
	vcvtss2sd	%xmm3, %xmm3, %xmm3
	vminsd	%xmm1, %xmm3, %xmm3
	vmaxsd	%xmm2, %xmm3, %xmm3
	vroundsd	$9, %xmm3, %xmm3, %xmm3
	vcvttsd2si	%xmm3, %ecx
	movb	%cl, (%rdx,%rax)
	incq	%rax
	cmpq	%rax, %rsi
	jne	.LBB0_13
.LBB0_14:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_vgout8_avx2, .Lfunc_end0-ouro_vgout8_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
