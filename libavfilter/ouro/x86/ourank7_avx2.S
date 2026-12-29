/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ourank7_avx2
	.p2align	4
	.type	ourank7_avx2,@function
ourank7_avx2:
	testq	%rsi, %rsi
	je	.LBB0_14
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	120(%rsp), %r9
	movq	104(%rsp), %r12
	movq	88(%rsp), %rax
	movq	72(%rsp), %r14
	movq	56(%rsp), %r11
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%ebx, %ebx
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710624, %r10
	cmpq	$32, %rsi
	jae	.LBB0_5
	xorl	%ebx, %ebx
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %rbx
	andq	%r10, %rbx
	xorl	%ecx, %ecx
	.p2align	4
.LBB0_6:
	vmovdqu	(%rdi,%rcx), %ymm0
	vmovdqu	(%rdx,%rcx), %ymm1
	vmovdqu	(%r8,%rcx), %ymm2
	vmovdqu	(%r11,%rcx), %ymm3
	vmovdqu	(%r14,%rcx), %ymm4
	vmovdqu	(%rax,%rcx), %ymm5
	vmovdqu	(%r12,%rcx), %ymm6
	vpminub	%ymm1, %ymm0, %ymm7
	vpmaxub	%ymm1, %ymm0, %ymm0
	vpminub	%ymm3, %ymm2, %ymm1
	vpmaxub	%ymm3, %ymm2, %ymm2
	vpminub	%ymm5, %ymm4, %ymm3
	vpmaxub	%ymm5, %ymm4, %ymm4
	vpminub	%ymm1, %ymm0, %ymm5
	vpmaxub	%ymm1, %ymm0, %ymm0
	vpminub	%ymm3, %ymm2, %ymm1
	vpmaxub	%ymm3, %ymm2, %ymm2
	vpminub	%ymm6, %ymm4, %ymm3
	vpmaxub	%ymm6, %ymm4, %ymm4
	vpminub	%ymm5, %ymm7, %ymm6
	vpmaxub	%ymm5, %ymm7, %ymm5
	vpminub	%ymm1, %ymm0, %ymm7
	vpmaxub	%ymm1, %ymm0, %ymm0
	vpminub	%ymm3, %ymm2, %ymm1
	vpmaxub	%ymm3, %ymm2, %ymm2
	vpminub	%ymm4, %ymm2, %ymm2
	vpminub	%ymm7, %ymm5, %ymm3
	vpmaxub	%ymm3, %ymm6, %ymm3
	vpmaxub	%ymm7, %ymm5, %ymm4
	vpminub	%ymm1, %ymm0, %ymm5
	vpmaxub	%ymm1, %ymm0, %ymm0
	vpminub	%ymm2, %ymm0, %ymm0
	vpminub	%ymm5, %ymm4, %ymm1
	vpmaxub	%ymm1, %ymm3, %ymm1
	vpmaxub	%ymm5, %ymm4, %ymm2
	vpminub	%ymm0, %ymm2, %ymm0
	vpmaxub	%ymm0, %ymm1, %ymm0
	vmovdqu	%ymm0, (%r9,%rcx)
	addq	$32, %rcx
	cmpq	%rcx, %rbx
	jne	.LBB0_6
	cmpq	%rbx, %rsi
	je	.LBB0_13
	testb	$28, %sil
	je	.LBB0_12
.LBB0_9:
	addq	$28, %r10
	movq	%rsi, -8(%rsp)
	andq	%rsi, %r10
	movq	%rdi, -24(%rsp)
	movq	%rdi, %r15
	movq	%rdx, %rdi
	movq	%r12, %rcx
	movq	%rdx, %r12
	movq	%r8, -16(%rsp)
	movq	%r8, %r13
	movq	%r11, %rbp
	movq	%r10, %rdx
	movq	%r14, %r10
	movq	%r9, %r8
	movq	%rax, %r9
	movq	%rdx, %rsi
	.p2align	4
.LBB0_10:
	vmovd	(%r15,%rbx), %xmm0
	vmovd	(%r12,%rbx), %xmm1
	vmovd	(%r13,%rbx), %xmm2
	vmovd	(%rbp,%rbx), %xmm3
	vmovd	(%r10,%rbx), %xmm4
	vmovd	(%r9,%rbx), %xmm5
	vmovd	(%rcx,%rbx), %xmm6
	vpminub	%xmm1, %xmm0, %xmm7
	vpmaxub	%xmm1, %xmm0, %xmm0
	vpminub	%xmm3, %xmm2, %xmm1
	vpmaxub	%xmm3, %xmm2, %xmm2
	vpminub	%xmm5, %xmm4, %xmm3
	vpmaxub	%xmm5, %xmm4, %xmm4
	vpminub	%xmm1, %xmm0, %xmm5
	vpmaxub	%xmm1, %xmm0, %xmm0
	vpminub	%xmm3, %xmm2, %xmm1
	vpmaxub	%xmm3, %xmm2, %xmm2
	vpminub	%xmm6, %xmm4, %xmm3
	vpmaxub	%xmm6, %xmm4, %xmm4
	vpminub	%xmm5, %xmm7, %xmm6
	vpmaxub	%xmm5, %xmm7, %xmm5
	vpminub	%xmm1, %xmm0, %xmm7
	vpmaxub	%xmm1, %xmm0, %xmm0
	vpminub	%xmm3, %xmm2, %xmm1
	vpmaxub	%xmm3, %xmm2, %xmm2
	vpminub	%xmm4, %xmm2, %xmm2
	vpminub	%xmm7, %xmm5, %xmm3
	vpmaxub	%xmm3, %xmm6, %xmm3
	vpmaxub	%xmm7, %xmm5, %xmm4
	vpminub	%xmm1, %xmm0, %xmm5
	vpmaxub	%xmm1, %xmm0, %xmm0
	vpminub	%xmm2, %xmm0, %xmm0
	vpminub	%xmm5, %xmm4, %xmm1
	vpmaxub	%xmm1, %xmm3, %xmm1
	vpmaxub	%xmm5, %xmm4, %xmm2
	vpminub	%xmm0, %xmm2, %xmm0
	vpmaxub	%xmm0, %xmm1, %xmm0
	vmovd	%xmm0, (%r8,%rbx)
	addq	$-4, %rdx
	addq	$4, %r8
	addq	$4, %rcx
	addq	$4, %r9
	addq	$4, %r10
	addq	$4, %rbp
	addq	$4, %r13
	addq	$4, %r12
	addq	$4, %r15
	cmpq	%rdx, %rbx
	jne	.LBB0_10
	movq	%rsi, %rcx
	movq	%rsi, %rbx
	movq	-8(%rsp), %rsi
	cmpq	%rcx, %rsi
	movq	-16(%rsp), %r8
	movq	%rdi, %rdx
	movq	-24(%rsp), %rdi
	movq	120(%rsp), %r9
	movq	104(%rsp), %r12
	je	.LBB0_13
	.p2align	4
.LBB0_12:
	movq	%r9, -16(%rsp)
	movq	%rsi, -8(%rsp)
	movq	%rdi, -24(%rsp)
	movq	-24(%rsp), %rcx
	movzbl	(%rcx,%rbx), %edi
	movzbl	(%rdx,%rbx), %r15d
	movzbl	(%r8,%rbx), %r10d
	movzbl	(%r11,%rbx), %ecx
	cmpb	%r15b, %dil
	movl	%r15d, %r13d
	cmovbl	%edi, %r13d
	movzbl	(%r14,%rbx), %ebp
	cmoval	%edi, %r15d
	cmpb	%cl, %r10b
	movl	%ecx, %r9d
	cmovbl	%r10d, %r9d
	movzbl	(%rax,%rbx), %edi
	cmoval	%r10d, %ecx
	cmpb	%dil, %bpl
	movl	%edi, %r10d
	cmovbl	%ebp, %r10d
	cmoval	%ebp, %edi
	cmpb	%r9b, %r15b
	movl	%r9d, %ebp
	cmovbl	%r15d, %ebp
	cmoval	%r15d, %r9d
	cmpb	%r10b, %cl
	movl	%r10d, %r15d
	cmovbl	%ecx, %r15d
	movq	%r14, %rsi
	movq	%rax, %r14
	movq	%r12, %rax
	movzbl	(%r12,%rbx), %r12d
	cmoval	%ecx, %r10d
	cmpb	%r12b, %dil
	movl	%r12d, %ecx
	cmovbl	%edi, %ecx
	cmovbel	%r12d, %edi
	cmpb	%bpl, %r13b
	movl	%ebp, %r12d
	cmovbl	%r13d, %r12d
	cmoval	%r13d, %ebp
	cmpb	%r15b, %r9b
	movl	%r15d, %r13d
	cmovbl	%r9d, %r13d
	cmoval	%r9d, %r15d
	cmpb	%cl, %r10b
	movl	%ecx, %r9d
	cmovbl	%r10d, %r9d
	cmoval	%r10d, %ecx
	cmpb	%r13b, %bpl
	movl	%r13d, %r10d
	cmovbl	%ebp, %r10d
	cmoval	%ebp, %r13d
	cmpb	%r9b, %r15b
	movl	%r9d, %ebp
	cmovbl	%r15d, %ebp
	cmoval	%r15d, %r9d
	cmpb	%dil, %cl
	cmovael	%edi, %ecx
	cmpb	%r10b, %r12b
	cmoval	%r12d, %r10d
	movq	%rax, %r12
	movq	%r14, %rax
	movq	%rsi, %r14
	cmpb	%bpl, %r13b
	movl	%ebp, %edi
	cmovbl	%r13d, %edi
	cmoval	%r13d, %ebp
	cmpb	%cl, %r9b
	cmovbl	%r9d, %ecx
	movq	-16(%rsp), %r9
	movq	-8(%rsp), %rsi
	cmpb	%dil, %r10b
	cmoval	%r10d, %edi
	cmpb	%cl, %bpl
	cmovbl	%ebp, %ecx
	cmpb	%cl, %dil
	cmoval	%edi, %ecx
	movq	-24(%rsp), %rdi
	movb	%cl, (%r9,%rbx)
	decq	%rsi
	incq	%r9
	incq	%r12
	incq	%rax
	incq	%r14
	incq	%r11
	incq	%r8
	incq	%rdx
	incq	%rdi
	cmpq	%rsi, %rbx
	jne	.LBB0_12
.LBB0_13:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_14:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ourank7_avx2, .Lfunc_end0-ourank7_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
