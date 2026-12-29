/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_bilup_any
	.p2align	4
	.type	ouro_bilup_any,@function
ouro_bilup_any:
	testq	%rsi, %rsi
	je	.LBB0_9
	pushq	%r14
	pushq	%rbx
	movq	88(%rsp), %rcx
	movq	72(%rsp), %r10
	movq	56(%rsp), %rax
	movq	40(%rsp), %r9
	movq	24(%rsp), %r11
	movss	(%r11), %xmm0
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%r11d, %r11d
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710652, %r11
	andq	%rsi, %r11
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	leaq	(,%rsi,4), %r14
	movabsq	$1125899906842608, %rbx
	andq	%r14, %rbx
	xorl	%r14d, %r14d
	.p2align	4
.LBB0_4:
	movups	(%r8,%r14), %xmm2
	movups	(%rdi,%r14), %xmm3
	movups	(%rax,%r14), %xmm4
	mulps	%xmm3, %xmm4
	mulps	%xmm1, %xmm2
	addps	%xmm4, %xmm2
	movups	(%rdx,%r14), %xmm4
	movups	(%r9,%r14), %xmm5
	mulps	%xmm3, %xmm5
	mulps	%xmm1, %xmm4
	addps	%xmm5, %xmm4
	movups	%xmm2, (%rax,%r14)
	movups	%xmm4, (%r9,%r14)
	movups	(%rcx,%r14), %xmm3
	addps	%xmm2, %xmm3
	movups	%xmm3, (%rcx,%r14)
	movups	(%r10,%r14), %xmm2
	addps	%xmm4, %xmm2
	divps	%xmm3, %xmm2
	movups	%xmm2, (%r10,%r14)
	addq	$16, %r14
	cmpq	%r14, %rbx
	jne	.LBB0_4
	cmpq	%r11, %rsi
	je	.LBB0_8
.LBB0_6:
	shufps	$0, %xmm0, %xmm0
	subq	%r11, %rsi
	leaq	(%r10,%r11,4), %r10
	leaq	(%rcx,%r11,4), %rcx
	leaq	(%r9,%r11,4), %r9
	leaq	(%rdx,%r11,4), %rdx
	leaq	(%rax,%r11,4), %rax
	leaq	(%rdi,%r11,4), %rdi
	leaq	(%r8,%r11,4), %r8
	xorl	%r11d, %r11d
	.p2align	4
.LBB0_7:
	movss	(%rdi,%r11,4), %xmm1
	shufps	$0, %xmm1, %xmm1
	movss	(%rax,%r11,4), %xmm2
	movss	(%r9,%r11,4), %xmm3
	unpcklps	%xmm2, %xmm3
	mulps	%xmm1, %xmm3
	movss	(%r8,%r11,4), %xmm1
	movss	(%rdx,%r11,4), %xmm2
	unpcklps	%xmm1, %xmm2
	mulps	%xmm0, %xmm2
	addps	%xmm3, %xmm2
	movss	(%r10,%r11,4), %xmm1
	movss	(%rcx,%r11,4), %xmm3
	unpcklps	%xmm3, %xmm1
	movss	%xmm2, (%r9,%r11,4)
	addps	%xmm2, %xmm1
	shufps	$85, %xmm2, %xmm2
	movss	%xmm2, (%rax,%r11,4)
	movaps	%xmm1, %xmm2
	shufps	$85, %xmm1, %xmm2
	movss	%xmm2, (%rcx,%r11,4)
	divss	%xmm2, %xmm1
	movss	%xmm1, (%r10,%r11,4)
	incq	%r11
	cmpq	%r11, %rsi
	jne	.LBB0_7
.LBB0_8:
	popq	%rbx
	popq	%r14
.LBB0_9:
	retq
.Lfunc_end0:
	.size	ouro_bilup_any, .Lfunc_end0-ouro_bilup_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
