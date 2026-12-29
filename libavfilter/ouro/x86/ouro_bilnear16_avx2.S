/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_bilnear16_avx2
	.p2align	4
	.type	ouro_bilnear16_avx2,@function
ouro_bilnear16_avx2:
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
	leaq	(%rsi,%rsi), %r10
	movabsq	$562949953421296, %r9
	andq	%r10, %r9
	movq	%r9, -8(%rsp)
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_5:
	vmovq	(%rdi,%r10), %xmm0
	vmovq	(%rdx,%r10), %xmm1
	vpmaxuw	%xmm1, %xmm0, %xmm2
	vpmovzxwd	%xmm2, %xmm2
	vpminuw	%xmm1, %xmm0, %xmm0
	vpmovzxwd	%xmm0, %xmm0
	vpsubd	%xmm0, %xmm2, %xmm0
	vmovq	8(%rdi,%r10), %xmm1
	vmovq	8(%rdx,%r10), %xmm2
	vpmaxuw	%xmm2, %xmm1, %xmm3
	vpmovzxwd	%xmm3, %xmm3
	vpminuw	%xmm2, %xmm1, %xmm1
	vpmovzxwd	%xmm1, %xmm1
	vpsubd	%xmm1, %xmm3, %xmm1
	vmovd	%xmm0, %r11d
	movslq	%r11d, %r11
	vpextrd	$1, %xmm0, %ebx
	movslq	%ebx, %rbx
	vpextrd	$2, %xmm0, %ebp
	movslq	%ebp, %r14
	vpextrd	$3, %xmm0, %ebp
	movslq	%ebp, %r15
	vmovd	%xmm1, %ebp
	movslq	%ebp, %r12
	vpextrd	$1, %xmm1, %ebp
	movslq	%ebp, %r13
	vpextrd	$2, %xmm1, %ebp
	vpextrd	$3, %xmm1, %r9d
	movslq	%ebp, %rbp
	vmovd	(%r8,%r11,4), %xmm0
	vpinsrd	$1, (%r8,%rbx,4), %xmm0, %xmm0
	vpinsrd	$2, (%r8,%r14,4), %xmm0, %xmm0
	vpinsrd	$3, (%r8,%r15,4), %xmm0, %xmm0
	movslq	%r9d, %r9
	vmovd	(%r8,%r12,4), %xmm1
	vpinsrd	$1, (%r8,%r13,4), %xmm1, %xmm1
	vpinsrd	$2, (%r8,%rbp,4), %xmm1, %xmm1
	vpinsrd	$3, (%r8,%r9,4), %xmm1, %xmm1
	vmovdqu	%xmm1, 16(%rax,%r10,2)
	vmovdqu	%xmm0, (%rax,%r10,2)
	addq	$16, %r10
	cmpq	%r10, -8(%rsp)
	jne	.LBB0_5
	jmp	.LBB0_6
.LBB0_3:
	movzwl	(%rdi,%rcx,2), %r9d
	movzwl	(%rdx,%rcx,2), %r10d
	cmpw	%r10w, %r9w
	movl	%r10d, %r11d
	cmoval	%r9d, %r11d
	movzwl	%r11w, %r11d
	cmovbl	%r9d, %r10d
	movzwl	%r10w, %r9d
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
	.size	ouro_bilnear16_avx2, .Lfunc_end0-ouro_bilnear16_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
