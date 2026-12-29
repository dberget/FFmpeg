/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_0:
	.quad	0x4022000000000000
.LCPI0_1:
	.quad	0x3ff0000000000000
.LCPI0_2:
	.quad	0x43dfffffffffffff
	.text
	.globl	ouro_cksoft8_avx2
	.p2align	4
	.type	ouro_cksoft8_avx2,@function
ouro_cksoft8_avx2:
	testq	%rsi, %rsi
	je	.LBB0_10
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	movq	72(%rsp), %rax
	movq	40(%rsp), %rcx
	movq	56(%rsp), %rdi
	vmovsd	(%rdi), %xmm0
	vmovsd	8(%rdi), %xmm1
	vmovsd	16(%rdi), %xmm2
	vmovupd	(%rdx), %xmm7
	vmovupd	(%r8), %xmm6
	vmovsd	(%rcx), %xmm9
	vmovsd	8(%rcx), %xmm8
	movabsq	$9223372036854775807, %rdi
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%r9d, %r9d
	vunpckhpd	%xmm6, %xmm7, %xmm3
	vunpcklpd	%xmm6, %xmm7, %xmm10
	jmp	.LBB0_7
.LBB0_3:
	movabsq	$281474976710652, %r9
	andq	%rsi, %r9
	vbroadcastsd	%xmm0, %ymm3
	vbroadcastsd	%xmm1, %ymm4
	vbroadcastsd	%xmm2, %ymm5
	vbroadcastsd	%xmm8, %ymm12
	vbroadcastsd	%xmm9, %ymm15
	vinsertf128	$1, %xmm6, %ymm0, %ymm10
	vbroadcastsd	%xmm6, %ymm8
	vinsertf128	$1, %xmm7, %ymm0, %ymm6
	vbroadcastsd	%xmm7, %ymm14
	xorl	%r10d, %r10d
	vmovsd	.LCPI0_2(%rip), %xmm11
	xorl	%r11d, %r11d
	.p2align	4
.LBB0_4:
	vmovapd	%ymm6, %ymm13
	vmovapd	%ymm10, %ymm7
	vmovapd	%ymm12, %ymm9
	vmovupd	16(%rdx,%r11,8), %ymm6
	vperm2f128	$33, %ymm6, %ymm13, %ymm10
	vshufpd	$5, %ymm6, %ymm10, %ymm13
	vperm2f128	$33, %ymm13, %ymm14, %ymm12
	vunpckhpd	%ymm10, %ymm12, %ymm10
	vaddpd	%ymm13, %ymm10, %ymm10
	vaddpd	%ymm6, %ymm10, %ymm12
	vmovupd	16(%r8,%r11,8), %ymm10
	vperm2f128	$33, %ymm10, %ymm7, %ymm7
	vshufpd	$5, %ymm10, %ymm7, %ymm14
	vperm2f128	$33, %ymm14, %ymm8, %ymm8
	vunpckhpd	%ymm7, %ymm8, %ymm7
	vaddpd	%ymm7, %ymm12, %ymm7
	vaddpd	%ymm7, %ymm14, %ymm7
	vaddpd	%ymm7, %ymm10, %ymm7
	vmovupd	16(%rcx,%r11,8), %ymm12
	vperm2f128	$33, %ymm12, %ymm9, %ymm9
	vshufpd	$5, %ymm12, %ymm9, %ymm8
	vperm2f128	$33, %ymm8, %ymm15, %ymm15
	vunpckhpd	%ymm9, %ymm15, %ymm9
	vaddpd	%ymm7, %ymm9, %ymm7
	vaddpd	%ymm7, %ymm8, %ymm7
	vaddpd	%ymm7, %ymm12, %ymm7
	vbroadcastsd	.LCPI0_0(%rip), %ymm9
	vdivpd	%ymm9, %ymm7, %ymm7
	vsubpd	%ymm3, %ymm7, %ymm7
	vdivpd	%ymm4, %ymm7, %ymm7
	vbroadcastsd	.LCPI0_1(%rip), %ymm9
	vminpd	%ymm9, %ymm7, %ymm7
	vxorpd	%xmm9, %xmm9, %xmm9
	vmaxpd	%ymm9, %ymm7, %ymm7
	vmulpd	%ymm7, %ymm5, %ymm7
	vroundpd	$9, %ymm7, %ymm7
	vshufpd	$1, %xmm7, %xmm7, %xmm9
	vcvttsd2si	%xmm9, %rbx
	vucomisd	%xmm11, %xmm9
	cmovaq	%rdi, %rbx
	vucomisd	%xmm9, %xmm9
	cmovpq	%r10, %rbx
	vcvttsd2si	%xmm7, %r14
	vucomisd	%xmm11, %xmm7
	cmovaq	%rdi, %r14
	vucomisd	%xmm7, %xmm7
	cmovpq	%r10, %r14
	vextractf128	$1, %ymm7, %xmm7
	vshufpd	$1, %xmm7, %xmm7, %xmm9
	vcvttsd2si	%xmm9, %r15
	vucomisd	%xmm11, %xmm9
	cmovaq	%rdi, %r15
	vucomisd	%xmm9, %xmm9
	cmovpq	%r10, %r15
	vcvttsd2si	%xmm7, %r12
	vucomisd	%xmm11, %xmm7
	cmovaq	%rdi, %r12
	vucomisd	%xmm7, %xmm7
	cmovpq	%r10, %r12
	vmovq	%r12, %xmm7
	vmovq	%r15, %xmm9
	vpunpcklbw	%xmm9, %xmm7, %xmm7
	vmovq	%r14, %xmm9
	vmovq	%rbx, %xmm15
	vpunpcklbw	%xmm15, %xmm9, %xmm9
	vpunpcklwd	%xmm7, %xmm9, %xmm7
	vmovd	%xmm7, (%rax,%r11)
	addq	$4, %r11
	vmovapd	%ymm8, %ymm15
	vmovapd	%ymm14, %ymm8
	vmovapd	%ymm13, %ymm14
	cmpq	%r11, %r9
	jne	.LBB0_4
	cmpq	%r9, %rsi
	je	.LBB0_9
	vextractf128	$1, %ymm12, %xmm9
	vshufpd	$1, %xmm9, %xmm9, %xmm8
	vextractf128	$1, %ymm10, %xmm4
	vextractf128	$1, %ymm6, %xmm5
	vunpckhpd	%xmm4, %xmm5, %xmm3
	vunpcklpd	%xmm4, %xmm5, %xmm10
.LBB0_7:
	vmovsd	.LCPI0_0(%rip), %xmm4
	vmovsd	.LCPI0_1(%rip), %xmm5
	vxorpd	%xmm6, %xmm6, %xmm6
	vmovsd	.LCPI0_2(%rip), %xmm7
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_8:
	vaddsd	%xmm3, %xmm10, %xmm12
	vmovsd	16(%rdx,%r9,8), %xmm11
	vaddsd	%xmm11, %xmm12, %xmm12
	vshufpd	$1, %xmm10, %xmm10, %xmm10
	vaddsd	%xmm10, %xmm12, %xmm10
	vshufpd	$1, %xmm3, %xmm3, %xmm12
	vaddsd	%xmm12, %xmm10, %xmm10
	vmovsd	16(%r8,%r9,8), %xmm12
	vaddsd	%xmm12, %xmm10, %xmm10
	vaddsd	%xmm9, %xmm10, %xmm9
	vmovapd	%xmm8, %xmm10
	vaddsd	%xmm8, %xmm9, %xmm9
	vmovsd	16(%rcx,%r9,8), %xmm8
	vaddsd	%xmm8, %xmm9, %xmm9
	vdivsd	%xmm4, %xmm9, %xmm9
	vsubsd	%xmm0, %xmm9, %xmm9
	vdivsd	%xmm1, %xmm9, %xmm9
	vminsd	%xmm5, %xmm9, %xmm9
	vmaxsd	%xmm6, %xmm9, %xmm9
	vmulsd	%xmm2, %xmm9, %xmm9
	vroundsd	$9, %xmm9, %xmm9, %xmm9
	vcvttsd2si	%xmm9, %r11
	vucomisd	%xmm7, %xmm9
	cmovaq	%rdi, %r11
	vucomisd	%xmm9, %xmm9
	cmovpq	%r10, %r11
	vmovapd	%xmm10, %xmm9
	movb	%r11b, (%rax,%r9)
	incq	%r9
	vmovapd	%xmm3, %xmm10
	vunpcklpd	%xmm12, %xmm11, %xmm3
	cmpq	%r9, %rsi
	jne	.LBB0_8
.LBB0_9:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
.LBB0_10:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_cksoft8_avx2, .Lfunc_end0-ouro_cksoft8_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
