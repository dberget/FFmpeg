/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	0x3f800000
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_1:
	.long	0x437f0000
	.long	0x437f0000
	.long	0x437f0000
	.long	0x437f0000
.LCPI0_2:
	.quad	0x406fe00000000000
	.quad	0x406fe00000000000
.LCPI0_3:
	.short	255
	.short	0
	.short	255
	.short	0
	.short	255
	.short	0
	.short	255
	.short	0
	.text
	.globl	ouro_lutcube_any
	.p2align	4
	.type	ouro_lutcube_any,@function
ouro_lutcube_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$56, %rsp
	movq	%rsi, (%rsp)
	testq	%rsi, %rsi
	je	.LBB0_5
	movq	160(%rsp), %rsi
	movq	(%rsp), %rax
	leaq	(,%rax,4), %rax
	movq	%rax, 48(%rsp)
	xorl	%r10d, %r10d
	movss	.LCPI0_0(%rip), %xmm0
	movq	%r8, 16(%rsp)
	.p2align	4
.LBB0_2:
	movzbl	(%rdi,%r10), %eax
	movzbl	(%rdx,%r10), %ebx
	orl	$256, %ebx
	movzbl	(%r8,%r10), %ecx
	orl	$512, %ecx
	movq	112(%rsp), %r8
	movq	(%r8,%rax,8), %r14
	movq	(%r8,%rbx,8), %r15
	movq	(%r8,%rcx,8), %rbp
	cmpq	%r15, %r14
	movq	%r15, %r12
	cmovgq	%r14, %r12
	cmovlq	%r14, %r15
	cmpq	%rbp, %r12
	movq	%rbp, %r13
	cmovgq	%r12, %r13
	cmovgeq	%rbp, %r12
	cmpq	%r12, %r15
	movq	%r12, %rbp
	cmovgq	%r15, %rbp
	cmovlq	%r15, %r12
	movq	128(%rsp), %r8
	movl	(%r8,%rax,4), %r14d
	movl	(%r8,%rbx,4), %r15d
	movl	(%r8,%rcx,4), %ebx
	movl	%r13d, %eax
	movl	%ebp, %ecx
	movl	%r12d, %r8d
	movq	144(%rsp), %r9
	leaq	(%r9,%r15,4), %r15
	leaq	(%r15,%r14,4), %r14
	leaq	(%r14,%rbx,4), %r15
	movq	%rdx, %r9
	leaq	(%r15,%rax,4), %rdx
	movq	%rdi, %r11
	leaq	(%rdx,%rcx,4), %rdi
	movups	(%rdi,%r8,4), %xmm1
	movq	%r11, %rdi
	movq	16(%rsp), %r8
	movups	(%rdx,%rcx,4), %xmm2
	movq	%r9, %rdx
	movups	(%r14,%rbx,4), %xmm3
	movups	(%r15,%rax,4), %xmm4
	shrq	$32, %r13
	movd	%r13d, %xmm5
	shrq	$32, %rbp
	movd	%ebp, %xmm6
	shrq	$32, %r12
	movd	%r12d, %xmm7
	movaps	%xmm0, %xmm8
	subss	%xmm5, %xmm8
	subss	%xmm6, %xmm5
	subss	%xmm7, %xmm6
	shufps	$0, %xmm5, %xmm5
	mulps	%xmm4, %xmm5
	shufps	$0, %xmm8, %xmm8
	mulps	%xmm3, %xmm8
	addps	%xmm5, %xmm8
	shufps	$0, %xmm6, %xmm6
	mulps	%xmm2, %xmm6
	addps	%xmm8, %xmm6
	shufps	$0, %xmm7, %xmm7
	mulps	%xmm1, %xmm7
	addps	%xmm6, %xmm7
	movups	%xmm7, (%rsi)
	incq	%r10
	addq	$16, %rsi
	cmpq	%r10, (%rsp)
	jne	.LBB0_2
	xorl	%r12d, %r12d
	movq	176(%rsp), %rbx
	movq	160(%rsp), %r14
	movq	48(%rsp), %r15
	.p2align	4
.LBB0_4:
	movups	(%r14,%r12,4), %xmm0
	mulps	.LCPI0_1(%rip), %xmm0
	cvtps2pd	%xmm0, %xmm1
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm3
	movapd	.LCPI0_2(%rip), %xmm2
	minpd	%xmm2, %xmm1
	minpd	%xmm2, %xmm3
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm3, %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	andpd	%xmm1, %xmm2
	movapd	%xmm2, 16(%rsp)
	andpd	%xmm3, %xmm0
	movapd	%xmm0, 32(%rsp)
	callq	floor@PLT
	movapd	%xmm0, (%rsp)
	pshufd	$238, 32(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, (%rsp)
	movaps	16(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 32(%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	32(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	andpd	.LCPI0_3(%rip), %xmm0
	packuswb	%xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	movd	%xmm0, (%rbx,%r12)
	addq	$4, %r12
	cmpq	%r12, %r15
	jne	.LBB0_4
.LBB0_5:
	addq	$56, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_lutcube_any, .Lfunc_end0-ouro_lutcube_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
