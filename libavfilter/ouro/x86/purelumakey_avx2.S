/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	purelumakey_avx2
	.p2align	4
	.type	purelumakey_avx2,@function
purelumakey_avx2:
	testq	%rsi, %rsi
	je	.LBB0_19
	movq	8(%rsp), %rax
	movl	(%r8), %r9d
	cmpq	$1, %rsi
	jne	.LBB0_3
	xorl	%ecx, %ecx
.LBB0_13:
	testb	$1, %sil
	je	.LBB0_19
	movzbl	(%rdi,%rcx), %esi
	cmpl	%esi, %r9d
	jg	.LBB0_17
	cmpl	%esi, 4(%r8)
	jge	.LBB0_16
.LBB0_17:
	movzbl	(%rdx,%rcx), %edx
	jmp	.LBB0_18
.LBB0_3:
	movabsq	$281474976710654, %r10
	andq	%rsi, %r10
	xorl	%ecx, %ecx
	jmp	.LBB0_4
	.p2align	4
.LBB0_11:
	movzbl	1(%rdx,%rcx), %r11d
	movb	%r11b, 1(%rax,%rcx)
	addq	$2, %rcx
	cmpq	%rcx, %r10
	je	.LBB0_13
.LBB0_4:
	movzbl	(%rdi,%rcx), %r11d
	cmpl	%r11d, %r9d
	jg	.LBB0_7
	cmpl	%r11d, 4(%r8)
	jge	.LBB0_6
.LBB0_7:
	movzbl	(%rdx,%rcx), %r11d
	movb	%r11b, (%rax,%rcx)
	movzbl	1(%rdi,%rcx), %r11d
	cmpl	%r11d, %r9d
	jg	.LBB0_11
	jmp	.LBB0_9
	.p2align	4
.LBB0_6:
	xorl	%r11d, %r11d
	movb	%r11b, (%rax,%rcx)
	movzbl	1(%rdi,%rcx), %r11d
	cmpl	%r11d, %r9d
	jg	.LBB0_11
.LBB0_9:
	cmpl	%r11d, 4(%r8)
	jl	.LBB0_11
	xorl	%r11d, %r11d
	movb	%r11b, 1(%rax,%rcx)
	addq	$2, %rcx
	cmpq	%rcx, %r10
	jne	.LBB0_4
	jmp	.LBB0_13
.LBB0_16:
	xorl	%edx, %edx
.LBB0_18:
	movb	%dl, (%rax,%rcx)
.LBB0_19:
	retq
.Lfunc_end0:
	.size	purelumakey_avx2, .Lfunc_end0-purelumakey_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
