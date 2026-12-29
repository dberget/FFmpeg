/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_0:
	.quad	9223372036854775807
	.text
	.globl	ouro_pucell_avx2
	.p2align	4
	.type	ouro_pucell_avx2,@function
ouro_pucell_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	72(%rsp), %r9
	testq	%rsi, %rsi
	je	.LBB0_1
	movq	88(%rsp), %r11
	movq	(%r8), %r14
	movq	8(%r8), %rcx
	movq	16(%r8), %r9
	movq	24(%r8), %r15
	movq	32(%r8), %r10
	movq	40(%r8), %r8
	movabsq	$281474976710652, %rax
	cmpq	$4, %rsi
	movq	%r15, -40(%rsp)
	movq	%rcx, -8(%rsp)
	movq	%r9, -16(%rsp)
	movq	%r10, -24(%rsp)
	movq	%r8, -32(%rsp)
	jae	.LBB0_4
	movabsq	$9223372036854775807, %r13
	xorl	%r12d, %r12d
	jmp	.LBB0_7
.LBB0_1:
	xorl	%eax, %eax
	jmp	.LBB0_21
.LBB0_4:
	movq	%rsi, %r12
	andq	%rax, %r12
	vmovq	%r14, %xmm0
	vpbroadcastq	%xmm0, %ymm0
	vmovq	%r15, %xmm1
	vpbroadcastq	%xmm1, %ymm1
	vmovq	%rcx, %xmm2
	vpbroadcastq	%xmm2, %ymm2
	vmovq	%r10, %xmm3
	vpbroadcastq	%xmm3, %ymm3
	vmovq	%r9, %xmm4
	vpbroadcastq	%xmm4, %ymm5
	vmovq	%r8, %xmm4
	vpbroadcastq	%xmm4, %ymm6
	vpbroadcastq	.LCPI0_0(%rip), %ymm4
	xorl	%r13d, %r13d
	vpxor	%xmm7, %xmm7, %xmm7
	.p2align	4
.LBB0_5:
	movzbl	(%rdi,%r13), %eax
	movzbl	1(%rdi,%r13), %ecx
	movzbl	2(%rdi,%r13), %r9d
	movzbl	3(%rdi,%r13), %r8d
	shll	$4, %eax
	shll	$4, %ecx
	shll	$4, %r9d
	vmovd	(%rdx,%rax), %xmm8
	vpinsrd	$1, (%rdx,%rcx), %xmm8, %xmm8
	vpinsrd	$2, (%rdx,%r9), %xmm8, %xmm8
	shll	$4, %r8d
	vpinsrd	$3, (%rdx,%r8), %xmm8, %xmm8
	vmovd	4(%rdx,%rax), %xmm9
	vpinsrd	$1, 4(%rdx,%rcx), %xmm9, %xmm9
	vpinsrd	$2, 4(%rdx,%r9), %xmm9, %xmm9
	vpmovsxdq	%xmm8, %ymm8
	vpinsrd	$3, 4(%rdx,%r8), %xmm9, %xmm9
	vmovd	8(%rdx,%rax), %xmm10
	vpinsrd	$1, 8(%rdx,%rcx), %xmm10, %xmm10
	vpinsrd	$2, 8(%rdx,%r9), %xmm10, %xmm10
	vpmovsxdq	%xmm9, %ymm9
	vpinsrd	$3, 8(%rdx,%r8), %xmm10, %xmm10
	vpsubq	%ymm8, %ymm0, %ymm11
	vpsubq	%ymm1, %ymm8, %ymm12
	vpcmpgtq	%ymm12, %ymm11, %ymm13
	vblendvpd	%ymm13, %ymm11, %ymm12, %ymm11
	vpmovsxdq	%xmm10, %ymm10
	vpcmpgtq	%ymm7, %ymm11, %ymm12
	vpand	%ymm11, %ymm12, %ymm11
	vpsubq	%ymm9, %ymm2, %ymm12
	vpsubq	%ymm3, %ymm9, %ymm13
	vpcmpgtq	%ymm13, %ymm12, %ymm14
	vblendvpd	%ymm14, %ymm12, %ymm13, %ymm12
	vpcmpgtq	%ymm7, %ymm12, %ymm13
	vpand	%ymm12, %ymm13, %ymm12
	vpsubq	%ymm10, %ymm5, %ymm13
	vpsubq	%ymm6, %ymm10, %ymm14
	vpcmpgtq	%ymm14, %ymm13, %ymm15
	vblendvpd	%ymm15, %ymm13, %ymm14, %ymm13
	vpcmpgtq	%ymm7, %ymm13, %ymm14
	vpand	%ymm13, %ymm14, %ymm13
	vpsubq	%ymm8, %ymm1, %ymm14
	vpsubq	%ymm0, %ymm8, %ymm8
	vpcmpgtq	%ymm8, %ymm14, %ymm15
	vblendvpd	%ymm15, %ymm14, %ymm8, %ymm14
	vpsubq	%ymm9, %ymm3, %ymm8
	vpsubq	%ymm2, %ymm9, %ymm9
	vpcmpgtq	%ymm9, %ymm8, %ymm15
	vblendvpd	%ymm15, %ymm8, %ymm9, %ymm9
	vpsubq	%ymm10, %ymm6, %ymm8
	vpsubq	%ymm5, %ymm10, %ymm10
	vpcmpgtq	%ymm10, %ymm8, %ymm15
	vblendvpd	%ymm15, %ymm8, %ymm10, %ymm8
	vpsrlq	$32, %ymm11, %ymm10
	vpmuludq	%ymm10, %ymm11, %ymm10
	vpsllq	$33, %ymm10, %ymm10
	vpmuludq	%ymm11, %ymm11, %ymm11
	vpaddq	%ymm10, %ymm11, %ymm10
	vpsrlq	$32, %ymm12, %ymm11
	vpmuludq	%ymm11, %ymm12, %ymm11
	vpsllq	$33, %ymm11, %ymm11
	vpmuludq	%ymm12, %ymm12, %ymm12
	vpaddq	%ymm11, %ymm12, %ymm11
	vpaddq	%ymm10, %ymm11, %ymm10
	vpsrlq	$32, %ymm13, %ymm11
	vpmuludq	%ymm11, %ymm13, %ymm11
	vpsllq	$33, %ymm11, %ymm11
	vpmuludq	%ymm13, %ymm13, %ymm12
	vpaddq	%ymm11, %ymm12, %ymm11
	vpaddq	%ymm11, %ymm10, %ymm10
	vmovdqu	%ymm10, (%r11,%r13,8)
	vpsrlq	$32, %ymm14, %ymm10
	vpmuludq	%ymm10, %ymm14, %ymm10
	vpsllq	$33, %ymm10, %ymm10
	vpmuludq	%ymm14, %ymm14, %ymm11
	vpaddq	%ymm10, %ymm11, %ymm10
	vpsrlq	$32, %ymm9, %ymm11
	vpmuludq	%ymm11, %ymm9, %ymm11
	vpsllq	$33, %ymm11, %ymm11
	vpmuludq	%ymm9, %ymm9, %ymm9
	vpaddq	%ymm11, %ymm9, %ymm9
	vpaddq	%ymm10, %ymm9, %ymm9
	vpsrlq	$32, %ymm8, %ymm10
	vpmuludq	%ymm10, %ymm8, %ymm10
	vpsllq	$33, %ymm10, %ymm10
	vpmuludq	%ymm8, %ymm8, %ymm8
	vpaddq	%ymm10, %ymm8, %ymm8
	vpaddq	%ymm8, %ymm9, %ymm8
	vpcmpgtq	%ymm4, %ymm8, %ymm9
	vblendvpd	%ymm9, %ymm4, %ymm8, %ymm4
	addq	$4, %r13
	cmpq	%r13, %r12
	jne	.LBB0_5
	vextracti128	$1, %ymm4, %xmm0
	vpcmpgtq	%xmm4, %xmm0, %xmm1
	vblendvpd	%xmm1, %xmm4, %xmm0, %xmm0
	vshufps	$238, %xmm0, %xmm0, %xmm1
	vpcmpgtq	%xmm0, %xmm1, %xmm2
	vblendvpd	%xmm2, %xmm0, %xmm1, %xmm0
	vmovq	%xmm0, %r13
	cmpq	%r12, %rsi
	movq	-40(%rsp), %r15
	jne	.LBB0_7
.LBB0_15:
	movq	56(%rsp), %rcx
	cmpq	$1, %rsi
	jne	.LBB0_17
	xorl	%eax, %eax
	xorl	%edx, %edx
	movq	72(%rsp), %r9
	jmp	.LBB0_19
.LBB0_7:
	movq	%r13, %rbp
	jmp	.LBB0_8
	.p2align	4
.LBB0_14:
	movq	-40(%rsp), %r15
	movq	%r15, %r11
	subq	%rcx, %r11
	subq	%r10, %rcx
	cmpq	%rcx, %r11
	cmovgq	%r11, %rcx
	movq	-24(%rsp), %r11
	subq	%rsi, %r11
	subq	-8(%rsp), %rsi
	cmpq	%rsi, %r11
	cmovgq	%r11, %rsi
	movq	-32(%rsp), %r11
	subq	%r13, %r11
	subq	-16(%rsp), %r13
	cmpq	%r13, %r11
	cmovgq	%r11, %r13
	imulq	%rax, %rax
	imulq	%r8, %r8
	addq	%rax, %r8
	imulq	%r9, %r9
	addq	%r8, %r9
	imulq	%rcx, %rcx
	imulq	%rsi, %rsi
	addq	%rcx, %rsi
	imulq	%r13, %r13
	addq	%rsi, %r13
	cmpq	%r13, %rbp
	cmovlq	%rbp, %r13
	movq	%r14, %r11
	movq	%r10, %r14
	movq	%r9, (%r11,%r12,8)
	incq	%r12
	movq	%r13, %rbp
	movq	%rbx, %rsi
	cmpq	%r12, %rbx
	je	.LBB0_15
.LBB0_8:
	movq	%rsi, %rbx
	movzbl	(%rdi,%r12), %r9d
	shll	$4, %r9d
	movslq	(%rdx,%r9), %rcx
	movq	%r14, %r10
	movq	%r14, %rsi
	subq	%rcx, %rsi
	movq	%rcx, %rax
	subq	%r15, %rax
	cmpq	%rax, %rsi
	cmovgq	%rsi, %rax
	testq	%rax, %rax
	jg	.LBB0_10
	xorl	%eax, %eax
.LBB0_10:
	movq	%r11, %r14
	movslq	4(%rdx,%r9), %rsi
	movq	-8(%rsp), %r13
	subq	%rsi, %r13
	movq	%rsi, %r8
	subq	-24(%rsp), %r8
	cmpq	%r8, %r13
	cmovgq	%r13, %r8
	testq	%r8, %r8
	jg	.LBB0_12
	xorl	%r8d, %r8d
.LBB0_12:
	movslq	8(%rdx,%r9), %r13
	movq	-16(%rsp), %r11
	subq	%r13, %r11
	movq	%r13, %r9
	subq	-32(%rsp), %r9
	cmpq	%r9, %r11
	cmovgq	%r11, %r9
	testq	%r9, %r9
	jg	.LBB0_14
	xorl	%r9d, %r9d
	jmp	.LBB0_14
.LBB0_17:
	movabsq	$281474976710652, %rbx
	addq	$2, %rbx
	andq	%rsi, %rbx
	xorl	%eax, %eax
	xorl	%edx, %edx
	movq	72(%rsp), %r9
	.p2align	4
.LBB0_18:
	movzbl	(%rdi,%rdx), %r10d
	xorl	%r8d, %r8d
	cmpq	%r13, (%r11,%rdx,8)
	movb	%r10b, (%rcx,%rax)
	setle	%r8b
	addq	%rax, %r8
	movzbl	1(%rdi,%rdx), %eax
	movb	%al, (%rcx,%r8)
	xorl	%eax, %eax
	cmpq	%r13, 8(%r11,%rdx,8)
	setle	%al
	addq	%r8, %rax
	addq	$2, %rdx
	cmpq	%rdx, %rbx
	jne	.LBB0_18
.LBB0_19:
	testb	$1, %sil
	je	.LBB0_21
	movzbl	(%rdi,%rdx), %esi
	movb	%sil, (%rcx,%rax)
	xorl	%ecx, %ecx
	cmpq	%r13, (%r11,%rdx,8)
	setle	%cl
	addq	%rcx, %rax
.LBB0_21:
	movq	%rax, (%r9)
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_pucell_avx2, .Lfunc_end0-ouro_pucell_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
