/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_bildown_avx2
	.p2align	4
	.type	ouro_bildown_avx2,@function
ouro_bildown_avx2:
	testq	%rsi, %rsi
	je	.LBB0_25
	pushq	%rbx
	movq	64(%rsp), %rcx
	movq	16(%rsp), %r9
	movq	48(%rsp), %rax
	vmovss	(%rax), %xmm0
	movabsq	$281474976710624, %rax
	cmpq	$4, %rsi
	jae	.LBB0_4
	xorl	%r10d, %r10d
	jmp	.LBB0_3
.LBB0_4:
	cmpq	$32, %rsi
	jae	.LBB0_6
	xorl	%r10d, %r10d
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %r10
	andq	%rax, %r10
	vbroadcastss	%xmm0, %ymm1
	leaq	(,%rsi,4), %rbx
	movabsq	$1125899906842496, %r11
	andq	%rbx, %r11
	xorl	%ebx, %ebx
	.p2align	4
.LBB0_7:
	vmovups	(%rdi,%rbx), %ymm2
	vmovups	32(%rdi,%rbx), %ymm3
	vmovups	64(%rdi,%rbx), %ymm4
	vmovups	96(%rdi,%rbx), %ymm5
	vmulps	(%r9,%rbx), %ymm2, %ymm2
	vmulps	32(%r9,%rbx), %ymm3, %ymm3
	vmulps	64(%r9,%rbx), %ymm4, %ymm4
	vmulps	96(%r9,%rbx), %ymm5, %ymm5
	vmulps	(%rdx,%rbx), %ymm1, %ymm6
	vaddps	%ymm2, %ymm6, %ymm2
	vmulps	32(%rdx,%rbx), %ymm1, %ymm6
	vaddps	%ymm3, %ymm6, %ymm3
	vmulps	64(%rdx,%rbx), %ymm1, %ymm6
	vmulps	96(%rdx,%rbx), %ymm1, %ymm7
	vaddps	%ymm4, %ymm6, %ymm4
	vaddps	%ymm5, %ymm7, %ymm5
	vmovups	%ymm2, (%rcx,%rbx)
	vmovups	%ymm3, 32(%rcx,%rbx)
	vmovups	%ymm4, 64(%rcx,%rbx)
	vmovups	%ymm5, 96(%rcx,%rbx)
	subq	$-128, %rbx
	cmpq	%rbx, %r11
	jne	.LBB0_7
	cmpq	%r10, %rsi
	je	.LBB0_13
	testb	$28, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%r10, %r11
	leaq	28(%rax), %r10
	andq	%rsi, %r10
	vbroadcastss	%xmm0, %xmm1
	.p2align	4
.LBB0_11:
	vmovups	(%rdi,%r11,4), %xmm2
	vmulps	(%r9,%r11,4), %xmm2, %xmm2
	vmulps	(%rdx,%r11,4), %xmm1, %xmm3
	vaddps	%xmm2, %xmm3, %xmm2
	vmovups	%xmm2, (%rcx,%r11,4)
	addq	$4, %r11
	cmpq	%r11, %r10
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	vmovss	(%rdi,%r10,4), %xmm1
	vmulss	(%r9,%r10,4), %xmm1, %xmm1
	vmulss	(%rdx,%r10,4), %xmm0, %xmm2
	vaddss	%xmm1, %xmm2, %xmm1
	vmovss	%xmm1, (%rcx,%r10,4)
	incq	%r10
.LBB0_12:
	cmpq	%r10, %rsi
	jne	.LBB0_3
.LBB0_13:
	movq	80(%rsp), %rcx
	movq	32(%rsp), %rdx
	cmpq	$4, %rsi
	popq	%rbx
	jae	.LBB0_16
	xorl	%r9d, %r9d
	jmp	.LBB0_15
.LBB0_16:
	cmpq	$32, %rsi
	jae	.LBB0_18
	xorl	%r9d, %r9d
	jmp	.LBB0_22
.LBB0_18:
	movq	%rsi, %r9
	andq	%rax, %r9
	vbroadcastss	%xmm0, %ymm1
	leaq	(,%rsi,4), %r11
	movabsq	$1125899906842496, %r10
	andq	%r11, %r10
	xorl	%r11d, %r11d
	.p2align	4
.LBB0_19:
	vmovups	(%rdi,%r11), %ymm2
	vmovups	32(%rdi,%r11), %ymm3
	vmovups	64(%rdi,%r11), %ymm4
	vmovups	96(%rdi,%r11), %ymm5
	vmulps	(%rdx,%r11), %ymm2, %ymm2
	vmulps	32(%rdx,%r11), %ymm3, %ymm3
	vmulps	64(%rdx,%r11), %ymm4, %ymm4
	vmulps	96(%rdx,%r11), %ymm5, %ymm5
	vmulps	(%r8,%r11), %ymm1, %ymm6
	vaddps	%ymm2, %ymm6, %ymm2
	vmulps	32(%r8,%r11), %ymm1, %ymm6
	vaddps	%ymm3, %ymm6, %ymm3
	vmulps	64(%r8,%r11), %ymm1, %ymm6
	vmulps	96(%r8,%r11), %ymm1, %ymm7
	vaddps	%ymm4, %ymm6, %ymm4
	vaddps	%ymm5, %ymm7, %ymm5
	vmovups	%ymm2, (%rcx,%r11)
	vmovups	%ymm3, 32(%rcx,%r11)
	vmovups	%ymm4, 64(%rcx,%r11)
	vmovups	%ymm5, 96(%rcx,%r11)
	subq	$-128, %r11
	cmpq	%r11, %r10
	jne	.LBB0_19
	cmpq	%r9, %rsi
	je	.LBB0_25
	testb	$28, %sil
	je	.LBB0_15
.LBB0_22:
	movq	%r9, %r10
	addq	$28, %rax
	movq	%rax, %r9
	andq	%rsi, %r9
	vbroadcastss	%xmm0, %xmm1
	.p2align	4
.LBB0_23:
	vmovups	(%rdi,%r10,4), %xmm2
	vmulps	(%rdx,%r10,4), %xmm2, %xmm2
	vmulps	(%r8,%r10,4), %xmm1, %xmm3
	vaddps	%xmm2, %xmm3, %xmm2
	vmovups	%xmm2, (%rcx,%r10,4)
	addq	$4, %r10
	cmpq	%r10, %r9
	jne	.LBB0_23
	jmp	.LBB0_24
.LBB0_15:
	vmovss	(%rdi,%r9,4), %xmm1
	vmulss	(%rdx,%r9,4), %xmm1, %xmm1
	vmulss	(%r8,%r9,4), %xmm0, %xmm2
	vaddss	%xmm1, %xmm2, %xmm1
	vmovss	%xmm1, (%rcx,%r9,4)
	incq	%r9
.LBB0_24:
	cmpq	%r9, %rsi
	jne	.LBB0_15
.LBB0_25:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_bildown_avx2, .Lfunc_end0-ouro_bildown_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
