/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_deflate_any
	.p2align	4
	.type	ouro_deflate_any,@function
ouro_deflate_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	152(%rsp), %rax
	movl	(%rax), %eax
	xorl	%ecx, %ecx
	testl	%eax, %eax
	cmovgl	%eax, %ecx
	cmpl	$255, %ecx
	movl	$255, %r9d
	cmovll	%ecx, %r9d
	testq	%rsi, %rsi
	je	.LBB0_13
	movq	168(%rsp), %rbx
	movq	136(%rsp), %r14
	movq	120(%rsp), %r15
	movq	104(%rsp), %r11
	movq	88(%rsp), %rbp
	movq	72(%rsp), %r12
	movq	56(%rsp), %rax
	cmpq	$4, %rsi
	movl	%r9d, -44(%rsp)
	jae	.LBB0_3
	xorl	%r13d, %r13d
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %r10
	cmpq	$16, %rsi
	jae	.LBB0_5
	xorl	%r13d, %r13d
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %r13
	andq	%r10, %r13
	movd	%r9d, %xmm0
	pshuflw	$0, %xmm0, %xmm0
	pshufd	$68, %xmm0, %xmm0
	xorl	%ecx, %ecx
	pxor	%xmm1, %xmm1
	.p2align	4
.LBB0_6:
	movdqu	(%rdi,%rcx), %xmm2
	movdqu	(%rdx,%rcx), %xmm3
	movdqa	%xmm3, %xmm4
	punpckhbw	%xmm1, %xmm4
	punpcklbw	%xmm1, %xmm3
	movdqu	(%r8,%rcx), %xmm5
	movdqa	%xmm5, %xmm6
	punpckhbw	%xmm1, %xmm6
	paddw	%xmm4, %xmm6
	punpcklbw	%xmm1, %xmm5
	paddw	%xmm3, %xmm5
	movdqu	(%rax,%rcx), %xmm7
	movdqa	%xmm7, %xmm8
	punpcklbw	%xmm1, %xmm8
	punpckhbw	%xmm1, %xmm7
	movdqu	(%r12,%rcx), %xmm4
	movdqa	%xmm4, %xmm3
	punpckhbw	%xmm1, %xmm3
	paddw	%xmm7, %xmm3
	paddw	%xmm6, %xmm3
	punpcklbw	%xmm1, %xmm4
	paddw	%xmm8, %xmm4
	paddw	%xmm5, %xmm4
	movdqu	(%rbp,%rcx), %xmm5
	movdqa	%xmm5, %xmm6
	punpcklbw	%xmm1, %xmm6
	punpckhbw	%xmm1, %xmm5
	movdqu	(%r11,%rcx), %xmm7
	movdqa	%xmm7, %xmm8
	punpckhbw	%xmm1, %xmm8
	paddw	%xmm5, %xmm8
	punpcklbw	%xmm1, %xmm7
	paddw	%xmm6, %xmm7
	movdqu	(%r15,%rcx), %xmm5
	movdqa	%xmm5, %xmm6
	punpcklbw	%xmm1, %xmm6
	paddw	%xmm7, %xmm6
	paddw	%xmm4, %xmm6
	punpckhbw	%xmm1, %xmm5
	paddw	%xmm8, %xmm5
	paddw	%xmm3, %xmm5
	movdqu	(%r14,%rcx), %xmm3
	movdqa	%xmm3, %xmm4
	punpckhbw	%xmm1, %xmm4
	paddw	%xmm5, %xmm4
	punpcklbw	%xmm1, %xmm3
	paddw	%xmm6, %xmm3
	psrlw	$3, %xmm4
	psrlw	$3, %xmm3
	packuswb	%xmm4, %xmm3
	pminub	%xmm2, %xmm3
	movdqa	%xmm2, %xmm4
	punpckhbw	%xmm1, %xmm4
	punpcklbw	%xmm1, %xmm2
	psubw	%xmm0, %xmm2
	psubw	%xmm0, %xmm4
	pmaxsw	%xmm1, %xmm4
	pmaxsw	%xmm1, %xmm2
	packuswb	%xmm4, %xmm2
	pmaxub	%xmm3, %xmm2
	movdqu	%xmm2, (%rbx,%rcx)
	addq	$16, %rcx
	cmpq	%rcx, %r13
	jne	.LBB0_6
	cmpq	%r13, %rsi
	je	.LBB0_13
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	addq	$12, %r10
	movq	%rsi, -24(%rsp)
	andq	%rsi, %r10
	movd	-44(%rsp), %xmm0
	pshuflw	$0, %xmm0, %xmm0
	pxor	%xmm1, %xmm1
	movq	%rdi, -32(%rsp)
	movq	%rdx, -16(%rsp)
	movq	%r8, -8(%rsp)
	movq	%r10, %rsi
	movq	%r15, %r10
	movq	%rax, %r15
	movq	%r14, %r9
	movq	%r12, %r14
	movq	%rbx, %rcx
	movq	%rbp, %rbx
	movq	%rsi, -40(%rsp)
	.p2align	4
.LBB0_10:
	movd	(%rdi,%r13), %xmm2
	movd	(%rdx,%r13), %xmm3
	punpcklbw	%xmm1, %xmm3
	movd	(%r8,%r13), %xmm4
	punpcklbw	%xmm1, %xmm4
	paddw	%xmm3, %xmm4
	movd	(%r15,%r13), %xmm3
	punpcklbw	%xmm1, %xmm3
	movd	(%r14,%r13), %xmm5
	punpcklbw	%xmm1, %xmm5
	paddw	%xmm3, %xmm5
	paddw	%xmm4, %xmm5
	movd	(%rbx,%r13), %xmm3
	punpcklbw	%xmm1, %xmm3
	movd	(%r11,%r13), %xmm4
	punpcklbw	%xmm1, %xmm4
	paddw	%xmm3, %xmm4
	movd	(%r10,%r13), %xmm3
	punpcklbw	%xmm1, %xmm3
	paddw	%xmm4, %xmm3
	paddw	%xmm5, %xmm3
	movd	(%r9,%r13), %xmm4
	punpcklbw	%xmm1, %xmm4
	paddw	%xmm3, %xmm4
	psrlw	$3, %xmm4
	packuswb	%xmm4, %xmm4
	pminub	%xmm2, %xmm4
	punpcklbw	%xmm1, %xmm2
	psubw	%xmm0, %xmm2
	pmaxsw	%xmm1, %xmm2
	packuswb	%xmm2, %xmm2
	pmaxub	%xmm4, %xmm2
	movd	%xmm2, (%rcx,%r13)
	addq	$-4, %rsi
	addq	$4, %rcx
	addq	$4, %r9
	addq	$4, %r10
	addq	$4, %r11
	addq	$4, %rbx
	addq	$4, %r14
	addq	$4, %r15
	addq	$4, %r8
	addq	$4, %rdx
	addq	$4, %rdi
	cmpq	%rsi, %r13
	jne	.LBB0_10
	movq	-40(%rsp), %rcx
	movq	%rcx, %r13
	movq	-24(%rsp), %rsi
	cmpq	%rcx, %rsi
	movq	-8(%rsp), %r8
	movq	-16(%rsp), %rdx
	movq	-32(%rsp), %rdi
	movq	168(%rsp), %rbx
	movq	136(%rsp), %r14
	movq	120(%rsp), %r15
	movq	104(%rsp), %r11
	je	.LBB0_13
	.p2align	4
.LBB0_12:
	movzbl	(%rdx,%r13), %ecx
	movzbl	(%r8,%r13), %r10d
	addl	%ecx, %r10d
	movzbl	(%rax,%r13), %ecx
	movzbl	(%r12,%r13), %r9d
	addl	%ecx, %r9d
	addl	%r10d, %r9d
	movzbl	(%rbp,%r13), %ecx
	movzbl	(%r11,%r13), %r10d
	addl	%ecx, %r10d
	movzbl	(%r15,%r13), %ecx
	addl	%r10d, %ecx
	xorl	%r10d, %r10d
	addl	%r9d, %ecx
	movzbl	(%r14,%r13), %r9d
	addl	%ecx, %r9d
	movzbl	(%rdi,%r13), %ecx
	movzwl	%r9w, %r9d
	shrl	$3, %r9d
	cmpb	%cl, %r9b
	cmovaew	%cx, %r9w
	subl	-44(%rsp), %ecx
	testw	%cx, %cx
	cmovlel	%r10d, %ecx
	cmpb	%cl, %r9b
	cmovbel	%ecx, %r9d
	movb	%r9b, (%rbx,%r13)
	decq	%rsi
	incq	%rbx
	incq	%r14
	incq	%r15
	incq	%r11
	incq	%rbp
	incq	%r12
	incq	%rax
	incq	%r8
	incq	%rdx
	incq	%rdi
	cmpq	%rsi, %r13
	jne	.LBB0_12
.LBB0_13:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_deflate_any, .Lfunc_end0-ouro_deflate_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
