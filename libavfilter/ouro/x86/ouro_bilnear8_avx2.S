/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_bilnear8_avx2
	.p2align	4
	.type	ouro_bilnear8_avx2,@function
ouro_bilnear8_avx2:
	testq	%rsi, %rsi
	je	.LBB0_8
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	56(%rsp), %rax
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%ecx, %ecx
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710648, %rcx
	andq	%rsi, %rcx
	xorl	%r9d, %r9d
	.p2align	4
.LBB0_5:
	vmovd	(%rdi,%r9), %xmm0
	vmovd	(%rdx,%r9), %xmm1
	vpmaxub	%xmm1, %xmm0, %xmm2
	vpmovzxbw	%xmm2, %xmm2
	vpminub	%xmm1, %xmm0, %xmm0
	vpmovzxbw	%xmm0, %xmm0
	vpsubw	%xmm0, %xmm2, %xmm0
	vmovd	4(%rdi,%r9), %xmm1
	vmovd	4(%rdx,%r9), %xmm2
	vpmaxub	%xmm2, %xmm1, %xmm3
	vpmovzxbw	%xmm3, %xmm3
	vpminub	%xmm2, %xmm1, %xmm1
	vpmovzxbw	%xmm1, %xmm1
	vpsubw	%xmm1, %xmm3, %xmm1
	vmovd	%xmm0, %r10d
	movswq	%r10w, %r10
	vpextrw	$1, %xmm0, %r11d
	movswq	%r11w, %r11
	vpextrw	$2, %xmm0, %ebx
	movswq	%bx, %rbx
	vpextrw	$3, %xmm0, %r14d
	movswq	%r14w, %r14
	vmovd	%xmm1, %r15d
	movswq	%r15w, %r15
	vpextrw	$1, %xmm1, %r12d
	movswq	%r12w, %r12
	vpextrw	$2, %xmm1, %r13d
	vpextrw	$3, %xmm1, %ebp
	movswq	%r13w, %r13
	vmovd	(%r8,%r10,4), %xmm0
	vpinsrd	$1, (%r8,%r11,4), %xmm0, %xmm0
	vpinsrd	$2, (%r8,%rbx,4), %xmm0, %xmm0
	vpinsrd	$3, (%r8,%r14,4), %xmm0, %xmm0
	movswq	%bp, %r10
	vmovd	(%r8,%r15,4), %xmm1
	vpinsrd	$1, (%r8,%r12,4), %xmm1, %xmm1
	vpinsrd	$2, (%r8,%r13,4), %xmm1, %xmm1
	vpinsrd	$3, (%r8,%r10,4), %xmm1, %xmm1
	vmovdqu	%xmm1, 16(%rax,%r9,4)
	vmovdqu	%xmm0, (%rax,%r9,4)
	addq	$8, %r9
	cmpq	%r9, %rcx
	jne	.LBB0_5
	jmp	.LBB0_6
.LBB0_3:
	movzbl	(%rdi,%rcx), %r9d
	movzbl	(%rdx,%rcx), %r10d
	cmpb	%r10b, %r9b
	movl	%r10d, %r11d
	cmoval	%r9d, %r11d
	movzbl	%r11b, %r11d
	cmovbl	%r9d, %r10d
	movzbl	%r10b, %r9d
	subq	%r9, %r11
	movl	(%r8,%r11,4), %r9d
	movl	%r9d, (%rax,%rcx,4)
	incq	%rcx
.LBB0_6:
	cmpq	%rcx, %rsi
	jne	.LBB0_3
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_8:
	retq
.Lfunc_end0:
	.size	ouro_bilnear8_avx2, .Lfunc_end0-ouro_bilnear8_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
