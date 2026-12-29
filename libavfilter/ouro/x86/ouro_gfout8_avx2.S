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
	.globl	ouro_gfout8_avx2
	.p2align	4
	.type	ouro_gfout8_avx2,@function
ouro_gfout8_avx2:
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
	vbroadcastss	.LCPI0_0(%rip), %ymm2
	vbroadcastsd	.LCPI0_1(%rip), %ymm3
	xorl	%r9d, %r9d
	vxorpd	%xmm4, %xmm4, %xmm4
	vmovd	.LCPI0_3(%rip), %xmm5
	vpxor	%xmm6, %xmm6, %xmm6
	.p2align	4
.LBB0_4:
	vcvtps2pd	(%rdi,%r9,4), %ymm7
	vcvtps2pd	16(%rdi,%r9,4), %ymm8
	vpmovzxbd	(%r8,%r9), %ymm9
	vcvtdq2pd	%xmm9, %ymm10
	vmulpd	%ymm7, %ymm10, %ymm7
	vextracti128	$1, %ymm9, %xmm9
	vcvtdq2pd	%xmm9, %ymm9
	vmulpd	%ymm9, %ymm8, %ymm8
	vmulps	(%rdx,%r9,4), %ymm1, %ymm9
	vcvtpd2ps	%ymm7, %xmm7
	vcvtpd2ps	%ymm8, %xmm8
	vinsertf128	$1, %xmm8, %ymm7, %ymm7
	vaddps	%ymm7, %ymm9, %ymm7
	vandps	%ymm2, %ymm7, %ymm8
	vextractf128	$1, %ymm8, %xmm9
	vcvtps2pd	%xmm9, %ymm9
	vcvtps2pd	%xmm8, %ymm8
	vminpd	%ymm3, %ymm8, %ymm8
	vminpd	%ymm3, %ymm9, %ymm9
	vcmpltpd	%ymm9, %ymm4, %ymm10
	vcmpltpd	%ymm8, %ymm4, %ymm11
	vandpd	%ymm8, %ymm11, %ymm8
	vandpd	%ymm9, %ymm10, %ymm9
	vroundpd	$9, %ymm8, %ymm8
	vcvttpd2dq	%ymm8, %xmm8
	vroundpd	$9, %ymm9, %ymm9
	vcvttpd2dq	%ymm9, %xmm9
	vpshufb	%xmm5, %xmm9, %xmm9
	vpshufb	%xmm5, %xmm8, %xmm8
	vpunpckldq	%xmm9, %xmm8, %xmm8
	vpsubb	%xmm8, %xmm6, %xmm9
	vextractf128	$1, %ymm7, %xmm10
	vpackssdw	%xmm10, %xmm7, %xmm7
	vpacksswb	%xmm7, %xmm7, %xmm7
	vpblendvb	%xmm7, %xmm9, %xmm8, %xmm7
	vmovq	%xmm7, (%rax,%r9)
	addq	$8, %r9
	cmpq	%r9, %rcx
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
	movzbl	(%r8,%rcx), %r9d
	vcvtsi2sd	%r9d, %xmm15, %xmm5
	vmulss	(%rdx,%rcx,4), %xmm0, %xmm6
	vmulsd	%xmm5, %xmm4, %xmm4
	vcvtsd2ss	%xmm4, %xmm4, %xmm4
	vaddss	%xmm4, %xmm6, %xmm4
	vandps	%xmm1, %xmm4, %xmm5
	vcvtss2sd	%xmm5, %xmm5, %xmm5
	vminsd	%xmm2, %xmm5, %xmm5
	vmaxsd	%xmm3, %xmm5, %xmm5
	vroundsd	$9, %xmm5, %xmm5, %xmm5
	vcvttsd2si	%xmm5, %r9d
	movl	%r9d, %r10d
	negb	%r10b
	vmovd	%xmm4, %r11d
	testl	%r11d, %r11d
	movzbl	%r10b, %r10d
	cmovnsl	%r9d, %r10d
	movb	%r10b, (%rax,%rcx)
	incq	%rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_7
.LBB0_8:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_gfout8_avx2, .Lfunc_end0-ouro_gfout8_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
