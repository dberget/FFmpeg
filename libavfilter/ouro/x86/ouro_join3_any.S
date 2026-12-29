/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.byte	255
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	255
.LCPI0_1:
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
.LCPI0_2:
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.text
	.globl	ouro_join3_any
	.p2align	4
	.type	ouro_join3_any,@function
ouro_join3_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$120, %rsp
	movq	176(%rsp), %rbx
	cmpq	$16, %rsi
	jae	.LBB0_9
	xorl	%eax, %eax
.LBB0_2:
	cmpq	%rsi, %rax
	jae	.LBB0_8
	movq	%rax, %rcx
	orq	$1, %rcx
	testb	$1, %sil
	je	.LBB0_5
	leaq	(%rax,%rax,2), %r9
	movzbl	(%rdi,%rax), %r10d
	movb	%r10b, (%rbx,%r9)
	movzbl	(%rdx,%rax), %r10d
	movb	%r10b, 1(%rbx,%r9)
	movzbl	(%r8,%rax), %eax
	movb	%al, 2(%rbx,%r9)
	movq	%rcx, %rax
.LBB0_5:
	cmpq	%rcx, %rsi
	je	.LBB0_8
	leaq	(%rax,%rax,2), %rcx
	addq	%rbx, %rcx
	addq	$5, %rcx
	.p2align	4
.LBB0_7:
	movzbl	(%rdi,%rax), %r9d
	movb	%r9b, -5(%rcx)
	movzbl	(%rdx,%rax), %r9d
	movb	%r9b, -4(%rcx)
	movzbl	(%r8,%rax), %r9d
	movb	%r9b, -3(%rcx)
	movzbl	1(%rdi,%rax), %r9d
	movb	%r9b, -2(%rcx)
	movzbl	1(%rdx,%rax), %r9d
	movb	%r9b, -1(%rcx)
	movzbl	1(%r8,%rax), %r9d
	movb	%r9b, (%rcx)
	addq	$2, %rax
	addq	$6, %rcx
	cmpq	%rax, %rsi
	jne	.LBB0_7
.LBB0_8:
	addq	$120, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.LBB0_9:
	movq	184(%rsp), %r10
	leaq	-15(%rsi), %r11
	xorl	%r15d, %r15d
	movq	%rcx, %rbp
	subq	$15, %rbp
	cmovbq	%r15, %rbp
	movq	%r9, %r14
	subq	$15, %r14
	cmovbq	%r15, %r14
	movq	%r10, %r13
	subq	$15, %r13
	cmovbq	%r15, %r13
	movl	$32, %r12d
	movdqa	.LCPI0_0(%rip), %xmm3
	movdqa	.LCPI0_1(%rip), %xmm4
	movdqa	.LCPI0_2(%rip), %xmm5
	.p2align	4
.LBB0_10:
	cmpq	%r11, %r15
	jae	.LBB0_12
	movdqu	(%rdi,%r15), %xmm6
	cmpq	%rbp, %r15
	jae	.LBB0_15
.LBB0_14:
	movdqu	(%rdx,%r15), %xmm7
	cmpq	%r14, %r15
	jae	.LBB0_18
.LBB0_17:
	movdqu	(%r8,%r15), %xmm8
.LBB0_19:
	leaq	-32(%r12), %rax
	pshufd	$68, %xmm6, %xmm0
	pshuflw	$96, %xmm0, %xmm0
	pshufhw	$165, %xmm0, %xmm0
	pand	%xmm3, %xmm0
	movdqa	%xmm7, %xmm1
	punpcklbw	%xmm7, %xmm1
	pshufd	$148, %xmm1, %xmm1
	pshuflw	$148, %xmm1, %xmm1
	pand	%xmm4, %xmm1
	por	%xmm0, %xmm1
	pshufd	$68, %xmm8, %xmm0
	pshuflw	$0, %xmm0, %xmm0
	pshufhw	$165, %xmm0, %xmm0
	pand	%xmm5, %xmm0
	por	%xmm1, %xmm0
	cmpq	%r13, %rax
	jae	.LBB0_21
	movdqu	%xmm0, -32(%rbx,%r12)
.LBB0_22:
	leaq	-16(%r12), %rax
	pshuflw	$255, %xmm6, %xmm0
	pshufhw	$96, %xmm0, %xmm1
	pand	%xmm5, %xmm1
	pshufd	$230, %xmm7, %xmm0
	punpcklbw	%xmm0, %xmm0
	pshufd	$78, %xmm0, %xmm0
	pshuflw	$233, %xmm0, %xmm0
	pshufhw	$148, %xmm0, %xmm2
	pand	%xmm3, %xmm2
	pshuflw	$246, %xmm8, %xmm0
	pshufhw	$0, %xmm0, %xmm0
	pand	%xmm4, %xmm0
	por	%xmm1, %xmm0
	por	%xmm2, %xmm0
	cmpq	%r13, %rax
	jae	.LBB0_24
	movdqu	%xmm0, -16(%rbx,%r12)
.LBB0_25:
	pshufd	$238, %xmm6, %xmm0
	pshuflw	$165, %xmm0, %xmm0
	pshufhw	$255, %xmm0, %xmm0
	pand	%xmm4, %xmm0
	punpckhbw	%xmm7, %xmm7
	pshufd	$233, %xmm7, %xmm1
	pshufhw	$233, %xmm1, %xmm1
	pand	%xmm5, %xmm1
	por	%xmm0, %xmm1
	pshufd	$238, %xmm8, %xmm0
	pshuflw	$165, %xmm0, %xmm0
	pshufhw	$246, %xmm0, %xmm0
	pand	%xmm3, %xmm0
	por	%xmm1, %xmm0
	cmpq	%r13, %r12
	jae	.LBB0_27
	movdqu	%xmm0, (%rbx,%r12)
.LBB0_28:
	leaq	16(%r15), %rax
	addq	$32, %r15
	addq	$48, %r12
	cmpq	%rsi, %r15
	movq	%rax, %r15
	jbe	.LBB0_10
	jmp	.LBB0_2
.LBB0_12:
	movq	%rdi, 16(%rsp)
	movq	16(%rsp), %rdi
	movq	%rsi, 8(%rsp)
	movq	8(%rsp), %rsi
	movq	%rdx, 56(%rsp)
	movq	%r15, %rdx
	movq	%r8, 48(%rsp)
	movq	%r9, 32(%rsp)
	movq	%rcx, 40(%rsp)
	movq	%r11, 24(%rsp)
	callq	ouro.sixteen.i8
	movdqa	.LCPI0_2(%rip), %xmm5
	movdqa	.LCPI0_1(%rip), %xmm4
	movdqa	.LCPI0_0(%rip), %xmm3
	movq	24(%rsp), %r11
	movq	184(%rsp), %r10
	movq	40(%rsp), %rcx
	movq	32(%rsp), %r9
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	56(%rsp), %rdx
	movq	48(%rsp), %r8
	movdqa	%xmm0, %xmm6
	cmpq	%rbp, %r15
	jb	.LBB0_14
.LBB0_15:
	movq	%rdi, 16(%rsp)
	movq	%rdx, %rdi
	movq	%rsi, 8(%rsp)
	movq	%rcx, %rsi
	movq	%rdx, 56(%rsp)
	movq	%r15, %rdx
	movq	%r8, 48(%rsp)
	movq	%r9, 32(%rsp)
	movq	%rcx, 40(%rsp)
	movq	%r11, 24(%rsp)
	movdqa	%xmm6, 64(%rsp)
	callq	ouro.sixteen.i8
	movdqa	64(%rsp), %xmm6
	movdqa	.LCPI0_2(%rip), %xmm5
	movdqa	.LCPI0_1(%rip), %xmm4
	movdqa	.LCPI0_0(%rip), %xmm3
	movq	24(%rsp), %r11
	movq	184(%rsp), %r10
	movq	40(%rsp), %rcx
	movq	32(%rsp), %r9
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	56(%rsp), %rdx
	movq	48(%rsp), %r8
	movdqa	%xmm0, %xmm7
	cmpq	%r14, %r15
	jb	.LBB0_17
.LBB0_18:
	movq	%rdi, 16(%rsp)
	movq	%r8, %rdi
	movq	%rsi, 8(%rsp)
	movq	%r9, %rsi
	movq	%rdx, 56(%rsp)
	movq	%r15, %rdx
	movq	%r8, 48(%rsp)
	movq	%r9, 32(%rsp)
	movq	%rcx, 40(%rsp)
	movq	%r11, 24(%rsp)
	movdqa	%xmm6, 64(%rsp)
	movdqa	%xmm7, 80(%rsp)
	callq	ouro.sixteen.i8
	movdqa	80(%rsp), %xmm7
	movdqa	64(%rsp), %xmm6
	movdqa	.LCPI0_2(%rip), %xmm5
	movdqa	.LCPI0_1(%rip), %xmm4
	movdqa	.LCPI0_0(%rip), %xmm3
	movq	24(%rsp), %r11
	movq	184(%rsp), %r10
	movq	40(%rsp), %rcx
	movq	32(%rsp), %r9
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	56(%rsp), %rdx
	movq	48(%rsp), %r8
	movdqa	%xmm0, %xmm8
	jmp	.LBB0_19
.LBB0_21:
	movq	%rdi, 16(%rsp)
	movq	%rbx, %rdi
	movq	%rsi, 8(%rsp)
	movq	%r10, %rsi
	movq	%rdx, 56(%rsp)
	movq	%rax, %rdx
	movq	%r8, 48(%rsp)
	movq	%r9, 32(%rsp)
	movq	%rcx, 40(%rsp)
	movq	%r11, 24(%rsp)
	movdqa	%xmm6, 64(%rsp)
	movdqa	%xmm7, 80(%rsp)
	movdqa	%xmm8, 96(%rsp)
	callq	ouro.lay.sixteen.i8
	movdqa	96(%rsp), %xmm8
	movdqa	80(%rsp), %xmm7
	movdqa	64(%rsp), %xmm6
	movdqa	.LCPI0_2(%rip), %xmm5
	movdqa	.LCPI0_1(%rip), %xmm4
	movdqa	.LCPI0_0(%rip), %xmm3
	movq	24(%rsp), %r11
	movq	184(%rsp), %r10
	movq	40(%rsp), %rcx
	movq	32(%rsp), %r9
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	56(%rsp), %rdx
	movq	48(%rsp), %r8
	jmp	.LBB0_22
.LBB0_24:
	movq	%rdi, 16(%rsp)
	movq	%rbx, %rdi
	movq	%rsi, 8(%rsp)
	movq	%r10, %rsi
	movq	%rdx, 56(%rsp)
	movq	%rax, %rdx
	movq	%r8, 48(%rsp)
	movq	%r9, 32(%rsp)
	movq	%rcx, 40(%rsp)
	movq	%r11, 24(%rsp)
	movdqa	%xmm6, 64(%rsp)
	movdqa	%xmm7, 80(%rsp)
	movdqa	%xmm8, 96(%rsp)
	callq	ouro.lay.sixteen.i8
	movdqa	96(%rsp), %xmm8
	movdqa	80(%rsp), %xmm7
	movdqa	64(%rsp), %xmm6
	movdqa	.LCPI0_2(%rip), %xmm5
	movdqa	.LCPI0_1(%rip), %xmm4
	movdqa	.LCPI0_0(%rip), %xmm3
	movq	24(%rsp), %r11
	movq	184(%rsp), %r10
	movq	40(%rsp), %rcx
	movq	32(%rsp), %r9
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	56(%rsp), %rdx
	movq	48(%rsp), %r8
	jmp	.LBB0_25
.LBB0_27:
	movq	%rdi, 16(%rsp)
	movq	%rbx, %rdi
	movq	%rsi, 8(%rsp)
	movq	%r10, %rsi
	movq	%rdx, 56(%rsp)
	movq	%r12, %rdx
	movq	%r8, 48(%rsp)
	movq	%r9, 32(%rsp)
	movq	%rcx, 40(%rsp)
	movq	%r11, 24(%rsp)
	callq	ouro.lay.sixteen.i8
	movdqa	.LCPI0_2(%rip), %xmm5
	movdqa	.LCPI0_1(%rip), %xmm4
	movdqa	.LCPI0_0(%rip), %xmm3
	movq	24(%rsp), %r11
	movq	184(%rsp), %r10
	movq	40(%rsp), %rcx
	movq	32(%rsp), %r9
	movq	16(%rsp), %rdi
	movq	8(%rsp), %rsi
	movq	56(%rsp), %rdx
	movq	48(%rsp), %r8
	jmp	.LBB0_28
.Lfunc_end0:
	.size	ouro_join3_any, .Lfunc_end0-ouro_join3_any
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI1_0:
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_1:
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_2:
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_3:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_4:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_5:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_6:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_7:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_8:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_9:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_10:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_11:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
.LCPI1_12:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
.LCPI1_13:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
.LCPI1_14:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.section	.text.unlikely.,"ax",@progbits
	.p2align	4
	.type	ouro.sixteen.i8,@function
ouro.sixteen.i8:
	pxor	%xmm0, %xmm0
	cmpq	%rsi, %rdx
	jae	.LBB1_2
	movzbl	(%rdi,%rdx), %eax
	movd	%eax, %xmm0
.LBB1_2:
	leaq	1(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_4
	movdqa	.LCPI1_0(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	psllw	$8, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_4:
	leaq	2(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_6
	movdqa	.LCPI1_1(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pslld	$16, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_6:
	leaq	3(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_8
	movdqa	.LCPI1_2(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pslld	$24, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_8:
	leaq	4(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_10
	movdqa	.LCPI1_3(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pshufd	$80, %xmm2, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_10:
	leaq	5(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_12
	movdqa	.LCPI1_4(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	psllq	$40, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_12:
	leaq	6(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_14
	movdqa	.LCPI1_5(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	psllq	$48, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_14:
	leaq	7(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_16
	movdqa	.LCPI1_6(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	psllq	$56, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_16:
	leaq	8(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_18
	movdqa	.LCPI1_7(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pshufd	$68, %xmm2, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_18:
	leaq	9(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_20
	movdqa	.LCPI1_8(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pslldq	$9, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_20:
	leaq	10(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_22
	movdqa	.LCPI1_9(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pslldq	$10, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_22:
	leaq	11(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_24
	movdqa	.LCPI1_10(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pslldq	$11, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_24:
	leaq	12(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_26
	movdqa	.LCPI1_11(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pshufd	$0, %xmm2, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_26:
	leaq	13(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_28
	movdqa	.LCPI1_12(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pslldq	$13, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_28:
	leaq	14(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_30
	movdqa	.LCPI1_13(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pslldq	$14, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_30:
	addq	$15, %rdx
	cmpq	%rsi, %rdx
	jae	.LBB1_32
	movzbl	(%rdi,%rdx), %eax
	movd	%eax, %xmm1
	pslldq	$15, %xmm1
	pand	.LCPI1_14(%rip), %xmm0
	por	%xmm1, %xmm0
.LBB1_32:
	retq
.Lfunc_end1:
	.size	ouro.sixteen.i8, .Lfunc_end1-ouro.sixteen.i8
	.p2align	4
	.type	ouro.lay.sixteen.i8,@function
ouro.lay.sixteen.i8:
	movd	%xmm0, %eax
	cmpq	%rsi, %rdx
	jae	.LBB2_2
	movb	%al, (%rdi,%rdx)
.LBB2_2:
	leaq	1(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_4
	movb	%ah, (%rdi,%rcx)
.LBB2_4:
	leaq	2(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_6
	movl	%eax, %r8d
	shrl	$16, %r8d
	movb	%r8b, (%rdi,%rcx)
.LBB2_6:
	leaq	3(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_8
	shrl	$24, %eax
	movb	%al, (%rdi,%rcx)
.LBB2_8:
	leaq	4(%rdx), %rcx
	pextrw	$2, %xmm0, %eax
	cmpq	%rsi, %rcx
	jae	.LBB2_10
	movb	%al, (%rdi,%rcx)
.LBB2_10:
	leaq	5(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_12
	movb	%ah, (%rdi,%rcx)
.LBB2_12:
	leaq	6(%rdx), %rcx
	pextrw	$3, %xmm0, %eax
	cmpq	%rsi, %rcx
	jae	.LBB2_14
	movb	%al, (%rdi,%rcx)
.LBB2_14:
	leaq	7(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_16
	movb	%ah, (%rdi,%rcx)
.LBB2_16:
	leaq	8(%rdx), %rcx
	pextrw	$4, %xmm0, %eax
	cmpq	%rsi, %rcx
	jae	.LBB2_18
	movb	%al, (%rdi,%rcx)
.LBB2_18:
	leaq	9(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_20
	movb	%ah, (%rdi,%rcx)
.LBB2_20:
	leaq	10(%rdx), %rcx
	pextrw	$5, %xmm0, %eax
	cmpq	%rsi, %rcx
	jae	.LBB2_22
	movb	%al, (%rdi,%rcx)
.LBB2_22:
	leaq	11(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_24
	movb	%ah, (%rdi,%rcx)
.LBB2_24:
	leaq	12(%rdx), %rcx
	pextrw	$6, %xmm0, %eax
	cmpq	%rsi, %rcx
	jae	.LBB2_26
	movb	%al, (%rdi,%rcx)
.LBB2_26:
	leaq	13(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_28
	movb	%ah, (%rdi,%rcx)
.LBB2_28:
	leaq	14(%rdx), %rcx
	pextrw	$7, %xmm0, %eax
	cmpq	%rsi, %rcx
	jae	.LBB2_30
	movb	%al, (%rdi,%rcx)
.LBB2_30:
	addq	$15, %rdx
	cmpq	%rsi, %rdx
	jae	.LBB2_32
	movb	%ah, (%rdi,%rdx)
.LBB2_32:
	retq
.Lfunc_end2:
	.size	ouro.lay.sixteen.i8, .Lfunc_end2-ouro.lay.sixteen.i8
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
