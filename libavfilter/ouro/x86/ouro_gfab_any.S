/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_gfab_any
	.p2align	4
	.type	ouro_gfab_any,@function
ouro_gfab_any:
	testq	%rsi, %rsi
	je	.LBB0_9
	pushq	%rbx
	movq	64(%rsp), %r9
	movq	48(%rsp), %rcx
	movq	16(%rsp), %rax
	movq	32(%rsp), %r10
	movss	(%r10), %xmm0
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%r10d, %r10d
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710652, %r10
	andq	%rsi, %r10
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	leaq	(,%rsi,4), %rbx
	movabsq	$1125899906842608, %r11
	andq	%rbx, %r11
	xorl	%ebx, %ebx
	.p2align	4
.LBB0_4:
	movups	(%rdi,%rbx), %xmm2
	movups	(%r8,%rbx), %xmm3
	xorps	%xmm4, %xmm4
	subps	%xmm2, %xmm4
	movups	(%rax,%rbx), %xmm5
	movaps	%xmm2, %xmm6
	mulps	%xmm4, %xmm6
	mulps	%xmm3, %xmm4
	addps	%xmm5, %xmm4
	movups	(%rdx,%rbx), %xmm5
	addps	%xmm6, %xmm5
	addps	%xmm1, %xmm5
	divps	%xmm5, %xmm4
	movups	%xmm4, (%rcx,%rbx)
	xorps	%xmm5, %xmm5
	subps	%xmm4, %xmm5
	mulps	%xmm2, %xmm5
	addps	%xmm3, %xmm5
	movups	%xmm5, (%r9,%rbx)
	addq	$16, %rbx
	cmpq	%rbx, %r11
	jne	.LBB0_4
	cmpq	%r10, %rsi
	je	.LBB0_8
.LBB0_6:
	subq	%r10, %rsi
	leaq	(%r9,%r10,4), %r9
	leaq	(%rcx,%r10,4), %rcx
	leaq	(%rdx,%r10,4), %rdx
	leaq	(%rax,%r10,4), %rax
	leaq	(%r8,%r10,4), %r8
	leaq	(%rdi,%r10,4), %rdi
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_7:
	movss	(%rdi,%r10,4), %xmm1
	movss	(%r8,%r10,4), %xmm2
	xorps	%xmm3, %xmm3
	subss	%xmm1, %xmm3
	movaps	%xmm1, %xmm4
	mulss	%xmm3, %xmm4
	mulss	%xmm2, %xmm3
	addss	(%rax,%r10,4), %xmm3
	addss	(%rdx,%r10,4), %xmm4
	addss	%xmm0, %xmm4
	divss	%xmm4, %xmm3
	movss	%xmm3, (%rcx,%r10,4)
	xorps	%xmm4, %xmm4
	subss	%xmm3, %xmm4
	mulss	%xmm1, %xmm4
	addss	%xmm2, %xmm4
	movss	%xmm4, (%r9,%r10,4)
	incq	%r10
	cmpq	%r10, %rsi
	jne	.LBB0_7
.LBB0_8:
	popq	%rbx
.LBB0_9:
	retq
.Lfunc_end0:
	.size	ouro_gfab_any, .Lfunc_end0-ouro_gfab_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
