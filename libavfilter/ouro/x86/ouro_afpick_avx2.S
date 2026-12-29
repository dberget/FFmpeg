/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_afpick_avx2
	.p2align	4
	.type	ouro_afpick_avx2,@function
ouro_afpick_avx2:
	movq	8(%rsp), %rax
	testq	%rsi, %rsi
	je	.LBB0_1
	cmpq	$1, %rsi
	jne	.LBB0_4
	xorl	%ecx, %ecx
	xorl	%r9d, %r9d
	jmp	.LBB0_12
.LBB0_1:
	xorl	%ecx, %ecx
	movq	%rcx, (%rax)
	retq
.LBB0_4:
	movabsq	$281474976710654, %r10
	andq	%rsi, %r10
	xorl	%ecx, %ecx
	xorl	%r9d, %r9d
	jmp	.LBB0_5
	.p2align	4
.LBB0_10:
	movzbl	(%r8,%r11), %r11d
	movb	%r11b, 1(%rdi,%r9)
	addq	$2, %r9
	cmpq	%r9, %r10
	je	.LBB0_12
.LBB0_5:
	movslq	(%rdx,%r9,4), %r11
	testq	%r11, %r11
	js	.LBB0_7
	movzbl	(%r8,%r11), %r11d
	movb	%r11b, (%rdi,%r9)
	movslq	4(%rdx,%r9,4), %r11
	testq	%r11, %r11
	jns	.LBB0_10
	jmp	.LBB0_9
	.p2align	4
.LBB0_7:
	incq	%rcx
	movslq	4(%rdx,%r9,4), %r11
	testq	%r11, %r11
	jns	.LBB0_10
.LBB0_9:
	incq	%rcx
	addq	$2, %r9
	cmpq	%r9, %r10
	jne	.LBB0_5
.LBB0_12:
	testb	$1, %sil
	je	.LBB0_16
	movslq	(%rdx,%r9,4), %rdx
	testq	%rdx, %rdx
	js	.LBB0_14
	movzbl	(%r8,%rdx), %edx
	movb	%dl, (%rdi,%r9)
.LBB0_16:
	movq	%rcx, (%rax)
	retq
.LBB0_14:
	incq	%rcx
	movq	%rcx, (%rax)
	retq
.Lfunc_end0:
	.size	ouro_afpick_avx2, .Lfunc_end0-ouro_afpick_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
