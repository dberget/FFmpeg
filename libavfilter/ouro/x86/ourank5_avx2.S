/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ourank5_avx2
	.p2align	4
	.type	ourank5_avx2,@function
ourank5_avx2:
	testq	%rsi, %rsi
	je	.LBB0_14
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	movq	80(%rsp), %rax
	movq	64(%rsp), %rcx
	movq	48(%rsp), %r9
	cmpq	$4, %rsi
	jae	.LBB0_4
	xorl	%r10d, %r10d
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710624, %r11
	cmpq	$32, %rsi
	jae	.LBB0_6
	xorl	%r10d, %r10d
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %r10
	andq	%r11, %r10
	xorl	%ebx, %ebx
	.p2align	4
.LBB0_7:
	vmovdqu	(%rdi,%rbx), %ymm0
	vmovdqu	(%rdx,%rbx), %ymm1
	vmovdqu	(%r8,%rbx), %ymm2
	vmovdqu	(%r9,%rbx), %ymm3
	vmovdqu	(%rcx,%rbx), %ymm4
	vpminub	%ymm1, %ymm0, %ymm5
	vpmaxub	%ymm1, %ymm0, %ymm0
	vpminub	%ymm3, %ymm2, %ymm1
	vpmaxub	%ymm3, %ymm2, %ymm2
	vpminub	%ymm1, %ymm0, %ymm3
	vpmaxub	%ymm3, %ymm5, %ymm3
	vpmaxub	%ymm1, %ymm0, %ymm0
	vpminub	%ymm4, %ymm2, %ymm1
	vpmaxub	%ymm4, %ymm2, %ymm2
	vpminub	%ymm1, %ymm0, %ymm4
	vpmaxub	%ymm4, %ymm3, %ymm3
	vpmaxub	%ymm1, %ymm0, %ymm0
	vpminub	%ymm2, %ymm0, %ymm0
	vpminub	%ymm0, %ymm3, %ymm0
	vmovdqu	%ymm0, (%rax,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r10
	jne	.LBB0_7
	cmpq	%r10, %rsi
	je	.LBB0_13
	testb	$28, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%r10, %rbx
	addq	$28, %r11
	movq	%r11, %r10
	andq	%rsi, %r10
	.p2align	4
.LBB0_11:
	vmovd	(%rdi,%rbx), %xmm0
	vmovd	(%rdx,%rbx), %xmm1
	vmovd	(%r8,%rbx), %xmm2
	vmovd	(%r9,%rbx), %xmm3
	vmovd	(%rcx,%rbx), %xmm4
	vpminub	%xmm1, %xmm0, %xmm5
	vpmaxub	%xmm1, %xmm0, %xmm0
	vpminub	%xmm3, %xmm2, %xmm1
	vpmaxub	%xmm3, %xmm2, %xmm2
	vpminub	%xmm1, %xmm0, %xmm3
	vpmaxub	%xmm3, %xmm5, %xmm3
	vpmaxub	%xmm1, %xmm0, %xmm0
	vpminub	%xmm4, %xmm2, %xmm1
	vpmaxub	%xmm4, %xmm2, %xmm2
	vpminub	%xmm1, %xmm0, %xmm4
	vpmaxub	%xmm4, %xmm3, %xmm3
	vpmaxub	%xmm1, %xmm0, %xmm0
	vpminub	%xmm2, %xmm0, %xmm0
	vpminub	%xmm0, %xmm3, %xmm0
	vmovd	%xmm0, (%rax,%rbx)
	addq	$4, %rbx
	cmpq	%rbx, %r10
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzbl	(%rdi,%r10), %ebp
	movzbl	(%rdx,%r10), %r14d
	movzbl	(%r8,%r10), %r15d
	cmpb	%r14b, %bpl
	movl	%r14d, %ebx
	cmovbl	%ebp, %ebx
	movzbl	(%r9,%r10), %r11d
	cmoval	%ebp, %r14d
	cmpb	%r11b, %r15b
	movl	%r11d, %ebp
	cmovbl	%r15d, %ebp
	cmoval	%r15d, %r11d
	cmpb	%bpl, %r14b
	movl	%ebp, %r15d
	cmovbl	%r14d, %r15d
	movzbl	(%rcx,%r10), %r12d
	cmoval	%r14d, %ebp
	cmpb	%r12b, %r11b
	movl	%r12d, %r14d
	cmovbl	%r11d, %r14d
	cmovbel	%r12d, %r11d
	cmpb	%r15b, %bl
	cmoval	%ebx, %r15d
	cmpb	%r14b, %bpl
	movl	%r14d, %ebx
	cmovbl	%ebp, %ebx
	cmoval	%ebp, %r14d
	cmpb	%bl, %r15b
	cmoval	%r15d, %ebx
	cmpb	%r11b, %r14b
	cmovael	%r11d, %r14d
	cmpb	%r14b, %bl
	cmovbl	%ebx, %r14d
	movb	%r14b, (%rax,%r10)
	incq	%r10
.LBB0_12:
	cmpq	%r10, %rsi
	jne	.LBB0_3
.LBB0_13:
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_14:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ourank5_avx2, .Lfunc_end0-ourank5_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
