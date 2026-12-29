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
	.globl	ouro_dilation_any
	.p2align	4
	.type	ouro_dilation_any,@function
ouro_dilation_any:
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
	movq	%rax, -40(%rsp)
	testq	%rsi, %rsi
	je	.LBB0_43
	movq	%rdx, %r9
	movq	168(%rsp), %r11
	movq	136(%rsp), %rbx
	movq	120(%rsp), %r14
	movq	104(%rsp), %r15
	movq	88(%rsp), %r13
	movq	72(%rsp), %rcx
	movq	56(%rsp), %rax
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%r12d, %r12d
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %r10
	cmpq	$16, %rsi
	jae	.LBB0_5
	xorl	%r12d, %r12d
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %r12
	andq	%r10, %r12
	movd	-40(%rsp), %xmm0
	pshuflw	$0, %xmm0, %xmm0
	pshufd	$68, %xmm0, %xmm0
	xorl	%edx, %edx
	pxor	%xmm1, %xmm1
	movdqa	.LCPI0_0(%rip), %xmm2
	.p2align	4
.LBB0_6:
	movdqu	(%rdi,%rdx), %xmm4
	movdqa	%xmm4, %xmm3
	movdqu	(%r9,%rdx), %xmm5
	pmaxub	%xmm4, %xmm5
	punpckhbw	%xmm1, %xmm4
	punpcklbw	%xmm1, %xmm3
	paddw	%xmm0, %xmm3
	paddw	%xmm0, %xmm4
	movdqa	%xmm4, %xmm6
	psubusw	%xmm2, %xmm6
	psubw	%xmm6, %xmm4
	movdqa	%xmm3, %xmm6
	psubusw	%xmm2, %xmm6
	psubw	%xmm6, %xmm3
	packuswb	%xmm4, %xmm3
	pminub	%xmm3, %xmm5
	movdqu	(%r8,%rdx), %xmm4
	pmaxub	%xmm5, %xmm4
	pminub	%xmm3, %xmm4
	movdqu	(%rax,%rdx), %xmm5
	pmaxub	%xmm4, %xmm5
	pminub	%xmm3, %xmm5
	movdqu	(%rcx,%rdx), %xmm4
	pmaxub	%xmm5, %xmm4
	pminub	%xmm3, %xmm4
	movdqu	(%r13,%rdx), %xmm5
	pmaxub	%xmm4, %xmm5
	pminub	%xmm3, %xmm5
	movdqu	(%r15,%rdx), %xmm4
	pmaxub	%xmm5, %xmm4
	pminub	%xmm3, %xmm4
	movdqu	(%r14,%rdx), %xmm5
	pmaxub	%xmm4, %xmm5
	pminub	%xmm3, %xmm5
	movdqu	(%rbx,%rdx), %xmm4
	pmaxub	%xmm5, %xmm4
	pminub	%xmm3, %xmm4
	movdqu	%xmm4, (%r11,%rdx)
	addq	$16, %rdx
	cmpq	%rdx, %r12
	jne	.LBB0_6
	cmpq	%r12, %rsi
	je	.LBB0_43
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	addq	$12, %r10
	movq	%rsi, -24(%rsp)
	andq	%rsi, %r10
	movd	-40(%rsp), %xmm0
	pshuflw	$0, %xmm0, %xmm0
	pxor	%xmm1, %xmm1
	movdqa	.LCPI0_1(%rip), %xmm2
	movq	%rdi, -32(%rsp)
	movq	%rdi, %rbp
	movq	%r9, -16(%rsp)
	movq	%r9, %rdx
	movq	%r8, -8(%rsp)
	movq	%r15, %rsi
	movq	%rax, %r15
	movq	%r10, %rdi
	movq	%r14, %r10
	movq	%rcx, %r14
	movq	%r13, %r9
	movq	%rbx, %r13
	movq	%r9, %rbx
	movq	%r11, %r9
	movq	%rsi, %r11
	movq	%rdi, %rsi
	.p2align	4
.LBB0_10:
	movd	(%rbp,%r12), %xmm3
	movd	(%rdx,%r12), %xmm4
	pmaxub	%xmm3, %xmm4
	punpcklbw	%xmm1, %xmm3
	paddw	%xmm0, %xmm3
	movdqa	%xmm3, %xmm5
	psubusw	%xmm2, %xmm5
	psubw	%xmm5, %xmm3
	packuswb	%xmm3, %xmm3
	pminub	%xmm3, %xmm4
	movd	(%r8,%r12), %xmm5
	pmaxub	%xmm4, %xmm5
	pminub	%xmm3, %xmm5
	movd	(%r15,%r12), %xmm4
	pmaxub	%xmm5, %xmm4
	pminub	%xmm3, %xmm4
	movd	(%r14,%r12), %xmm5
	pmaxub	%xmm4, %xmm5
	pminub	%xmm3, %xmm5
	movd	(%rbx,%r12), %xmm4
	pmaxub	%xmm5, %xmm4
	pminub	%xmm3, %xmm4
	movd	(%r11,%r12), %xmm5
	pmaxub	%xmm4, %xmm5
	pminub	%xmm3, %xmm5
	movd	(%r10,%r12), %xmm4
	pmaxub	%xmm5, %xmm4
	pminub	%xmm3, %xmm4
	movd	(%r13,%r12), %xmm5
	pmaxub	%xmm4, %xmm5
	pminub	%xmm3, %xmm5
	movd	%xmm5, (%r9,%r12)
	addq	$-4, %rdi
	addq	$4, %r9
	addq	$4, %r13
	addq	$4, %r10
	addq	$4, %r11
	addq	$4, %rbx
	addq	$4, %r14
	addq	$4, %r15
	addq	$4, %r8
	addq	$4, %rdx
	addq	$4, %rbp
	cmpq	%rdi, %r12
	jne	.LBB0_10
	movq	%rsi, %rdx
	movq	%rsi, %r12
	movq	-24(%rsp), %rsi
	cmpq	%rdx, %rsi
	movq	-8(%rsp), %r8
	movq	-16(%rsp), %r9
	movq	-32(%rsp), %rdi
	movq	168(%rsp), %r11
	movq	136(%rsp), %rbx
	movq	120(%rsp), %r14
	movq	104(%rsp), %r15
	movq	88(%rsp), %r13
	jne	.LBB0_12
.LBB0_43:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
	.p2align	4
.LBB0_42:
	movb	%r13b, (%r11,%r12)
	decq	%rsi
	incq	%r11
	incq	%rbx
	incq	%r14
	incq	%r15
	movq	%r10, %r13
	incq	%r13
	incq	%rcx
	incq	%rax
	incq	%r8
	incq	%r9
	incq	%rdi
	cmpq	%rsi, %r12
	je	.LBB0_43
.LBB0_12:
	movq	%r13, %r10
	movzbl	(%rdi,%r12), %r13d
	movq	-40(%rsp), %rdx
	leal	(%rdx,%r13), %ebp
	movzwl	%bp, %edx
	cmpl	$255, %edx
	jb	.LBB0_14
	movl	$255, %ebp
.LBB0_14:
	movzbl	(%r9,%r12), %edx
	cmpb	%dl, %r13b
	cmovbel	%edx, %r13d
	cmpb	%bpl, %r13b
	cmovael	%ebp, %r13d
	movzbl	(%r8,%r12), %edx
	cmpb	%dl, %r13b
	jbe	.LBB0_15
	cmpb	%bpl, %r13b
	jae	.LBB0_17
.LBB0_18:
	movzbl	(%rax,%r12), %edx
	cmpb	%dl, %r13b
	jbe	.LBB0_19
.LBB0_20:
	cmpb	%bpl, %r13b
	jae	.LBB0_21
.LBB0_22:
	movzbl	(%rcx,%r12), %edx
	cmpb	%dl, %r13b
	jbe	.LBB0_23
.LBB0_24:
	cmpb	%bpl, %r13b
	jae	.LBB0_25
.LBB0_26:
	movzbl	(%r10,%r12), %edx
	cmpb	%dl, %r13b
	jbe	.LBB0_27
.LBB0_28:
	cmpb	%bpl, %r13b
	jae	.LBB0_29
.LBB0_30:
	movzbl	(%r15,%r12), %edx
	cmpb	%dl, %r13b
	jbe	.LBB0_31
.LBB0_32:
	cmpb	%bpl, %r13b
	jae	.LBB0_33
.LBB0_34:
	movzbl	(%r14,%r12), %edx
	cmpb	%dl, %r13b
	jbe	.LBB0_35
.LBB0_36:
	cmpb	%bpl, %r13b
	jae	.LBB0_37
.LBB0_38:
	movzbl	(%rbx,%r12), %edx
	cmpb	%dl, %r13b
	jbe	.LBB0_39
.LBB0_40:
	cmpb	%bpl, %r13b
	jb	.LBB0_42
	jmp	.LBB0_41
	.p2align	4
.LBB0_15:
	movl	%edx, %r13d
	cmpb	%bpl, %r13b
	jb	.LBB0_18
.LBB0_17:
	movl	%ebp, %r13d
	movzbl	(%rax,%r12), %edx
	cmpb	%dl, %r13b
	ja	.LBB0_20
.LBB0_19:
	movl	%edx, %r13d
	cmpb	%bpl, %r13b
	jb	.LBB0_22
.LBB0_21:
	movl	%ebp, %r13d
	movzbl	(%rcx,%r12), %edx
	cmpb	%dl, %r13b
	ja	.LBB0_24
.LBB0_23:
	movl	%edx, %r13d
	cmpb	%bpl, %r13b
	jb	.LBB0_26
.LBB0_25:
	movl	%ebp, %r13d
	movzbl	(%r10,%r12), %edx
	cmpb	%dl, %r13b
	ja	.LBB0_28
.LBB0_27:
	movl	%edx, %r13d
	cmpb	%bpl, %r13b
	jb	.LBB0_30
.LBB0_29:
	movl	%ebp, %r13d
	movzbl	(%r15,%r12), %edx
	cmpb	%dl, %r13b
	ja	.LBB0_32
.LBB0_31:
	movl	%edx, %r13d
	cmpb	%bpl, %r13b
	jb	.LBB0_34
.LBB0_33:
	movl	%ebp, %r13d
	movzbl	(%r14,%r12), %edx
	cmpb	%dl, %r13b
	ja	.LBB0_36
.LBB0_35:
	movl	%edx, %r13d
	cmpb	%bpl, %r13b
	jb	.LBB0_38
.LBB0_37:
	movl	%ebp, %r13d
	movzbl	(%rbx,%r12), %edx
	cmpb	%dl, %r13b
	ja	.LBB0_40
.LBB0_39:
	movl	%edx, %r13d
	cmpb	%bpl, %r13b
	jb	.LBB0_42
.LBB0_41:
	movl	%ebp, %r13d
	jmp	.LBB0_42
.Lfunc_end0:
	.size	ouro_dilation_any, .Lfunc_end0-ouro_dilation_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
