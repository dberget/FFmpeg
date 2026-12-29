/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
.LCPI0_1:
	.short	255
	.short	255
	.short	255
	.short	255
	.zero	2
	.zero	2
	.zero	2
	.zero	2
	.text
	.globl	ouro_inflate_any
	.p2align	4
	.type	ouro_inflate_any,@function
ouro_inflate_any:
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
	movl	$255, %eax
	cmovll	%ecx, %eax
	movl	%eax, -44(%rsp)
	testq	%rsi, %rsi
	je	.LBB0_15
	movq	168(%rsp), %r14
	movq	136(%rsp), %r15
	movq	120(%rsp), %r10
	movq	104(%rsp), %rcx
	movq	88(%rsp), %r13
	movq	72(%rsp), %rax
	movq	56(%rsp), %r11
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%r12d, %r12d
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %rbx
	cmpq	$16, %rsi
	jae	.LBB0_5
	xorl	%r12d, %r12d
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %r12
	andq	%rbx, %r12
	movd	-44(%rsp), %xmm0
	pshuflw	$0, %xmm0, %xmm0
	pshufd	$68, %xmm0, %xmm0
	xorl	%r9d, %r9d
	pxor	%xmm1, %xmm1
	movdqa	.LCPI0_0(%rip), %xmm2
	.p2align	4
.LBB0_6:
	movdqu	(%rdi,%r9), %xmm3
	movdqu	(%rdx,%r9), %xmm4
	movdqa	%xmm4, %xmm5
	punpckhbw	%xmm1, %xmm5
	punpcklbw	%xmm1, %xmm4
	movdqu	(%r8,%r9), %xmm6
	movdqa	%xmm6, %xmm7
	punpckhbw	%xmm1, %xmm7
	paddw	%xmm5, %xmm7
	punpcklbw	%xmm1, %xmm6
	paddw	%xmm4, %xmm6
	movdqu	(%r11,%r9), %xmm8
	movdqa	%xmm8, %xmm9
	punpcklbw	%xmm1, %xmm9
	punpckhbw	%xmm1, %xmm8
	movdqu	(%rax,%r9), %xmm5
	movdqa	%xmm5, %xmm4
	punpckhbw	%xmm1, %xmm4
	paddw	%xmm8, %xmm4
	paddw	%xmm7, %xmm4
	punpcklbw	%xmm1, %xmm5
	paddw	%xmm9, %xmm5
	paddw	%xmm6, %xmm5
	movdqu	(%r13,%r9), %xmm6
	movdqa	%xmm6, %xmm7
	punpcklbw	%xmm1, %xmm7
	punpckhbw	%xmm1, %xmm6
	movdqu	(%rcx,%r9), %xmm8
	movdqa	%xmm8, %xmm9
	punpckhbw	%xmm1, %xmm9
	paddw	%xmm6, %xmm9
	punpcklbw	%xmm1, %xmm8
	paddw	%xmm7, %xmm8
	movdqu	(%r10,%r9), %xmm6
	movdqa	%xmm6, %xmm7
	punpcklbw	%xmm1, %xmm7
	paddw	%xmm8, %xmm7
	paddw	%xmm5, %xmm7
	punpckhbw	%xmm1, %xmm6
	paddw	%xmm9, %xmm6
	paddw	%xmm4, %xmm6
	movdqu	(%r15,%r9), %xmm4
	movdqa	%xmm4, %xmm5
	punpckhbw	%xmm1, %xmm5
	paddw	%xmm6, %xmm5
	punpcklbw	%xmm1, %xmm4
	paddw	%xmm7, %xmm4
	psrlw	$3, %xmm5
	psrlw	$3, %xmm4
	packuswb	%xmm5, %xmm4
	pmaxub	%xmm3, %xmm4
	movdqa	%xmm3, %xmm5
	punpckhbw	%xmm1, %xmm5
	punpcklbw	%xmm1, %xmm3
	paddw	%xmm0, %xmm3
	paddw	%xmm0, %xmm5
	movdqa	%xmm5, %xmm6
	psubusw	%xmm2, %xmm6
	psubw	%xmm6, %xmm5
	movdqa	%xmm3, %xmm6
	psubusw	%xmm2, %xmm6
	psubw	%xmm6, %xmm3
	packuswb	%xmm5, %xmm3
	pminub	%xmm4, %xmm3
	movdqu	%xmm3, (%r14,%r9)
	addq	$16, %r9
	cmpq	%r9, %r12
	jne	.LBB0_6
	cmpq	%r12, %rsi
	je	.LBB0_15
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	addq	$12, %rbx
	movq	%rsi, -8(%rsp)
	andq	%rsi, %rbx
	movd	-44(%rsp), %xmm0
	pshuflw	$0, %xmm0, %xmm0
	pxor	%xmm1, %xmm1
	movdqa	.LCPI0_1(%rip), %xmm2
	movq	%rdi, -16(%rsp)
	movq	%rdi, %rbp
	movq	%rdx, -40(%rsp)
	movq	%r8, -32(%rsp)
	movq	%r15, %r9
	movq	%r11, %r15
	movq	%r14, %rdi
	movq	%rax, %r14
	movq	%rbx, %rsi
	movq	%r13, %rbx
	movq	%rcx, %r11
	movq	%rsi, -24(%rsp)
	.p2align	4
.LBB0_10:
	movd	(%rbp,%r12), %xmm3
	movd	(%rdx,%r12), %xmm4
	punpcklbw	%xmm1, %xmm4
	movd	(%r8,%r12), %xmm5
	punpcklbw	%xmm1, %xmm5
	paddw	%xmm4, %xmm5
	movd	(%r15,%r12), %xmm4
	punpcklbw	%xmm1, %xmm4
	movd	(%r14,%r12), %xmm6
	punpcklbw	%xmm1, %xmm6
	paddw	%xmm4, %xmm6
	paddw	%xmm5, %xmm6
	movd	(%rbx,%r12), %xmm4
	punpcklbw	%xmm1, %xmm4
	movd	(%r11,%r12), %xmm5
	punpcklbw	%xmm1, %xmm5
	paddw	%xmm4, %xmm5
	movd	(%r10,%r12), %xmm4
	punpcklbw	%xmm1, %xmm4
	paddw	%xmm5, %xmm4
	paddw	%xmm6, %xmm4
	movd	(%r9,%r12), %xmm5
	punpcklbw	%xmm1, %xmm5
	paddw	%xmm4, %xmm5
	psrlw	$3, %xmm5
	packuswb	%xmm5, %xmm5
	pmaxub	%xmm3, %xmm5
	punpcklbw	%xmm1, %xmm3
	paddw	%xmm0, %xmm3
	movdqa	%xmm3, %xmm4
	psubusw	%xmm2, %xmm4
	psubw	%xmm4, %xmm3
	packuswb	%xmm3, %xmm3
	pminub	%xmm5, %xmm3
	movd	%xmm3, (%rdi,%r12)
	addq	$-4, %rsi
	addq	$4, %rdi
	addq	$4, %r9
	addq	$4, %r10
	addq	$4, %r11
	addq	$4, %rbx
	addq	$4, %r14
	addq	$4, %r15
	addq	$4, %r8
	addq	$4, %rdx
	addq	$4, %rbp
	cmpq	%rsi, %r12
	jne	.LBB0_10
	movq	-24(%rsp), %rdx
	movq	%rdx, %r12
	movq	-8(%rsp), %rsi
	cmpq	%rdx, %rsi
	movq	-32(%rsp), %r8
	movq	-40(%rsp), %rdx
	movq	-16(%rsp), %rdi
	movq	168(%rsp), %r14
	movq	136(%rsp), %r15
	movq	120(%rsp), %r10
	movq	56(%rsp), %r11
	jne	.LBB0_12
.LBB0_15:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
	.p2align	4
.LBB0_14:
	cmpb	%r10b, %r9b
	cmovael	%r10d, %r9d
	movb	%r9b, (%r14,%r12)
	decq	%rsi
	incq	%r14
	incq	%r15
	movq	%rcx, %r10
	incq	%r10
	movq	%r13, %rcx
	incq	%rcx
	movq	%rax, %r13
	incq	%r13
	movq	%r8, %rax
	incq	%rax
	movq	-40(%rsp), %r11
	incq	%r11
	movq	-32(%rsp), %r8
	incq	%r8
	incq	%rdx
	incq	%rdi
	cmpq	%rsi, %r12
	je	.LBB0_15
.LBB0_12:
	movq	%r10, %rbp
	movzbl	(%rdi,%r12), %r10d
	movzbl	(%rdx,%r12), %r9d
	movq	%r8, -32(%rsp)
	movzbl	(%r8,%r12), %ebx
	addl	%r9d, %ebx
	movq	%r11, -40(%rsp)
	movzbl	(%r11,%r12), %r11d
	movq	%rax, %r8
	movzbl	(%rax,%r12), %r9d
	addl	%r11d, %r9d
	addl	%ebx, %r9d
	movq	%r13, %rax
	movzbl	(%r13,%r12), %r11d
	movq	%rcx, %r13
	movzbl	(%rcx,%r12), %ebx
	addl	%r11d, %ebx
	movq	%rbp, %rcx
	movzbl	(%rbp,%r12), %r11d
	addl	%ebx, %r11d
	addl	%r9d, %r11d
	movzbl	(%r15,%r12), %r9d
	addl	%r11d, %r9d
	movzwl	%r9w, %r9d
	shrl	$3, %r9d
	cmpb	%r10b, %r9b
	cmovbew	%r10w, %r9w
	addl	-44(%rsp), %r10d
	movzwl	%r10w, %r11d
	cmpl	$255, %r11d
	jb	.LBB0_14
	movl	$255, %r10d
	jmp	.LBB0_14
.Lfunc_end0:
	.size	ouro_inflate_any, .Lfunc_end0-ouro_inflate_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
