/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_bilnear16_any
	.p2align	4
	.type	ouro_bilnear16_any,@function
ouro_bilnear16_any:
	testq	%rsi, %rsi
	je	.LBB0_7
	pushq	%rbx
	movq	16(%rsp), %rax
	cmpq	$1, %rsi
	jne	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_5
.LBB0_3:
	movabsq	$281474976710654, %r9
	andq	%rsi, %r9
	xorl	%ecx, %ecx
	.p2align	4
.LBB0_4:
	movzwl	(%rdi,%rcx,2), %r10d
	movzwl	(%rdx,%rcx,2), %r11d
	cmpw	%r11w, %r10w
	movl	%r11d, %ebx
	cmoval	%r10d, %ebx
	movzwl	%bx, %ebx
	cmovbl	%r10d, %r11d
	movzwl	%r11w, %r10d
	subq	%r10, %rbx
	movl	(%r8,%rbx,4), %r10d
	movl	%r10d, (%rax,%rcx,4)
	movzwl	2(%rdi,%rcx,2), %r10d
	movzwl	2(%rdx,%rcx,2), %r11d
	cmpw	%r11w, %r10w
	movl	%r11d, %ebx
	cmoval	%r10d, %ebx
	movzwl	%bx, %ebx
	cmovbl	%r10d, %r11d
	movzwl	%r11w, %r10d
	subq	%r10, %rbx
	movl	(%r8,%rbx,4), %r10d
	movl	%r10d, 4(%rax,%rcx,4)
	addq	$2, %rcx
	cmpq	%rcx, %r9
	jne	.LBB0_4
.LBB0_5:
	testb	$1, %sil
	popq	%rbx
	je	.LBB0_7
	movzwl	(%rdi,%rcx,2), %esi
	movzwl	(%rdx,%rcx,2), %edx
	cmpw	%dx, %si
	movl	%edx, %edi
	cmoval	%esi, %edi
	movzwl	%di, %edi
	cmovbl	%esi, %edx
	movzwl	%dx, %edx
	subq	%rdx, %rdi
	movl	(%r8,%rdi,4), %edx
	movl	%edx, (%rax,%rcx,4)
.LBB0_7:
	retq
.Lfunc_end0:
	.size	ouro_bilnear16_any, .Lfunc_end0-ouro_bilnear16_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
