/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_bltab_avx2
	.p2align	4
	.type	ouro_bltab_avx2,@function
ouro_bltab_avx2:
	testq	%rsi, %rsi
	je	.LBB0_14
	pushq	%rbx
	movq	16(%rsp), %rax
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%ecx, %ecx
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710624, %r9
	cmpq	$32, %rsi
	jae	.LBB0_6
	xorl	%ecx, %ecx
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %rcx
	andq	%r9, %rcx
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_7:
	movzbl	(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	(%rdx,%r10), %ebx
	addq	%r8, %r11
	movzbl	(%rbx,%r11), %r11d
	movzbl	1(%rdi,%r10), %ebx
	shll	$8, %ebx
	vmovd	%r11d, %xmm0
	movzbl	1(%rdx,%r10), %r11d
	addq	%r8, %rbx
	vpinsrb	$1, (%r11,%rbx), %xmm0, %xmm0
	movzbl	2(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	2(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$2, (%rbx,%r11), %xmm0, %xmm0
	movzbl	3(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	3(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$3, (%rbx,%r11), %xmm0, %xmm0
	movzbl	4(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	4(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$4, (%rbx,%r11), %xmm0, %xmm0
	movzbl	5(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	5(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$5, (%rbx,%r11), %xmm0, %xmm0
	movzbl	6(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	6(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$6, (%rbx,%r11), %xmm0, %xmm0
	movzbl	7(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	7(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$7, (%rbx,%r11), %xmm0, %xmm0
	movzbl	8(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	8(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$8, (%rbx,%r11), %xmm0, %xmm0
	movzbl	9(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	9(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$9, (%rbx,%r11), %xmm0, %xmm0
	movzbl	10(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	10(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$10, (%rbx,%r11), %xmm0, %xmm0
	movzbl	11(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	11(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$11, (%rbx,%r11), %xmm0, %xmm0
	movzbl	12(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	12(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$12, (%rbx,%r11), %xmm0, %xmm0
	movzbl	13(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	13(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$13, (%rbx,%r11), %xmm0, %xmm0
	movzbl	14(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	14(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$14, (%rbx,%r11), %xmm0, %xmm0
	movzbl	15(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	15(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$15, (%rbx,%r11), %xmm0, %xmm0
	movzbl	16(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	16(%rdx,%r10), %ebx
	addq	%r8, %r11
	movzbl	(%rbx,%r11), %r11d
	movzbl	17(%rdi,%r10), %ebx
	shll	$8, %ebx
	vmovd	%r11d, %xmm1
	movzbl	17(%rdx,%r10), %r11d
	addq	%r8, %rbx
	vpinsrb	$1, (%r11,%rbx), %xmm1, %xmm1
	movzbl	18(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	18(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$2, (%rbx,%r11), %xmm1, %xmm1
	movzbl	19(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	19(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$3, (%rbx,%r11), %xmm1, %xmm1
	movzbl	20(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	20(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$4, (%rbx,%r11), %xmm1, %xmm1
	movzbl	21(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	21(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$5, (%rbx,%r11), %xmm1, %xmm1
	movzbl	22(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	22(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$6, (%rbx,%r11), %xmm1, %xmm1
	movzbl	23(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	23(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$7, (%rbx,%r11), %xmm1, %xmm1
	movzbl	24(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	24(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$8, (%rbx,%r11), %xmm1, %xmm1
	movzbl	25(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	25(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$9, (%rbx,%r11), %xmm1, %xmm1
	movzbl	26(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	26(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$10, (%rbx,%r11), %xmm1, %xmm1
	movzbl	27(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	27(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$11, (%rbx,%r11), %xmm1, %xmm1
	movzbl	28(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	28(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$12, (%rbx,%r11), %xmm1, %xmm1
	movzbl	29(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	29(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$13, (%rbx,%r11), %xmm1, %xmm1
	movzbl	30(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	30(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$14, (%rbx,%r11), %xmm1, %xmm1
	movzbl	31(%rdi,%r10), %r11d
	shll	$8, %r11d
	movzbl	31(%rdx,%r10), %ebx
	addq	%r8, %r11
	vpinsrb	$15, (%rbx,%r11), %xmm1, %xmm1
	vmovdqu	%xmm1, 16(%rax,%r10)
	vmovdqu	%xmm0, (%rax,%r10)
	addq	$32, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_7
	cmpq	%rcx, %rsi
	je	.LBB0_13
	testb	$24, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%rcx, %r10
	addq	$24, %r9
	movq	%r9, %rcx
	andq	%rsi, %rcx
	.p2align	4
.LBB0_11:
	movzbl	(%rdi,%r10), %r9d
	shll	$8, %r9d
	movzbl	(%rdx,%r10), %r11d
	addq	%r8, %r9
	movzbl	(%r11,%r9), %r9d
	movzbl	1(%rdi,%r10), %r11d
	shll	$8, %r11d
	vmovd	%r9d, %xmm0
	movzbl	1(%rdx,%r10), %r9d
	addq	%r8, %r11
	vpinsrb	$1, (%r9,%r11), %xmm0, %xmm0
	movzbl	2(%rdi,%r10), %r9d
	shll	$8, %r9d
	movzbl	2(%rdx,%r10), %r11d
	addq	%r8, %r9
	vpinsrb	$2, (%r11,%r9), %xmm0, %xmm0
	movzbl	3(%rdi,%r10), %r9d
	shll	$8, %r9d
	movzbl	3(%rdx,%r10), %r11d
	addq	%r8, %r9
	vpinsrb	$3, (%r11,%r9), %xmm0, %xmm0
	movzbl	4(%rdi,%r10), %r9d
	shll	$8, %r9d
	movzbl	4(%rdx,%r10), %r11d
	addq	%r8, %r9
	vpinsrb	$4, (%r11,%r9), %xmm0, %xmm0
	movzbl	5(%rdi,%r10), %r9d
	shll	$8, %r9d
	movzbl	5(%rdx,%r10), %r11d
	addq	%r8, %r9
	vpinsrb	$5, (%r11,%r9), %xmm0, %xmm0
	movzbl	6(%rdi,%r10), %r9d
	shll	$8, %r9d
	movzbl	6(%rdx,%r10), %r11d
	addq	%r8, %r9
	vpinsrb	$6, (%r11,%r9), %xmm0, %xmm0
	movzbl	7(%rdi,%r10), %r9d
	shll	$8, %r9d
	movzbl	7(%rdx,%r10), %r11d
	addq	%r8, %r9
	vpinsrb	$7, (%r11,%r9), %xmm0, %xmm0
	vmovq	%xmm0, (%rax,%r10)
	addq	$8, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzbl	(%rdi,%rcx), %r9d
	shll	$8, %r9d
	movzbl	(%rdx,%rcx), %r10d
	addq	%r8, %r9
	movzbl	(%r10,%r9), %r9d
	movb	%r9b, (%rax,%rcx)
	incq	%rcx
.LBB0_12:
	cmpq	%rcx, %rsi
	jne	.LBB0_3
.LBB0_13:
	popq	%rbx
.LBB0_14:
	retq
.Lfunc_end0:
	.size	ouro_bltab_avx2, .Lfunc_end0-ouro_bltab_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
