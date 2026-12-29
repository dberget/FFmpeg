/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.quad	0x4022000000000000
	.quad	0x4022000000000000
.LCPI0_1:
	.quad	0x3ff0000000000000
	.quad	0x3ff0000000000000
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_2:
	.quad	0x43dfffffffffffff
.LCPI0_3:
	.quad	0x4022000000000000
.LCPI0_4:
	.quad	0x3ff0000000000000
	.text
	.globl	ouro_cksoft16_any
	.p2align	4
	.type	ouro_cksoft16_any,@function
ouro_cksoft16_any:
	testq	%rsi, %rsi
	je	.LBB0_10
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$232, %rsp
	movq	%rsi, %rbx
	movq	320(%rsp), %r13
	movq	288(%rsp), %rcx
	movq	304(%rsp), %rax
	movsd	(%rax), %xmm3
	movsd	8(%rax), %xmm4
	movsd	16(%rax), %xmm5
	movsd	(%rdx), %xmm0
	movsd	8(%rdx), %xmm6
	movsd	(%r8), %xmm2
	movsd	8(%r8), %xmm7
	movsd	(%rcx), %xmm1
	movsd	8(%rcx), %xmm8
	cmpq	$1, %rsi
	movapd	%xmm3, 192(%rsp)
	movapd	%xmm4, 176(%rsp)
	movapd	%xmm5, 160(%rsp)
	jne	.LBB0_3
	xorl	%ebp, %ebp
	jmp	.LBB0_7
.LBB0_3:
	movabsq	$281474976710654, %rbp
	movq	%rbx, 96(%rsp)
	andq	%rbx, %rbp
	unpcklpd	%xmm3, %xmm3
	movapd	%xmm3, 144(%rsp)
	unpcklpd	%xmm4, %xmm4
	movapd	%xmm4, 128(%rsp)
	unpcklpd	%xmm5, %xmm5
	movapd	%xmm5, 112(%rsp)
	unpcklpd	%xmm8, %xmm3
	unpcklpd	%xmm1, %xmm8
	unpcklpd	%xmm7, %xmm4
	unpcklpd	%xmm2, %xmm1
	unpcklpd	%xmm6, %xmm5
	unpcklpd	%xmm0, %xmm0
	xorl	%r14d, %r14d
	.p2align	4
.LBB0_4:
	movupd	16(%rdx,%r14,8), %xmm2
	movapd	%xmm2, 32(%rsp)
	unpckhpd	%xmm5, %xmm0
	shufpd	$1, %xmm2, %xmm5
	movapd	%xmm5, 80(%rsp)
	addpd	%xmm5, %xmm0
	addpd	%xmm2, %xmm0
	movupd	16(%r8,%r14,8), %xmm2
	movapd	%xmm2, 16(%rsp)
	unpckhpd	%xmm4, %xmm1
	shufpd	$1, %xmm2, %xmm4
	movapd	%xmm4, 64(%rsp)
	addpd	%xmm0, %xmm1
	addpd	%xmm4, %xmm1
	addpd	%xmm2, %xmm1
	movupd	16(%rcx,%r14,8), %xmm0
	movapd	%xmm0, (%rsp)
	unpckhpd	%xmm3, %xmm8
	shufpd	$1, %xmm0, %xmm3
	movapd	%xmm3, 48(%rsp)
	addpd	%xmm1, %xmm8
	addpd	%xmm3, %xmm8
	addpd	%xmm0, %xmm8
	divpd	.LCPI0_0(%rip), %xmm8
	subpd	144(%rsp), %xmm8
	divpd	128(%rsp), %xmm8
	minpd	.LCPI0_1(%rip), %xmm8
	leaq	2(%r14), %r12
	xorpd	%xmm0, %xmm0
	maxpd	%xmm0, %xmm8
	mulpd	112(%rsp), %xmm8
	movapd	%xmm8, 208(%rsp)
	movapd	%xmm8, %xmm0
	unpckhpd	%xmm8, %xmm0
	movq	%rdx, %r15
	movq	%r8, %rbx
	callq	floor@PLT
	movsd	%xmm0, 104(%rsp)
	movapd	208(%rsp), %xmm0
	callq	floor@PLT
	movapd	32(%rsp), %xmm5
	movapd	16(%rsp), %xmm4
	movapd	(%rsp), %xmm3
	movq	%rbx, %r8
	movabsq	$9223372036854775807, %rdx
	cvttsd2si	%xmm0, %rax
	movsd	.LCPI0_2(%rip), %xmm1
	ucomisd	%xmm1, %xmm0
	cmovaq	%rdx, %rax
	ucomisd	%xmm0, %xmm0
	movl	$0, %edi
	cmovpq	%rdi, %rax
	movsd	104(%rsp), %xmm0
	cvttsd2si	%xmm0, %rcx
	ucomisd	%xmm1, %xmm0
	cmovaq	%rdx, %rcx
	movq	%r15, %rdx
	ucomisd	%xmm0, %xmm0
	cmovpq	%rdi, %rcx
	movd	%eax, %xmm0
	pinsrw	$1, %ecx, %xmm0
	movq	288(%rsp), %rcx
	movd	%xmm0, (%r13,%r14,2)
	movq	%r12, %r14
	movapd	48(%rsp), %xmm8
	movapd	64(%rsp), %xmm1
	movapd	80(%rsp), %xmm0
	cmpq	%r12, %rbp
	jne	.LBB0_4
	movq	96(%rsp), %rbx
	cmpq	%rbp, %rbx
	je	.LBB0_9
	movapd	%xmm3, %xmm8
	unpckhpd	%xmm3, %xmm8
	movapd	%xmm4, %xmm7
	unpckhpd	%xmm4, %xmm7
	movapd	%xmm5, %xmm6
	unpckhpd	%xmm5, %xmm6
	movapd	%xmm3, %xmm1
	movapd	%xmm4, %xmm2
	movapd	%xmm5, %xmm0
.LBB0_7:
	leaq	(,%rbp,2), %r14
	addq	%r13, %r14
	leaq	(%rcx,%rbp,8), %r13
	addq	$16, %r13
	leaq	(%r8,%rbp,8), %r15
	addq	$16, %r15
	leaq	(%rdx,%rbp,8), %r12
	addq	$16, %r12
	subq	%rbp, %rbx
	xorl	%ebp, %ebp
	.p2align	4
.LBB0_8:
	movsd	%xmm6, 80(%rsp)
	movsd	%xmm7, 64(%rsp)
	movsd	%xmm8, 48(%rsp)
	addsd	%xmm6, %xmm0
	movsd	(%r12,%rbp,8), %xmm3
	movapd	%xmm3, 32(%rsp)
	addsd	%xmm3, %xmm0
	addsd	%xmm2, %xmm0
	addsd	%xmm7, %xmm0
	movsd	(%r15,%rbp,8), %xmm2
	movapd	%xmm2, 16(%rsp)
	addsd	%xmm2, %xmm0
	addsd	%xmm1, %xmm0
	addsd	%xmm8, %xmm0
	movsd	(%r13,%rbp,8), %xmm1
	movapd	%xmm1, (%rsp)
	addsd	%xmm1, %xmm0
	divsd	.LCPI0_3(%rip), %xmm0
	subsd	192(%rsp), %xmm0
	divsd	176(%rsp), %xmm0
	minsd	.LCPI0_4(%rip), %xmm0
	xorpd	%xmm1, %xmm1
	maxsd	%xmm1, %xmm0
	mulsd	160(%rsp), %xmm0
	callq	floor@PLT
	movapd	(%rsp), %xmm8
	movapd	16(%rsp), %xmm7
	movapd	32(%rsp), %xmm6
	cvttsd2si	%xmm0, %rax
	ucomisd	.LCPI0_2(%rip), %xmm0
	movabsq	$9223372036854775807, %rcx
	cmovaq	%rcx, %rax
	ucomisd	%xmm0, %xmm0
	movl	$0, %ecx
	cmovnpq	%rax, %rcx
	movw	%cx, (%r14,%rbp,2)
	incq	%rbp
	movsd	48(%rsp), %xmm1
	movsd	64(%rsp), %xmm2
	movsd	80(%rsp), %xmm0
	cmpq	%rbp, %rbx
	jne	.LBB0_8
.LBB0_9:
	addq	$232, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_10:
	retq
.Lfunc_end0:
	.size	ouro_cksoft16_any, .Lfunc_end0-ouro_cksoft16_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
