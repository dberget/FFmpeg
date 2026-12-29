/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_vgsplit_any
	.p2align	4
	.type	ouro_vgsplit_any,@function
ouro_vgsplit_any:
	testq	%rsi, %rsi
	je	.LBB0_7
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%eax, %eax
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710648, %rax
	andq	%rsi, %rax
	leaq	(%rsi,%rsi), %r9
	movabsq	$562949953421296, %rcx
	andq	%r9, %rcx
	xorl	%r9d, %r9d
	.p2align	4
.LBB0_5:
	movups	(%r8,%r9,4), %xmm0
	movups	16(%r8,%r9,4), %xmm1
	movups	32(%r8,%r9,4), %xmm2
	movups	48(%r8,%r9,4), %xmm3
	movaps	%xmm0, %xmm4
	shufps	$136, %xmm1, %xmm4
	shufps	$221, %xmm1, %xmm0
	movaps	%xmm2, %xmm1
	shufps	$136, %xmm3, %xmm1
	shufps	$221, %xmm3, %xmm2
	movups	%xmm4, (%rdi,%r9,2)
	movups	%xmm1, 16(%rdi,%r9,2)
	movups	%xmm0, (%rdx,%r9,2)
	movups	%xmm2, 16(%rdx,%r9,2)
	addq	$16, %r9
	cmpq	%r9, %rcx
	jne	.LBB0_5
	jmp	.LBB0_6
.LBB0_3:
	movl	(%r8,%rax,8), %ecx
	movl	%ecx, (%rdi,%rax,4)
	movl	4(%r8,%rax,8), %ecx
	movl	%ecx, (%rdx,%rax,4)
	incq	%rax
.LBB0_6:
	cmpq	%rax, %rsi
	jne	.LBB0_3
.LBB0_7:
	retq
.Lfunc_end0:
	.size	ouro_vgsplit_any, .Lfunc_end0-ouro_vgsplit_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
