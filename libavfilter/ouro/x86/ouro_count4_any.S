/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.text.unlikely.,"ax",@progbits
	.globl	ouro_count4_any
	.p2align	4
	.type	ouro_count4_any,@function
ouro_count4_any:
	pushq	%rbx
	cmpq	$8, %rsi
	jb	.LBB0_3
	movq	%rsi, %rax
	shrq	$3, %rax
	xorl	%ecx, %ecx
	movl	$255, %r9d
	movl	$1020, %r10d
.LBB0_2:
	movq	(%rdi,%rcx,8), %r11
	movl	%r11d, %ebx
	andl	%r9d, %ebx
	incl	(%r8,%rbx,4)
	movl	%r11d, %ebx
	shrl	$8, %ebx
	andl	%r9d, %ebx
	incl	1024(%r8,%rbx,4)
	movl	%r11d, %ebx
	shrl	$14, %ebx
	andl	$1020, %ebx
	incl	2048(%r8,%rbx)
	movl	%r11d, %ebx
	shrl	$24, %ebx
	incl	3072(%r8,%rbx,4)
	movq	%r11, %rbx
	shrq	$32, %rbx
	andl	%r9d, %ebx
	incl	(%r8,%rbx,4)
	movq	%r11, %rbx
	shrq	$38, %rbx
	andq	%r10, %rbx
	incl	1024(%r8,%rbx)
	movq	%r11, %rbx
	shrq	$46, %rbx
	andq	%r10, %rbx
	incl	2048(%r8,%rbx)
	shrq	$56, %r11
	incl	3072(%r8,%r11,4)
	incq	%rcx
	cmpq	%rcx, %rax
	jne	.LBB0_2
.LBB0_3:
	movq	%rsi, %rax
	andq	$7, %rax
	je	.LBB0_11
	movabsq	$281474976710648, %rcx
	andq	%rcx, %rsi
	movzbl	(%rdi,%rsi), %ecx
	incl	(%r8,%rcx,4)
	cmpl	$1, %eax
	je	.LBB0_11
	movzbl	1(%rdi,%rsi), %ecx
	incl	(%r8,%rcx,4)
	cmpl	$2, %eax
	je	.LBB0_11
	movzbl	2(%rdi,%rsi), %ecx
	incl	(%r8,%rcx,4)
	cmpl	$3, %eax
	je	.LBB0_11
	movzbl	3(%rdi,%rsi), %ecx
	incl	(%r8,%rcx,4)
	cmpl	$4, %eax
	je	.LBB0_11
	movzbl	4(%rdi,%rsi), %ecx
	incl	(%r8,%rcx,4)
	cmpl	$5, %eax
	je	.LBB0_11
	movzbl	5(%rdi,%rsi), %ecx
	incl	(%r8,%rcx,4)
	cmpl	$6, %eax
	je	.LBB0_11
	movzbl	6(%rdi,%rsi), %eax
	incl	(%r8,%rax,4)
.LBB0_11:
	xorl	%eax, %eax
.LBB0_12:
	movdqu	(%r8,%rax,4), %xmm0
	movdqu	16(%r8,%rax,4), %xmm1
	movdqu	1024(%r8,%rax,4), %xmm2
	paddd	%xmm0, %xmm2
	movdqu	1040(%r8,%rax,4), %xmm0
	paddd	%xmm1, %xmm0
	movdqu	2048(%r8,%rax,4), %xmm1
	movdqu	2064(%r8,%rax,4), %xmm3
	movdqu	3072(%r8,%rax,4), %xmm4
	paddd	%xmm1, %xmm4
	paddd	%xmm2, %xmm4
	movdqu	3088(%r8,%rax,4), %xmm1
	paddd	%xmm3, %xmm1
	paddd	%xmm0, %xmm1
	movdqu	%xmm4, (%rdx,%rax,4)
	movdqu	%xmm1, 16(%rdx,%rax,4)
	addq	$8, %rax
	cmpq	$256, %rax
	jne	.LBB0_12
	popq	%rbx
	retq
.Lfunc_end0:
	.size	ouro_count4_any, .Lfunc_end0-ouro_count4_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
