/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	0x7fffffff
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_1:
	.quad	0x41d0000000000000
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
	.globl	ouro_gfout16_avx2
	.p2align	4
	.type	ouro_gfout16_avx2,@function
ouro_gfout16_avx2:
	testq	%rsi, %rsi
	je	.LBB0_8
	movq	24(%rsp), %rax
	movq	8(%rsp), %rcx
	vmovss	(%rcx), %xmm0
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %rcx
	andq	%rsi, %rcx
	vbroadcastss	%xmm0, %ymm1
	leaq	(%rsi,%rsi), %r10
	movabsq	$562949953421296, %r9
	andq	%r10, %r9
	xorl	%r10d, %r10d
	vbroadcastss	.LCPI0_0(%rip), %ymm2
	vbroadcastsd	.LCPI0_1(%rip), %ymm3
	vxorpd	%xmm4, %xmm4, %xmm4
	vmovdqa	.LCPI0_2(%rip), %ymm5
	.p2align	4
.LBB0_4:
	vcvtps2pd	(%rdi,%r10,2), %ymm6
	vcvtps2pd	16(%rdi,%r10,2), %ymm7
	vpmovzxwd	(%r8,%r10), %ymm8
	vcvtdq2pd	%xmm8, %ymm9
	vextracti128	$1, %ymm8, %xmm8
	vcvtdq2pd	%xmm8, %ymm8
	vmulpd	%ymm6, %ymm9, %ymm6
	vmulpd	%ymm7, %ymm8, %ymm7
	vmulps	(%rdx,%r10,2), %ymm1, %ymm8
	vcvtpd2ps	%ymm6, %xmm6
	vcvtpd2ps	%ymm7, %xmm7
	vinsertf128	$1, %xmm7, %ymm6, %ymm6
	vaddps	%ymm6, %ymm8, %ymm6
	vandps	%ymm2, %ymm6, %ymm7
	vextractf128	$1, %ymm7, %xmm8
	vcvtps2pd	%xmm8, %ymm8
	vcvtps2pd	%xmm7, %ymm7
	vminpd	%ymm3, %ymm7, %ymm7
	vminpd	%ymm3, %ymm8, %ymm8
	vcmpltpd	%ymm8, %ymm4, %ymm9
	vcmpltpd	%ymm7, %ymm4, %ymm10
	vandpd	%ymm7, %ymm10, %ymm7
	vandpd	%ymm8, %ymm9, %ymm8
	vroundpd	$9, %ymm8, %ymm8
	vroundpd	$9, %ymm7, %ymm7
	vcvttpd2dq	%ymm7, %xmm7
	vcvttpd2dq	%ymm8, %xmm8
	vinsertf128	$1, %xmm8, %ymm7, %ymm7
	vpshufb	%ymm5, %ymm7, %ymm7
	vpcmpgtd	%ymm6, %ymm4, %ymm6
	vextracti128	$1, %ymm6, %xmm8
	vpackssdw	%xmm8, %xmm6, %xmm8
	vpackssdw	%ymm0, %ymm6, %ymm6
	vpxor	%ymm6, %ymm7, %ymm6
	vpermq	$232, %ymm6, %ymm6
	vpsubw	%xmm8, %xmm6, %xmm6
	vmovdqu	%xmm6, (%rax,%r10)
	addq	$16, %r10
	cmpq	%r10, %r9
	jne	.LBB0_4
	cmpq	%rcx, %rsi
	je	.LBB0_8
.LBB0_6:
	vbroadcastss	.LCPI0_0(%rip), %xmm1
	vmovsd	.LCPI0_1(%rip), %xmm2
	vxorpd	%xmm3, %xmm3, %xmm3
	.p2align	4
.LBB0_7:
	vmovss	(%rdi,%rcx,4), %xmm4
	vcvtss2sd	%xmm4, %xmm4, %xmm4
	movzwl	(%r8,%rcx,2), %r9d
	vcvtsi2sd	%r9d, %xmm15, %xmm5
	vmulsd	%xmm5, %xmm4, %xmm4
	vmulss	(%rdx,%rcx,4), %xmm0, %xmm5
	vcvtsd2ss	%xmm4, %xmm4, %xmm4
	vaddss	%xmm4, %xmm5, %xmm4
	vandps	%xmm1, %xmm4, %xmm5
	vcvtss2sd	%xmm5, %xmm5, %xmm5
	vminsd	%xmm2, %xmm5, %xmm5
	vmaxsd	%xmm3, %xmm5, %xmm5
	vroundsd	$9, %xmm5, %xmm5, %xmm5
	vcvttsd2si	%xmm5, %r9d
	movl	%r9d, %r10d
	negl	%r10d
	vmovd	%xmm4, %r11d
	testl	%r11d, %r11d
	cmovnsl	%r9d, %r10d
	movw	%r10w, (%rax,%rcx,2)
	incq	%rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_7
.LBB0_8:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_gfout16_avx2, .Lfunc_end0-ouro_gfout16_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
