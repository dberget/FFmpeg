/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_0:
	.quad	0x43dfffffffffffff
.LCPI0_1:
	.quad	0x4022000000000000
	.text
	.globl	ouro_ckhard16_avx2
	.p2align	4
	.type	ouro_ckhard16_avx2,@function
ouro_ckhard16_avx2:
	movq	24(%rsp), %rcx
	vmovsd	16(%rcx), %xmm0
	vroundsd	$9, %xmm0, %xmm0, %xmm0
	vcvttsd2si	%xmm0, %rax
	vucomisd	.LCPI0_0(%rip), %xmm0
	movabsq	$9223372036854775807, %rdi
	cmovbeq	%rax, %rdi
	xorl	%eax, %eax
	vucomisd	%xmm0, %xmm0
	cmovnpq	%rdi, %rax
	testq	%rsi, %rsi
	je	.LBB0_9
	movq	40(%rsp), %r9
	movq	8(%rsp), %rdi
	vmovsd	(%rcx), %xmm0
	vmovupd	(%rdx), %xmm9
	vmovupd	(%r8), %xmm5
	vmovsd	(%rdi), %xmm2
	vmovsd	8(%rdi), %xmm1
	xorl	%ecx, %ecx
	cmpq	$4, %rsi
	jae	.LBB0_3
	vunpckhpd	%xmm5, %xmm9, %xmm3
	vunpcklpd	%xmm5, %xmm9, %xmm4
	xorl	%r10d, %r10d
	jmp	.LBB0_7
.LBB0_3:
	movabsq	$281474976710652, %r10
	andq	%rsi, %r10
	vbroadcastsd	%xmm0, %ymm3
	vmovd	%eax, %xmm4
	vpbroadcastw	%xmm4, %xmm4
	vbroadcastsd	%xmm1, %ymm7
	vbroadcastsd	%xmm2, %ymm8
	vinsertf128	$1, %xmm5, %ymm0, %ymm6
	vbroadcastsd	%xmm5, %ymm10
	vinsertf128	$1, %xmm9, %ymm0, %ymm5
	vbroadcastsd	%xmm9, %ymm11
	xorl	%r11d, %r11d
	vbroadcastsd	.LCPI0_1(%rip), %ymm1
	vxorpd	%xmm2, %xmm2, %xmm2
	.p2align	4
.LBB0_4:
	vmovapd	%ymm5, %ymm9
	vmovapd	%ymm6, %ymm12
	vmovapd	%ymm7, %ymm13
	vmovupd	16(%rdx,%r11,8), %ymm5
	vperm2f128	$33, %ymm5, %ymm9, %ymm6
	vshufpd	$5, %ymm5, %ymm6, %ymm9
	vperm2f128	$33, %ymm9, %ymm11, %ymm7
	vunpckhpd	%ymm6, %ymm7, %ymm6
	vaddpd	%ymm6, %ymm9, %ymm6
	vaddpd	%ymm5, %ymm6, %ymm7
	vmovupd	16(%r8,%r11,8), %ymm6
	vperm2f128	$33, %ymm6, %ymm12, %ymm11
	vshufpd	$5, %ymm6, %ymm11, %ymm12
	vperm2f128	$33, %ymm12, %ymm10, %ymm10
	vunpckhpd	%ymm11, %ymm10, %ymm10
	vaddpd	%ymm7, %ymm10, %ymm7
	vaddpd	%ymm7, %ymm12, %ymm7
	vaddpd	%ymm6, %ymm7, %ymm10
	vmovupd	16(%rdi,%r11,8), %ymm7
	vperm2f128	$33, %ymm7, %ymm13, %ymm11
	vshufpd	$5, %ymm7, %ymm11, %ymm13
	vperm2f128	$33, %ymm13, %ymm8, %ymm8
	vunpckhpd	%ymm11, %ymm8, %ymm8
	vaddpd	%ymm8, %ymm10, %ymm8
	vaddpd	%ymm13, %ymm8, %ymm8
	vaddpd	%ymm7, %ymm8, %ymm8
	vdivpd	%ymm1, %ymm8, %ymm8
	vcmpltpd	%ymm8, %ymm3, %ymm8
	vextractf128	$1, %ymm8, %xmm10
	vpackssdw	%xmm10, %xmm8, %xmm8
	vpackssdw	%xmm8, %xmm8, %xmm8
	vpblendvb	%xmm8, %xmm4, %xmm2, %xmm8
	vmovq	%xmm8, (%r9,%r11,2)
	addq	$4, %r11
	vmovapd	%ymm13, %ymm8
	vmovapd	%ymm12, %ymm10
	vmovapd	%ymm9, %ymm11
	cmpq	%r11, %r10
	jne	.LBB0_4
	cmpq	%r10, %rsi
	je	.LBB0_9
	vextractf128	$1, %ymm7, %xmm2
	vshufpd	$1, %xmm2, %xmm2, %xmm1
	vextractf128	$1, %ymm6, %xmm4
	vextractf128	$1, %ymm5, %xmm5
	vunpckhpd	%xmm4, %xmm5, %xmm3
	vunpcklpd	%xmm4, %xmm5, %xmm4
.LBB0_7:
	leaq	(%r9,%r10,2), %r9
	leaq	(%rdi,%r10,8), %rdi
	addq	$16, %rdi
	leaq	(%r8,%r10,8), %r8
	addq	$16, %r8
	leaq	(%rdx,%r10,8), %rdx
	addq	$16, %rdx
	subq	%r10, %rsi
	vmovsd	.LCPI0_1(%rip), %xmm5
	.p2align	4
.LBB0_8:
	vaddsd	%xmm3, %xmm4, %xmm6
	vmovsd	(%rdx,%rcx,8), %xmm7
	vaddsd	%xmm7, %xmm6, %xmm6
	vshufpd	$1, %xmm4, %xmm4, %xmm4
	vaddsd	%xmm4, %xmm6, %xmm4
	vshufpd	$1, %xmm3, %xmm3, %xmm6
	vaddsd	%xmm6, %xmm4, %xmm4
	vmovsd	(%r8,%rcx,8), %xmm6
	vaddsd	%xmm6, %xmm4, %xmm4
	vaddsd	%xmm2, %xmm4, %xmm2
	vmovapd	%xmm1, %xmm4
	vaddsd	%xmm1, %xmm2, %xmm2
	vmovsd	(%rdi,%rcx,8), %xmm1
	vaddsd	%xmm1, %xmm2, %xmm2
	vdivsd	%xmm5, %xmm2, %xmm2
	vucomisd	%xmm0, %xmm2
	movl	$0, %r10d
	cmoval	%eax, %r10d
	vmovapd	%xmm4, %xmm2
	movw	%r10w, (%r9,%rcx,2)
	vmovapd	%xmm3, %xmm4
	vunpcklpd	%xmm6, %xmm7, %xmm3
	incq	%rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_8
.LBB0_9:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_ckhard16_avx2, .Lfunc_end0-ouro_ckhard16_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
