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
	.globl	ouro_ckhard8_avx2
	.p2align	4
	.type	ouro_ckhard8_avx2,@function
ouro_ckhard8_avx2:
	movq	24(%rsp), %rdi
	vmovsd	16(%rdi), %xmm0
	vroundsd	$9, %xmm0, %xmm0, %xmm0
	vcvttsd2si	%xmm0, %rax
	vucomisd	.LCPI0_0(%rip), %xmm0
	movabsq	$9223372036854775807, %rcx
	cmovbeq	%rax, %rcx
	xorl	%r9d, %r9d
	vucomisd	%xmm0, %xmm0
	cmovnpq	%rcx, %r9
	testq	%rsi, %rsi
	je	.LBB0_9
	movq	40(%rsp), %rax
	movq	8(%rsp), %rcx
	vmovsd	(%rdi), %xmm0
	vmovupd	(%rdx), %xmm9
	vmovupd	(%r8), %xmm5
	vmovsd	(%rcx), %xmm2
	vmovsd	8(%rcx), %xmm1
	xorl	%edi, %edi
	cmpq	$4, %rsi
	jae	.LBB0_3
	vunpckhpd	%xmm5, %xmm9, %xmm3
	vunpcklpd	%xmm5, %xmm9, %xmm5
	jmp	.LBB0_7
.LBB0_3:
	movabsq	$281474976710652, %rdi
	andq	%rsi, %rdi
	vbroadcastsd	%xmm0, %ymm3
	vmovd	%r9d, %xmm4
	vpbroadcastb	%xmm4, %xmm4
	vbroadcastsd	%xmm1, %ymm7
	vbroadcastsd	%xmm2, %ymm8
	vinsertf128	$1, %xmm5, %ymm0, %ymm6
	vbroadcastsd	%xmm5, %ymm10
	vinsertf128	$1, %xmm9, %ymm0, %ymm5
	vbroadcastsd	%xmm9, %ymm11
	xorl	%r10d, %r10d
	vbroadcastsd	.LCPI0_1(%rip), %ymm1
	vxorpd	%xmm2, %xmm2, %xmm2
	.p2align	4
.LBB0_4:
	vmovapd	%ymm5, %ymm9
	vmovapd	%ymm6, %ymm12
	vmovapd	%ymm7, %ymm13
	vmovupd	16(%rdx,%r10,8), %ymm5
	vperm2f128	$33, %ymm5, %ymm9, %ymm6
	vshufpd	$5, %ymm5, %ymm6, %ymm9
	vperm2f128	$33, %ymm9, %ymm11, %ymm7
	vunpckhpd	%ymm6, %ymm7, %ymm6
	vaddpd	%ymm6, %ymm9, %ymm6
	vaddpd	%ymm5, %ymm6, %ymm7
	vmovupd	16(%r8,%r10,8), %ymm6
	vperm2f128	$33, %ymm6, %ymm12, %ymm11
	vshufpd	$5, %ymm6, %ymm11, %ymm12
	vperm2f128	$33, %ymm12, %ymm10, %ymm10
	vunpckhpd	%ymm11, %ymm10, %ymm10
	vaddpd	%ymm7, %ymm10, %ymm7
	vaddpd	%ymm7, %ymm12, %ymm7
	vaddpd	%ymm6, %ymm7, %ymm10
	vmovupd	16(%rcx,%r10,8), %ymm7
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
	vpacksswb	%xmm8, %xmm8, %xmm8
	vpblendvb	%xmm8, %xmm4, %xmm2, %xmm8
	vmovd	%xmm8, (%rax,%r10)
	addq	$4, %r10
	vmovapd	%ymm13, %ymm8
	vmovapd	%ymm12, %ymm10
	vmovapd	%ymm9, %ymm11
	cmpq	%r10, %rdi
	jne	.LBB0_4
	cmpq	%rdi, %rsi
	je	.LBB0_9
	vextractf128	$1, %ymm7, %xmm2
	vshufpd	$1, %xmm2, %xmm2, %xmm1
	vextractf128	$1, %ymm6, %xmm4
	vextractf128	$1, %ymm5, %xmm5
	vunpckhpd	%xmm4, %xmm5, %xmm3
	vunpcklpd	%xmm4, %xmm5, %xmm5
.LBB0_7:
	vmovsd	.LCPI0_1(%rip), %xmm4
	movzbl	%r9b, %r9d
	.p2align	4
.LBB0_8:
	vaddsd	%xmm3, %xmm5, %xmm6
	vmovsd	16(%rdx,%rdi,8), %xmm7
	vaddsd	%xmm7, %xmm6, %xmm6
	vshufpd	$1, %xmm5, %xmm5, %xmm5
	vaddsd	%xmm5, %xmm6, %xmm5
	vshufpd	$1, %xmm3, %xmm3, %xmm6
	vaddsd	%xmm6, %xmm5, %xmm5
	vmovsd	16(%r8,%rdi,8), %xmm6
	vaddsd	%xmm6, %xmm5, %xmm5
	vaddsd	%xmm2, %xmm5, %xmm2
	vmovapd	%xmm1, %xmm5
	vaddsd	%xmm1, %xmm2, %xmm2
	vmovsd	16(%rcx,%rdi,8), %xmm1
	vaddsd	%xmm1, %xmm2, %xmm2
	vdivsd	%xmm4, %xmm2, %xmm2
	vucomisd	%xmm0, %xmm2
	movl	$0, %r10d
	cmoval	%r9d, %r10d
	vmovapd	%xmm5, %xmm2
	movb	%r10b, (%rax,%rdi)
	incq	%rdi
	vmovapd	%xmm3, %xmm5
	vunpcklpd	%xmm6, %xmm7, %xmm3
	cmpq	%rdi, %rsi
	jne	.LBB0_8
.LBB0_9:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_ckhard8_avx2, .Lfunc_end0-ouro_ckhard8_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
