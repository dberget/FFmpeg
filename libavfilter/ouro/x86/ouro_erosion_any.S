/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_erosion_any
	.p2align	4
	.type	ouro_erosion_any,@function
ouro_erosion_any:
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
	je	.LBB0_41
	movq	168(%rsp), %r11
	movq	136(%rsp), %rbx
	movq	120(%rsp), %r14
	movq	104(%rsp), %r15
	movq	88(%rsp), %r10
	movq	72(%rsp), %rcx
	movq	56(%rsp), %rax
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%r13d, %r13d
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %r12
	cmpq	$16, %rsi
	jae	.LBB0_5
	xorl	%r13d, %r13d
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %r13
	andq	%r12, %r13
	movd	-44(%rsp), %xmm0
	pshuflw	$0, %xmm0, %xmm0
	pshufd	$68, %xmm0, %xmm0
	xorl	%r9d, %r9d
	pxor	%xmm1, %xmm1
	.p2align	4
.LBB0_6:
	movdqu	(%rdi,%r9), %xmm3
	movdqa	%xmm3, %xmm2
	movdqu	(%rdx,%r9), %xmm4
	pminub	%xmm3, %xmm4
	punpckhbw	%xmm1, %xmm3
	punpcklbw	%xmm1, %xmm2
	psubw	%xmm0, %xmm2
	psubw	%xmm0, %xmm3
	pmaxsw	%xmm1, %xmm3
	pmaxsw	%xmm1, %xmm2
	packuswb	%xmm3, %xmm2
	pmaxub	%xmm2, %xmm4
	movdqu	(%r8,%r9), %xmm3
	pminub	%xmm4, %xmm3
	pmaxub	%xmm2, %xmm3
	movdqu	(%rax,%r9), %xmm4
	pminub	%xmm3, %xmm4
	pmaxub	%xmm2, %xmm4
	movdqu	(%rcx,%r9), %xmm3
	pminub	%xmm4, %xmm3
	pmaxub	%xmm2, %xmm3
	movdqu	(%r10,%r9), %xmm4
	pminub	%xmm3, %xmm4
	pmaxub	%xmm2, %xmm4
	movdqu	(%r15,%r9), %xmm3
	pminub	%xmm4, %xmm3
	pmaxub	%xmm2, %xmm3
	movdqu	(%r14,%r9), %xmm4
	pminub	%xmm3, %xmm4
	pmaxub	%xmm2, %xmm4
	movdqu	(%rbx,%r9), %xmm3
	pminub	%xmm4, %xmm3
	pmaxub	%xmm2, %xmm3
	movdqu	%xmm3, (%r11,%r9)
	addq	$16, %r9
	cmpq	%r9, %r13
	jne	.LBB0_6
	cmpq	%r13, %rsi
	je	.LBB0_41
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	addq	$12, %r12
	movq	%rsi, -24(%rsp)
	andq	%rsi, %r12
	movd	-44(%rsp), %xmm0
	pshuflw	$0, %xmm0, %xmm0
	pxor	%xmm1, %xmm1
	movq	%rdi, -32(%rsp)
	movq	%r10, %r9
	movq	%r12, %rsi
	movq	%rdi, %r12
	movq	%rdx, -16(%rsp)
	movq	%r8, -8(%rsp)
	movq	%r15, %rdi
	movq	%rax, %r15
	movq	%r14, %r10
	movq	%rcx, %r14
	movq	%rbx, %rbp
	movq	%r9, %rbx
	movq	%r11, %r9
	movq	%rdi, %r11
	movq	%rsi, -40(%rsp)
	.p2align	4
.LBB0_10:
	movd	(%r12,%r13), %xmm2
	movd	(%rdx,%r13), %xmm3
	pminub	%xmm2, %xmm3
	punpcklbw	%xmm1, %xmm2
	psubw	%xmm0, %xmm2
	pmaxsw	%xmm1, %xmm2
	packuswb	%xmm2, %xmm2
	pmaxub	%xmm2, %xmm3
	movd	(%r8,%r13), %xmm4
	pminub	%xmm3, %xmm4
	pmaxub	%xmm2, %xmm4
	movd	(%r15,%r13), %xmm3
	pminub	%xmm4, %xmm3
	pmaxub	%xmm2, %xmm3
	movd	(%r14,%r13), %xmm4
	pminub	%xmm3, %xmm4
	pmaxub	%xmm2, %xmm4
	movd	(%rbx,%r13), %xmm3
	pminub	%xmm4, %xmm3
	pmaxub	%xmm2, %xmm3
	movd	(%r11,%r13), %xmm4
	pminub	%xmm3, %xmm4
	pmaxub	%xmm2, %xmm4
	movd	(%r10,%r13), %xmm3
	pminub	%xmm4, %xmm3
	pmaxub	%xmm2, %xmm3
	movd	(%rbp,%r13), %xmm4
	pminub	%xmm3, %xmm4
	pmaxub	%xmm2, %xmm4
	movd	%xmm4, (%r9,%r13)
	addq	$-4, %rsi
	addq	$4, %r9
	addq	$4, %rbp
	addq	$4, %r10
	addq	$4, %r11
	addq	$4, %rbx
	addq	$4, %r14
	addq	$4, %r15
	addq	$4, %r8
	addq	$4, %rdx
	addq	$4, %r12
	cmpq	%rsi, %r13
	jne	.LBB0_10
	movq	-40(%rsp), %rdx
	movq	%rdx, %r13
	movq	-24(%rsp), %rsi
	cmpq	%rdx, %rsi
	movq	-8(%rsp), %r8
	movq	-16(%rsp), %rdx
	movq	-32(%rsp), %rdi
	movq	168(%rsp), %r11
	movq	136(%rsp), %rbx
	movq	120(%rsp), %r14
	movq	104(%rsp), %r15
	movq	88(%rsp), %r10
	jne	.LBB0_12
.LBB0_41:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
	.p2align	4
.LBB0_40:
	movb	%bpl, (%r11,%r13)
	decq	%rsi
	incq	%r11
	incq	%rbx
	incq	%r14
	incq	%r15
	incq	%r10
	incq	%rcx
	incq	%rax
	incq	%r8
	incq	%rdx
	incq	%rdi
	cmpq	%rsi, %r13
	je	.LBB0_41
.LBB0_12:
	movzbl	(%rdi,%r13), %ebp
	movl	%ebp, %r12d
	subl	-44(%rsp), %r12d
	testw	%r12w, %r12w
	movl	$0, %r9d
	cmovlel	%r9d, %r12d
	movzbl	(%rdx,%r13), %r9d
	cmpb	%r9b, %bpl
	cmovael	%r9d, %ebp
	cmpb	%r12b, %bpl
	cmovbel	%r12d, %ebp
	movzbl	(%r8,%r13), %r9d
	cmpb	%r9b, %bpl
	jae	.LBB0_13
	cmpb	%r12b, %bpl
	jbe	.LBB0_15
.LBB0_16:
	movzbl	(%rax,%r13), %r9d
	cmpb	%r9b, %bpl
	jae	.LBB0_17
.LBB0_18:
	cmpb	%r12b, %bpl
	jbe	.LBB0_19
.LBB0_20:
	movzbl	(%rcx,%r13), %r9d
	cmpb	%r9b, %bpl
	jae	.LBB0_21
.LBB0_22:
	cmpb	%r12b, %bpl
	jbe	.LBB0_23
.LBB0_24:
	movzbl	(%r10,%r13), %r9d
	cmpb	%r9b, %bpl
	jae	.LBB0_25
.LBB0_26:
	cmpb	%r12b, %bpl
	jbe	.LBB0_27
.LBB0_28:
	movzbl	(%r15,%r13), %r9d
	cmpb	%r9b, %bpl
	jae	.LBB0_29
.LBB0_30:
	cmpb	%r12b, %bpl
	jbe	.LBB0_31
.LBB0_32:
	movzbl	(%r14,%r13), %r9d
	cmpb	%r9b, %bpl
	jae	.LBB0_33
.LBB0_34:
	cmpb	%r12b, %bpl
	jbe	.LBB0_35
.LBB0_36:
	movzbl	(%rbx,%r13), %r9d
	cmpb	%r9b, %bpl
	jae	.LBB0_37
.LBB0_38:
	cmpb	%r12b, %bpl
	ja	.LBB0_40
	jmp	.LBB0_39
	.p2align	4
.LBB0_13:
	movl	%r9d, %ebp
	cmpb	%r12b, %bpl
	ja	.LBB0_16
.LBB0_15:
	movl	%r12d, %ebp
	movzbl	(%rax,%r13), %r9d
	cmpb	%r9b, %bpl
	jb	.LBB0_18
.LBB0_17:
	movl	%r9d, %ebp
	cmpb	%r12b, %bpl
	ja	.LBB0_20
.LBB0_19:
	movl	%r12d, %ebp
	movzbl	(%rcx,%r13), %r9d
	cmpb	%r9b, %bpl
	jb	.LBB0_22
.LBB0_21:
	movl	%r9d, %ebp
	cmpb	%r12b, %bpl
	ja	.LBB0_24
.LBB0_23:
	movl	%r12d, %ebp
	movzbl	(%r10,%r13), %r9d
	cmpb	%r9b, %bpl
	jb	.LBB0_26
.LBB0_25:
	movl	%r9d, %ebp
	cmpb	%r12b, %bpl
	ja	.LBB0_28
.LBB0_27:
	movl	%r12d, %ebp
	movzbl	(%r15,%r13), %r9d
	cmpb	%r9b, %bpl
	jb	.LBB0_30
.LBB0_29:
	movl	%r9d, %ebp
	cmpb	%r12b, %bpl
	ja	.LBB0_32
.LBB0_31:
	movl	%r12d, %ebp
	movzbl	(%r14,%r13), %r9d
	cmpb	%r9b, %bpl
	jb	.LBB0_34
.LBB0_33:
	movl	%r9d, %ebp
	cmpb	%r12b, %bpl
	ja	.LBB0_36
.LBB0_35:
	movl	%r12d, %ebp
	movzbl	(%rbx,%r13), %r9d
	cmpb	%r9b, %bpl
	jb	.LBB0_38
.LBB0_37:
	movl	%r9d, %ebp
	cmpb	%r12b, %bpl
	ja	.LBB0_40
.LBB0_39:
	movl	%r12d, %ebp
	jmp	.LBB0_40
.Lfunc_end0:
	.size	ouro_erosion_any, .Lfunc_end0-ouro_erosion_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
