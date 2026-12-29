/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_bildown_any
	.p2align	4
	.type	ouro_bildown_any,@function
ouro_bildown_any:
	testq	%rsi, %rsi
	je	.LBB0_13
	pushq	%r14
	pushq	%rbx
	movq	72(%rsp), %r9
	movq	24(%rsp), %r10
	movq	56(%rsp), %rax
	movss	(%rax), %xmm0
	movabsq	$281474976710648, %rax
	movabsq	$1125899906842592, %rcx
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%r11d, %r11d
	jmp	.LBB0_3
.LBB0_4:
	movq	%rsi, %r11
	andq	%rax, %r11
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	leaq	(,%rsi,4), %rbx
	andq	%rcx, %rbx
	xorl	%r14d, %r14d
	.p2align	4
.LBB0_5:
	movups	(%rdx,%r14), %xmm2
	movups	16(%rdx,%r14), %xmm3
	movups	(%rdi,%r14), %xmm4
	movups	16(%rdi,%r14), %xmm5
	movups	(%r10,%r14), %xmm6
	mulps	%xmm4, %xmm6
	movups	16(%r10,%r14), %xmm4
	mulps	%xmm5, %xmm4
	mulps	%xmm1, %xmm2
	addps	%xmm6, %xmm2
	mulps	%xmm1, %xmm3
	addps	%xmm4, %xmm3
	movups	%xmm2, (%r9,%r14)
	movups	%xmm3, 16(%r9,%r14)
	addq	$32, %r14
	cmpq	%r14, %rbx
	jne	.LBB0_5
	jmp	.LBB0_6
.LBB0_3:
	movss	(%rdi,%r11,4), %xmm1
	mulss	(%r10,%r11,4), %xmm1
	movss	(%rdx,%r11,4), %xmm2
	mulss	%xmm0, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, (%r9,%r11,4)
	incq	%r11
.LBB0_6:
	cmpq	%r11, %rsi
	jne	.LBB0_3
	movq	88(%rsp), %rdx
	movq	40(%rsp), %r9
	cmpq	$8, %rsi
	popq	%rbx
	popq	%r14
	jae	.LBB0_10
	xorl	%eax, %eax
	jmp	.LBB0_9
.LBB0_10:
	andq	%rsi, %rax
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	leaq	(,%rsi,4), %r10
	andq	%rcx, %r10
	xorl	%ecx, %ecx
	.p2align	4
.LBB0_11:
	movups	(%r8,%rcx), %xmm2
	movups	16(%r8,%rcx), %xmm3
	movups	(%rdi,%rcx), %xmm4
	movups	16(%rdi,%rcx), %xmm5
	movups	(%r9,%rcx), %xmm6
	mulps	%xmm4, %xmm6
	movups	16(%r9,%rcx), %xmm4
	mulps	%xmm5, %xmm4
	mulps	%xmm1, %xmm2
	addps	%xmm6, %xmm2
	mulps	%xmm1, %xmm3
	addps	%xmm4, %xmm3
	movups	%xmm2, (%rdx,%rcx)
	movups	%xmm3, 16(%rdx,%rcx)
	addq	$32, %rcx
	cmpq	%rcx, %r10
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_9:
	movss	(%rdi,%rax,4), %xmm1
	mulss	(%r9,%rax,4), %xmm1
	movss	(%r8,%rax,4), %xmm2
	mulss	%xmm0, %xmm2
	addss	%xmm1, %xmm2
	movss	%xmm2, (%rdx,%rax,4)
	incq	%rax
.LBB0_12:
	cmpq	%rax, %rsi
	jne	.LBB0_9
.LBB0_13:
	retq
.Lfunc_end0:
	.size	ouro_bildown_any, .Lfunc_end0-ouro_bildown_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
