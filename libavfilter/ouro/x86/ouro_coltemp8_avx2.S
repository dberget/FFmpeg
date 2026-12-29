/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	0x34000000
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
	.quad	0x406fe00000000000
	.quad	0x406fe00000000000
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
	.globl	ouro_coltemp8_avx2
	.p2align	4
	.type	ouro_coltemp8_avx2,@function
ouro_coltemp8_avx2:
	testq	%rsi, %rsi
	je	.LBB0_9
	pushq	%rbx
	subq	$16, %rsp
	movq	32(%rsp), %rax
	vcvtps2pd	(%rax), %xmm14
	vmovss	8(%rax), %xmm0
	vcvtss2sd	%xmm0, %xmm0, %xmm15
	vmovss	12(%rax), %xmm0
	vmovss	16(%rax), %xmm1
	xorl	%eax, %eax
	cmpq	$4, %rsi
	vmovaps	%xmm0, -112(%rsp)
	vmovaps	%xmm1, -128(%rsp)
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710652, %rcx
	andq	%rsi, %rcx
	vpbroadcastq	%xmm14, %ymm2
	vmovdqu	%ymm2, -16(%rsp)
	vbroadcastss	%xmm0, %xmm5
	vmovdqu	%ymm14, -80(%rsp)
	vpermq	$85, %ymm14, %ymm0
	vmovdqu	%ymm0, -48(%rsp)
	vmovaps	%xmm15, -96(%rsp)
	vbroadcastsd	%xmm15, %ymm7
	vbroadcastss	%xmm1, %xmm8
	xorl	%r9d, %r9d
	vbroadcastss	.LCPI0_0(%rip), %xmm9
	vbroadcastsd	.LCPI0_1(%rip), %ymm10
	vxorpd	%xmm11, %xmm11, %xmm11
	vmovd	.LCPI0_4(%rip), %xmm12
	.p2align	4
.LBB0_4:
	vpmovzxbd	(%rdi,%r9), %xmm0
	vcvtdq2pd	%xmm0, %ymm1
	vpmovzxbd	(%rdx,%r9), %xmm0
	vcvtdq2pd	%xmm0, %ymm0
	vpmovzxbd	(%r8,%r9), %xmm2
	vcvtdq2pd	%xmm2, %ymm15
	vmulpd	-16(%rsp), %ymm1, %ymm2
	vcvtpd2ps	%ymm2, %xmm2
	vcvtps2pd	%xmm2, %ymm2
	vsubpd	%ymm1, %ymm2, %ymm2
	vcvtpd2ps	%ymm2, %xmm2
	vmulps	%xmm2, %xmm5, %xmm2
	vcvtps2pd	%xmm2, %ymm2
	vaddpd	%ymm2, %ymm1, %ymm2
	vcvtpd2ps	%ymm2, %xmm14
	vcvtps2pd	%xmm14, %ymm2
	vmulpd	-48(%rsp), %ymm0, %ymm13
	vcvtpd2ps	%ymm13, %xmm13
	vcvtps2pd	%xmm13, %ymm13
	vsubpd	%ymm0, %ymm13, %ymm13
	vcvtpd2ps	%ymm13, %xmm13
	vmulps	%xmm5, %xmm13, %xmm13
	vcvtps2pd	%xmm13, %ymm13
	vaddpd	%ymm0, %ymm13, %ymm13
	vcvtpd2ps	%ymm13, %xmm13
	vcvtps2pd	%xmm13, %ymm3
	vcmpltps	%xmm13, %xmm14, %xmm4
	vpmovsxdq	%xmm4, %ymm4
	vblendvpd	%ymm4, %ymm3, %ymm2, %ymm4
	vcmpltps	%xmm14, %xmm13, %xmm6
	vpmovsxdq	%xmm6, %ymm6
	vblendvpd	%ymm6, %ymm3, %ymm2, %ymm2
	vmulpd	%ymm7, %ymm15, %ymm3
	vcvtpd2ps	%ymm3, %xmm3
	vcvtps2pd	%xmm3, %ymm3
	vsubpd	%ymm15, %ymm3, %ymm3
	vcvtpd2ps	%ymm3, %xmm3
	vmaxpd	%ymm1, %ymm0, %ymm6
	vminpd	%ymm1, %ymm0, %ymm1
	vmulps	%xmm3, %xmm5, %xmm0
	vcvtps2pd	%xmm0, %ymm0
	vaddpd	%ymm0, %ymm15, %ymm0
	vcvtpd2ps	%ymm0, %xmm0
	vmaxpd	%ymm6, %ymm15, %ymm3
	vminpd	%ymm1, %ymm15, %ymm1
	vaddpd	%ymm1, %ymm3, %ymm1
	vcvtps2pd	%xmm0, %ymm3
	vmaxpd	%ymm4, %ymm3, %ymm4
	vminpd	%ymm2, %ymm3, %ymm2
	vcvtpd2ps	%ymm1, %xmm1
	vaddpd	%ymm2, %ymm4, %ymm2
	vaddps	%xmm1, %xmm9, %xmm1
	vcvtpd2ps	%ymm2, %xmm2
	vaddps	%xmm2, %xmm9, %xmm2
	vdivps	%xmm2, %xmm1, %xmm1
	vmulps	%xmm1, %xmm14, %xmm2
	vsubps	%xmm14, %xmm2, %xmm2
	vmulps	%xmm2, %xmm8, %xmm2
	vaddps	%xmm2, %xmm14, %xmm2
	vcvtps2pd	%xmm2, %ymm2
	vminpd	%ymm10, %ymm2, %ymm2
	vmaxpd	%ymm11, %ymm2, %ymm2
	vroundpd	$9, %ymm2, %ymm2
	vcvttpd2dq	%ymm2, %xmm2
	vpshufb	%xmm12, %xmm2, %xmm2
	vmovd	%xmm2, (%rdi,%r9)
	vmulps	%xmm1, %xmm13, %xmm2
	vsubps	%xmm13, %xmm2, %xmm2
	vmulps	%xmm2, %xmm8, %xmm2
	vaddps	%xmm2, %xmm13, %xmm2
	vcvtps2pd	%xmm2, %ymm2
	vminpd	%ymm10, %ymm2, %ymm2
	vmaxpd	%ymm11, %ymm2, %ymm2
	vroundpd	$9, %ymm2, %ymm2
	vcvttpd2dq	%ymm2, %xmm2
	vpshufb	%xmm12, %xmm2, %xmm2
	vmovd	%xmm2, (%rdx,%r9)
	vmulps	%xmm0, %xmm1, %xmm1
	vsubps	%xmm0, %xmm1, %xmm1
	vmulps	%xmm1, %xmm8, %xmm1
	vaddps	%xmm0, %xmm1, %xmm0
	vcvtps2pd	%xmm0, %ymm0
	vminpd	%ymm10, %ymm0, %ymm0
	vmaxpd	%ymm11, %ymm0, %ymm0
	vroundpd	$9, %ymm0, %ymm0
	vcvttpd2dq	%ymm0, %xmm0
	vpshufb	%xmm12, %xmm0, %xmm0
	vmovd	%xmm0, (%r8,%r9)
	addq	$4, %r9
	cmpq	%r9, %rcx
	jne	.LBB0_4
	cmpq	%rcx, %rsi
	vmovupd	-80(%rsp), %ymm14
	vmovaps	-96(%rsp), %xmm15
	vmovaps	-112(%rsp), %xmm0
	vmovaps	-128(%rsp), %xmm1
	je	.LBB0_8
.LBB0_6:
	vbroadcastss	%xmm0, %xmm4
	vbroadcastss	%xmm1, %xmm5
	vbroadcastss	.LCPI0_0(%rip), %xmm6
	vmovddup	.LCPI0_1(%rip), %xmm7
	vxorps	%xmm8, %xmm8, %xmm8
	vmovsd	.LCPI0_1(%rip), %xmm9
	vxorpd	%xmm10, %xmm10, %xmm10
	.p2align	4
.LBB0_7:
	movzbl	(%r8,%rcx), %r9d
	vxorps	%xmm13, %xmm13, %xmm13
	vcvtsi2sd	%r9d, %xmm13, %xmm0
	movzbl	(%rdi,%rcx), %r9d
	vmovd	%r9d, %xmm1
	vpinsrb	$4, (%rdx,%rcx), %xmm1, %xmm1
	vcvtdq2pd	%xmm1, %xmm2
	vmulpd	%xmm2, %xmm14, %xmm1
	vcvtpd2ps	%xmm1, %xmm1
	vcvtps2pd	%xmm1, %xmm1
	vsubpd	%xmm2, %xmm1, %xmm1
	vcvtpd2ps	%xmm1, %xmm1
	vmulps	%xmm1, %xmm4, %xmm1
	vcvtps2pd	%xmm1, %xmm1
	vaddpd	%xmm1, %xmm2, %xmm1
	vcvtpd2ps	%xmm1, %xmm1
	vcvtss2sd	%xmm1, %xmm1, %xmm3
	vshufps	$225, %xmm1, %xmm1, %xmm11
	vmovshdup	%xmm1, %xmm12
	vcvtss2sd	%xmm12, %xmm12, %xmm12
	vshufpd	$1, %xmm2, %xmm2, %xmm13
	vcmpltpd	%xmm2, %xmm13, %xmm13
	vcmpltps	%xmm1, %xmm11, %xmm11
	vshufpd	$1, %xmm12, %xmm2, %xmm12
	vunpcklpd	%xmm3, %xmm2, %xmm2
	vshufps	$94, %xmm11, %xmm13, %xmm3
	vblendvpd	%xmm3, %xmm12, %xmm2, %xmm3
	vshufps	$4, %xmm11, %xmm13, %xmm11
	vblendvpd	%xmm11, %xmm12, %xmm2, %xmm2
	vmulsd	%xmm0, %xmm15, %xmm11
	vcvtsd2ss	%xmm11, %xmm11, %xmm11
	vcvtss2sd	%xmm11, %xmm11, %xmm11
	vsubsd	%xmm0, %xmm11, %xmm11
	vcvtsd2ss	%xmm11, %xmm11, %xmm11
	vmulss	-112(%rsp), %xmm11, %xmm11
	vcvtss2sd	%xmm11, %xmm11, %xmm11
	vaddsd	%xmm0, %xmm11, %xmm11
	vcvtsd2ss	%xmm11, %xmm11, %xmm11
	vcvtss2sd	%xmm11, %xmm11, %xmm12
	vmovlhps	%xmm12, %xmm0, %xmm0
	vmaxpd	%xmm3, %xmm0, %xmm3
	vminpd	%xmm2, %xmm0, %xmm0
	vaddpd	%xmm0, %xmm3, %xmm0
	vcvtpd2ps	%xmm0, %xmm0
	vaddps	%xmm6, %xmm0, %xmm0
	vmovshdup	%xmm0, %xmm2
	vdivps	%xmm2, %xmm0, %xmm0
	vbroadcastss	%xmm0, %xmm2
	vmulps	%xmm1, %xmm2, %xmm2
	vsubps	%xmm1, %xmm2, %xmm2
	vmulps	%xmm2, %xmm5, %xmm2
	vaddps	%xmm1, %xmm2, %xmm1
	vcvtps2pd	%xmm1, %xmm1
	vminpd	%xmm7, %xmm1, %xmm1
	vroundsd	$9, %xmm1, %xmm1, %xmm2
	vcvttsd2si	%xmm2, %r9d
	vshufpd	$1, %xmm1, %xmm1, %xmm2
	vroundsd	$9, %xmm2, %xmm2, %xmm2
	vcvttsd2si	%xmm2, %r10d
	vmulss	%xmm0, %xmm11, %xmm0
	vsubss	%xmm11, %xmm0, %xmm0
	vmulss	-128(%rsp), %xmm0, %xmm0
	vaddss	%xmm0, %xmm11, %xmm0
	vcvtss2sd	%xmm0, %xmm0, %xmm0
	vminsd	%xmm9, %xmm0, %xmm0
	vmaxsd	%xmm10, %xmm0, %xmm0
	vroundsd	$9, %xmm0, %xmm0, %xmm0
	vcvttsd2si	%xmm0, %r11d
	vcmpltpd	%xmm1, %xmm8, %xmm0
	vmovmskpd	%xmm0, %ebx
	testb	$1, %bl
	cmovel	%eax, %r9d
	movb	%r9b, (%rdi,%rcx)
	testb	$2, %bl
	cmovel	%eax, %r10d
	movb	%r10b, (%rdx,%rcx)
	movb	%r11b, (%r8,%rcx)
	incq	%rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_7
.LBB0_8:
	addq	$16, %rsp
	popq	%rbx
.LBB0_9:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_coltemp8_avx2, .Lfunc_end0-ouro_coltemp8_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
