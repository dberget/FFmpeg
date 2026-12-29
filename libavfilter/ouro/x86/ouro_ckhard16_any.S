/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_0:
	.quad	0x43dfffffffffffff
.LCPI0_2:
	.quad	0x4022000000000000
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_1:
	.quad	0x4022000000000000
	.quad	0x4022000000000000
	.text
	.globl	ouro_ckhard16_any
	.p2align	4
	.type	ouro_ckhard16_any,@function
ouro_ckhard16_any:
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	subq	$16, %rsp
	movq	%r8, %r15
	movq	%rdx, %r14
	movq	%rsi, %rbx
	movq	64(%rsp), %rax
	movsd	(%rax), %xmm0
	movaps	%xmm0, (%rsp)
	movsd	16(%rax), %xmm0
	callq	floor@PLT
	movapd	(%rsp), %xmm12
	cvttsd2si	%xmm0, %rax
	ucomisd	.LCPI0_0(%rip), %xmm0
	movabsq	$9223372036854775807, %rcx
	cmovbeq	%rax, %rcx
	xorl	%eax, %eax
	ucomisd	%xmm0, %xmm0
	cmovnpq	%rcx, %rax
	testq	%rbx, %rbx
	je	.LBB0_9
	movq	80(%rsp), %rsi
	movq	48(%rsp), %rdx
	movq	(%r14), %xmm2
	movq	8(%r14), %xmm1
	movsd	(%r15), %xmm5
	movsd	8(%r15), %xmm4
	movsd	(%rdx), %xmm3
	movsd	8(%rdx), %xmm0
	xorl	%ecx, %ecx
	cmpq	$1, %rbx
	jne	.LBB0_3
	xorl	%edi, %edi
	jmp	.LBB0_7
.LBB0_3:
	movabsq	$281474976710654, %rdi
	andq	%rbx, %rdi
	movapd	%xmm12, %xmm7
	unpcklpd	%xmm12, %xmm7
	movd	%eax, %xmm6
	pshuflw	$0, %xmm6, %xmm9
	unpcklpd	%xmm0, %xmm10
	unpcklpd	%xmm3, %xmm3
	unpcklpd	%xmm4, %xmm8
	unpcklpd	%xmm5, %xmm4
	punpcklqdq	%xmm1, %xmm6
	punpcklqdq	%xmm2, %xmm11
	xorl	%r8d, %r8d
	movapd	.LCPI0_1(%rip), %xmm0
	.p2align	4
.LBB0_4:
	movdqa	%xmm6, %xmm1
	movapd	%xmm8, %xmm2
	movapd	%xmm10, %xmm5
	movupd	16(%r14,%r8,8), %xmm6
	punpckhqdq	%xmm1, %xmm11
	shufpd	$1, %xmm6, %xmm1
	addpd	%xmm1, %xmm11
	addpd	%xmm6, %xmm11
	movupd	16(%r15,%r8,8), %xmm8
	unpckhpd	%xmm2, %xmm4
	shufpd	$1, %xmm8, %xmm2
	addpd	%xmm11, %xmm4
	addpd	%xmm2, %xmm4
	addpd	%xmm8, %xmm4
	movupd	16(%rdx,%r8,8), %xmm10
	unpckhpd	%xmm5, %xmm3
	shufpd	$1, %xmm10, %xmm5
	addpd	%xmm4, %xmm3
	addpd	%xmm5, %xmm3
	addpd	%xmm10, %xmm3
	divpd	%xmm0, %xmm3
	movapd	%xmm7, %xmm4
	cmpltpd	%xmm3, %xmm4
	packssdw	%xmm4, %xmm4
	packssdw	%xmm4, %xmm4
	pand	%xmm9, %xmm4
	movd	%xmm4, (%rsi,%r8,2)
	addq	$2, %r8
	movapd	%xmm5, %xmm3
	movapd	%xmm2, %xmm4
	movapd	%xmm1, %xmm11
	cmpq	%r8, %rdi
	jne	.LBB0_4
	cmpq	%rdi, %rbx
	je	.LBB0_9
	movapd	%xmm10, %xmm0
	unpckhpd	%xmm10, %xmm0
	movapd	%xmm8, %xmm4
	unpckhpd	%xmm8, %xmm4
	movdqa	%xmm6, %xmm1
	punpckhqdq	%xmm6, %xmm1
	movapd	%xmm10, %xmm3
	movapd	%xmm8, %xmm5
	movdqa	%xmm6, %xmm2
.LBB0_7:
	leaq	(%rsi,%rdi,2), %rsi
	leaq	(%rdx,%rdi,8), %rdx
	addq	$16, %rdx
	leaq	(%r15,%rdi,8), %r8
	addq	$16, %r8
	leaq	(%r14,%rdi,8), %r9
	addq	$16, %r9
	subq	%rdi, %rbx
	movsd	.LCPI0_2(%rip), %xmm6
	.p2align	4
.LBB0_8:
	movdqa	%xmm1, %xmm7
	addsd	%xmm1, %xmm2
	movsd	(%r9,%rcx,8), %xmm1
	addsd	%xmm1, %xmm2
	addsd	%xmm5, %xmm2
	addsd	%xmm4, %xmm2
	movapd	%xmm4, %xmm5
	movsd	(%r8,%rcx,8), %xmm4
	addsd	%xmm4, %xmm2
	addsd	%xmm3, %xmm2
	addsd	%xmm0, %xmm2
	movapd	%xmm0, %xmm3
	movsd	(%rdx,%rcx,8), %xmm0
	addsd	%xmm0, %xmm2
	divsd	%xmm6, %xmm2
	ucomisd	%xmm12, %xmm2
	movl	$0, %edi
	cmoval	%eax, %edi
	movw	%di, (%rsi,%rcx,2)
	incq	%rcx
	movdqa	%xmm7, %xmm2
	cmpq	%rcx, %rbx
	jne	.LBB0_8
.LBB0_9:
	addq	$16, %rsp
	popq	%rbx
	popq	%r14
	popq	%r15
	retq
.Lfunc_end0:
	.size	ouro_ckhard16_any, .Lfunc_end0-ouro_ckhard16_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
