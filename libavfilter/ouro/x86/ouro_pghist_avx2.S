/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_pghist_avx2
	.p2align	4
	.type	ouro_pghist_avx2,@function
ouro_pghist_avx2:
	pushq	%rbp
	pushq	%r14
	pushq	%rbx
	movq	32(%rsp), %rax
	movq	(%rax), %rcx
	testq	%rsi, %rsi
	je	.LBB0_7
	cmpq	$1, %rsi
	jne	.LBB0_3
	xorl	%r9d, %r9d
	jmp	.LBB0_5
.LBB0_3:
	movabsq	$281474976710654, %r10
	andq	%rsi, %r10
	xorl	%r9d, %r9d
	.p2align	4
.LBB0_4:
	movl	(%rdi,%r9,4), %r11d
	movl	%r11d, (%r8,%rcx,4)
	andl	$16777215, %r11d
	movl	(%rdx,%r11,4), %ebx
	leal	1(%rbx), %ebp
	movl	%ebp, (%rdx,%r11,4)
	xorl	%r11d, %r11d
	testl	%ebx, %ebx
	sete	%r11b
	leaq	(%rcx,%r11), %rbx
	movl	4(%rdi,%r9,4), %ebp
	movl	%ebp, (%r8,%rbx,4)
	movl	%ebp, %ebx
	andl	$16777215, %ebx
	movl	(%rdx,%rbx,4), %r14d
	leal	1(%r14), %ebp
	movl	%ebp, (%rdx,%rbx,4)
	cmpl	$1, %r14d
	adcq	%r11, %rcx
	addq	$2, %r9
	cmpq	%r9, %r10
	jne	.LBB0_4
.LBB0_5:
	testb	$1, %sil
	je	.LBB0_7
	movl	(%rdi,%r9,4), %esi
	movl	%esi, (%r8,%rcx,4)
	andl	$16777215, %esi
	movl	(%rdx,%rsi,4), %edi
	leal	1(%rdi), %r8d
	movl	%r8d, (%rdx,%rsi,4)
	cmpl	$1, %edi
	adcq	$0, %rcx
.LBB0_7:
	movq	%rcx, (%rax)
	popq	%rbx
	popq	%r14
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_pghist_avx2, .Lfunc_end0-ouro_pghist_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
