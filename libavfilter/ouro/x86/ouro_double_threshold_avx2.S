/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_double_threshold_avx2
	.p2align	4
	.type	ouro_double_threshold_avx2,@function
ouro_double_threshold_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	movq	64(%rsp), %rax
	movq	48(%rsp), %r9
	movzbl	1(%r9), %ecx
	cmpq	$3, %rsi
	jb	.LBB0_8
	movzbl	(%r9), %r9d
	leaq	-2(%rsi), %r10
	xorl	%r11d, %r11d
	jmp	.LBB0_2
	.p2align	4
.LBB0_5:
	xorl	%r14d, %r14d
.LBB0_6:
	cmpb	%r9b, %bl
	cmoval	%r14d, %ebp
	movl	%ebp, %ebx
.LBB0_7:
	movb	%bl, 1(%rax,%r11)
	incq	%r11
	cmpq	%r11, %r10
	je	.LBB0_8
.LBB0_2:
	movzbl	1(%rdi,%r11), %ebx
	cmpb	%cl, %bl
	ja	.LBB0_7
	movzbl	(%rdx,%r11), %ebp
	movzbl	1(%rdx,%r11), %r14d
	cmpb	%r14b, %bpl
	cmoval	%ebp, %r14d
	movzbl	2(%rdx,%r11), %r15d
	movzbl	(%rdi,%r11), %ebp
	cmpb	%bpl, %r15b
	cmoval	%r15d, %ebp
	cmpb	%bpl, %r14b
	cmoval	%r14d, %ebp
	movzbl	2(%rdi,%r11), %r14d
	movzbl	(%r8,%r11), %r15d
	cmpb	%r15b, %r14b
	cmoval	%r14d, %r15d
	movzbl	1(%r8,%r11), %r14d
	movzbl	2(%r8,%r11), %r12d
	cmpb	%r12b, %r14b
	cmoval	%r14d, %r12d
	cmpb	%r12b, %r15b
	cmoval	%r15d, %r12d
	cmpb	%r12b, %bpl
	cmoval	%ebp, %r12d
	xorl	%ebp, %ebp
	cmpb	%cl, %r12b
	jbe	.LBB0_5
	movzbl	%bl, %r14d
	jmp	.LBB0_6
.LBB0_8:
	movzbl	(%rdi), %edx
	xorl	%r8d, %r8d
	cmpb	%cl, %dl
	cmovbel	%r8d, %edx
	movb	%dl, (%rax)
	movzbl	-1(%rdi,%rsi), %edx
	cmpb	%cl, %dl
	cmoval	%edx, %r8d
	movb	%r8b, -1(%rax,%rsi)
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_double_threshold_avx2, .Lfunc_end0-ouro_double_threshold_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
