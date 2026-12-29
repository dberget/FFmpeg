/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.byte	0
	.byte	3
	.byte	6
	.byte	9
	.byte	12
	.byte	15
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
.LCPI0_1:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	2
	.byte	5
	.byte	8
	.byte	11
	.byte	14
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
.LCPI0_2:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	1
	.byte	4
	.byte	7
	.byte	10
	.byte	13
.LCPI0_3:
	.byte	1
	.byte	4
	.byte	7
	.byte	10
	.byte	13
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
.LCPI0_4:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	0
	.byte	3
	.byte	6
	.byte	9
	.byte	12
	.byte	15
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
.LCPI0_5:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	2
	.byte	5
	.byte	8
	.byte	11
	.byte	14
.LCPI0_6:
	.byte	2
	.byte	5
	.byte	8
	.byte	11
	.byte	14
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
.LCPI0_7:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	1
	.byte	4
	.byte	7
	.byte	10
	.byte	13
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
.LCPI0_8:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	0
	.byte	3
	.byte	6
	.byte	9
	.byte	12
	.byte	15
.LCPI0_11:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	2
	.byte	5
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_12:
	.byte	0
	.byte	3
	.byte	6
	.byte	9
	.byte	12
	.byte	15
	.byte	128
	.byte	128
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_13:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	0
	.byte	3
	.byte	6
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_14:
	.byte	1
	.byte	4
	.byte	7
	.byte	10
	.byte	13
	.byte	128
	.byte	128
	.byte	128
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_15:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	1
	.byte	4
	.byte	7
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_16:
	.byte	2
	.byte	5
	.byte	8
	.byte	11
	.byte	14
	.byte	128
	.byte	128
	.byte	128
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_17:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	2
	.byte	5
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
.LCPI0_18:
	.byte	0
	.byte	3
	.byte	6
	.byte	9
	.byte	12
	.byte	15
	.byte	128
	.byte	128
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
.LCPI0_19:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	0
	.byte	3
	.byte	6
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
.LCPI0_20:
	.byte	1
	.byte	4
	.byte	7
	.byte	10
	.byte	13
	.byte	128
	.byte	128
	.byte	128
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
.LCPI0_21:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	1
	.byte	4
	.byte	7
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
.LCPI0_22:
	.byte	2
	.byte	5
	.byte	8
	.byte	11
	.byte	14
	.byte	128
	.byte	128
	.byte	128
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_9:
	.byte	0
	.byte	3
	.byte	6
	.byte	9
	.byte	12
	.byte	15
	.byte	2
	.byte	5
	.byte	8
	.byte	11
	.byte	14
	.byte	1
	.byte	4
	.byte	7
	.byte	10
	.byte	13
	.byte	0
	.byte	3
	.byte	6
	.byte	9
	.byte	12
	.byte	15
	.byte	2
	.byte	5
	.byte	8
	.byte	11
	.byte	14
	.byte	1
	.byte	4
	.byte	7
	.byte	10
	.byte	13
.LCPI0_10:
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
	.text
	.globl	ouro_split3_avx2
	.p2align	4
	.type	ouro_split3_avx2,@function
ouro_split3_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$104, %rsp
	movq	%rdx, %r10
	movabsq	$-6148914691236517205, %rdx
	movq	%rsi, %rax
	mulq	%rdx
	movq	160(%rsp), %r11
	shrq	%rdx
	cmpq	$48, %rsi
	jae	.LBB0_18
	xorl	%r15d, %r15d
.LBB0_2:
	movq	%rdx, %rax
	subq	%r15, %rax
	jle	.LBB0_12
	cmpq	$7, %rax
	ja	.LBB0_7
.LBB0_4:
	movq	%r15, %rsi
	jmp	.LBB0_5
.LBB0_18:
	movq	168(%rsp), %r12
	leaq	-15(%rsi), %r13
	xorl	%r15d, %r15d
	movq	%rcx, %rax
	subq	$15, %rax
	cmovbq	%r15, %rax
	movq	%rax, 96(%rsp)
	movq	%r9, %rbx
	subq	$15, %rbx
	cmovbq	%r15, %rbx
	subq	$15, %r12
	cmovbq	%r15, %r12
	movl	$32, %ebp
	vmovdqa	.LCPI0_0(%rip), %xmm2
	vmovdqa	.LCPI0_1(%rip), %xmm3
	vmovdqa	.LCPI0_2(%rip), %xmm4
	vmovdqa	.LCPI0_3(%rip), %xmm5
	vmovdqa	.LCPI0_4(%rip), %xmm6
	vmovdqa	.LCPI0_5(%rip), %xmm7
	vmovdqa	.LCPI0_6(%rip), %xmm8
	vmovdqa	.LCPI0_7(%rip), %xmm9
	vmovdqa	.LCPI0_8(%rip), %xmm10
	movq	%rsi, %r14
	.p2align	4
.LBB0_19:
	leaq	-32(%rbp), %rax
	cmpq	%r13, %rax
	jae	.LBB0_21
	vmovdqu	-32(%rdi,%rbp), %xmm11
	leaq	-16(%rbp), %rax
	cmpq	%r13, %rax
	jae	.LBB0_24
.LBB0_23:
	vmovdqu	-16(%rdi,%rbp), %xmm12
	cmpq	%r13, %rbp
	jae	.LBB0_27
.LBB0_26:
	vmovdqu	(%rdi,%rbp), %xmm13
.LBB0_28:
	vpshufb	%xmm2, %xmm11, %xmm0
	vpshufb	%xmm3, %xmm12, %xmm1
	vpor	%xmm0, %xmm1, %xmm0
	vpshufb	%xmm4, %xmm13, %xmm1
	vpor	%xmm1, %xmm0, %xmm0
	cmpq	96(%rsp), %r15
	jae	.LBB0_30
	vmovdqu	%xmm0, (%r10,%r15)
.LBB0_31:
	vpshufb	%xmm5, %xmm11, %xmm0
	vpshufb	%xmm6, %xmm12, %xmm1
	vpor	%xmm0, %xmm1, %xmm0
	vpshufb	%xmm7, %xmm13, %xmm1
	vpor	%xmm1, %xmm0, %xmm0
	cmpq	%rbx, %r15
	jae	.LBB0_33
	movq	%r14, %rsi
	vmovdqu	%xmm0, (%r8,%r15)
.LBB0_34:
	vpshufb	%xmm8, %xmm11, %xmm0
	vpshufb	%xmm9, %xmm12, %xmm1
	vpor	%xmm0, %xmm1, %xmm0
	vpshufb	%xmm10, %xmm13, %xmm1
	vpor	%xmm1, %xmm0, %xmm0
	cmpq	%r12, %r15
	jae	.LBB0_36
	vmovdqu	%xmm0, (%r11,%r15)
.LBB0_37:
	addq	$16, %r15
	leaq	48(%rbp), %rax
	addq	$64, %rbp
	cmpq	%rsi, %rbp
	movq	%rax, %rbp
	jle	.LBB0_19
	jmp	.LBB0_2
.LBB0_21:
	movq	%rdi, (%rsp)
	movq	(%rsp), %rdi
	movq	%rdx, 40(%rsp)
	movq	%rax, %rdx
	movq	%r8, 32(%rsp)
	movq	%r9, 16(%rsp)
	movq	%rcx, 24(%rsp)
	movq	%r10, 8(%rsp)
	callq	ouro.sixteen.i8
	vmovdqa	.LCPI0_8(%rip), %xmm10
	vmovdqa	.LCPI0_7(%rip), %xmm9
	vmovdqa	.LCPI0_6(%rip), %xmm8
	vmovdqa	.LCPI0_5(%rip), %xmm7
	vmovdqa	.LCPI0_4(%rip), %xmm6
	vmovdqa	.LCPI0_3(%rip), %xmm5
	vmovdqa	.LCPI0_2(%rip), %xmm4
	vmovdqa	.LCPI0_1(%rip), %xmm3
	vmovdqa	.LCPI0_0(%rip), %xmm2
	movq	160(%rsp), %r11
	movq	8(%rsp), %r10
	movq	24(%rsp), %rcx
	movq	16(%rsp), %r9
	movq	(%rsp), %rdi
	movq	40(%rsp), %rdx
	movq	32(%rsp), %r8
	vmovdqa	%xmm0, %xmm11
	leaq	-16(%rbp), %rax
	cmpq	%r13, %rax
	jb	.LBB0_23
.LBB0_24:
	movq	%rdi, (%rsp)
	movq	(%rsp), %rdi
	movq	%r14, %rsi
	movq	%rdx, 40(%rsp)
	movq	%rax, %rdx
	movq	%r8, 32(%rsp)
	movq	%r9, 16(%rsp)
	movq	%rcx, 24(%rsp)
	movq	%r10, 8(%rsp)
	vmovdqa	%xmm11, 48(%rsp)
	callq	ouro.sixteen.i8
	vmovdqa	48(%rsp), %xmm11
	vmovdqa	.LCPI0_8(%rip), %xmm10
	vmovdqa	.LCPI0_7(%rip), %xmm9
	vmovdqa	.LCPI0_6(%rip), %xmm8
	vmovdqa	.LCPI0_5(%rip), %xmm7
	vmovdqa	.LCPI0_4(%rip), %xmm6
	vmovdqa	.LCPI0_3(%rip), %xmm5
	vmovdqa	.LCPI0_2(%rip), %xmm4
	vmovdqa	.LCPI0_1(%rip), %xmm3
	vmovdqa	.LCPI0_0(%rip), %xmm2
	movq	160(%rsp), %r11
	movq	8(%rsp), %r10
	movq	24(%rsp), %rcx
	movq	16(%rsp), %r9
	movq	(%rsp), %rdi
	movq	40(%rsp), %rdx
	movq	32(%rsp), %r8
	vmovdqa	%xmm0, %xmm12
	cmpq	%r13, %rbp
	jb	.LBB0_26
.LBB0_27:
	movq	%rdi, (%rsp)
	movq	(%rsp), %rdi
	movq	%r14, %rsi
	movq	%rdx, 40(%rsp)
	movq	%rbp, %rdx
	movq	%r8, 32(%rsp)
	movq	%r9, 16(%rsp)
	movq	%rcx, 24(%rsp)
	movq	%r10, 8(%rsp)
	vmovdqa	%xmm11, 48(%rsp)
	vmovdqa	%xmm12, 64(%rsp)
	callq	ouro.sixteen.i8
	vmovdqa	64(%rsp), %xmm12
	vmovdqa	48(%rsp), %xmm11
	vmovdqa	.LCPI0_8(%rip), %xmm10
	vmovdqa	.LCPI0_7(%rip), %xmm9
	vmovdqa	.LCPI0_6(%rip), %xmm8
	vmovdqa	.LCPI0_5(%rip), %xmm7
	vmovdqa	.LCPI0_4(%rip), %xmm6
	vmovdqa	.LCPI0_3(%rip), %xmm5
	vmovdqa	.LCPI0_2(%rip), %xmm4
	vmovdqa	.LCPI0_1(%rip), %xmm3
	vmovdqa	.LCPI0_0(%rip), %xmm2
	movq	160(%rsp), %r11
	movq	8(%rsp), %r10
	movq	24(%rsp), %rcx
	movq	16(%rsp), %r9
	movq	(%rsp), %rdi
	movq	40(%rsp), %rdx
	movq	32(%rsp), %r8
	vmovdqa	%xmm0, %xmm13
	jmp	.LBB0_28
.LBB0_30:
	movq	%rdi, (%rsp)
	movq	%r10, %rdi
	movq	%rcx, %rsi
	movq	%rdx, 40(%rsp)
	movq	%r15, %rdx
	movq	%r8, 32(%rsp)
	movq	%r9, 16(%rsp)
	movq	%rcx, 24(%rsp)
	movq	%r10, 8(%rsp)
	vmovdqa	%xmm11, 48(%rsp)
	vmovdqa	%xmm12, 64(%rsp)
	vmovdqa	%xmm13, 80(%rsp)
	callq	ouro.lay.sixteen.i8
	vmovdqa	80(%rsp), %xmm13
	vmovdqa	64(%rsp), %xmm12
	vmovdqa	48(%rsp), %xmm11
	vmovdqa	.LCPI0_8(%rip), %xmm10
	vmovdqa	.LCPI0_7(%rip), %xmm9
	vmovdqa	.LCPI0_6(%rip), %xmm8
	vmovdqa	.LCPI0_5(%rip), %xmm7
	vmovdqa	.LCPI0_4(%rip), %xmm6
	vmovdqa	.LCPI0_3(%rip), %xmm5
	vmovdqa	.LCPI0_2(%rip), %xmm4
	vmovdqa	.LCPI0_1(%rip), %xmm3
	vmovdqa	.LCPI0_0(%rip), %xmm2
	movq	160(%rsp), %r11
	movq	8(%rsp), %r10
	movq	24(%rsp), %rcx
	movq	16(%rsp), %r9
	movq	(%rsp), %rdi
	movq	40(%rsp), %rdx
	movq	32(%rsp), %r8
	jmp	.LBB0_31
.LBB0_33:
	movq	%rdi, (%rsp)
	movq	%r8, %rdi
	movq	%r9, %rsi
	movq	%rdx, 40(%rsp)
	movq	%r15, %rdx
	movq	%r8, 32(%rsp)
	movq	%r9, 16(%rsp)
	movq	%rcx, 24(%rsp)
	movq	%r10, 8(%rsp)
	vmovdqa	%xmm11, 48(%rsp)
	vmovdqa	%xmm12, 64(%rsp)
	vmovdqa	%xmm13, 80(%rsp)
	callq	ouro.lay.sixteen.i8
	vmovdqa	80(%rsp), %xmm13
	vmovdqa	64(%rsp), %xmm12
	vmovdqa	48(%rsp), %xmm11
	vmovdqa	.LCPI0_8(%rip), %xmm10
	vmovdqa	.LCPI0_7(%rip), %xmm9
	vmovdqa	.LCPI0_6(%rip), %xmm8
	vmovdqa	.LCPI0_5(%rip), %xmm7
	vmovdqa	.LCPI0_4(%rip), %xmm6
	vmovdqa	.LCPI0_3(%rip), %xmm5
	vmovdqa	.LCPI0_2(%rip), %xmm4
	vmovdqa	.LCPI0_1(%rip), %xmm3
	vmovdqa	.LCPI0_0(%rip), %xmm2
	movq	%r14, %rsi
	movq	160(%rsp), %r11
	movq	8(%rsp), %r10
	movq	24(%rsp), %rcx
	movq	16(%rsp), %r9
	movq	(%rsp), %rdi
	movq	40(%rsp), %rdx
	movq	32(%rsp), %r8
	jmp	.LBB0_34
.LBB0_36:
	movq	%rdi, (%rsp)
	movq	%r11, %rdi
	movq	168(%rsp), %rsi
	movq	%rdx, 40(%rsp)
	movq	%r15, %rdx
	movq	%r8, 32(%rsp)
	movq	%r9, 16(%rsp)
	movq	%rcx, 24(%rsp)
	movq	%r10, 8(%rsp)
	callq	ouro.lay.sixteen.i8
	vmovdqa	.LCPI0_8(%rip), %xmm10
	vmovdqa	.LCPI0_7(%rip), %xmm9
	vmovdqa	.LCPI0_6(%rip), %xmm8
	vmovdqa	.LCPI0_5(%rip), %xmm7
	vmovdqa	.LCPI0_4(%rip), %xmm6
	vmovdqa	.LCPI0_3(%rip), %xmm5
	vmovdqa	.LCPI0_2(%rip), %xmm4
	vmovdqa	.LCPI0_1(%rip), %xmm3
	vmovdqa	.LCPI0_0(%rip), %xmm2
	movq	%r14, %rsi
	movq	160(%rsp), %r11
	movq	8(%rsp), %r10
	movq	24(%rsp), %rcx
	movq	16(%rsp), %r9
	movq	(%rsp), %rdi
	movq	40(%rsp), %rdx
	movq	32(%rsp), %r8
	jmp	.LBB0_37
.LBB0_7:
	cmpq	$32, %rax
	jae	.LBB0_13
	movq	%r10, %r12
	xorl	%ecx, %ecx
	jmp	.LBB0_9
.LBB0_13:
	movq	%rax, %rcx
	andq	$-32, %rcx
	movq	%r11, %r14
	leaq	(%r11,%r15), %rsi
	leaq	(%r8,%r15), %r9
	movq	%r10, %r12
	addq	%r15, %r10
	leaq	(%r15,%r15,2), %r11
	addq	%rdi, %r11
	xorl	%ebx, %ebx
	vmovdqa	.LCPI0_9(%rip), %ymm0
	vmovdqa	.LCPI0_10(%rip), %ymm1
	.p2align	4
.LBB0_14:
	vmovdqu	(%r11), %xmm2
	vmovdqu	16(%r11), %xmm3
	vinserti128	$1, 48(%r11), %ymm2, %ymm2
	vinserti128	$1, 64(%r11), %ymm3, %ymm3
	vmovdqu	32(%r11), %xmm4
	vinserti128	$1, 80(%r11), %ymm4, %ymm4
	vpshufb	%ymm0, %ymm2, %ymm2
	vpshufb	%ymm0, %ymm3, %ymm3
	vpshufb	%ymm0, %ymm4, %ymm4
	vpalignr	$11, %ymm4, %ymm2, %ymm5
	vpalignr	$11, %ymm2, %ymm3, %ymm2
	vpalignr	$11, %ymm3, %ymm4, %ymm3
	vpalignr	$11, %ymm5, %ymm3, %ymm4
	vpblendvb	%ymm1, %ymm2, %ymm3, %ymm3
	vpalignr	$11, %ymm2, %ymm5, %ymm2
	vpalignr	$10, %ymm2, %ymm2, %ymm2
	vmovdqu	%ymm2, (%r10,%rbx)
	vmovdqu	%ymm3, (%r9,%rbx)
	vmovdqu	%ymm4, (%rsi,%rbx)
	addq	$32, %rbx
	addq	$96, %r11
	cmpq	%rbx, %rcx
	jne	.LBB0_14
	cmpq	%rcx, %rax
	je	.LBB0_12
	movq	%r14, %r11
	testb	$24, %al
	je	.LBB0_17
.LBB0_9:
	movq	%rax, %r9
	andq	$-8, %r9
	leaq	(%r15,%r9), %rsi
	movq	%r11, %r13
	leaq	(%r11,%r15), %r10
	leaq	(%r8,%r15), %r11
	leaq	(%r12,%r15), %rbx
	addq	%rcx, %r15
	leaq	(%r15,%r15,2), %r14
	addq	%rdi, %r14
	vmovq	.LCPI0_17(%rip), %xmm0
	vmovq	.LCPI0_18(%rip), %xmm1
	vmovq	.LCPI0_19(%rip), %xmm2
	vmovq	.LCPI0_20(%rip), %xmm3
	vmovq	.LCPI0_21(%rip), %xmm4
	vmovq	.LCPI0_22(%rip), %xmm5
	.p2align	4
.LBB0_10:
	vmovdqu	(%r14), %xmm6
	vmovq	16(%r14), %xmm7
	vpshufb	%xmm0, %xmm7, %xmm8
	vpshufb	%xmm1, %xmm6, %xmm9
	vpor	%xmm8, %xmm9, %xmm8
	vpshufb	%xmm2, %xmm7, %xmm9
	vpshufb	%xmm3, %xmm6, %xmm10
	vpor	%xmm9, %xmm10, %xmm9
	vpshufb	%xmm4, %xmm7, %xmm7
	vpshufb	%xmm5, %xmm6, %xmm6
	vpor	%xmm7, %xmm6, %xmm6
	vmovq	%xmm8, (%rbx,%rcx)
	vmovq	%xmm9, (%r11,%rcx)
	vmovq	%xmm6, (%r10,%rcx)
	addq	$8, %rcx
	addq	$24, %r14
	cmpq	%rcx, %r9
	jne	.LBB0_10
	cmpq	%r9, %rax
	movq	%r12, %r10
	movq	%r13, %r11
	je	.LBB0_12
.LBB0_5:
	leaq	(%rsi,%rsi,2), %rax
	addq	%rdi, %rax
	addq	$2, %rax
	.p2align	4
.LBB0_6:
	movzbl	-2(%rax), %ecx
	movb	%cl, (%r10,%rsi)
	movzbl	-1(%rax), %ecx
	movb	%cl, (%r8,%rsi)
	movzbl	(%rax), %ecx
	movb	%cl, (%r11,%rsi)
	incq	%rsi
	addq	$3, %rax
	cmpq	%rsi, %rdx
	jne	.LBB0_6
.LBB0_12:
	addq	$104, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.LBB0_17:
	movq	%r12, %r10
	addq	%rcx, %r15
	jmp	.LBB0_4
.Lfunc_end0:
	.size	ouro_split3_avx2, .Lfunc_end0-ouro_split3_avx2
	.section	.text.unlikely.,"ax",@progbits
	.p2align	4
	.type	ouro.sixteen.i8,@function
ouro.sixteen.i8:
	vpxor	%xmm0, %xmm0, %xmm0
	cmpq	%rsi, %rdx
	jae	.LBB1_2
	movzbl	(%rdi,%rdx), %eax
	vmovd	%eax, %xmm0
.LBB1_2:
	leaq	1(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_4
	vpinsrb	$1, (%rdi,%rax), %xmm0, %xmm0
.LBB1_4:
	leaq	2(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_6
	vpinsrb	$2, (%rdi,%rax), %xmm0, %xmm0
.LBB1_6:
	leaq	3(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_8
	vpinsrb	$3, (%rdi,%rax), %xmm0, %xmm0
.LBB1_8:
	leaq	4(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_10
	vpinsrb	$4, (%rdi,%rax), %xmm0, %xmm0
.LBB1_10:
	leaq	5(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_12
	vpinsrb	$5, (%rdi,%rax), %xmm0, %xmm0
.LBB1_12:
	leaq	6(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_14
	vpinsrb	$6, (%rdi,%rax), %xmm0, %xmm0
.LBB1_14:
	leaq	7(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_16
	vpinsrb	$7, (%rdi,%rax), %xmm0, %xmm0
.LBB1_16:
	leaq	8(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_18
	vpinsrb	$8, (%rdi,%rax), %xmm0, %xmm0
.LBB1_18:
	leaq	9(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_20
	vpinsrb	$9, (%rdi,%rax), %xmm0, %xmm0
.LBB1_20:
	leaq	10(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_22
	vpinsrb	$10, (%rdi,%rax), %xmm0, %xmm0
.LBB1_22:
	leaq	11(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_24
	vpinsrb	$11, (%rdi,%rax), %xmm0, %xmm0
.LBB1_24:
	leaq	12(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_26
	vpinsrb	$12, (%rdi,%rax), %xmm0, %xmm0
.LBB1_26:
	leaq	13(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_28
	vpinsrb	$13, (%rdi,%rax), %xmm0, %xmm0
.LBB1_28:
	leaq	14(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_30
	vpinsrb	$14, (%rdi,%rax), %xmm0, %xmm0
.LBB1_30:
	addq	$15, %rdx
	cmpq	%rsi, %rdx
	jae	.LBB1_32
	vpinsrb	$15, (%rdi,%rdx), %xmm0, %xmm0
.LBB1_32:
	retq
.Lfunc_end1:
	.size	ouro.sixteen.i8, .Lfunc_end1-ouro.sixteen.i8
	.p2align	4
	.type	ouro.lay.sixteen.i8,@function
ouro.lay.sixteen.i8:
	cmpq	%rsi, %rdx
	jae	.LBB2_2
	vpextrb	$0, %xmm0, (%rdi,%rdx)
.LBB2_2:
	leaq	1(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_4
	vpextrb	$1, %xmm0, (%rdi,%rax)
.LBB2_4:
	leaq	2(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_6
	vpextrb	$2, %xmm0, (%rdi,%rax)
.LBB2_6:
	leaq	3(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_8
	vpextrb	$3, %xmm0, (%rdi,%rax)
.LBB2_8:
	leaq	4(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_10
	vpextrb	$4, %xmm0, (%rdi,%rax)
.LBB2_10:
	leaq	5(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_12
	vpextrb	$5, %xmm0, (%rdi,%rax)
.LBB2_12:
	leaq	6(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_14
	vpextrb	$6, %xmm0, (%rdi,%rax)
.LBB2_14:
	leaq	7(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_16
	vpextrb	$7, %xmm0, (%rdi,%rax)
.LBB2_16:
	leaq	8(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_18
	vpextrb	$8, %xmm0, (%rdi,%rax)
.LBB2_18:
	leaq	9(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_20
	vpextrb	$9, %xmm0, (%rdi,%rax)
.LBB2_20:
	leaq	10(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_22
	vpextrb	$10, %xmm0, (%rdi,%rax)
.LBB2_22:
	leaq	11(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_24
	vpextrb	$11, %xmm0, (%rdi,%rax)
.LBB2_24:
	leaq	12(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_26
	vpextrb	$12, %xmm0, (%rdi,%rax)
.LBB2_26:
	leaq	13(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_28
	vpextrb	$13, %xmm0, (%rdi,%rax)
.LBB2_28:
	leaq	14(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_30
	vpextrb	$14, %xmm0, (%rdi,%rax)
.LBB2_30:
	addq	$15, %rdx
	cmpq	%rsi, %rdx
	jae	.LBB2_32
	vpextrb	$15, %xmm0, (%rdi,%rdx)
.LBB2_32:
	retq
.Lfunc_end2:
	.size	ouro.lay.sixteen.i8, .Lfunc_end2-ouro.lay.sixteen.i8
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
