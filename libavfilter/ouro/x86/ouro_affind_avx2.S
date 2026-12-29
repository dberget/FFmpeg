/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_0:
	.quad	0x40dfffc000000000
.LCPI0_2:
	.quad	0x3ff0000000000000
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_1:
	.long	0x3fc00000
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
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_5:
	.quad	0x40dfffc000000000
	.quad	0x40dfffc000000000
.LCPI0_6:
	.quad	0x3ff0000000000000
	.quad	0x3ff0000000000000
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
	.text
	.globl	ouro_affind_avx2
	.p2align	4
	.type	ouro_affind_avx2,@function
ouro_affind_avx2:
	testq	%rsi, %rsi
	je	.LBB0_9
	subq	$120, %rsp
	movq	128(%rsp), %rax
	vmovupd	(%r8), %xmm2
	vmovsd	16(%r8), %xmm3
	vmovq	(%rax), %xmm0
	movl	8(%rax), %eax
	vshufpd	$1, %xmm2, %xmm2, %xmm4
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %rcx
	andq	%rsi, %rcx
	vbroadcastss	%xmm2, %ymm1
	vmovupd	%ymm1, 80(%rsp)
	vmovshdup	%xmm2, %xmm1
	vbroadcastss	%xmm1, %ymm1
	vmovups	%ymm1, 48(%rsp)
	vmovapd	%xmm4, -128(%rsp)
	vbroadcastss	%xmm4, %ymm1
	vmovupd	%ymm1, 16(%rsp)
	vmovaps	%xmm2, -96(%rsp)
	vshufps	$255, %xmm2, %xmm2, %xmm1
	vbroadcastss	%xmm1, %ymm1
	vmovups	%ymm1, -16(%rsp)
	vbroadcastss	%xmm3, %ymm1
	vmovups	%ymm1, -48(%rsp)
	vmovaps	%xmm3, -112(%rsp)
	vmovshdup	%xmm3, %xmm1
	vbroadcastss	%xmm1, %ymm1
	vmovups	%ymm1, -80(%rsp)
	vpbroadcastd	%xmm0, %ymm10
	vpshufd	$85, %xmm0, %xmm1
	vpbroadcastd	%xmm1, %ymm11
	vmovd	%eax, %xmm1
	vpbroadcastd	%xmm1, %ymm12
	leaq	(,%rsi,4), %r9
	movabsq	$1125899906842592, %r8
	andq	%r9, %r8
	xorl	%r9d, %r9d
	vbroadcastsd	.LCPI0_0(%rip), %ymm13
	vbroadcastss	.LCPI0_1(%rip), %ymm14
	vbroadcastsd	.LCPI0_2(%rip), %ymm15
	vxorps	%xmm3, %xmm3, %xmm3
	vmovd	.LCPI0_7(%rip), %xmm2
	.p2align	4
.LBB0_4:
	vmovups	(%rdx,%r9), %ymm1
	vmulps	80(%rsp), %ymm1, %ymm4
	vaddps	48(%rsp), %ymm4, %ymm4
	vaddps	16(%rsp), %ymm4, %ymm6
	vextractf128	$1, %ymm6, %xmm4
	vcvtps2pd	%xmm4, %ymm4
	vcvtps2pd	%xmm6, %ymm5
	vmulps	-16(%rsp), %ymm1, %ymm1
	vaddps	-48(%rsp), %ymm1, %ymm1
	vaddps	-80(%rsp), %ymm1, %ymm1
	vextractf128	$1, %ymm1, %xmm7
	vcvtps2pd	%xmm7, %ymm7
	vcvtps2pd	%xmm1, %ymm8
	vminpd	%ymm13, %ymm5, %ymm5
	vminpd	%ymm13, %ymm4, %ymm4
	vcmpltpd	%ymm5, %ymm3, %ymm9
	vandpd	%ymm5, %ymm9, %ymm5
	vcmpltpd	%ymm4, %ymm3, %ymm9
	vandpd	%ymm4, %ymm9, %ymm4
	vroundpd	$9, %ymm4, %ymm4
	vroundpd	$9, %ymm5, %ymm5
	vcvttpd2dq	%ymm5, %xmm5
	vcvttpd2dq	%ymm4, %xmm4
	vminpd	%ymm13, %ymm8, %ymm8
	vminpd	%ymm13, %ymm7, %ymm7
	vcmpltpd	%ymm8, %ymm3, %ymm9
	vandpd	%ymm8, %ymm9, %ymm8
	vcmpltpd	%ymm7, %ymm3, %ymm9
	vandpd	%ymm7, %ymm9, %ymm7
	vroundpd	$9, %ymm7, %ymm7
	vroundpd	$9, %ymm8, %ymm8
	vcvttpd2dq	%ymm8, %xmm8
	vcvttpd2dq	%ymm7, %xmm7
	vinsertf128	$1, %xmm4, %ymm5, %ymm5
	vinsertf128	$1, %xmm7, %ymm8, %ymm4
	vaddps	%ymm6, %ymm14, %ymm6
	vextractf128	$1, %ymm6, %xmm7
	vcvtps2pd	%xmm7, %ymm7
	vcvtps2pd	%xmm6, %ymm6
	vminpd	%ymm15, %ymm6, %ymm6
	vminpd	%ymm15, %ymm7, %ymm7
	vcmpltpd	%ymm7, %ymm3, %ymm8
	vcmpltpd	%ymm6, %ymm3, %ymm9
	vandpd	%ymm6, %ymm9, %ymm6
	vandpd	%ymm7, %ymm8, %ymm7
	vaddps	%ymm1, %ymm14, %ymm1
	vextractf128	$1, %ymm1, %xmm8
	vcvtps2pd	%xmm8, %ymm8
	vcvtps2pd	%xmm1, %ymm1
	vminpd	%ymm15, %ymm1, %ymm1
	vminpd	%ymm15, %ymm8, %ymm8
	vcmpltpd	%ymm1, %ymm3, %ymm9
	vandpd	%ymm1, %ymm9, %ymm1
	vcmpltpd	%ymm8, %ymm3, %ymm9
	vandpd	%ymm8, %ymm9, %ymm8
	vroundpd	$9, %ymm7, %ymm7
	vroundpd	$9, %ymm6, %ymm6
	vcvttpd2dq	%ymm6, %xmm6
	vcvttpd2dq	%ymm7, %xmm7
	vpshufb	%xmm2, %xmm7, %xmm7
	vpshufb	%xmm2, %xmm6, %xmm6
	vroundpd	$9, %ymm8, %ymm8
	vroundpd	$9, %ymm1, %ymm1
	vcvttpd2dq	%ymm1, %xmm1
	vcvttpd2dq	%ymm8, %xmm8
	vpunpckldq	%xmm7, %xmm6, %xmm6
	vpshufb	%xmm2, %xmm8, %xmm7
	vpshufb	%xmm2, %xmm1, %xmm1
	vpunpckldq	%xmm7, %xmm1, %xmm1
	vpaddb	%xmm1, %xmm6, %xmm1
	vpblendw	$170, %ymm3, %ymm5, %ymm5
	vpcmpgtd	%ymm5, %ymm10, %ymm6
	vpblendw	$170, %ymm3, %ymm4, %ymm4
	vpcmpgtd	%ymm4, %ymm11, %ymm7
	vpand	%ymm7, %ymm6, %ymm6
	vextracti128	$1, %ymm6, %xmm7
	vpackssdw	%xmm7, %xmm6, %xmm6
	vpcmpeqb	.LCPI0_4(%rip), %xmm1, %xmm1
	vpmovsxbw	%xmm1, %xmm1
	vpand	%xmm1, %xmm6, %xmm1
	vpmulld	%ymm12, %ymm4, %ymm4
	vpaddd	%ymm5, %ymm4, %ymm4
	vpmovsxwd	%xmm1, %ymm1
	vpcmpeqd	%ymm5, %ymm5, %ymm5
	vblendvps	%ymm1, %ymm4, %ymm5, %ymm1
	vmovups	%ymm1, (%rdi,%r9)
	addq	$32, %r9
	cmpq	%r9, %r8
	jne	.LBB0_4
	cmpq	%rcx, %rsi
	vmovaps	-96(%rsp), %xmm2
	vmovaps	-112(%rsp), %xmm3
	vmovapd	-128(%rsp), %xmm4
	je	.LBB0_8
.LBB0_6:
	vshufps	$227, %xmm2, %xmm2, %xmm1
	vblendps	$2, %xmm2, %xmm3, %xmm2
	vblendps	$2, %xmm3, %xmm4, %xmm3
	vshufps	$225, %xmm3, %xmm3, %xmm3
	vmovddup	.LCPI0_0(%rip), %xmm4
	vxorps	%xmm5, %xmm5, %xmm5
	vbroadcastss	.LCPI0_1(%rip), %xmm6
	vmovddup	.LCPI0_2(%rip), %xmm7
	vpcmpeqd	%xmm8, %xmm8, %xmm8
	movl	$-1, %r8d
	.p2align	4
.LBB0_7:
	vbroadcastss	(%rdx,%rcx,4), %xmm9
	vmulps	%xmm1, %xmm9, %xmm9
	vaddps	%xmm2, %xmm9, %xmm9
	vaddps	%xmm3, %xmm9, %xmm9
	vcvtps2pd	%xmm9, %xmm10
	vminpd	%xmm4, %xmm10, %xmm10
	vmaxpd	%xmm5, %xmm10, %xmm10
	vroundpd	$9, %xmm10, %xmm10
	vcvttpd2dq	%xmm10, %xmm10
	vaddps	%xmm6, %xmm9, %xmm9
	vcvtps2pd	%xmm9, %xmm9
	vminpd	%xmm7, %xmm9, %xmm9
	vmaxpd	%xmm5, %xmm9, %xmm9
	vroundpd	$9, %xmm9, %xmm9
	vcvttpd2dq	%xmm9, %xmm9
	vshufps	$85, %xmm9, %xmm9, %xmm11
	vpblendw	$5, %xmm10, %xmm5, %xmm12
	vpshufd	$225, %xmm12, %xmm12
	vpcmpgtd	%xmm12, %xmm0, %xmm12
	vpaddb	%xmm9, %xmm11, %xmm9
	vpextrw	$0, %xmm10, %r9d
	vmovd	%xmm9, %r10d
	imull	%eax, %r9d
	vpextrw	$2, %xmm10, %r11d
	addl	%r9d, %r11d
	cmpb	$2, %r10b
	cmovnel	%r8d, %r11d
	vpmovsxdq	%xmm12, %xmm9
	vtestpd	%xmm8, %xmm9
	cmovael	%r8d, %r11d
	movl	%r11d, (%rdi,%rcx,4)
	incq	%rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_7
.LBB0_8:
	addq	$120, %rsp
.LBB0_9:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_affind_avx2, .Lfunc_end0-ouro_affind_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
