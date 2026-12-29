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
	.globl	ouro_cksoft16_avx2
	.p2align	4
	.type	ouro_cksoft16_avx2,@function
ouro_cksoft16_avx2:
	testq	%rsi, %rsi
	je	.LBB0_10
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	movq	72(%rsp), %rdi
	movq	40(%rsp), %rcx
	movq	56(%rsp), %rax
	vmovsd	(%rax), %xmm14
	vmovsd	8(%rax), %xmm1
	vmovsd	16(%rax), %xmm2
	vmovupd	(%rdx), %xmm7
	vmovupd	(%r8), %xmm6
	vmovsd	(%rcx), %xmm9
	vmovsd	8(%rcx), %xmm8
	movabsq	$9223372036854775807, %rax
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%r9d, %r9d
	vunpckhpd	%xmm6, %xmm7, %xmm3
	vunpcklpd	%xmm6, %xmm7, %xmm10
	jmp	.LBB0_7
.LBB0_3:
	movabsq	$281474976710652, %r9
	andq	%rsi, %r9
	vmovapd	%xmm14, -24(%rsp)
	vbroadcastsd	%xmm14, %ymm3
	vbroadcastsd	%xmm1, %ymm4
	vbroadcastsd	%xmm2, %ymm5
	vbroadcastsd	%xmm8, %ymm13
	vbroadcastsd	%xmm9, %ymm8
	vinsertf128	$1, %xmm6, %ymm0, %ymm10
	vbroadcastsd	%xmm6, %ymm9
	vinsertf128	$1, %xmm7, %ymm0, %ymm6
	vbroadcastsd	%xmm7, %ymm15
	xorl	%r10d, %r10d
	vmovsd	.LCPI0_2(%rip), %xmm11
	vpxor	%xmm12, %xmm12, %xmm12
	xorl	%r11d, %r11d
	.p2align	4
.LBB0_4:
	vmovapd	%ymm6, %ymm14
	vmovapd	%ymm10, %ymm7
	vmovapd	%ymm13, %ymm0
	vmovupd	16(%rdx,%r11,8), %ymm6
	vperm2f128	$33, %ymm6, %ymm14, %ymm10
	vshufpd	$5, %ymm6, %ymm10, %ymm14
	vperm2f128	$33, %ymm14, %ymm15, %ymm13
	vunpckhpd	%ymm10, %ymm13, %ymm10
	vaddpd	%ymm14, %ymm10, %ymm10
	vaddpd	%ymm6, %ymm10, %ymm13
	vmovupd	16(%r8,%r11,8), %ymm10
	vperm2f128	$33, %ymm10, %ymm7, %ymm7
	vshufpd	$5, %ymm10, %ymm7, %ymm15
	vperm2f128	$33, %ymm15, %ymm9, %ymm9
	vunpckhpd	%ymm7, %ymm9, %ymm7
	vaddpd	%ymm7, %ymm13, %ymm7
	vaddpd	%ymm7, %ymm15, %ymm7
	vaddpd	%ymm7, %ymm10, %ymm7
	vmovupd	16(%rcx,%r11,8), %ymm13
	vperm2f128	$33, %ymm13, %ymm0, %ymm0
	vshufpd	$5, %ymm13, %ymm0, %ymm9
	vperm2f128	$33, %ymm9, %ymm8, %ymm8
	vunpckhpd	%ymm0, %ymm8, %ymm0
	vaddpd	%ymm0, %ymm7, %ymm0
	vaddpd	%ymm0, %ymm9, %ymm0
	vaddpd	%ymm0, %ymm13, %ymm0
	vbroadcastsd	.LCPI0_0(%rip), %ymm7
	vdivpd	%ymm7, %ymm0, %ymm0
	vsubpd	%ymm3, %ymm0, %ymm0
	vdivpd	%ymm4, %ymm0, %ymm0
	vbroadcastsd	.LCPI0_1(%rip), %ymm7
	vminpd	%ymm7, %ymm0, %ymm0
	vxorpd	%xmm7, %xmm7, %xmm7
	vmaxpd	%ymm7, %ymm0, %ymm0
	vmulpd	%ymm0, %ymm5, %ymm0
	vroundpd	$9, %ymm0, %ymm0
	vshufpd	$1, %xmm0, %xmm0, %xmm7
	vcvttsd2si	%xmm7, %rbx
	vucomisd	%xmm11, %xmm7
	cmovaq	%rax, %rbx
	vucomisd	%xmm7, %xmm7
	cmovpq	%r10, %rbx
	vcvttsd2si	%xmm0, %r14
	vucomisd	%xmm11, %xmm0
	cmovaq	%rax, %r14
	vucomisd	%xmm0, %xmm0
	cmovpq	%r10, %r14
	vextractf128	$1, %ymm0, %xmm0
	vshufpd	$1, %xmm0, %xmm0, %xmm7
	vcvttsd2si	%xmm7, %r15
	vucomisd	%xmm11, %xmm7
	cmovaq	%rax, %r15
	vucomisd	%xmm7, %xmm7
	cmovpq	%r10, %r15
	vcvttsd2si	%xmm0, %r12
	vucomisd	%xmm11, %xmm0
	cmovaq	%rax, %r12
	vucomisd	%xmm0, %xmm0
	cmovpq	%r10, %r12
	vmovq	%r12, %xmm0
	vmovq	%r15, %xmm7
	vpunpcklqdq	%xmm7, %xmm0, %xmm0
	vmovq	%r14, %xmm7
	vmovq	%rbx, %xmm8
	vpunpcklqdq	%xmm8, %xmm7, %xmm7
	vpblendw	$238, %xmm12, %xmm0, %xmm0
	vpblendw	$238, %xmm12, %xmm7, %xmm7
	vpackusdw	%xmm0, %xmm7, %xmm0
	vpackusdw	%xmm0, %xmm0, %xmm0
	vmovq	%xmm0, (%rdi,%r11,2)
	addq	$4, %r11
	vmovapd	%ymm9, %ymm8
	vmovapd	%ymm15, %ymm9
	vmovapd	%ymm14, %ymm15
	cmpq	%r11, %r9
	jne	.LBB0_4
	cmpq	%r9, %rsi
	vmovapd	-24(%rsp), %xmm14
	je	.LBB0_9
	vextractf128	$1, %ymm13, %xmm9
	vshufpd	$1, %xmm9, %xmm9, %xmm8
	vextractf128	$1, %ymm10, %xmm0
	vextractf128	$1, %ymm6, %xmm4
	vunpckhpd	%xmm0, %xmm4, %xmm3
	vunpcklpd	%xmm0, %xmm4, %xmm10
.LBB0_7:
	leaq	(%rdi,%r9,2), %rdi
	leaq	(%rcx,%r9,8), %rcx
	addq	$16, %rcx
	leaq	(%r8,%r9,8), %r8
	addq	$16, %r8
	leaq	(%rdx,%r9,8), %rdx
	addq	$16, %rdx
	subq	%r9, %rsi
	xorl	%r9d, %r9d
	vmovsd	.LCPI0_0(%rip), %xmm4
	vmovsd	.LCPI0_1(%rip), %xmm5
	vxorpd	%xmm6, %xmm6, %xmm6
	vmovsd	.LCPI0_2(%rip), %xmm7
	.p2align	4
.LBB0_8:
	vaddsd	%xmm3, %xmm10, %xmm0
	vmovsd	(%rdx,%r9,8), %xmm11
	vaddsd	%xmm0, %xmm11, %xmm0
	vshufpd	$1, %xmm10, %xmm10, %xmm10
	vaddsd	%xmm0, %xmm10, %xmm0
	vshufpd	$1, %xmm3, %xmm3, %xmm10
	vaddsd	%xmm0, %xmm10, %xmm0
	vmovsd	(%r8,%r9,8), %xmm12
	vaddsd	%xmm0, %xmm12, %xmm0
	vaddsd	%xmm0, %xmm9, %xmm0
	vmovapd	%xmm8, %xmm9
	vaddsd	%xmm0, %xmm8, %xmm0
	vmovsd	(%rcx,%r9,8), %xmm8
	vaddsd	%xmm0, %xmm8, %xmm0
	vdivsd	%xmm4, %xmm0, %xmm0
	vsubsd	%xmm14, %xmm0, %xmm0
	vdivsd	%xmm1, %xmm0, %xmm0
	vminsd	%xmm5, %xmm0, %xmm0
	vmaxsd	%xmm6, %xmm0, %xmm0
	vmulsd	%xmm0, %xmm2, %xmm0
	vroundsd	$9, %xmm0, %xmm0, %xmm0
	vcvttsd2si	%xmm0, %r10
	vucomisd	%xmm7, %xmm0
	cmovaq	%rax, %r10
	vucomisd	%xmm0, %xmm0
	movl	$0, %r11d
	cmovnpq	%r10, %r11
	movw	%r11w, (%rdi,%r9,2)
	vmovapd	%xmm3, %xmm10
	vunpcklpd	%xmm12, %xmm11, %xmm3
	incq	%r9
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
	.size	ouro_cksoft16_avx2, .Lfunc_end0-ouro_cksoft16_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
