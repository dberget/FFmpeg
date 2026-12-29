/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_fmcomb_avx2
	.p2align	4
	.type	ouro_fmcomb_avx2,@function
ouro_fmcomb_avx2:
	testq	%rsi, %rsi
	je	.LBB0_8
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	104(%rsp), %rax
	movq	72(%rsp), %rcx
	movq	56(%rsp), %r9
	movq	88(%rsp), %r11
	movl	(%r11), %r10d
	movl	4(%r11), %r11d
	xorl	%ebx, %ebx
	jmp	.LBB0_2
	.p2align	4
.LBB0_5:
	xorl	%ebp, %ebp
.LBB0_6:
	movb	%bpl, (%rax,%rbx)
	incq	%rbx
	cmpq	%rbx, %rsi
	je	.LBB0_7
.LBB0_2:
	movzbl	(%rdi,%rbx), %ebp
	movzbl	(%rdx,%rbx), %r14d
	movzwl	%r14w, %r14d
	movzwl	%bp, %ebp
	movl	%ebp, %r15d
	subl	%r14d, %r15d
	movl	%r14d, %r12d
	subl	%ebp, %r12d
	cmovbl	%r15d, %r12d
	movzbl	%r12b, %r15d
	cmpl	%r15d, %r10d
	jge	.LBB0_5
	movzbl	(%r8,%rbx), %r15d
	movzwl	%r15w, %r15d
	movl	%ebp, %r12d
	subl	%r15d, %r12d
	movl	%r15d, %r13d
	subl	%ebp, %r13d
	cmovbl	%r12d, %r13d
	movzwl	%r13w, %r12d
	cmpl	%r12d, %r10d
	jge	.LBB0_5
	shll	$2, %ebp
	addl	%r14d, %r15d
	leal	(%r15,%r15,2), %r14d
	subl	%r14d, %ebp
	movzbl	(%r9,%rbx), %r14d
	movzbl	(%rcx,%rbx), %r15d
	addl	%r14d, %r15d
	addl	%ebp, %r15d
	movl	%r15d, %ebp
	negw	%bp
	cmovsw	%r15w, %bp
	movzwl	%bp, %r14d
	movb	$-1, %bpl
	cmpl	%r14d, %r11d
	jge	.LBB0_5
	jmp	.LBB0_6
.LBB0_7:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_8:
	retq
.Lfunc_end0:
	.size	ouro_fmcomb_avx2, .Lfunc_end0-ouro_fmcomb_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
