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
	.globl	ouro_cksoft8_any
	.p2align	4
	.type	ouro_cksoft8_any,@function
ouro_cksoft8_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$440, %rsp
	movq	%r8, 24(%rsp)
	testq	%rsi, %rsi
	je	.LBB0_8
	movq	%rdx, %r14
	movq	%rsi, %r13
	movq	528(%rsp), %r12
	movq	496(%rsp), %rcx
	movq	512(%rsp), %rax
	movsd	(%rax), %xmm0
	movq	8(%rax), %xmm2
	movq	16(%rax), %xmm3
	movupd	(%rdx), %xmm12
	movq	24(%rsp), %rax
	movupd	(%rax), %xmm11
	movsd	(%rcx), %xmm1
	movsd	8(%rcx), %xmm4
	movabsq	$9223372036854775807, %r15
	cmpq	$16, %rsi
	movapd	%xmm0, 320(%rsp)
	movdqa	%xmm2, 304(%rsp)
	movdqa	%xmm3, 288(%rsp)
	jae	.LBB0_3
	xorl	%eax, %eax
	movapd	%xmm12, %xmm0
	unpckhpd	%xmm11, %xmm0
	unpcklpd	%xmm11, %xmm12
	jmp	.LBB0_7
.LBB0_3:
	movabsq	$281474976710640, %rax
	movq	%r13, 144(%rsp)
	andq	%r13, %rax
	unpcklpd	%xmm0, %xmm0
	movapd	%xmm0, 272(%rsp)
	punpcklqdq	%xmm2, %xmm2
	movdqa	%xmm2, 256(%rsp)
	punpcklqdq	%xmm3, %xmm3
	movdqa	%xmm3, 240(%rsp)
	unpcklpd	%xmm4, %xmm10
	unpcklpd	%xmm1, %xmm0
	unpcklpd	%xmm11, %xmm8
	unpcklpd	%xmm12, %xmm4
	xorl	%edx, %edx
	movq	%r14, 160(%rsp)
	movq	%rax, 152(%rsp)
	movabsq	$9223372036854775807, %r13
	.p2align	4
.LBB0_4:
	movq	%rdx, 232(%rsp)
	movq	24(%rsp), %rax
	movupd	16(%r14,%rdx,8), %xmm9
	movupd	32(%r14,%rdx,8), %xmm13
	movupd	48(%r14,%rdx,8), %xmm14
	movupd	64(%r14,%rdx,8), %xmm6
	movupd	80(%r14,%rdx,8), %xmm7
	movupd	96(%r14,%rdx,8), %xmm5
	movupd	112(%r14,%rdx,8), %xmm2
	movapd	%xmm5, %xmm1
	movapd	%xmm7, %xmm3
	shufpd	$1, %xmm2, %xmm1
	unpckhpd	%xmm12, %xmm4
	shufpd	$1, %xmm9, %xmm12
	addpd	%xmm4, %xmm12
	shufpd	$1, %xmm5, %xmm3
	movapd	%xmm6, %xmm4
	shufpd	$1, %xmm7, %xmm4
	addpd	%xmm7, %xmm3
	addpd	%xmm5, %xmm1
	addpd	%xmm5, %xmm3
	movapd	%xmm14, %xmm5
	shufpd	$1, %xmm6, %xmm5
	addpd	%xmm6, %xmm4
	addpd	%xmm7, %xmm4
	movapd	%xmm13, %xmm7
	shufpd	$1, %xmm14, %xmm7
	addpd	%xmm14, %xmm5
	addpd	%xmm6, %xmm5
	movapd	%xmm9, %xmm6
	shufpd	$1, %xmm13, %xmm6
	addpd	%xmm9, %xmm6
	addpd	%xmm13, %xmm7
	addpd	%xmm14, %xmm7
	addpd	%xmm9, %xmm12
	addpd	%xmm13, %xmm6
	movupd	112(%rax,%rdx,8), %xmm9
	movupd	80(%rax,%rdx,8), %xmm13
	unpckhpd	%xmm11, %xmm8
	movapd	%xmm2, %xmm14
	addpd	%xmm12, %xmm8
	movupd	16(%rax,%rdx,8), %xmm12
	shufpd	$1, %xmm12, %xmm11
	addpd	%xmm11, %xmm8
	movupd	32(%rax,%rdx,8), %xmm11
	addpd	%xmm12, %xmm6
	addpd	%xmm12, %xmm8
	shufpd	$1, %xmm11, %xmm12
	addpd	%xmm12, %xmm6
	movupd	48(%rax,%rdx,8), %xmm12
	addpd	%xmm2, %xmm1
	addpd	%xmm11, %xmm7
	addpd	%xmm11, %xmm6
	shufpd	$1, %xmm12, %xmm11
	addpd	%xmm11, %xmm7
	movupd	64(%rax,%rdx,8), %xmm11
	addpd	%xmm12, %xmm5
	addpd	%xmm12, %xmm7
	shufpd	$1, %xmm11, %xmm12
	addpd	%xmm12, %xmm5
	movupd	128(%r14,%rdx,8), %xmm15
	addpd	%xmm11, %xmm4
	addpd	%xmm11, %xmm5
	shufpd	$1, %xmm13, %xmm11
	addpd	%xmm11, %xmm4
	movupd	96(%rax,%rdx,8), %xmm12
	addpd	%xmm13, %xmm3
	addpd	%xmm13, %xmm4
	shufpd	$1, %xmm12, %xmm13
	addpd	%xmm12, %xmm1
	addpd	%xmm13, %xmm3
	addpd	%xmm12, %xmm3
	movupd	16(%rcx,%rdx,8), %xmm11
	unpckhpd	%xmm10, %xmm0
	movapd	%xmm12, %xmm13
	addpd	%xmm8, %xmm0
	movupd	32(%rcx,%rdx,8), %xmm12
	shufpd	$1, %xmm11, %xmm10
	shufpd	$1, %xmm9, %xmm13
	addpd	%xmm10, %xmm0
	movupd	48(%rcx,%rdx,8), %xmm8
	addpd	%xmm11, %xmm6
	addpd	%xmm13, %xmm1
	addpd	%xmm11, %xmm0
	shufpd	$1, %xmm12, %xmm11
	movupd	128(%rax,%rdx,8), %xmm13
	addpd	%xmm11, %xmm6
	movupd	64(%rcx,%rdx,8), %xmm10
	addpd	%xmm12, %xmm7
	movapd	%xmm15, 368(%rsp)
	shufpd	$1, %xmm15, %xmm14
	movapd	%xmm14, 416(%rsp)
	addpd	%xmm12, %xmm6
	shufpd	$1, %xmm8, %xmm12
	addpd	%xmm14, %xmm2
	addpd	%xmm12, %xmm7
	movupd	80(%rcx,%rdx,8), %xmm11
	addpd	%xmm8, %xmm5
	addpd	%xmm15, %xmm2
	addpd	%xmm8, %xmm7
	shufpd	$1, %xmm10, %xmm8
	addpd	%xmm9, %xmm2
	addpd	%xmm8, %xmm5
	movupd	96(%rcx,%rdx,8), %xmm8
	addpd	%xmm10, %xmm4
	addpd	%xmm9, %xmm1
	addpd	%xmm10, %xmm5
	shufpd	$1, %xmm11, %xmm10
	addpd	%xmm10, %xmm4
	movupd	128(%rcx,%rdx,8), %xmm12
	addpd	%xmm11, %xmm3
	movapd	%xmm13, 352(%rsp)
	shufpd	$1, %xmm13, %xmm9
	movapd	%xmm9, 400(%rsp)
	addpd	%xmm11, %xmm4
	shufpd	$1, %xmm8, %xmm11
	addpd	%xmm9, %xmm2
	addpd	%xmm11, %xmm3
	movupd	112(%rcx,%rdx,8), %xmm9
	addpd	%xmm8, %xmm1
	addpd	%xmm13, %xmm2
	addpd	%xmm8, %xmm3
	shufpd	$1, %xmm9, %xmm8
	addpd	%xmm9, %xmm2
	addpd	%xmm8, %xmm1
	addpd	%xmm9, %xmm1
	movapd	%xmm12, 336(%rsp)
	shufpd	$1, %xmm12, %xmm9
	movapd	%xmm9, 384(%rsp)
	addpd	%xmm9, %xmm2
	addpd	%xmm12, %xmm2
	movapd	.LCPI0_0(%rip), %xmm8
	divpd	%xmm8, %xmm4
	divpd	%xmm8, %xmm3
	divpd	%xmm8, %xmm2
	divpd	%xmm8, %xmm0
	divpd	%xmm8, %xmm6
	divpd	%xmm8, %xmm1
	divpd	%xmm8, %xmm7
	divpd	%xmm8, %xmm5
	movapd	272(%rsp), %xmm8
	subpd	%xmm8, %xmm2
	subpd	%xmm8, %xmm3
	subpd	%xmm8, %xmm4
	subpd	%xmm8, %xmm5
	subpd	%xmm8, %xmm7
	subpd	%xmm8, %xmm1
	subpd	%xmm8, %xmm6
	subpd	%xmm8, %xmm0
	movapd	256(%rsp), %xmm8
	divpd	%xmm8, %xmm4
	divpd	%xmm8, %xmm3
	divpd	%xmm8, %xmm2
	divpd	%xmm8, %xmm0
	divpd	%xmm8, %xmm6
	divpd	%xmm8, %xmm1
	divpd	%xmm8, %xmm7
	divpd	%xmm8, %xmm5
	movapd	.LCPI0_1(%rip), %xmm8
	minpd	%xmm8, %xmm2
	minpd	%xmm8, %xmm7
	minpd	%xmm8, %xmm6
	minpd	%xmm8, %xmm0
	xorpd	%xmm9, %xmm9
	minpd	%xmm8, %xmm3
	cmpltpd	%xmm3, %xmm9
	andpd	%xmm3, %xmm9
	movapd	%xmm9, %xmm10
	xorpd	%xmm3, %xmm3
	minpd	%xmm8, %xmm4
	cmpltpd	%xmm4, %xmm3
	andpd	%xmm4, %xmm3
	movapd	%xmm3, %xmm9
	xorpd	%xmm3, %xmm3
	minpd	%xmm8, %xmm5
	cmpltpd	%xmm5, %xmm3
	andpd	%xmm5, %xmm3
	movapd	%xmm3, %xmm5
	xorpd	%xmm3, %xmm3
	cmpltpd	%xmm7, %xmm3
	andpd	%xmm7, %xmm3
	movapd	%xmm3, %xmm4
	xorpd	%xmm3, %xmm3
	cmpltpd	%xmm6, %xmm3
	minpd	%xmm8, %xmm1
	andpd	%xmm6, %xmm3
	xorpd	%xmm6, %xmm6
	cmpltpd	%xmm2, %xmm6
	andpd	%xmm2, %xmm6
	movapd	%xmm6, %xmm7
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm0, %xmm2
	andpd	%xmm0, %xmm2
	xorpd	%xmm6, %xmm6
	cmpltpd	%xmm1, %xmm6
	movapd	240(%rsp), %xmm0
	mulpd	%xmm0, %xmm9
	movapd	%xmm9, 48(%rsp)
	mulpd	%xmm0, %xmm10
	movapd	%xmm10, 112(%rsp)
	andpd	%xmm1, %xmm6
	mulpd	%xmm0, %xmm7
	movapd	%xmm7, 128(%rsp)
	mulpd	%xmm0, %xmm2
	movapd	%xmm2, 80(%rsp)
	mulpd	%xmm0, %xmm3
	movapd	%xmm3, (%rsp)
	mulpd	%xmm0, %xmm6
	movapd	%xmm6, 96(%rsp)
	mulpd	%xmm0, %xmm4
	movapd	%xmm4, 64(%rsp)
	mulpd	%xmm0, %xmm5
	movapd	%xmm5, 32(%rsp)
	movapd	%xmm7, %xmm0
	unpckhpd	%xmm7, %xmm0
	callq	floor@PLT
	movsd	%xmm0, 224(%rsp)
	movaps	128(%rsp), %xmm0
	callq	floor@PLT
	movsd	%xmm0, 128(%rsp)
	movaps	96(%rsp), %xmm0
	movhlps	%xmm0, %xmm0
	callq	floor@PLT
	movsd	%xmm0, 216(%rsp)
	movaps	96(%rsp), %xmm0
	callq	floor@PLT
	movsd	%xmm0, 96(%rsp)
	movaps	112(%rsp), %xmm0
	movhlps	%xmm0, %xmm0
	callq	floor@PLT
	movsd	%xmm0, 208(%rsp)
	movaps	112(%rsp), %xmm0
	callq	floor@PLT
	movsd	%xmm0, 112(%rsp)
	movaps	48(%rsp), %xmm0
	movhlps	%xmm0, %xmm0
	callq	floor@PLT
	movsd	%xmm0, 200(%rsp)
	movaps	48(%rsp), %xmm0
	callq	floor@PLT
	movsd	%xmm0, 48(%rsp)
	movaps	32(%rsp), %xmm0
	movhlps	%xmm0, %xmm0
	callq	floor@PLT
	movsd	%xmm0, 192(%rsp)
	movaps	32(%rsp), %xmm0
	callq	floor@PLT
	movsd	%xmm0, 32(%rsp)
	movaps	64(%rsp), %xmm0
	movhlps	%xmm0, %xmm0
	callq	floor@PLT
	movsd	%xmm0, 184(%rsp)
	movaps	64(%rsp), %xmm0
	callq	floor@PLT
	movsd	%xmm0, 64(%rsp)
	movaps	(%rsp), %xmm0
	movhlps	%xmm0, %xmm0
	callq	floor@PLT
	movsd	%xmm0, 176(%rsp)
	movaps	(%rsp), %xmm0
	callq	floor@PLT
	movsd	%xmm0, 168(%rsp)
	movaps	80(%rsp), %xmm0
	movhlps	%xmm0, %xmm0
	callq	floor@PLT
	movsd	%xmm0, (%rsp)
	movapd	80(%rsp), %xmm0
	callq	floor@PLT
	movapd	336(%rsp), %xmm10
	movapd	352(%rsp), %xmm11
	movapd	368(%rsp), %xmm12
	cvttsd2si	%xmm0, %rax
	movsd	.LCPI0_2(%rip), %xmm4
	ucomisd	%xmm4, %xmm0
	cmovaq	%r13, %rax
	ucomisd	%xmm0, %xmm0
	movl	$0, %ecx
	cmovpq	%rcx, %rax
	movq	%rax, 80(%rsp)
	movsd	(%rsp), %xmm0
	cvttsd2si	%xmm0, %rax
	ucomisd	%xmm4, %xmm0
	cmovaq	%r13, %rax
	ucomisd	%xmm0, %xmm0
	cmovpq	%rcx, %rax
	movq	%rax, (%rsp)
	movsd	168(%rsp), %xmm0
	cvttsd2si	%xmm0, %rdx
	ucomisd	%xmm4, %xmm0
	cmovaq	%r13, %rdx
	ucomisd	%xmm0, %xmm0
	cmovpq	%rcx, %rdx
	movsd	176(%rsp), %xmm0
	cvttsd2si	%xmm0, %rsi
	ucomisd	%xmm4, %xmm0
	cmovaq	%r13, %rsi
	ucomisd	%xmm0, %xmm0
	cmovpq	%rcx, %rsi
	movsd	64(%rsp), %xmm0
	cvttsd2si	%xmm0, %rdi
	ucomisd	%xmm4, %xmm0
	cmovaq	%r13, %rdi
	ucomisd	%xmm0, %xmm0
	cmovpq	%rcx, %rdi
	movsd	184(%rsp), %xmm0
	cvttsd2si	%xmm0, %r8
	ucomisd	%xmm4, %xmm0
	cmovaq	%r13, %r8
	ucomisd	%xmm0, %xmm0
	cmovpq	%rcx, %r8
	movsd	32(%rsp), %xmm0
	cvttsd2si	%xmm0, %r9
	ucomisd	%xmm4, %xmm0
	cmovaq	%r13, %r9
	ucomisd	%xmm0, %xmm0
	cmovpq	%rcx, %r9
	movsd	192(%rsp), %xmm0
	cvttsd2si	%xmm0, %r10
	ucomisd	%xmm4, %xmm0
	cmovaq	%r13, %r10
	ucomisd	%xmm0, %xmm0
	cmovpq	%rcx, %r10
	movsd	48(%rsp), %xmm0
	cvttsd2si	%xmm0, %rbp
	ucomisd	%xmm4, %xmm0
	cmovaq	%r13, %rbp
	ucomisd	%xmm0, %xmm0
	cmovpq	%rcx, %rbp
	movsd	200(%rsp), %xmm0
	cvttsd2si	%xmm0, %r15
	ucomisd	%xmm4, %xmm0
	cmovaq	%r13, %r15
	ucomisd	%xmm0, %xmm0
	cmovpq	%rcx, %r15
	movsd	112(%rsp), %xmm0
	cvttsd2si	%xmm0, %r14
	ucomisd	%xmm4, %xmm0
	cmovaq	%r13, %r14
	ucomisd	%xmm0, %xmm0
	cmovpq	%rcx, %r14
	movsd	208(%rsp), %xmm0
	cvttsd2si	%xmm0, %r12
	ucomisd	%xmm4, %xmm0
	cmovaq	%r13, %r12
	ucomisd	%xmm0, %xmm0
	cmovpq	%rcx, %r12
	movsd	96(%rsp), %xmm0
	cvttsd2si	%xmm0, %r11
	ucomisd	%xmm4, %xmm0
	cmovaq	%r13, %r11
	ucomisd	%xmm0, %xmm0
	cmovpq	%rcx, %r11
	movsd	216(%rsp), %xmm0
	cvttsd2si	%xmm0, %rbx
	ucomisd	%xmm4, %xmm0
	cmovaq	%r13, %rbx
	ucomisd	%xmm0, %xmm0
	cmovpq	%rcx, %rbx
	movsd	128(%rsp), %xmm0
	cvttsd2si	%xmm0, %rax
	ucomisd	%xmm4, %xmm0
	cmovaq	%r13, %rax
	movd	%r14d, %xmm2
	movd	%r12d, %xmm3
	movq	160(%rsp), %r14
	ucomisd	%xmm0, %xmm0
	movd	%ebp, %xmm0
	movq	528(%rsp), %rbp
	cmovpq	%rcx, %rax
	movd	%eax, %xmm1
	movsd	224(%rsp), %xmm5
	cvttsd2si	%xmm5, %rax
	ucomisd	%xmm4, %xmm5
	movd	%r15d, %xmm4
	cmovaq	%r13, %rax
	ucomisd	%xmm5, %xmm5
	movd	%r9d, %xmm5
	punpcklbw	%xmm4, %xmm0
	movd	%r10d, %xmm4
	punpcklbw	%xmm4, %xmm5
	movd	%edi, %xmm4
	punpcklbw	%xmm3, %xmm2
	movd	%r8d, %xmm3
	punpcklbw	%xmm3, %xmm4
	movd	%r11d, %xmm3
	punpcklwd	%xmm2, %xmm0
	movd	%ebx, %xmm2
	cmovpq	%rcx, %rax
	punpcklbw	%xmm2, %xmm3
	movd	%eax, %xmm2
	movq	152(%rsp), %rax
	punpcklwd	%xmm5, %xmm4
	movd	%edx, %xmm5
	movq	232(%rsp), %rdx
	punpcklbw	%xmm2, %xmm1
	movd	%esi, %xmm2
	punpcklbw	%xmm2, %xmm5
	movd	80(%rsp), %xmm2
	punpcklwd	%xmm1, %xmm3
	movd	(%rsp), %xmm1
	movq	496(%rsp), %rcx
	punpcklbw	%xmm1, %xmm2
	punpcklwd	%xmm5, %xmm2
	punpckldq	%xmm3, %xmm0
	punpckldq	%xmm4, %xmm2
	punpcklqdq	%xmm0, %xmm2
	movdqu	%xmm2, (%rbp,%rdx)
	addq	$16, %rdx
	movapd	384(%rsp), %xmm0
	movapd	400(%rsp), %xmm8
	movapd	416(%rsp), %xmm4
	cmpq	%rdx, %rax
	jne	.LBB0_4
	movq	144(%rsp), %r13
	cmpq	%rax, %r13
	movabsq	$9223372036854775807, %r15
	je	.LBB0_8
	movq	%rbp, %r12
	movapd	%xmm10, %xmm4
	unpckhpd	%xmm10, %xmm4
	movapd	%xmm12, %xmm0
	unpckhpd	%xmm11, %xmm0
	unpcklpd	%xmm11, %xmm12
	movapd	%xmm10, %xmm1
	.p2align	4
.LBB0_7:
	movapd	%xmm12, %xmm2
	movsd	16(%r14,%rax,8), %xmm3
	movapd	%xmm3, (%rsp)
	addsd	%xmm0, %xmm2
	addsd	%xmm3, %xmm2
	unpckhpd	%xmm12, %xmm12
	movapd	%xmm0, 80(%rsp)
	addsd	%xmm2, %xmm12
	unpckhpd	%xmm0, %xmm0
	addsd	%xmm12, %xmm0
	movq	24(%rsp), %rsi
	movsd	16(%rsi,%rax,8), %xmm2
	movapd	%xmm2, 64(%rsp)
	movsd	%xmm4, 48(%rsp)
	addsd	%xmm2, %xmm0
	addsd	%xmm1, %xmm0
	movsd	16(%rcx,%rax,8), %xmm1
	movapd	%xmm1, 32(%rsp)
	addsd	%xmm4, %xmm0
	addsd	%xmm1, %xmm0
	divsd	.LCPI0_3(%rip), %xmm0
	subsd	320(%rsp), %xmm0
	divsd	304(%rsp), %xmm0
	minsd	.LCPI0_4(%rip), %xmm0
	xorpd	%xmm1, %xmm1
	maxsd	%xmm1, %xmm0
	mulsd	288(%rsp), %xmm0
	leaq	1(%rax), %rbx
	movq	%rax, %rbp
	callq	floor@PLT
	movapd	32(%rsp), %xmm4
	movq	496(%rsp), %rcx
	cvttsd2si	%xmm0, %rax
	ucomisd	.LCPI0_2(%rip), %xmm0
	cmovaq	%r15, %rax
	ucomisd	%xmm0, %xmm0
	movl	$0, %edx
	cmovpq	%rdx, %rax
	movb	%al, (%r12,%rbp)
	movapd	(%rsp), %xmm0
	unpcklpd	64(%rsp), %xmm0
	movsd	48(%rsp), %xmm1
	movq	%rbx, %rax
	movapd	80(%rsp), %xmm12
	cmpq	%rbx, %r13
	jne	.LBB0_7
.LBB0_8:
	addq	$440, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_cksoft8_any, .Lfunc_end0-ouro_cksoft8_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
