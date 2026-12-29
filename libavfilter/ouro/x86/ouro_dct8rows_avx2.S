/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	0x3e8d42af
.LCPI0_1:
	.long	0x3fb18a86
.LCPI0_2:
	.long	0x3f49234e
.LCPI0_3:
	.long	0x3f968317
.LCPI0_4:
	.long	0x3eb504f3
.LCPI0_5:
	.long	0x3e43ef15
.LCPI0_6:
	.long	0x3eec835e
.LCPI0_7:
	.long	0x3f3504f3
	.text
	.globl	ouro_dct8rows_avx2
	.p2align	4
	.type	ouro_dct8rows_avx2,@function
ouro_dct8rows_avx2:
	movslq	(%rdx), %rax
	testq	%rax, %rax
	jle	.LBB0_10
	pushq	%rbx
	vmovss	(%rdi), %xmm8
	cmpl	$8, %eax
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_7
.LBB0_3:
	movl	%eax, %ecx
	andl	$2147483640, %ecx
	vbroadcastss	%xmm8, %ymm0
	movl	%eax, %edx
	shrl	$3, %edx
	andl	$268435455, %edx
	shlq	$5, %rdx
	leaq	(,%rax,4), %rsi
	xorl	%r9d, %r9d
	leaq	(%rsi,%rsi), %r10
	vbroadcastss	.LCPI0_1(%rip), %ymm8
	.p2align	4
.LBB0_4:
	vmovaps	%ymm0, %ymm9
	vmovups	28(%rdi,%r9), %ymm10
	vmovups	4(%rdi,%r9), %ymm0
	vmovups	8(%rdi,%r9), %ymm11
	vmovups	12(%rdi,%r9), %ymm12
	vmovups	16(%rdi,%r9), %ymm13
	vperm2f128	$33, %ymm0, %ymm9, %ymm9
	vshufps	$3, %ymm0, %ymm9, %ymm9
	vshufps	$152, %ymm0, %ymm9, %ymm9
	vaddps	%ymm10, %ymm9, %ymm15
	vmovups	24(%rdi,%r9), %ymm14
	vaddps	%ymm0, %ymm14, %ymm1
	vmovups	20(%rdi,%r9), %ymm2
	vaddps	%ymm2, %ymm11, %ymm3
	vaddps	%ymm13, %ymm12, %ymm4
	vsubps	%ymm10, %ymm9, %ymm6
	vsubps	%ymm14, %ymm0, %ymm7
	vsubps	%ymm2, %ymm11, %ymm2
	vsubps	%ymm13, %ymm12, %ymm12
	vaddps	%ymm4, %ymm15, %ymm13
	vaddps	%ymm3, %ymm1, %ymm14
	vsubps	%ymm4, %ymm15, %ymm9
	vsubps	%ymm3, %ymm1, %ymm10
	vbroadcastss	.LCPI0_0(%rip), %ymm15
	vmulps	%ymm15, %ymm12, %ymm1
	vmulps	%ymm6, %ymm8, %ymm3
	vaddps	%ymm1, %ymm3, %ymm1
	vbroadcastss	.LCPI0_2(%rip), %ymm11
	vmulps	%ymm2, %ymm11, %ymm3
	vbroadcastss	.LCPI0_3(%rip), %ymm5
	vmulps	%ymm5, %ymm7, %ymm4
	vaddps	%ymm3, %ymm4, %ymm3
	vmulps	%ymm5, %ymm2, %ymm2
	vmulps	%ymm7, %ymm11, %ymm4
	vsubps	%ymm4, %ymm2, %ymm11
	vmulps	%ymm8, %ymm12, %ymm2
	vmulps	%ymm6, %ymm15, %ymm4
	vsubps	%ymm2, %ymm4, %ymm12
	vaddps	%ymm13, %ymm14, %ymm2
	vbroadcastss	.LCPI0_4(%rip), %ymm4
	vmulps	%ymm4, %ymm2, %ymm2
	vmovups	%ymm2, (%r8,%r9)
	vsubps	%ymm3, %ymm1, %ymm2
	vmulps	%ymm4, %ymm2, %ymm2
	leaq	(%r8,%r9), %r11
	vaddps	%ymm1, %ymm3, %ymm1
	vmulps	%ymm4, %ymm1, %ymm1
	vmovups	%ymm1, (%r11,%rax,4)
	vbroadcastss	.LCPI0_5(%rip), %ymm5
	vmulps	%ymm5, %ymm10, %ymm1
	vbroadcastss	.LCPI0_6(%rip), %ymm6
	vmulps	%ymm6, %ymm9, %ymm3
	vaddps	%ymm3, %ymm1, %ymm1
	vsubps	%ymm12, %ymm11, %ymm3
	vmulps	%ymm4, %ymm3, %ymm3
	leaq	(%r11,%rsi), %rbx
	addq	%rsi, %rbx
	vmovups	%ymm1, (%r11,%rax,8)
	vsubps	%ymm3, %ymm2, %ymm1
	vbroadcastss	.LCPI0_7(%rip), %ymm7
	vmulps	%ymm7, %ymm1, %ymm1
	vmovups	%ymm1, (%rbx,%rax,4)
	vsubps	%ymm14, %ymm13, %ymm1
	vmulps	%ymm4, %ymm1, %ymm1
	vmovups	%ymm1, (%rbx,%rax,8)
	vaddps	%ymm3, %ymm2, %ymm1
	addq	%r10, %rbx
	vmulps	%ymm7, %ymm1, %ymm1
	vmovups	%ymm1, (%rbx,%rax,4)
	vmulps	%ymm6, %ymm10, %ymm1
	vmulps	%ymm5, %ymm9, %ymm2
	vsubps	%ymm1, %ymm2, %ymm1
	leaq	(%rbx,%rax,4), %r11
	vmovups	%ymm1, (%rsi,%r11)
	vaddps	%ymm12, %ymm11, %ymm1
	addq	%rsi, %r11
	vmulps	%ymm4, %ymm1, %ymm1
	vmovups	%ymm1, (%rsi,%r11)
	addq	$32, %r9
	cmpq	%r9, %rdx
	jne	.LBB0_4
	cmpq	%rax, %rcx
	je	.LBB0_9
	vextractf128	$1, %ymm0, %xmm0
	vshufps	$255, %xmm0, %xmm0, %xmm8
.LBB0_7:
	leaq	(,%rax,4), %rdx
	leaq	(%rdx,%rdx), %rsi
	vmovss	.LCPI0_2(%rip), %xmm7
	.p2align	4
.LBB0_8:
	vmovss	28(%rdi,%rcx,4), %xmm9
	vaddss	%xmm9, %xmm8, %xmm10
	vsubss	%xmm9, %xmm8, %xmm12
	vmovss	4(%rdi,%rcx,4), %xmm8
	vmovss	8(%rdi,%rcx,4), %xmm9
	vmovss	24(%rdi,%rcx,4), %xmm11
	vaddss	%xmm11, %xmm8, %xmm15
	vmovss	20(%rdi,%rcx,4), %xmm13
	vaddss	%xmm13, %xmm9, %xmm0
	vmovss	12(%rdi,%rcx,4), %xmm14
	vmovss	16(%rdi,%rcx,4), %xmm1
	vaddss	%xmm1, %xmm14, %xmm2
	vsubss	%xmm11, %xmm8, %xmm11
	vsubss	%xmm13, %xmm9, %xmm3
	vsubss	%xmm1, %xmm14, %xmm1
	vaddss	%xmm2, %xmm10, %xmm13
	vaddss	%xmm0, %xmm15, %xmm14
	vsubss	%xmm2, %xmm10, %xmm9
	vsubss	%xmm0, %xmm15, %xmm10
	vmovss	.LCPI0_0(%rip), %xmm5
	vmulss	%xmm5, %xmm1, %xmm0
	vmovss	.LCPI0_1(%rip), %xmm6
	vmulss	%xmm6, %xmm12, %xmm2
	vaddss	%xmm0, %xmm2, %xmm0
	vmulss	%xmm7, %xmm3, %xmm2
	vmovss	.LCPI0_3(%rip), %xmm4
	vmulss	%xmm4, %xmm11, %xmm15
	vaddss	%xmm2, %xmm15, %xmm2
	vmulss	%xmm4, %xmm3, %xmm3
	vmulss	%xmm7, %xmm11, %xmm11
	vsubss	%xmm11, %xmm3, %xmm11
	vmulss	%xmm6, %xmm1, %xmm1
	vmulss	%xmm5, %xmm12, %xmm3
	vsubss	%xmm1, %xmm3, %xmm12
	vaddss	%xmm13, %xmm14, %xmm1
	vmovss	.LCPI0_4(%rip), %xmm3
	vmulss	%xmm3, %xmm1, %xmm1
	vmovss	%xmm1, (%r8,%rcx,4)
	vsubss	%xmm2, %xmm0, %xmm1
	vmulss	%xmm3, %xmm1, %xmm1
	leaq	(%r8,%rcx,4), %r9
	vaddss	%xmm0, %xmm2, %xmm0
	vmulss	%xmm3, %xmm0, %xmm0
	vmovss	%xmm0, (%r9,%rax,4)
	vmovss	.LCPI0_5(%rip), %xmm4
	vmulss	%xmm4, %xmm10, %xmm0
	vmovss	.LCPI0_6(%rip), %xmm5
	vmulss	%xmm5, %xmm9, %xmm2
	vaddss	%xmm2, %xmm0, %xmm0
	vsubss	%xmm12, %xmm11, %xmm2
	vmulss	%xmm3, %xmm2, %xmm2
	leaq	(%r9,%rdx), %r10
	addq	%rdx, %r10
	vmovss	%xmm0, (%r9,%rax,8)
	vsubss	%xmm2, %xmm1, %xmm0
	vmovss	.LCPI0_7(%rip), %xmm6
	vmulss	%xmm6, %xmm0, %xmm0
	vmovss	%xmm0, (%r10,%rax,4)
	vsubss	%xmm14, %xmm13, %xmm0
	vmulss	%xmm3, %xmm0, %xmm0
	vmovss	%xmm0, (%r10,%rax,8)
	vaddss	%xmm2, %xmm1, %xmm0
	addq	%rsi, %r10
	vmulss	%xmm6, %xmm0, %xmm0
	vmovss	%xmm0, (%r10,%rax,4)
	vmulss	%xmm5, %xmm10, %xmm0
	vmulss	%xmm4, %xmm9, %xmm1
	vsubss	%xmm0, %xmm1, %xmm0
	leaq	(%r10,%rax,4), %r9
	vmovss	%xmm0, (%rdx,%r9)
	vaddss	%xmm12, %xmm11, %xmm0
	addq	%rdx, %r9
	vmulss	%xmm3, %xmm0, %xmm0
	vmovss	%xmm0, (%rdx,%r9)
	incq	%rcx
	cmpq	%rcx, %rax
	jne	.LBB0_8
.LBB0_9:
	popq	%rbx
.LBB0_10:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_dct8rows_avx2, .Lfunc_end0-ouro_dct8rows_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
