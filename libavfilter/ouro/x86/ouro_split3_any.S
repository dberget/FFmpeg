/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.short	65535
	.short	0
	.short	65535
	.short	65535
	.short	0
	.short	65535
	.short	65535
	.short	0
.LCPI0_1:
	.short	65535
	.short	65535
	.short	65535
	.short	0
	.short	0
	.short	0
	.short	0
	.short	0
.LCPI0_2:
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
.LCPI0_3:
	.short	65535
	.short	65535
	.short	0
	.short	65535
	.short	65535
	.short	0
	.short	65535
	.short	65535
.LCPI0_4:
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI0_5:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
.LCPI0_6:
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
.LCPI0_7:
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
.LCPI0_8:
	.short	0
	.short	0
	.short	0
	.short	0
	.short	0
	.short	65535
	.short	65535
	.short	65535
	.text
	.globl	ouro_split3_any
	.p2align	4
	.type	ouro_split3_any,@function
ouro_split3_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$168, %rsp
	movq	%rdx, %rbx
	movabsq	$-6148914691236517205, %rdx
	movq	%rsi, %rax
	mulq	%rdx
	movq	224(%rsp), %r10
	shrq	%rdx
	cmpq	$48, %rsi
	jae	.LBB0_9
	xorl	%r15d, %r15d
.LBB0_2:
	cmpq	%r15, %rdx
	jle	.LBB0_8
	movl	%edx, %ecx
	subl	%r15d, %ecx
	leaq	1(%r15), %rax
	testb	$1, %cl
	je	.LBB0_5
	leaq	(%r15,%r15,2), %rcx
	movzbl	(%rdi,%rcx), %esi
	movb	%sil, (%rbx,%r15)
	movzbl	1(%rdi,%rcx), %esi
	movb	%sil, (%r8,%r15)
	movzbl	2(%rdi,%rcx), %ecx
	movb	%cl, (%r10,%r15)
	movq	%rax, %r15
.LBB0_5:
	cmpq	%rax, %rdx
	je	.LBB0_8
	leaq	(%r15,%r15,2), %rax
	addq	%rdi, %rax
	addq	$5, %rax
	.p2align	4
.LBB0_7:
	movzbl	-5(%rax), %ecx
	movb	%cl, (%rbx,%r15)
	movzbl	-4(%rax), %ecx
	movb	%cl, (%r8,%r15)
	movzbl	-3(%rax), %ecx
	movb	%cl, (%r10,%r15)
	movzbl	-2(%rax), %ecx
	movb	%cl, 1(%rbx,%r15)
	movzbl	-1(%rax), %ecx
	movb	%cl, 1(%r8,%r15)
	movzbl	(%rax), %ecx
	movb	%cl, 1(%r10,%r15)
	addq	$2, %r15
	addq	$6, %rax
	cmpq	%r15, %rdx
	jne	.LBB0_7
.LBB0_8:
	addq	$168, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.LBB0_9:
	movq	%rsi, %r11
	movq	232(%rsp), %rsi
	xorl	%r15d, %r15d
	movq	%rcx, %rax
	subq	$15, %rax
	cmovbq	%r15, %rax
	movq	%rax, 88(%rsp)
	movq	%r9, %r14
	subq	$15, %r14
	cmovbq	%r15, %r14
	movq	%rsi, %r12
	subq	$15, %r12
	cmovbq	%r15, %r12
	leaq	-15(%r11), %r13
	movl	$32, %ebp
	pxor	%xmm4, %xmm4
	movdqa	.LCPI0_0(%rip), %xmm5
	movdqa	.LCPI0_2(%rip), %xmm7
	movdqa	.LCPI0_3(%rip), %xmm8
	movdqa	.LCPI0_4(%rip), %xmm9
	movq	.LCPI0_5(%rip), %xmm10
	movdqa	.LCPI0_6(%rip), %xmm11
	movdqa	.LCPI0_7(%rip), %xmm12
	movdqa	.LCPI0_8(%rip), %xmm13
	movq	%r11, 40(%rsp)
	.p2align	4
.LBB0_10:
	leaq	-32(%rbp), %rax
	cmpq	%r13, %rax
	jae	.LBB0_12
	movdqu	-32(%rdi,%rbp), %xmm14
	leaq	-16(%rbp), %rax
	cmpq	%r13, %rax
	jae	.LBB0_15
.LBB0_14:
	movdqu	-16(%rdi,%rbp), %xmm15
	cmpq	%r13, %rbp
	jae	.LBB0_18
.LBB0_17:
	movdqu	(%rdi,%rbp), %xmm0
.LBB0_19:
	movdqa	%xmm14, %xmm1
	punpckhbw	%xmm4, %xmm1
	movdqa	%xmm5, %xmm2
	movdqa	%xmm1, 96(%rsp)
	pandn	%xmm1, %xmm2
	punpcklbw	%xmm4, %xmm14
	movdqa	%xmm14, %xmm1
	pand	%xmm5, %xmm1
	por	%xmm2, %xmm1
	pshufd	$216, %xmm1, %xmm1
	pshufhw	$230, %xmm1, %xmm1
	pshufd	$216, %xmm1, %xmm1
	pshuflw	$108, %xmm1, %xmm1
	pshufhw	$236, %xmm1, %xmm1
	packuswb	%xmm1, %xmm1
	pand	.LCPI0_1(%rip), %xmm1
	movdqa	%xmm15, %xmm2
	punpckhbw	%xmm4, %xmm2
	movdqa	%xmm2, 144(%rsp)
	pshuflw	$236, %xmm2, %xmm2
	pshufd	$236, %xmm2, %xmm3
	punpcklbw	%xmm4, %xmm15
	pshufd	$100, %xmm15, %xmm2
	pshufhw	$100, %xmm2, %xmm2
	packuswb	%xmm3, %xmm2
	pand	%xmm7, %xmm2
	movdqa	%xmm0, %xmm3
	punpckhbw	%xmm4, %xmm3
	movdqa	%xmm8, %xmm6
	movdqa	%xmm3, 128(%rsp)
	pandn	%xmm3, %xmm6
	punpcklbw	%xmm4, %xmm0
	movdqa	%xmm0, 112(%rsp)
	movdqa	%xmm0, %xmm3
	pand	%xmm8, %xmm3
	por	%xmm6, %xmm3
	pshufd	$39, %xmm3, %xmm0
	pshuflw	$230, %xmm0, %xmm0
	pshufd	$44, %xmm0, %xmm0
	pshufhw	$108, %xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	pand	%xmm9, %xmm0
	por	%xmm2, %xmm0
	por	%xmm1, %xmm0
	cmpq	88(%rsp), %r15
	jae	.LBB0_21
	movdqu	%xmm0, (%rbx,%r15)
.LBB0_22:
	movdqa	%xmm8, %xmm0
	movdqa	96(%rsp), %xmm6
	pandn	%xmm6, %xmm0
	movdqa	%xmm14, %xmm1
	pand	%xmm8, %xmm1
	por	%xmm0, %xmm1
	pshuflw	$230, %xmm1, %xmm0
	pshufhw	$196, %xmm0, %xmm0
	pshufd	$236, %xmm0, %xmm0
	pshuflw	$57, %xmm0, %xmm0
	pshufhw	$85, %xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	pand	%xmm10, %xmm0
	pshufhw	$236, 144(%rsp), %xmm1
	pshufd	$232, %xmm1, %xmm1
	pshuflw	$249, %xmm1, %xmm1
	pshuflw	$236, %xmm15, %xmm2
	pshufd	$196, %xmm2, %xmm2
	pshufhw	$144, %xmm2, %xmm2
	packuswb	%xmm1, %xmm2
	pand	%xmm11, %xmm2
	por	%xmm0, %xmm2
	movdqa	%xmm8, %xmm0
	movdqa	112(%rsp), %xmm3
	pandn	%xmm3, %xmm0
	movdqa	128(%rsp), %xmm1
	pand	%xmm8, %xmm1
	por	%xmm0, %xmm1
	pshuflw	$236, %xmm1, %xmm0
	pshufhw	$230, %xmm0, %xmm0
	pshufd	$36, %xmm0, %xmm0
	pshuflw	$170, %xmm0, %xmm0
	pshufhw	$57, %xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	pand	%xmm9, %xmm0
	por	%xmm2, %xmm0
	cmpq	%r14, %r15
	movq	40(%rsp), %r11
	jae	.LBB0_24
	movdqu	%xmm0, (%r8,%r15)
.LBB0_25:
	movdqa	%xmm8, %xmm0
	pandn	%xmm14, %xmm0
	pand	%xmm8, %xmm6
	por	%xmm0, %xmm6
	pshufd	$39, %xmm6, %xmm0
	pshufhw	$230, %xmm0, %xmm0
	pshufd	$198, %xmm0, %xmm0
	pshuflw	$198, %xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	pand	%xmm10, %xmm0
	pshufd	$230, 144(%rsp), %xmm1
	pshuflw	$230, %xmm1, %xmm1
	pshufhw	$236, %xmm15, %xmm2
	pshufd	$132, %xmm2, %xmm2
	packuswb	%xmm1, %xmm2
	pand	%xmm12, %xmm2
	por	%xmm0, %xmm2
	movdqa	%xmm5, %xmm0
	pandn	128(%rsp), %xmm0
	pand	%xmm5, %xmm3
	por	%xmm0, %xmm3
	pshufd	$216, %xmm3, %xmm0
	pshuflw	$100, %xmm0, %xmm0
	pshufd	$216, %xmm0, %xmm0
	pshuflw	$196, %xmm0, %xmm0
	pshufhw	$198, %xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	pand	%xmm13, %xmm0
	por	%xmm2, %xmm0
	cmpq	%r12, %r15
	jae	.LBB0_27
	movdqu	%xmm0, (%r10,%r15)
.LBB0_28:
	addq	$16, %r15
	leaq	48(%rbp), %rax
	addq	$64, %rbp
	cmpq	%r11, %rbp
	movq	%rax, %rbp
	jle	.LBB0_10
	jmp	.LBB0_2
.LBB0_12:
	movq	%rdi, (%rsp)
	movq	(%rsp), %rdi
	movq	%r11, %rsi
	movq	%rdx, 32(%rsp)
	movq	%rax, %rdx
	movq	%r8, 24(%rsp)
	movq	%r9, 8(%rsp)
	movq	%rcx, 16(%rsp)
	callq	ouro.sixteen.i8
	movdqa	.LCPI0_8(%rip), %xmm13
	movdqa	.LCPI0_7(%rip), %xmm12
	movdqa	.LCPI0_6(%rip), %xmm11
	movq	.LCPI0_5(%rip), %xmm10
	movdqa	.LCPI0_4(%rip), %xmm9
	movdqa	.LCPI0_3(%rip), %xmm8
	movdqa	.LCPI0_2(%rip), %xmm7
	movdqa	.LCPI0_0(%rip), %xmm5
	pxor	%xmm4, %xmm4
	movq	232(%rsp), %rsi
	movq	224(%rsp), %r10
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r9
	movq	(%rsp), %rdi
	movq	32(%rsp), %rdx
	movq	24(%rsp), %r8
	movdqa	%xmm0, %xmm14
	leaq	-16(%rbp), %rax
	cmpq	%r13, %rax
	jb	.LBB0_14
.LBB0_15:
	movq	%rdi, (%rsp)
	movq	(%rsp), %rdi
	movq	40(%rsp), %rsi
	movq	%rdx, 32(%rsp)
	movq	%rax, %rdx
	movq	%r8, 24(%rsp)
	movq	%r9, 8(%rsp)
	movq	%rcx, 16(%rsp)
	movdqa	%xmm14, 48(%rsp)
	callq	ouro.sixteen.i8
	movdqa	48(%rsp), %xmm14
	movdqa	.LCPI0_8(%rip), %xmm13
	movdqa	.LCPI0_7(%rip), %xmm12
	movdqa	.LCPI0_6(%rip), %xmm11
	movq	.LCPI0_5(%rip), %xmm10
	movdqa	.LCPI0_4(%rip), %xmm9
	movdqa	.LCPI0_3(%rip), %xmm8
	movdqa	.LCPI0_2(%rip), %xmm7
	movdqa	.LCPI0_0(%rip), %xmm5
	pxor	%xmm4, %xmm4
	movq	232(%rsp), %rsi
	movq	224(%rsp), %r10
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r9
	movq	(%rsp), %rdi
	movq	32(%rsp), %rdx
	movq	24(%rsp), %r8
	movdqa	%xmm0, %xmm15
	cmpq	%r13, %rbp
	jb	.LBB0_17
.LBB0_18:
	movq	%rdi, (%rsp)
	movq	(%rsp), %rdi
	movq	40(%rsp), %rsi
	movq	%rdx, 32(%rsp)
	movq	%rbp, %rdx
	movq	%r8, 24(%rsp)
	movq	%r9, 8(%rsp)
	movq	%rcx, 16(%rsp)
	movdqa	%xmm14, 48(%rsp)
	movdqa	%xmm15, 64(%rsp)
	callq	ouro.sixteen.i8
	movdqa	64(%rsp), %xmm15
	movdqa	48(%rsp), %xmm14
	movdqa	.LCPI0_8(%rip), %xmm13
	movdqa	.LCPI0_7(%rip), %xmm12
	movdqa	.LCPI0_6(%rip), %xmm11
	movq	.LCPI0_5(%rip), %xmm10
	movdqa	.LCPI0_4(%rip), %xmm9
	movdqa	.LCPI0_3(%rip), %xmm8
	movdqa	.LCPI0_2(%rip), %xmm7
	movdqa	.LCPI0_0(%rip), %xmm5
	pxor	%xmm4, %xmm4
	movq	232(%rsp), %rsi
	movq	224(%rsp), %r10
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r9
	movq	(%rsp), %rdi
	movq	32(%rsp), %rdx
	movq	24(%rsp), %r8
	jmp	.LBB0_19
.LBB0_21:
	movq	%rdi, (%rsp)
	movq	%rbx, %rdi
	movq	%rcx, %rsi
	movq	%rdx, 32(%rsp)
	movq	%r15, %rdx
	movq	%r8, 24(%rsp)
	movq	%r9, 8(%rsp)
	movq	%rcx, 16(%rsp)
	movdqa	%xmm14, 48(%rsp)
	movdqa	%xmm15, 64(%rsp)
	callq	ouro.lay.sixteen.i8
	movdqa	64(%rsp), %xmm15
	movdqa	48(%rsp), %xmm14
	movdqa	.LCPI0_8(%rip), %xmm13
	movdqa	.LCPI0_7(%rip), %xmm12
	movdqa	.LCPI0_6(%rip), %xmm11
	movq	.LCPI0_5(%rip), %xmm10
	movdqa	.LCPI0_4(%rip), %xmm9
	movdqa	.LCPI0_3(%rip), %xmm8
	movdqa	.LCPI0_2(%rip), %xmm7
	movdqa	.LCPI0_0(%rip), %xmm5
	pxor	%xmm4, %xmm4
	movq	232(%rsp), %rsi
	movq	224(%rsp), %r10
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r9
	movq	(%rsp), %rdi
	movq	32(%rsp), %rdx
	movq	24(%rsp), %r8
	jmp	.LBB0_22
.LBB0_24:
	movq	%rdi, (%rsp)
	movq	%r8, %rdi
	movq	%r9, %rsi
	movq	%rdx, 32(%rsp)
	movq	%r15, %rdx
	movq	%r8, 24(%rsp)
	movq	%r9, 8(%rsp)
	movq	%rcx, 16(%rsp)
	movdqa	%xmm14, 48(%rsp)
	movdqa	%xmm15, 64(%rsp)
	callq	ouro.lay.sixteen.i8
	movdqa	96(%rsp), %xmm6
	movdqa	112(%rsp), %xmm3
	movdqa	64(%rsp), %xmm15
	movdqa	48(%rsp), %xmm14
	movdqa	.LCPI0_8(%rip), %xmm13
	movdqa	.LCPI0_7(%rip), %xmm12
	movdqa	.LCPI0_6(%rip), %xmm11
	movq	.LCPI0_5(%rip), %xmm10
	movdqa	.LCPI0_4(%rip), %xmm9
	movdqa	.LCPI0_3(%rip), %xmm8
	movdqa	.LCPI0_2(%rip), %xmm7
	movdqa	.LCPI0_0(%rip), %xmm5
	pxor	%xmm4, %xmm4
	movq	232(%rsp), %rsi
	movq	40(%rsp), %r11
	movq	224(%rsp), %r10
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r9
	movq	(%rsp), %rdi
	movq	32(%rsp), %rdx
	movq	24(%rsp), %r8
	jmp	.LBB0_25
.LBB0_27:
	movq	%rdi, (%rsp)
	movq	%r10, %rdi
	movq	%rdx, 32(%rsp)
	movq	%r15, %rdx
	movq	%r8, 24(%rsp)
	movq	%r9, 8(%rsp)
	movq	%rcx, 16(%rsp)
	callq	ouro.lay.sixteen.i8
	movdqa	.LCPI0_8(%rip), %xmm13
	movdqa	.LCPI0_7(%rip), %xmm12
	movdqa	.LCPI0_6(%rip), %xmm11
	movq	.LCPI0_5(%rip), %xmm10
	movdqa	.LCPI0_4(%rip), %xmm9
	movdqa	.LCPI0_3(%rip), %xmm8
	movdqa	.LCPI0_2(%rip), %xmm7
	movdqa	.LCPI0_0(%rip), %xmm5
	pxor	%xmm4, %xmm4
	movq	232(%rsp), %rsi
	movq	40(%rsp), %r11
	movq	224(%rsp), %r10
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r9
	movq	(%rsp), %rdi
	movq	32(%rsp), %rdx
	movq	24(%rsp), %r8
	jmp	.LBB0_28
.Lfunc_end0:
	.size	ouro_split3_any, .Lfunc_end0-ouro_split3_any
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
