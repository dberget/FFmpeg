/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_median3_avx2
	.p2align	4
	.type	ouro_median3_avx2,@function
ouro_median3_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	88(%rsp), %rcx
	movq	72(%rsp), %r9
	testq	%rsi, %rsi
	je	.LBB0_14
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%r10d, %r10d
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710624, %rbx
	cmpq	$32, %rsi
	jae	.LBB0_5
	xorl	%r10d, %r10d
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %r10
	andq	%rbx, %r10
	xorl	%r11d, %r11d
	movq	104(%rsp), %rax
	.p2align	4
.LBB0_6:
	vmovdqu	(%rdi,%r11), %ymm0
	vmovdqu	(%rdx,%r11), %ymm1
	vpminub	%ymm1, %ymm0, %ymm2
	vpmaxub	%ymm1, %ymm0, %ymm0
	vmovdqu	(%r8,%r11), %ymm1
	vpminub	%ymm1, %ymm2, %ymm3
	vpmaxub	%ymm1, %ymm2, %ymm1
	vpminub	%ymm1, %ymm0, %ymm2
	vpmaxub	%ymm1, %ymm0, %ymm0
	vmovdqu	%ymm3, 1(%r9,%r11)
	vmovdqu	%ymm2, 1(%rcx,%r11)
	vmovdqu	%ymm0, 1(%rax,%r11)
	addq	$32, %r11
	cmpq	%r11, %r10
	jne	.LBB0_6
	cmpq	%r10, %rsi
	je	.LBB0_14
	testb	$28, %sil
	je	.LBB0_12
.LBB0_9:
	addq	$28, %rbx
	andq	%rsi, %rbx
	movq	%rbx, %r11
	leaq	1(%r9), %rbx
	leaq	1(%rcx), %r14
	movq	104(%rsp), %rax
	leaq	1(%rax), %r15
	movq	%rdi, %r12
	movq	%rdx, %r13
	movq	%r8, %rbp
	movq	%r11, %rax
	.p2align	4
.LBB0_10:
	vmovd	(%r12,%r10), %xmm0
	vmovd	(%r13,%r10), %xmm1
	vpminub	%xmm1, %xmm0, %xmm2
	vpmaxub	%xmm1, %xmm0, %xmm0
	vmovd	(%rbp,%r10), %xmm1
	vpminub	%xmm1, %xmm2, %xmm3
	vpmaxub	%xmm1, %xmm2, %xmm1
	vpminub	%xmm1, %xmm0, %xmm2
	vpmaxub	%xmm1, %xmm0, %xmm0
	vmovd	%xmm3, (%rbx,%r10)
	vmovd	%xmm2, (%r14,%r10)
	vmovd	%xmm0, (%r15,%r10)
	addq	$4, %rbx
	addq	$4, %r14
	addq	$4, %r15
	addq	$-4, %r11
	addq	$4, %rbp
	addq	$4, %r13
	addq	$4, %r12
	cmpq	%r11, %r10
	jne	.LBB0_10
	movq	%rax, %r10
	cmpq	%rax, %rsi
	je	.LBB0_14
.LBB0_12:
	movq	104(%rsp), %rax
	leaq	1(%rax), %r11
	leaq	1(%rcx), %rbx
	leaq	1(%r9), %r14
	movq	%rsi, %r15
	.p2align	4
.LBB0_13:
	movzbl	(%rdi,%r10), %ebp
	movzbl	(%rdx,%r10), %r12d
	cmpb	%r12b, %bpl
	movl	%r12d, %r13d
	cmovbl	%ebp, %r13d
	cmoval	%ebp, %r12d
	movzbl	(%r8,%r10), %ebp
	cmpb	%bpl, %r13b
	movl	%ebp, %eax
	cmovbl	%r13d, %eax
	cmovbel	%ebp, %r13d
	cmpb	%r13b, %r12b
	movl	%r13d, %ebp
	cmovbl	%r12d, %ebp
	cmoval	%r12d, %r13d
	movb	%al, (%r14,%r10)
	movb	%bpl, (%rbx,%r10)
	movb	%r13b, (%r11,%r10)
	decq	%r15
	incq	%r11
	incq	%rbx
	incq	%r14
	incq	%r8
	incq	%rdx
	incq	%rdi
	cmpq	%r15, %r10
	jne	.LBB0_13
.LBB0_14:
	movzbl	1(%r9), %r14d
	movb	%r14b, (%r9)
	movzbl	(%r9,%rsi), %eax
	movb	%al, 1(%r9,%rsi)
	movzbl	1(%rcx), %ebp
	movb	%bpl, (%rcx)
	movzbl	(%rcx,%rsi), %eax
	movb	%al, 1(%rcx,%rsi)
	movq	%rcx, %rdi
	movq	104(%rsp), %rcx
	movzbl	1(%rcx), %ebx
	movb	%bl, (%rcx)
	movzbl	(%rcx,%rsi), %eax
	movb	%al, 1(%rcx,%rsi)
	testq	%rsi, %rsi
	je	.LBB0_23
	movq	56(%rsp), %r12
	movzbl	1(%r9), %r8d
	movq	%rdi, %r15
	movzbl	1(%rdi), %r10d
	movzbl	1(%rcx), %r11d
	cmpq	$32, %rsi
	movq	%r9, %rdx
	jae	.LBB0_17
	xorl	%edi, %edi
	jmp	.LBB0_21
.LBB0_17:
	movq	%rcx, %rax
	movabsq	$281474976710624, %rdi
	andq	%rsi, %rdi
	vmovd	%r11d, %xmm0
	vpslldq	$15, %xmm0, %xmm0
	vinserti128	$1, %xmm0, %ymm0, %ymm2
	vmovd	%ebx, %xmm0
	vpslldq	$15, %xmm0, %xmm0
	vinserti128	$1, %xmm0, %ymm0, %ymm3
	vmovd	%r10d, %xmm0
	vpslldq	$15, %xmm0, %xmm0
	vinserti128	$1, %xmm0, %ymm0, %ymm1
	vmovd	%ebp, %xmm0
	vpslldq	$15, %xmm0, %xmm0
	vinserti128	$1, %xmm0, %ymm0, %ymm4
	vmovd	%r8d, %xmm0
	vpslldq	$15, %xmm0, %xmm0
	vinserti128	$1, %xmm0, %ymm0, %ymm0
	vmovd	%r14d, %xmm5
	vpslldq	$15, %xmm5, %xmm5
	vinserti128	$1, %xmm5, %ymm0, %ymm6
	xorl	%r8d, %r8d
	movq	%r15, %rcx
	.p2align	4
.LBB0_18:
	vmovdqa	%ymm0, %ymm5
	vmovdqa	%ymm1, %ymm7
	vmovdqa	%ymm2, %ymm8
	vmovdqu	2(%rdx,%r8), %ymm0
	vperm2i128	$33, %ymm0, %ymm5, %ymm1
	vpalignr	$15, %ymm1, %ymm0, %ymm5
	vperm2i128	$33, %ymm5, %ymm6, %ymm1
	vpalignr	$15, %ymm1, %ymm5, %ymm1
	vpminub	%ymm5, %ymm1, %ymm2
	vpmaxub	%ymm5, %ymm1, %ymm1
	vpmaxub	%ymm0, %ymm2, %ymm2
	vpmaxub	%ymm2, %ymm1, %ymm6
	vmovdqu	2(%rcx,%r8), %ymm1
	vperm2i128	$33, %ymm1, %ymm7, %ymm2
	vpalignr	$15, %ymm2, %ymm1, %ymm7
	vperm2i128	$33, %ymm7, %ymm4, %ymm2
	vpalignr	$15, %ymm2, %ymm7, %ymm2
	vpminub	%ymm7, %ymm2, %ymm4
	vpmaxub	%ymm7, %ymm2, %ymm2
	vpmaxub	%ymm1, %ymm4, %ymm4
	vpminub	%ymm4, %ymm2, %ymm4
	vmovdqu	2(%rax,%r8), %ymm2
	vperm2i128	$33, %ymm2, %ymm8, %ymm8
	vpalignr	$15, %ymm8, %ymm2, %ymm8
	vperm2i128	$33, %ymm8, %ymm3, %ymm3
	vpalignr	$15, %ymm3, %ymm8, %ymm3
	vpminub	%ymm2, %ymm8, %ymm9
	vpminub	%ymm3, %ymm9, %ymm3
	vpminub	%ymm4, %ymm3, %ymm9
	vpmaxub	%ymm6, %ymm9, %ymm6
	vpmaxub	%ymm4, %ymm3, %ymm3
	vpminub	%ymm6, %ymm3, %ymm3
	vmovdqu	%ymm3, (%r12,%r8)
	addq	$32, %r8
	vmovdqa	%ymm8, %ymm3
	vmovdqa	%ymm7, %ymm4
	vmovdqa	%ymm5, %ymm6
	cmpq	%r8, %rdi
	jne	.LBB0_18
	cmpq	%rdi, %rsi
	je	.LBB0_23
	vextracti128	$1, %ymm2, %xmm2
	vpextrb	$15, %xmm2, %r11d
	vpextrb	$14, %xmm2, %ebx
	vextracti128	$1, %ymm1, %xmm1
	vpextrb	$15, %xmm1, %r10d
	vpextrb	$14, %xmm1, %ebp
	vextracti128	$1, %ymm0, %xmm0
	vpextrb	$15, %xmm0, %r8d
	vpextrb	$14, %xmm0, %r14d
.LBB0_21:
	movq	%r15, %r9
	.p2align	4
.LBB0_22:
	movzbl	%r14b, %eax
	movl	%r8d, %r14d
	movq	%r12, %rcx
	movzbl	%r8b, %r12d
	cmpb	%r12b, %al
	movl	%r12d, %r15d
	cmovbl	%eax, %r15d
	cmoval	%eax, %r12d
	movzbl	2(%rdx,%rdi), %r8d
	cmpb	%r8b, %r15b
	cmovbel	%r8d, %r15d
	cmpb	%r15b, %r12b
	cmoval	%r12d, %r15d
	movzbl	%bpl, %eax
	movl	%r10d, %ebp
	movzbl	%r10b, %r13d
	cmpb	%r13b, %al
	movl	%r13d, %r12d
	cmoval	%eax, %r13d
	cmovbl	%eax, %r12d
	movzbl	2(%r9,%rdi), %r10d
	cmpb	%r10b, %r12b
	cmovbel	%r10d, %r12d
	movzbl	%bl, %eax
	movl	%r11d, %ebx
	cmpb	%r12b, %r13b
	cmovbl	%r13d, %r12d
	movzbl	%r11b, %r13d
	cmpb	%r13b, %al
	cmovbl	%eax, %r13d
	movq	104(%rsp), %rax
	movzbl	2(%rax,%rdi), %r11d
	cmpb	%r11b, %r13b
	cmovael	%r11d, %r13d
	cmpb	%r12b, %r13b
	movl	%r12d, %eax
	cmovbl	%r13d, %eax
	cmovbel	%r12d, %r13d
	movq	%rcx, %r12
	cmpb	%r15b, %al
	cmovbel	%r15d, %eax
	cmpb	%al, %r13b
	cmovbl	%r13d, %eax
	movb	%al, (%rcx,%rdi)
	incq	%rdi
	cmpq	%rdi, %rsi
	jne	.LBB0_22
.LBB0_23:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_median3_avx2, .Lfunc_end0-ouro_median3_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
