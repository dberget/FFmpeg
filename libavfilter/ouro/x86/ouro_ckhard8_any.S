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
	.globl	ouro_ckhard8_any
	.p2align	4
	.type	ouro_ckhard8_any,@function
ouro_ckhard8_any:
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	subq	$80, %rsp
	movq	%r8, %rbx
	movq	%rdx, %r14
	movq	%rsi, %r15
	movq	128(%rsp), %rax
	movsd	(%rax), %xmm0
	movaps	%xmm0, (%rsp)
	movsd	16(%rax), %xmm0
	callq	floor@PLT
	movapd	(%rsp), %xmm7
	cvttsd2si	%xmm0, %rax
	ucomisd	.LCPI0_0(%rip), %xmm0
	movabsq	$9223372036854775807, %rcx
	cmovbeq	%rax, %rcx
	xorl	%edx, %edx
	ucomisd	%xmm0, %xmm0
	cmovnpq	%rcx, %rdx
	testq	%r15, %r15
	je	.LBB0_9
	movq	144(%rsp), %rax
	movq	112(%rsp), %rcx
	movdqu	(%r14), %xmm15
	movupd	(%rbx), %xmm6
	movsd	(%rcx), %xmm3
	movsd	8(%rcx), %xmm1
	xorl	%esi, %esi
	movzbl	%dl, %edx
	cmpq	$16, %r15
	jae	.LBB0_3
	movdqa	%xmm15, %xmm0
	punpckhqdq	%xmm6, %xmm0
	punpcklqdq	%xmm6, %xmm15
	jmp	.LBB0_7
.LBB0_3:
	movabsq	$281474976710640, %rsi
	andq	%r15, %rsi
	unpcklpd	%xmm7, %xmm7
	movapd	%xmm7, 16(%rsp)
	movd	%edx, %xmm0
	punpcklbw	%xmm0, %xmm0
	pshuflw	$0, %xmm0, %xmm0
	pshufd	$68, %xmm0, %xmm0
	movdqa	%xmm0, 32(%rsp)
	unpcklpd	%xmm1, %xmm5
	unpcklpd	%xmm3, %xmm4
	unpcklpd	%xmm6, %xmm8
	punpcklqdq	%xmm15, %xmm0
	xorl	%edi, %edi
	.p2align	4
.LBB0_4:
	movupd	16(%r14,%rdi,8), %xmm10
	movupd	32(%r14,%rdi,8), %xmm1
	movupd	48(%r14,%rdi,8), %xmm3
	movupd	64(%r14,%rdi,8), %xmm12
	movupd	80(%r14,%rdi,8), %xmm9
	movupd	96(%r14,%rdi,8), %xmm14
	punpckhqdq	%xmm15, %xmm0
	shufpd	$1, %xmm10, %xmm15
	addpd	%xmm0, %xmm15
	addpd	%xmm10, %xmm15
	unpckhpd	%xmm6, %xmm8
	addpd	%xmm15, %xmm8
	movupd	128(%r14,%rdi,8), %xmm15
	movupd	112(%r14,%rdi,8), %xmm11
	movapd	%xmm11, %xmm0
	shufpd	$1, %xmm15, %xmm0
	movapd	%xmm0, 64(%rsp)
	movapd	%xmm14, %xmm13
	shufpd	$1, %xmm11, %xmm13
	movapd	%xmm10, %xmm7
	shufpd	$1, %xmm1, %xmm7
	addpd	%xmm10, %xmm7
	movapd	%xmm9, %xmm10
	shufpd	$1, %xmm14, %xmm10
	addpd	%xmm9, %xmm10
	addpd	%xmm14, %xmm13
	addpd	%xmm14, %xmm10
	movapd	%xmm12, %xmm14
	shufpd	$1, %xmm9, %xmm14
	addpd	%xmm12, %xmm14
	addpd	%xmm9, %xmm14
	movapd	%xmm3, %xmm9
	shufpd	$1, %xmm12, %xmm9
	addpd	%xmm3, %xmm9
	addpd	%xmm12, %xmm9
	movapd	%xmm1, %xmm12
	shufpd	$1, %xmm3, %xmm12
	addpd	%xmm1, %xmm12
	addpd	%xmm11, %xmm13
	addpd	%xmm0, %xmm11
	addpd	%xmm15, %xmm11
	addpd	%xmm3, %xmm12
	addpd	%xmm1, %xmm7
	movupd	16(%rbx,%rdi,8), %xmm1
	shufpd	$1, %xmm1, %xmm6
	addpd	%xmm6, %xmm8
	movupd	128(%rbx,%rdi,8), %xmm2
	movupd	32(%rbx,%rdi,8), %xmm0
	addpd	%xmm1, %xmm7
	addpd	%xmm1, %xmm8
	shufpd	$1, %xmm0, %xmm1
	addpd	%xmm1, %xmm7
	movupd	48(%rbx,%rdi,8), %xmm1
	addpd	%xmm0, %xmm12
	addpd	%xmm0, %xmm7
	shufpd	$1, %xmm1, %xmm0
	addpd	%xmm0, %xmm12
	movupd	64(%rbx,%rdi,8), %xmm0
	addpd	%xmm1, %xmm9
	addpd	%xmm1, %xmm12
	shufpd	$1, %xmm0, %xmm1
	addpd	%xmm1, %xmm9
	movupd	80(%rbx,%rdi,8), %xmm1
	addpd	%xmm0, %xmm14
	addpd	%xmm0, %xmm9
	shufpd	$1, %xmm1, %xmm0
	addpd	%xmm0, %xmm14
	movupd	96(%rbx,%rdi,8), %xmm0
	addpd	%xmm1, %xmm10
	addpd	%xmm1, %xmm14
	shufpd	$1, %xmm0, %xmm1
	addpd	%xmm1, %xmm10
	movupd	112(%rbx,%rdi,8), %xmm1
	addpd	%xmm0, %xmm13
	addpd	%xmm0, %xmm10
	shufpd	$1, %xmm1, %xmm0
	addpd	%xmm0, %xmm13
	addpd	%xmm1, %xmm11
	addpd	%xmm1, %xmm13
	movapd	%xmm2, 48(%rsp)
	shufpd	$1, %xmm2, %xmm1
	addpd	%xmm1, %xmm11
	addpd	%xmm2, %xmm11
	movupd	16(%rcx,%rdi,8), %xmm3
	unpckhpd	%xmm5, %xmm4
	addpd	%xmm8, %xmm4
	movupd	32(%rcx,%rdi,8), %xmm0
	shufpd	$1, %xmm3, %xmm5
	addpd	%xmm5, %xmm4
	movupd	48(%rcx,%rdi,8), %xmm8
	addpd	%xmm3, %xmm7
	addpd	%xmm3, %xmm4
	shufpd	$1, %xmm0, %xmm3
	addpd	%xmm3, %xmm7
	movupd	64(%rcx,%rdi,8), %xmm3
	addpd	%xmm0, %xmm12
	addpd	%xmm0, %xmm7
	shufpd	$1, %xmm8, %xmm0
	addpd	%xmm0, %xmm12
	movupd	80(%rcx,%rdi,8), %xmm0
	addpd	%xmm8, %xmm9
	addpd	%xmm8, %xmm12
	shufpd	$1, %xmm3, %xmm8
	addpd	%xmm8, %xmm9
	movupd	96(%rcx,%rdi,8), %xmm8
	addpd	%xmm3, %xmm14
	addpd	%xmm3, %xmm9
	shufpd	$1, %xmm0, %xmm3
	addpd	%xmm3, %xmm14
	movupd	128(%rcx,%rdi,8), %xmm5
	addpd	%xmm0, %xmm10
	addpd	%xmm0, %xmm14
	shufpd	$1, %xmm8, %xmm0
	addpd	%xmm0, %xmm10
	movupd	112(%rcx,%rdi,8), %xmm3
	addpd	%xmm8, %xmm13
	addpd	%xmm8, %xmm10
	shufpd	$1, %xmm3, %xmm8
	addpd	%xmm3, %xmm11
	addpd	%xmm8, %xmm13
	addpd	%xmm3, %xmm13
	shufpd	$1, %xmm5, %xmm3
	addpd	%xmm3, %xmm11
	addpd	%xmm5, %xmm11
	movapd	.LCPI0_1(%rip), %xmm6
	divpd	%xmm6, %xmm13
	divpd	%xmm6, %xmm11
	movapd	16(%rsp), %xmm0
	movapd	%xmm0, %xmm2
	cmpltpd	%xmm11, %xmm2
	movapd	%xmm0, %xmm8
	cmpltpd	%xmm13, %xmm8
	divpd	%xmm6, %xmm14
	divpd	%xmm6, %xmm10
	packssdw	%xmm2, %xmm8
	movapd	%xmm0, %xmm2
	cmpltpd	%xmm10, %xmm2
	movapd	%xmm0, %xmm10
	cmpltpd	%xmm14, %xmm10
	packssdw	%xmm2, %xmm10
	divpd	%xmm6, %xmm12
	divpd	%xmm6, %xmm9
	packssdw	%xmm8, %xmm10
	movapd	%xmm0, %xmm2
	cmpltpd	%xmm9, %xmm2
	movapd	%xmm0, %xmm8
	cmpltpd	%xmm12, %xmm8
	divpd	%xmm6, %xmm4
	divpd	%xmm6, %xmm7
	movapd	48(%rsp), %xmm6
	packssdw	%xmm2, %xmm8
	movapd	%xmm0, %xmm2
	cmpltpd	%xmm7, %xmm2
	cmpltpd	%xmm4, %xmm0
	packssdw	%xmm2, %xmm0
	packssdw	%xmm8, %xmm0
	packsswb	%xmm10, %xmm0
	pand	32(%rsp), %xmm0
	movdqu	%xmm0, (%rax,%rdi)
	addq	$16, %rdi
	movapd	%xmm3, %xmm4
	movapd	%xmm1, %xmm8
	movdqa	64(%rsp), %xmm0
	cmpq	%rdi, %rsi
	jne	.LBB0_4
	cmpq	%rsi, %r15
	movapd	(%rsp), %xmm7
	je	.LBB0_9
	movapd	%xmm5, %xmm1
	unpckhpd	%xmm5, %xmm1
	movdqa	%xmm15, %xmm0
	punpckhqdq	%xmm6, %xmm0
	punpcklqdq	%xmm6, %xmm15
	movapd	%xmm5, %xmm3
.LBB0_7:
	movsd	.LCPI0_2(%rip), %xmm4
	.p2align	4
.LBB0_8:
	movdqa	%xmm15, %xmm6
	addsd	%xmm0, %xmm6
	movsd	16(%r14,%rsi,8), %xmm5
	addsd	%xmm5, %xmm6
	punpckhqdq	%xmm15, %xmm15
	addsd	%xmm6, %xmm15
	movapd	%xmm0, %xmm6
	unpckhpd	%xmm0, %xmm6
	addsd	%xmm15, %xmm6
	movsd	16(%rbx,%rsi,8), %xmm2
	addsd	%xmm2, %xmm6
	addsd	%xmm3, %xmm6
	movapd	%xmm1, %xmm3
	addsd	%xmm1, %xmm6
	movsd	16(%rcx,%rsi,8), %xmm1
	addsd	%xmm1, %xmm6
	divsd	%xmm4, %xmm6
	ucomisd	%xmm7, %xmm6
	movl	$0, %edi
	cmoval	%edx, %edi
	movb	%dil, (%rax,%rsi)
	incq	%rsi
	unpcklpd	%xmm2, %xmm5
	movdqa	%xmm0, %xmm15
	movapd	%xmm5, %xmm0
	cmpq	%rsi, %r15
	jne	.LBB0_8
.LBB0_9:
	addq	$80, %rsp
	popq	%rbx
	popq	%r14
	popq	%r15
	retq
.Lfunc_end0:
	.size	ouro_ckhard8_any, .Lfunc_end0-ouro_ckhard8_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
