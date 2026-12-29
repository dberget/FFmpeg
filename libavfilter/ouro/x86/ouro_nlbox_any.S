/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.quad	2147483648
	.quad	2147483648
.LCPI0_1:
	.long	2147483648
	.long	2147483648
	.long	2147483648
	.long	2147483648
	.text
	.globl	ouro_nlbox_any
	.p2align	4
	.type	ouro_nlbox_any,@function
ouro_nlbox_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$296, %rsp
	movq	%rdx, 16(%rsp)
	movq	%rdi, 48(%rsp)
	movslq	4(%r8), %rax
	movslq	20(%r8), %rbx
	leaq	(%rbx,%rbx), %r9
	addq	%r9, %rax
	movq	%rax, 232(%rsp)
	jle	.LBB0_38
	movq	464(%rsp), %rbp
	movq	440(%rsp), %rdi
	movq	424(%rsp), %r10
	movslq	8(%r8), %rax
	leaq	(%rax,%rbx,2), %r11
	movq	%r11, %rdx
	shlq	$30, %rdx
	movl	$3221225472, %ecx
	addq	%rcx, %rdx
	sarq	$32, %rdx
	movq	%rdx, 40(%rsp)
	leaq	(,%rdx,4), %rdx
	cmpq	%r10, %rdx
	setbe	%sil
	cmpq	%rdi, %rdx
	setb	%dl
	andb	%sil, %dl
	movb	%dl, 15(%rsp)
	xorl	%esi, %esi
	subq	$3, %r10
	cmovbq	%rsi, %r10
	movq	%r10, 152(%rsp)
	subq	$3, %rdi
	cmovbq	%rsi, %rdi
	movq	%rdi, 144(%rsp)
	leaq	-64(%rax), %rdx
	movq	%rdx, 264(%rsp)
	movl	$64, %edx
	subq	%rax, %rdx
	movq	%rdx, 208(%rsp)
	movq	%rax, %rdx
	shlq	$26, %rdx
	addq	%rdx, %rcx
	addq	$1006632960, %rcx
	leaq	16(%rbp,%rax,4), %rdx
	movq	%rdx, 200(%rsp)
	leaq	(%rbp,%rax,4), %rax
	movq	%rax, 192(%rsp)
	movl	12(%r8), %r14d
	movslq	16(%r8), %rax
	movq	%rax, 184(%rsp)
	movslq	(%r8), %rax
	movq	%rax, 120(%rsp)
	sarq	$32, %rcx
	movq	%rcx, 136(%rsp)
	movabsq	$9223372036854775800, %rax
	addq	$4, %rax
	andq	%r11, %rax
	movq	%rax, 176(%rsp)
	movslq	%r14d, %rax
	movq	%rax, %xmm0
	pshufd	$68, %xmm0, %xmm9
	movq	%rax, 256(%rsp)
	movd	%eax, %xmm0
	pshufd	$0, %xmm0, %xmm10
	pxor	%xmm11, %xmm11
	movdqa	.LCPI0_0(%rip), %xmm12
	movdqa	.LCPI0_1(%rip), %xmm13
	movq	448(%rsp), %r15
	movq	432(%rsp), %rcx
	movq	416(%rsp), %r8
	movq	352(%rsp), %r13
	movq	16(%rsp), %rax
	addq	%rbx, %rax
	movq	%rax, 168(%rsp)
	leaq	16(%rbp), %rax
	movq	%rax, 248(%rsp)
	leaq	16(%rcx), %rax
	movq	%rax, 160(%rsp)
	xorl	%r12d, %r12d
	movq	%r9, 224(%rsp)
	movq	%r11, 216(%rsp)
	movl	%r14d, 60(%rsp)
	jmp	.LBB0_2
	.p2align	4
.LBB0_37:
	movq	128(%rsp), %r12
	incq	%r12
	movq	120(%rsp), %rax
	addq	%rax, 16(%rsp)
	addq	%rax, 48(%rsp)
	cmpq	232(%rsp), %r12
	movq	224(%rsp), %r9
	movq	216(%rsp), %r11
	movq	240(%rsp), %rsi
	movq	416(%rsp), %r8
	je	.LBB0_38
.LBB0_2:
	leaq	1(%rsi), %rcx
	cmpq	%r9, %rsi
	movl	$0, %edx
	cmovneq	%rcx, %rdx
	movq	%rdx, 240(%rsp)
	testq	%r11, %r11
	jle	.LBB0_8
	movq	%rsi, %rax
	imulq	%r11, %rax
	movq	400(%rsp), %rcx
	leaq	(%rcx,%rax,4), %rax
	xorl	%ecx, %ecx
	cmpq	$4, %r11
	jb	.LBB0_7
	movq	176(%rsp), %rsi
	.p2align	4
.LBB0_5:
	movq	48(%rsp), %rdx
	movd	(%rdx,%rcx), %xmm0
	movq	16(%rsp), %rdx
	movd	(%rdx,%rcx), %xmm1
	movdqa	%xmm0, %xmm2
	pmaxub	%xmm1, %xmm2
	punpcklbw	%xmm11, %xmm2
	punpcklwd	%xmm11, %xmm2
	pminub	%xmm1, %xmm0
	punpcklbw	%xmm11, %xmm0
	punpcklwd	%xmm11, %xmm0
	psubd	%xmm0, %xmm2
	packssdw	%xmm2, %xmm2
	movdqa	%xmm2, %xmm0
	pmulhw	%xmm2, %xmm0
	pmullw	%xmm2, %xmm2
	punpcklwd	%xmm0, %xmm2
	movdqu	(%r8,%rcx,4), %xmm0
	movdqu	(%rax,%rcx,4), %xmm1
	psubd	%xmm1, %xmm0
	paddd	%xmm2, %xmm0
	movdqu	%xmm0, (%r8,%rcx,4)
	movdqu	%xmm2, (%rax,%rcx,4)
	addq	$4, %rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_5
	movq	%rsi, %rcx
	cmpq	%rsi, %r11
	je	.LBB0_8
	.p2align	4
.LBB0_7:
	movq	48(%rsp), %rdx
	movzbl	(%rdx,%rcx), %esi
	movq	16(%rsp), %rdx
	movzbl	(%rdx,%rcx), %edx
	cmpb	%dl, %sil
	movl	%edx, %edi
	cmoval	%esi, %edi
	cmovbl	%esi, %edx
	movzbl	%dil, %esi
	movzbl	%dl, %edx
	subl	%edx, %esi
	imull	%esi, %esi
	movl	(%r8,%rcx,4), %edx
	subl	(%rax,%rcx,4), %edx
	addl	%esi, %edx
	movl	%edx, (%r8,%rcx,4)
	movl	%esi, (%rax,%rcx,4)
	incq	%rcx
	cmpq	%rcx, %r11
	jne	.LBB0_7
.LBB0_8:
	movq	%r12, 128(%rsp)
	subq	%r9, %r12
	jl	.LBB0_37
	movq	432(%rsp), %rdi
	movl	$0, (%rdi)
	cmpq	$0, 40(%rsp)
	movq	416(%rsp), %rdx
	jle	.LBB0_21
	cmpb	$0, 15(%rsp)
	je	.LBB0_11
	pxor	%xmm0, %xmm0
	xorl	%eax, %eax
	movq	40(%rsp), %rcx
	.p2align	4
.LBB0_15:
	movdqu	(%rdx,%rax), %xmm1
	movdqa	%xmm1, %xmm2
	pslldq	$4, %xmm2
	paddd	%xmm1, %xmm2
	movdqa	%xmm2, %xmm1
	pslldq	$8, %xmm1
	paddd	%xmm2, %xmm1
	pshufd	$255, %xmm1, %xmm2
	paddd	%xmm0, %xmm1
	movdqu	%xmm1, 4(%rdi,%rax)
	paddd	%xmm2, %xmm0
	addq	$16, %rax
	decq	%rcx
	jne	.LBB0_15
.LBB0_21:
	cmpq	$0, 136(%rsp)
	jle	.LBB0_37
	imulq	184(%rsp), %r12
	movq	128(%rsp), %rax
	subq	%rbx, %rax
	imulq	120(%rsp), %rax
	addq	168(%rsp), %rax
	movq	%rax, 64(%rsp)
	movq	368(%rsp), %rax
	leaq	(%rax,%r12,4), %rcx
	movq	384(%rsp), %rax
	leaq	(%rax,%r12,4), %rsi
	movq	192(%rsp), %r8
	movq	200(%rsp), %r9
	movq	160(%rsp), %r11
	movq	208(%rsp), %r10
	xorl	%r12d, %r12d
	jmp	.LBB0_23
	.p2align	4
.LBB0_36:
	movq	80(%rsp), %r12
	incq	%r12
	addq	$64, %r10
	addq	$256, %r11
	addq	$-256, %r9
	addq	$-256, %r8
	cmpq	136(%rsp), %r12
	je	.LBB0_37
.LBB0_23:
	cmpq	$2, %r10
	movl	$1, %edi
	movq	%r10, 96(%rsp)
	cmovgeq	%r10, %rdi
	movq	%rdi, %rdx
	movabsq	$9223372036854775800, %rax
	andq	%rax, %rdx
	movq	%r12, 80(%rsp)
	shlq	$6, %r12
	movl	$64, %r10d
	movq	%r11, %r14
	movq	%r11, %rax
	movq	248(%rsp), %r11
	.p2align	4
.LBB0_24:
	movdqu	-12(%rax,%rbx,8), %xmm3
	movdqu	4(%rax,%rbx,8), %xmm1
	movdqu	-16(%rax), %xmm0
	psubd	%xmm0, %xmm3
	movdqu	(%rax), %xmm0
	psubd	%xmm0, %xmm1
	movdqa	%xmm3, %xmm4
	punpckldq	%xmm11, %xmm4
	punpckhdq	%xmm11, %xmm3
	movdqa	%xmm1, %xmm0
	punpckldq	%xmm11, %xmm0
	punpckhdq	%xmm11, %xmm1
	movdqa	%xmm3, %xmm5
	pxor	%xmm12, %xmm5
	movdqa	%xmm9, %xmm2
	pxor	%xmm12, %xmm2
	movdqa	%xmm5, %xmm6
	pcmpgtd	%xmm2, %xmm6
	pshufd	$160, %xmm6, %xmm7
	pcmpeqd	%xmm2, %xmm5
	pshufd	$245, %xmm5, %xmm5
	pand	%xmm7, %xmm5
	pshufd	$245, %xmm6, %xmm6
	por	%xmm5, %xmm6
	movdqa	%xmm9, %xmm5
	pand	%xmm6, %xmm5
	pandn	%xmm3, %xmm6
	por	%xmm5, %xmm6
	movdqa	%xmm4, %xmm3
	pxor	%xmm12, %xmm3
	movdqa	%xmm3, %xmm5
	pcmpgtd	%xmm2, %xmm5
	pshufd	$160, %xmm5, %xmm7
	pcmpeqd	%xmm2, %xmm3
	pshufd	$245, %xmm3, %xmm8
	pand	%xmm7, %xmm8
	pshufd	$245, %xmm5, %xmm3
	por	%xmm8, %xmm3
	movdqa	%xmm9, %xmm5
	pand	%xmm3, %xmm5
	pandn	%xmm4, %xmm3
	por	%xmm5, %xmm3
	shufps	$136, %xmm6, %xmm3
	movdqa	%xmm1, %xmm4
	pxor	%xmm12, %xmm4
	movdqa	%xmm4, %xmm5
	pcmpgtd	%xmm2, %xmm5
	pshufd	$160, %xmm5, %xmm6
	pcmpeqd	%xmm2, %xmm4
	pshufd	$245, %xmm4, %xmm4
	pand	%xmm6, %xmm4
	pshufd	$245, %xmm5, %xmm5
	por	%xmm4, %xmm5
	movdqa	%xmm9, %xmm4
	pand	%xmm5, %xmm4
	pandn	%xmm1, %xmm5
	por	%xmm4, %xmm5
	movdqa	%xmm0, %xmm1
	pxor	%xmm12, %xmm1
	movdqa	%xmm1, %xmm4
	pcmpgtd	%xmm2, %xmm4
	pshufd	$160, %xmm4, %xmm6
	pcmpeqd	%xmm2, %xmm1
	pshufd	$245, %xmm1, %xmm1
	pand	%xmm6, %xmm1
	pshufd	$245, %xmm4, %xmm2
	por	%xmm1, %xmm2
	movdqa	%xmm9, %xmm1
	pand	%xmm2, %xmm1
	pandn	%xmm0, %xmm2
	por	%xmm1, %xmm2
	shufps	$136, %xmm5, %xmm2
	movups	%xmm3, -16(%r11)
	movups	%xmm2, (%r11)
	addq	$32, %r11
	addq	$32, %rax
	addq	$-8, %r10
	jne	.LBB0_24
	cmpq	264(%rsp), %r12
	movq	%r14, %r11
	movl	60(%rsp), %r14d
	movq	96(%rsp), %r10
	jle	.LBB0_32
	cmpq	$8, %r10
	jge	.LBB0_29
	xorl	%edx, %edx
	jmp	.LBB0_28
	.p2align	4
.LBB0_29:
	xorl	%eax, %eax
	.p2align	4
.LBB0_30:
	movdqu	%xmm10, -16(%r9,%rax,4)
	movdqu	%xmm10, (%r9,%rax,4)
	addq	$8, %rax
	cmpq	%rax, %rdx
	jne	.LBB0_30
	jmp	.LBB0_31
	.p2align	4
.LBB0_28:
	movl	%r14d, (%r8,%rdx,4)
	incq	%rdx
.LBB0_31:
	cmpq	%rdx, %rdi
	jne	.LBB0_28
.LBB0_32:
	movdqu	(%rbp), %xmm1
	movdqu	16(%rbp), %xmm2
	movdqu	32(%rbp), %xmm3
	movdqu	48(%rbp), %xmm0
	movdqa	%xmm1, %xmm4
	pxor	%xmm13, %xmm4
	movdqa	%xmm2, %xmm5
	pxor	%xmm13, %xmm5
	pcmpgtd	%xmm4, %xmm5
	pand	%xmm5, %xmm1
	pandn	%xmm2, %xmm5
	por	%xmm1, %xmm5
	movdqa	%xmm5, %xmm1
	pxor	%xmm13, %xmm1
	movdqa	%xmm3, %xmm2
	pxor	%xmm13, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm5
	pandn	%xmm3, %xmm2
	por	%xmm5, %xmm2
	movdqa	%xmm2, %xmm1
	pxor	%xmm13, %xmm1
	movdqa	%xmm0, %xmm3
	pxor	%xmm13, %xmm3
	pcmpgtd	%xmm1, %xmm3
	pand	%xmm3, %xmm2
	pandn	%xmm0, %xmm3
	por	%xmm2, %xmm3
	movdqu	64(%rbp), %xmm0
	movdqa	%xmm3, %xmm1
	pxor	%xmm13, %xmm1
	movdqa	%xmm0, %xmm2
	pxor	%xmm13, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm3
	pandn	%xmm0, %xmm2
	por	%xmm3, %xmm2
	movdqu	80(%rbp), %xmm0
	movdqa	%xmm2, %xmm1
	pxor	%xmm13, %xmm1
	movdqa	%xmm0, %xmm3
	pxor	%xmm13, %xmm3
	pcmpgtd	%xmm1, %xmm3
	pand	%xmm3, %xmm2
	pandn	%xmm0, %xmm3
	por	%xmm2, %xmm3
	movdqu	96(%rbp), %xmm0
	movdqa	%xmm3, %xmm1
	pxor	%xmm13, %xmm1
	movdqa	%xmm0, %xmm2
	pxor	%xmm13, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm3
	pandn	%xmm0, %xmm2
	por	%xmm3, %xmm2
	movdqu	112(%rbp), %xmm0
	movdqa	%xmm2, %xmm1
	pxor	%xmm13, %xmm1
	movdqa	%xmm0, %xmm3
	pxor	%xmm13, %xmm3
	pcmpgtd	%xmm1, %xmm3
	pand	%xmm3, %xmm2
	pandn	%xmm0, %xmm3
	por	%xmm2, %xmm3
	movdqu	128(%rbp), %xmm0
	movdqa	%xmm3, %xmm1
	pxor	%xmm13, %xmm1
	movdqa	%xmm0, %xmm2
	pxor	%xmm13, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm3
	pandn	%xmm0, %xmm2
	por	%xmm3, %xmm2
	movdqu	144(%rbp), %xmm0
	movdqa	%xmm2, %xmm1
	pxor	%xmm13, %xmm1
	movdqa	%xmm0, %xmm3
	pxor	%xmm13, %xmm3
	pcmpgtd	%xmm1, %xmm3
	pand	%xmm3, %xmm2
	pandn	%xmm0, %xmm3
	por	%xmm2, %xmm3
	movdqu	160(%rbp), %xmm0
	movdqa	%xmm3, %xmm1
	pxor	%xmm13, %xmm1
	movdqa	%xmm0, %xmm2
	pxor	%xmm13, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm3
	pandn	%xmm0, %xmm2
	por	%xmm3, %xmm2
	movdqu	176(%rbp), %xmm0
	movdqa	%xmm2, %xmm1
	pxor	%xmm13, %xmm1
	movdqa	%xmm0, %xmm3
	pxor	%xmm13, %xmm3
	pcmpgtd	%xmm1, %xmm3
	pand	%xmm3, %xmm2
	pandn	%xmm0, %xmm3
	por	%xmm2, %xmm3
	movdqu	192(%rbp), %xmm0
	movdqa	%xmm3, %xmm1
	pxor	%xmm13, %xmm1
	movdqa	%xmm0, %xmm2
	pxor	%xmm13, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm3
	pandn	%xmm0, %xmm2
	por	%xmm3, %xmm2
	movdqu	208(%rbp), %xmm0
	movdqa	%xmm2, %xmm1
	pxor	%xmm13, %xmm1
	movdqa	%xmm0, %xmm3
	pxor	%xmm13, %xmm3
	pcmpgtd	%xmm1, %xmm3
	pand	%xmm3, %xmm2
	pandn	%xmm0, %xmm3
	por	%xmm2, %xmm3
	movdqu	224(%rbp), %xmm0
	movdqa	%xmm3, %xmm1
	pxor	%xmm13, %xmm1
	movdqa	%xmm0, %xmm2
	pxor	%xmm13, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm3
	pandn	%xmm0, %xmm2
	por	%xmm3, %xmm2
	movdqu	240(%rbp), %xmm0
	movdqa	%xmm2, %xmm1
	pxor	%xmm13, %xmm1
	movdqa	%xmm0, %xmm3
	pxor	%xmm13, %xmm3
	pcmpgtd	%xmm1, %xmm3
	pand	%xmm3, %xmm2
	pandn	%xmm0, %xmm3
	por	%xmm2, %xmm3
	pshufd	$78, %xmm3, %xmm0
	movdqa	%xmm3, %xmm1
	pxor	%xmm13, %xmm1
	movdqa	%xmm0, %xmm2
	pxor	%xmm13, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm3
	pandn	%xmm0, %xmm2
	por	%xmm3, %xmm2
	pshufd	$57, %xmm2, %xmm0
	movdqa	%xmm2, %xmm1
	pxor	%xmm13, %xmm1
	movdqa	%xmm0, %xmm3
	pxor	%xmm13, %xmm3
	pcmpgtd	%xmm1, %xmm3
	pand	%xmm3, %xmm2
	pandn	%xmm0, %xmm3
	por	%xmm2, %xmm3
	movd	%xmm3, %eax
	cmpq	256(%rsp), %rax
	jge	.LBB0_36
	movl	$3, %eax
	.p2align	4
.LBB0_34:
	movl	-12(%rbp,%rax,4), %edx
	movl	(%r13,%rdx,4), %edx
	movl	%edx, -12(%r15,%rax,4)
	movl	-8(%rbp,%rax,4), %edx
	movl	(%r13,%rdx,4), %edx
	movl	%edx, -8(%r15,%rax,4)
	movl	-4(%rbp,%rax,4), %edx
	movl	(%r13,%rdx,4), %edx
	movl	%edx, -4(%r15,%rax,4)
	movl	(%rbp,%rax,4), %edx
	movl	(%r13,%rdx,4), %edx
	movl	%edx, (%r15,%rax,4)
	addq	$4, %rax
	cmpq	$67, %rax
	jne	.LBB0_34
	movups	(%r15), %xmm0
	movups	16(%r15), %xmm1
	movups	(%rcx,%r12,4), %xmm2
	addps	%xmm0, %xmm2
	movups	16(%rcx,%r12,4), %xmm0
	addps	%xmm1, %xmm0
	movups	32(%rcx,%r12,4), %xmm1
	movups	48(%rcx,%r12,4), %xmm3
	movups	%xmm2, (%rcx,%r12,4)
	movups	%xmm0, 16(%rcx,%r12,4)
	movups	32(%r15), %xmm0
	addps	%xmm1, %xmm0
	movups	48(%r15), %xmm1
	addps	%xmm3, %xmm1
	movups	%xmm0, 32(%rcx,%r12,4)
	movups	%xmm1, 48(%rcx,%r12,4)
	movups	64(%rcx,%r12,4), %xmm0
	movups	80(%rcx,%r12,4), %xmm1
	movups	64(%r15), %xmm2
	addps	%xmm0, %xmm2
	movups	80(%r15), %xmm0
	addps	%xmm1, %xmm0
	movups	%xmm2, 64(%rcx,%r12,4)
	movups	%xmm0, 80(%rcx,%r12,4)
	movups	96(%rcx,%r12,4), %xmm0
	movups	112(%rcx,%r12,4), %xmm1
	movups	96(%r15), %xmm2
	addps	%xmm0, %xmm2
	movups	112(%r15), %xmm0
	addps	%xmm1, %xmm0
	movups	%xmm2, 96(%rcx,%r12,4)
	movups	%xmm0, 112(%rcx,%r12,4)
	movups	128(%rcx,%r12,4), %xmm0
	movups	144(%rcx,%r12,4), %xmm1
	movups	128(%r15), %xmm2
	addps	%xmm0, %xmm2
	movups	144(%r15), %xmm0
	addps	%xmm1, %xmm0
	movups	%xmm2, 128(%rcx,%r12,4)
	movups	%xmm0, 144(%rcx,%r12,4)
	movups	160(%rcx,%r12,4), %xmm0
	movups	176(%rcx,%r12,4), %xmm1
	movups	160(%r15), %xmm2
	addps	%xmm0, %xmm2
	movups	176(%r15), %xmm0
	addps	%xmm1, %xmm0
	movups	%xmm2, 160(%rcx,%r12,4)
	movups	%xmm0, 176(%rcx,%r12,4)
	movups	192(%rcx,%r12,4), %xmm0
	movups	208(%rcx,%r12,4), %xmm1
	movups	192(%r15), %xmm2
	addps	%xmm0, %xmm2
	movups	208(%r15), %xmm0
	addps	%xmm1, %xmm0
	movups	%xmm2, 192(%rcx,%r12,4)
	movups	%xmm0, 208(%rcx,%r12,4)
	movups	224(%rcx,%r12,4), %xmm0
	movups	240(%rcx,%r12,4), %xmm1
	movups	224(%r15), %xmm2
	addps	%xmm0, %xmm2
	movups	240(%r15), %xmm0
	addps	%xmm1, %xmm0
	movups	%xmm2, 224(%rcx,%r12,4)
	movq	64(%rsp), %rax
	movd	(%rax,%r12), %xmm1
	punpcklbw	%xmm11, %xmm1
	punpcklwd	%xmm11, %xmm1
	cvtdq2pd	%xmm1, %xmm2
	movups	%xmm0, 240(%rcx,%r12,4)
	pshufd	$238, %xmm1, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	cvtps2pd	(%r15), %xmm1
	cvtps2pd	8(%r15), %xmm3
	mulpd	%xmm2, %xmm1
	mulpd	%xmm0, %xmm3
	cvtpd2ps	%xmm1, %xmm0
	cvtpd2ps	%xmm3, %xmm1
	unpcklpd	%xmm1, %xmm0
	movups	(%rsi,%r12,4), %xmm2
	addps	%xmm0, %xmm2
	movups	16(%rsi,%r12,4), %xmm3
	movups	32(%rsi,%r12,4), %xmm1
	movd	4(%rax,%r12), %xmm4
	punpcklbw	%xmm11, %xmm4
	punpcklwd	%xmm11, %xmm4
	cvtdq2pd	%xmm4, %xmm5
	movups	48(%rsi,%r12,4), %xmm0
	pshufd	$238, %xmm4, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	movups	%xmm2, (%rsi,%r12,4)
	cvtps2pd	16(%r15), %xmm2
	mulpd	%xmm5, %xmm2
	cvtps2pd	24(%r15), %xmm5
	cvtpd2ps	%xmm2, %xmm2
	mulpd	%xmm4, %xmm5
	cvtpd2ps	%xmm5, %xmm4
	unpcklpd	%xmm4, %xmm2
	addps	%xmm3, %xmm2
	movups	%xmm2, 16(%rsi,%r12,4)
	movd	8(%rax,%r12), %xmm2
	punpcklbw	%xmm11, %xmm2
	punpcklwd	%xmm11, %xmm2
	cvtdq2pd	%xmm2, %xmm3
	pshufd	$238, %xmm2, %xmm2
	cvtdq2pd	%xmm2, %xmm2
	cvtps2pd	32(%r15), %xmm4
	mulpd	%xmm3, %xmm4
	cvtps2pd	40(%r15), %xmm3
	mulpd	%xmm2, %xmm3
	cvtpd2ps	%xmm4, %xmm2
	cvtpd2ps	%xmm3, %xmm3
	unpcklpd	%xmm3, %xmm2
	addps	%xmm1, %xmm2
	movd	12(%rax,%r12), %xmm1
	punpcklbw	%xmm11, %xmm1
	punpcklwd	%xmm11, %xmm1
	cvtdq2pd	%xmm1, %xmm3
	pshufd	$238, %xmm1, %xmm1
	cvtdq2pd	%xmm1, %xmm1
	cvtps2pd	48(%r15), %xmm4
	mulpd	%xmm3, %xmm4
	cvtps2pd	56(%r15), %xmm3
	mulpd	%xmm1, %xmm3
	cvtpd2ps	%xmm4, %xmm1
	cvtpd2ps	%xmm3, %xmm3
	movups	%xmm2, 32(%rsi,%r12,4)
	unpcklpd	%xmm3, %xmm1
	addps	%xmm0, %xmm1
	movd	16(%rax,%r12), %xmm0
	punpcklbw	%xmm11, %xmm0
	punpcklwd	%xmm11, %xmm0
	cvtdq2pd	%xmm0, %xmm2
	movups	%xmm1, 48(%rsi,%r12,4)
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	cvtps2pd	64(%r15), %xmm1
	cvtps2pd	72(%r15), %xmm3
	mulpd	%xmm2, %xmm1
	mulpd	%xmm0, %xmm3
	cvtpd2ps	%xmm1, %xmm0
	movups	64(%rsi,%r12,4), %xmm1
	cvtpd2ps	%xmm3, %xmm2
	unpcklpd	%xmm2, %xmm0
	addps	%xmm1, %xmm0
	movups	%xmm0, 64(%rsi,%r12,4)
	movd	20(%rax,%r12), %xmm0
	punpcklbw	%xmm11, %xmm0
	punpcklwd	%xmm11, %xmm0
	cvtdq2pd	%xmm0, %xmm1
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	cvtps2pd	80(%r15), %xmm2
	mulpd	%xmm1, %xmm2
	cvtps2pd	88(%r15), %xmm1
	mulpd	%xmm0, %xmm1
	cvtpd2ps	%xmm2, %xmm0
	cvtpd2ps	%xmm1, %xmm1
	movups	80(%rsi,%r12,4), %xmm2
	unpcklpd	%xmm1, %xmm0
	addps	%xmm2, %xmm0
	movd	24(%rax,%r12), %xmm1
	punpcklbw	%xmm11, %xmm1
	punpcklwd	%xmm11, %xmm1
	cvtdq2pd	%xmm1, %xmm2
	movups	%xmm0, 80(%rsi,%r12,4)
	pshufd	$238, %xmm1, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	cvtps2pd	96(%r15), %xmm1
	cvtps2pd	104(%r15), %xmm3
	mulpd	%xmm2, %xmm1
	mulpd	%xmm0, %xmm3
	cvtpd2ps	%xmm1, %xmm0
	movups	96(%rsi,%r12,4), %xmm1
	cvtpd2ps	%xmm3, %xmm2
	unpcklpd	%xmm2, %xmm0
	addps	%xmm1, %xmm0
	movups	%xmm0, 96(%rsi,%r12,4)
	movd	28(%rax,%r12), %xmm0
	punpcklbw	%xmm11, %xmm0
	punpcklwd	%xmm11, %xmm0
	cvtdq2pd	%xmm0, %xmm1
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	cvtps2pd	112(%r15), %xmm2
	mulpd	%xmm1, %xmm2
	cvtps2pd	120(%r15), %xmm1
	mulpd	%xmm0, %xmm1
	cvtpd2ps	%xmm2, %xmm0
	cvtpd2ps	%xmm1, %xmm1
	movups	112(%rsi,%r12,4), %xmm2
	unpcklpd	%xmm1, %xmm0
	addps	%xmm2, %xmm0
	movd	32(%rax,%r12), %xmm1
	punpcklbw	%xmm11, %xmm1
	punpcklwd	%xmm11, %xmm1
	cvtdq2pd	%xmm1, %xmm2
	movups	%xmm0, 112(%rsi,%r12,4)
	pshufd	$238, %xmm1, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	cvtps2pd	128(%r15), %xmm1
	cvtps2pd	136(%r15), %xmm3
	mulpd	%xmm2, %xmm1
	mulpd	%xmm0, %xmm3
	cvtpd2ps	%xmm1, %xmm0
	movups	128(%rsi,%r12,4), %xmm1
	cvtpd2ps	%xmm3, %xmm2
	unpcklpd	%xmm2, %xmm0
	addps	%xmm1, %xmm0
	movups	%xmm0, 128(%rsi,%r12,4)
	movd	36(%rax,%r12), %xmm0
	punpcklbw	%xmm11, %xmm0
	punpcklwd	%xmm11, %xmm0
	cvtdq2pd	%xmm0, %xmm1
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	cvtps2pd	144(%r15), %xmm2
	mulpd	%xmm1, %xmm2
	cvtps2pd	152(%r15), %xmm1
	mulpd	%xmm0, %xmm1
	cvtpd2ps	%xmm2, %xmm0
	cvtpd2ps	%xmm1, %xmm1
	movups	144(%rsi,%r12,4), %xmm2
	unpcklpd	%xmm1, %xmm0
	addps	%xmm2, %xmm0
	movd	40(%rax,%r12), %xmm1
	punpcklbw	%xmm11, %xmm1
	punpcklwd	%xmm11, %xmm1
	cvtdq2pd	%xmm1, %xmm2
	movups	%xmm0, 144(%rsi,%r12,4)
	pshufd	$238, %xmm1, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	cvtps2pd	160(%r15), %xmm1
	cvtps2pd	168(%r15), %xmm3
	mulpd	%xmm2, %xmm1
	mulpd	%xmm0, %xmm3
	cvtpd2ps	%xmm1, %xmm0
	movups	160(%rsi,%r12,4), %xmm1
	cvtpd2ps	%xmm3, %xmm2
	unpcklpd	%xmm2, %xmm0
	addps	%xmm1, %xmm0
	movups	%xmm0, 160(%rsi,%r12,4)
	movd	44(%rax,%r12), %xmm0
	punpcklbw	%xmm11, %xmm0
	punpcklwd	%xmm11, %xmm0
	cvtdq2pd	%xmm0, %xmm1
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	cvtps2pd	176(%r15), %xmm2
	mulpd	%xmm1, %xmm2
	cvtps2pd	184(%r15), %xmm1
	mulpd	%xmm0, %xmm1
	cvtpd2ps	%xmm2, %xmm0
	cvtpd2ps	%xmm1, %xmm1
	movups	176(%rsi,%r12,4), %xmm2
	unpcklpd	%xmm1, %xmm0
	addps	%xmm2, %xmm0
	movd	48(%rax,%r12), %xmm1
	punpcklbw	%xmm11, %xmm1
	punpcklwd	%xmm11, %xmm1
	cvtdq2pd	%xmm1, %xmm2
	movups	%xmm0, 176(%rsi,%r12,4)
	pshufd	$238, %xmm1, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	cvtps2pd	192(%r15), %xmm1
	cvtps2pd	200(%r15), %xmm3
	mulpd	%xmm2, %xmm1
	mulpd	%xmm0, %xmm3
	cvtpd2ps	%xmm1, %xmm0
	movups	192(%rsi,%r12,4), %xmm1
	cvtpd2ps	%xmm3, %xmm2
	unpcklpd	%xmm2, %xmm0
	addps	%xmm1, %xmm0
	movups	%xmm0, 192(%rsi,%r12,4)
	movd	52(%rax,%r12), %xmm0
	punpcklbw	%xmm11, %xmm0
	punpcklwd	%xmm11, %xmm0
	cvtdq2pd	%xmm0, %xmm1
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	cvtps2pd	208(%r15), %xmm2
	mulpd	%xmm1, %xmm2
	cvtps2pd	216(%r15), %xmm1
	mulpd	%xmm0, %xmm1
	cvtpd2ps	%xmm2, %xmm0
	cvtpd2ps	%xmm1, %xmm1
	movups	208(%rsi,%r12,4), %xmm2
	unpcklpd	%xmm1, %xmm0
	addps	%xmm2, %xmm0
	movd	56(%rax,%r12), %xmm1
	punpcklbw	%xmm11, %xmm1
	punpcklwd	%xmm11, %xmm1
	cvtdq2pd	%xmm1, %xmm2
	movups	%xmm0, 208(%rsi,%r12,4)
	pshufd	$238, %xmm1, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	cvtps2pd	224(%r15), %xmm1
	cvtps2pd	232(%r15), %xmm3
	mulpd	%xmm2, %xmm1
	mulpd	%xmm0, %xmm3
	cvtpd2ps	%xmm1, %xmm0
	movups	224(%rsi,%r12,4), %xmm1
	cvtpd2ps	%xmm3, %xmm2
	unpcklpd	%xmm2, %xmm0
	addps	%xmm1, %xmm0
	movups	%xmm0, 224(%rsi,%r12,4)
	movd	60(%rax,%r12), %xmm0
	punpcklbw	%xmm11, %xmm0
	punpcklwd	%xmm11, %xmm0
	cvtdq2pd	%xmm0, %xmm1
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	cvtps2pd	240(%r15), %xmm2
	mulpd	%xmm1, %xmm2
	cvtps2pd	248(%r15), %xmm1
	mulpd	%xmm0, %xmm1
	cvtpd2ps	%xmm2, %xmm0
	cvtpd2ps	%xmm1, %xmm1
	movups	240(%rsi,%r12,4), %xmm2
	unpcklpd	%xmm1, %xmm0
	addps	%xmm2, %xmm0
	movups	%xmm0, 240(%rsi,%r12,4)
	jmp	.LBB0_36
.LBB0_11:
	pxor	%xmm2, %xmm2
	movl	$1, %ecx
	movq	40(%rsp), %rsi
.LBB0_12:
	leaq	-1(%rcx), %rax
	cmpq	152(%rsp), %rax
	jae	.LBB0_16
	movdqu	-4(%rdx,%rcx,4), %xmm0
.LBB0_17:
	movdqa	%xmm0, %xmm1
	pslldq	$4, %xmm1
	paddd	%xmm0, %xmm1
	movdqa	%xmm1, %xmm3
	pslldq	$8, %xmm3
	paddd	%xmm1, %xmm3
	movdqa	%xmm3, %xmm0
	paddd	%xmm2, %xmm0
	cmpq	144(%rsp), %rcx
	jae	.LBB0_19
	movdqu	%xmm0, (%rdi,%rcx,4)
.LBB0_20:
	pshufd	$255, %xmm3, %xmm0
	paddd	%xmm0, %xmm2
	addq	$4, %rcx
	decq	%rsi
	jne	.LBB0_12
	jmp	.LBB0_21
.LBB0_16:
	movq	%rdx, %rdi
	movq	%rsi, 24(%rsp)
	movq	424(%rsp), %rsi
	movq	%rax, %rdx
	movdqa	%xmm9, 96(%rsp)
	movdqa	%xmm10, 80(%rsp)
	movdqa	%xmm2, 64(%rsp)
	movq	%rcx, 32(%rsp)
	callq	ouro.sixteen.i32
	movq	24(%rsp), %rsi
	movq	32(%rsp), %rcx
	movdqa	64(%rsp), %xmm2
	movq	416(%rsp), %rdx
	movq	432(%rsp), %rdi
	movdqa	.LCPI0_1(%rip), %xmm13
	movdqa	.LCPI0_0(%rip), %xmm12
	pxor	%xmm11, %xmm11
	movdqa	80(%rsp), %xmm10
	movdqa	96(%rsp), %xmm9
	jmp	.LBB0_17
.LBB0_19:
	movq	%rsi, 24(%rsp)
	movq	440(%rsp), %rsi
	movq	%rcx, %rdx
	movdqa	%xmm9, 96(%rsp)
	movdqa	%xmm10, 80(%rsp)
	movdqa	%xmm2, 64(%rsp)
	movq	%rcx, 32(%rsp)
	movdqa	%xmm3, 272(%rsp)
	callq	ouro.lay.sixteen.i32
	movdqa	272(%rsp), %xmm3
	movq	24(%rsp), %rsi
	movq	32(%rsp), %rcx
	movdqa	64(%rsp), %xmm2
	movq	416(%rsp), %rdx
	movq	432(%rsp), %rdi
	movdqa	.LCPI0_1(%rip), %xmm13
	movdqa	.LCPI0_0(%rip), %xmm12
	pxor	%xmm11, %xmm11
	movdqa	80(%rsp), %xmm10
	movdqa	96(%rsp), %xmm9
	jmp	.LBB0_20
.LBB0_38:
	addq	$296, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_nlbox_any, .Lfunc_end0-ouro_nlbox_any
	.section	.text.unlikely.,"ax",@progbits
	.p2align	4
	.type	ouro.sixteen.i32,@function
ouro.sixteen.i32:
	xorps	%xmm0, %xmm0
	cmpq	%rsi, %rdx
	jae	.LBB1_2
	movss	(%rdi,%rdx,4), %xmm0
.LBB1_2:
	leaq	1(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_4
	movss	4(%rdi,%rdx,4), %xmm1
	movlhps	%xmm0, %xmm1
	shufps	$226, %xmm0, %xmm1
	movaps	%xmm1, %xmm0
.LBB1_4:
	leaq	2(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_6
	movss	8(%rdi,%rdx,4), %xmm1
	shufps	$48, %xmm0, %xmm1
	shufps	$132, %xmm1, %xmm0
.LBB1_6:
	leaq	3(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_8
	movss	12(%rdi,%rdx,4), %xmm1
	shufps	$228, %xmm0, %xmm1
	shufps	$36, %xmm1, %xmm0
.LBB1_8:
	retq
.Lfunc_end1:
	.size	ouro.sixteen.i32, .Lfunc_end1-ouro.sixteen.i32
	.p2align	4
	.type	ouro.lay.sixteen.i32,@function
ouro.lay.sixteen.i32:
	cmpq	%rsi, %rdx
	jae	.LBB2_2
	movd	%xmm0, (%rdi,%rdx,4)
.LBB2_2:
	leaq	1(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_4
	pshufd	$85, %xmm0, %xmm1
	movd	%xmm1, 4(%rdi,%rdx,4)
.LBB2_4:
	leaq	2(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_6
	pshufd	$238, %xmm0, %xmm1
	movd	%xmm1, 8(%rdi,%rdx,4)
.LBB2_6:
	leaq	3(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_8
	pshufd	$255, %xmm0, %xmm0
	movd	%xmm0, 12(%rdi,%rdx,4)
.LBB2_8:
	retq
.Lfunc_end2:
	.size	ouro.lay.sixteen.i32, .Lfunc_end2-ouro.lay.sixteen.i32
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
