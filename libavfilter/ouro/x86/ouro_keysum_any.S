/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_keysum_any
	.p2align	4
	.type	ouro_keysum_any,@function
ouro_keysum_any:
	testq	%rsi, %rsi
	je	.LBB0_8
	pushq	%rbp
	pushq	%r14
	pushq	%rbx
	movq	48(%rsp), %rax
	movq	32(%rsp), %r10
	movl	(%r10), %ecx
	movl	4(%r10), %r9d
	movl	8(%r10), %r10d
	cmpq	$4, %rsi
	jae	.LBB0_4
	xorl	%r11d, %r11d
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710652, %r11
	andq	%rsi, %r11
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movd	%r9d, %xmm1
	pshufd	$0, %xmm1, %xmm1
	movd	%r10d, %xmm2
	pshufd	$0, %xmm2, %xmm2
	xorl	%ebx, %ebx
	pxor	%xmm3, %xmm3
	.p2align	4
.LBB0_5:
	movd	(%rdi,%rbx), %xmm4
	punpcklbw	%xmm3, %xmm4
	punpcklwd	%xmm3, %xmm4
	psubd	%xmm0, %xmm4
	movd	(%rdx,%rbx), %xmm5
	punpcklbw	%xmm3, %xmm5
	punpcklwd	%xmm3, %xmm5
	psubd	%xmm1, %xmm5
	movd	(%r8,%rbx), %xmm6
	punpcklbw	%xmm3, %xmm6
	punpcklwd	%xmm3, %xmm6
	psubd	%xmm2, %xmm6
	pshufd	$245, %xmm4, %xmm7
	pmuludq	%xmm4, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pmuludq	%xmm7, %xmm7
	pshufd	$232, %xmm7, %xmm7
	punpckldq	%xmm7, %xmm4
	pshufd	$245, %xmm5, %xmm7
	pmuludq	%xmm5, %xmm5
	pshufd	$232, %xmm5, %xmm5
	pmuludq	%xmm7, %xmm7
	pshufd	$232, %xmm7, %xmm7
	punpckldq	%xmm7, %xmm5
	paddd	%xmm4, %xmm5
	pshufd	$245, %xmm6, %xmm4
	pmuludq	%xmm6, %xmm6
	pshufd	$232, %xmm6, %xmm6
	pmuludq	%xmm4, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm6
	paddd	%xmm5, %xmm6
	movdqu	%xmm6, (%rax,%rbx,4)
	addq	$4, %rbx
	cmpq	%rbx, %r11
	jne	.LBB0_5
	jmp	.LBB0_6
.LBB0_3:
	movzbl	(%rdi,%r11), %ebx
	subl	%ecx, %ebx
	movzbl	(%rdx,%r11), %ebp
	subl	%r9d, %ebp
	movzbl	(%r8,%r11), %r14d
	subl	%r10d, %r14d
	imull	%ebx, %ebx
	imull	%ebp, %ebp
	addl	%ebx, %ebp
	imull	%r14d, %r14d
	addl	%ebp, %r14d
	movl	%r14d, (%rax,%r11,4)
	incq	%r11
.LBB0_6:
	cmpq	%r11, %rsi
	jne	.LBB0_3
	popq	%rbx
	popq	%r14
	popq	%rbp
.LBB0_8:
	retq
.Lfunc_end0:
	.size	ouro_keysum_any, .Lfunc_end0-ouro_keysum_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
