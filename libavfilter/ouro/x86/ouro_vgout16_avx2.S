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
	.quad	0x40efffe000000000
	.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_2:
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
	.byte	16
	.byte	17
	.byte	20
	.byte	21
	.byte	24
	.byte	25
	.byte	28
	.byte	29
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.text
	.globl	ouro_vgout16_avx2
	.p2align	4
	.type	ouro_vgout16_avx2,@function
ouro_vgout16_avx2:
	testq	%rsi, %rsi
	je	.LBB0_8
	vmovss	(%rdx), %xmm0
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%eax, %eax
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %rax
	andq	%rsi, %rax
	vbroadcastss	%xmm0, %ymm1
	leaq	(%rsi,%rsi), %rdx
	movabsq	$562949953421296, %rcx
	andq	%rdx, %rcx
	xorl	%edx, %edx
	vbroadcastss	.LCPI0_0(%rip), %ymm2
	vbroadcastsd	.LCPI0_1(%rip), %ymm3
	vxorpd	%xmm4, %xmm4, %xmm4
	vmovdqa	.LCPI0_2(%rip), %ymm5
	.p2align	4
.LBB0_4:
	vaddps	(%rdi,%rdx,2), %ymm2, %ymm6
	vminps	%ymm1, %ymm6, %ymm6
	vextractf128	$1, %ymm6, %xmm7
	vcvtps2pd	%xmm7, %ymm7
	vcvtps2pd	%xmm6, %ymm6
	vminpd	%ymm3, %ymm6, %ymm6
	vminpd	%ymm3, %ymm7, %ymm7
	vcmpltpd	%ymm7, %ymm4, %ymm8
	vcmpltpd	%ymm6, %ymm4, %ymm9
	vandpd	%ymm6, %ymm9, %ymm6
	vandpd	%ymm7, %ymm8, %ymm7
	vroundpd	$9, %ymm7, %ymm7
	vroundpd	$9, %ymm6, %ymm6
	vcvttpd2dq	%ymm6, %xmm6
	vcvttpd2dq	%ymm7, %xmm7
	vinsertf128	$1, %xmm7, %ymm6, %ymm6
	vpshufb	%ymm5, %ymm6, %ymm6
	vpermq	$232, %ymm6, %ymm6
	vmovdqu	%xmm6, (%r8,%rdx)
	addq	$16, %rdx
	cmpq	%rdx, %rcx
	jne	.LBB0_4
	cmpq	%rax, %rsi
	je	.LBB0_8
.LBB0_6:
	vmovss	.LCPI0_0(%rip), %xmm1
	vmovsd	.LCPI0_1(%rip), %xmm2
	vxorpd	%xmm3, %xmm3, %xmm3
	.p2align	4
.LBB0_7:
	vaddss	(%rdi,%rax,4), %xmm1, %xmm4
	vminss	%xmm0, %xmm4, %xmm4
	vcvtss2sd	%xmm4, %xmm4, %xmm4
	vminsd	%xmm2, %xmm4, %xmm4
	vmaxsd	%xmm3, %xmm4, %xmm4
	vroundsd	$9, %xmm4, %xmm4, %xmm4
	vcvttsd2si	%xmm4, %ecx
	movw	%cx, (%r8,%rax,2)
	incq	%rax
	cmpq	%rax, %rsi
	jne	.LBB0_7
.LBB0_8:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_vgout16_avx2, .Lfunc_end0-ouro_vgout16_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
