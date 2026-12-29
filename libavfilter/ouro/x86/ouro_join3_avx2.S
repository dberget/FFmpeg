/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.byte	0
	.byte	128
	.byte	128
	.byte	1
	.byte	128
	.byte	128
	.byte	2
	.byte	128
	.byte	128
	.byte	3
	.byte	128
	.byte	128
	.byte	4
	.byte	128
	.byte	128
	.byte	5
.LCPI0_1:
	.byte	128
	.byte	0
	.byte	128
	.byte	128
	.byte	1
	.byte	128
	.byte	128
	.byte	2
	.byte	128
	.byte	128
	.byte	3
	.byte	128
	.byte	128
	.byte	4
	.byte	128
	.byte	128
.LCPI0_2:
	.byte	128
	.byte	128
	.byte	0
	.byte	128
	.byte	128
	.byte	1
	.byte	128
	.byte	128
	.byte	2
	.byte	128
	.byte	128
	.byte	3
	.byte	128
	.byte	128
	.byte	4
	.byte	128
.LCPI0_3:
	.byte	128
	.byte	128
	.byte	6
	.byte	128
	.byte	128
	.byte	7
	.byte	128
	.byte	128
	.byte	8
	.byte	128
	.byte	128
	.byte	9
	.byte	128
	.byte	128
	.byte	10
	.byte	128
.LCPI0_4:
	.byte	5
	.byte	128
	.byte	128
	.byte	6
	.byte	128
	.byte	128
	.byte	7
	.byte	128
	.byte	128
	.byte	8
	.byte	128
	.byte	128
	.byte	9
	.byte	128
	.byte	128
	.byte	10
.LCPI0_5:
	.byte	128
	.byte	5
	.byte	128
	.byte	128
	.byte	6
	.byte	128
	.byte	128
	.byte	7
	.byte	128
	.byte	128
	.byte	8
	.byte	128
	.byte	128
	.byte	9
	.byte	128
	.byte	128
.LCPI0_6:
	.byte	128
	.byte	11
	.byte	128
	.byte	128
	.byte	12
	.byte	128
	.byte	128
	.byte	13
	.byte	128
	.byte	128
	.byte	14
	.byte	128
	.byte	128
	.byte	15
	.byte	128
	.byte	128
.LCPI0_7:
	.byte	128
	.byte	128
	.byte	11
	.byte	128
	.byte	128
	.byte	12
	.byte	128
	.byte	128
	.byte	13
	.byte	128
	.byte	128
	.byte	14
	.byte	128
	.byte	128
	.byte	15
	.byte	128
.LCPI0_8:
	.byte	10
	.byte	128
	.byte	128
	.byte	11
	.byte	128
	.byte	128
	.byte	12
	.byte	128
	.byte	128
	.byte	13
	.byte	128
	.byte	128
	.byte	14
	.byte	128
	.byte	128
	.byte	15
.LCPI0_10:
	.byte	0
	.byte	8
	.byte	128
	.byte	1
	.byte	9
	.byte	128
	.byte	2
	.byte	10
	.byte	128
	.byte	3
	.byte	11
	.byte	128
	.byte	4
	.byte	12
	.byte	128
	.byte	5
.LCPI0_11:
	.byte	13
	.byte	128
	.byte	6
	.byte	14
	.byte	128
	.byte	7
	.byte	15
	.byte	128
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_12:
	.byte	128
	.byte	5
	.byte	128
	.byte	128
	.byte	6
	.byte	128
	.byte	128
	.byte	7
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_13:
	.byte	13
	.byte	128
	.byte	6
	.byte	14
	.byte	128
	.byte	7
	.byte	15
	.byte	128
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
.LCPI0_14:
	.byte	128
	.byte	5
	.byte	128
	.byte	128
	.byte	6
	.byte	128
	.byte	128
	.byte	7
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
	.byte	11
	.byte	6
	.byte	1
	.byte	12
	.byte	7
	.byte	2
	.byte	13
	.byte	8
	.byte	3
	.byte	14
	.byte	9
	.byte	4
	.byte	15
	.byte	10
	.byte	5
	.byte	0
	.byte	11
	.byte	6
	.byte	1
	.byte	12
	.byte	7
	.byte	2
	.byte	13
	.byte	8
	.byte	3
	.byte	14
	.byte	9
	.byte	4
	.byte	15
	.byte	10
	.byte	5
	.text
	.globl	ouro_join3_avx2
	.p2align	4
	.type	ouro_join3_avx2,@function
ouro_join3_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$104, %rsp
	movq	160(%rsp), %r11
	cmpq	$16, %rsi
	jae	.LBB0_18
	xorl	%r10d, %r10d
.LBB0_2:
	movq	%rsi, %rax
	subq	%r10, %rax
	jbe	.LBB0_12
	cmpq	$7, %rax
	ja	.LBB0_7
.LBB0_4:
	movq	%r10, %rax
	jmp	.LBB0_5
.LBB0_18:
	movq	168(%rsp), %rbx
	leaq	-15(%rsi), %r13
	xorl	%r15d, %r15d
	movq	%rcx, %rbp
	subq	$15, %rbp
	cmovbq	%r15, %rbp
	movq	%r9, %r14
	subq	$15, %r14
	cmovbq	%r15, %r14
	subq	$15, %rbx
	cmovbq	%r15, %rbx
	movl	$32, %r12d
	vmovdqa	.LCPI0_0(%rip), %xmm2
	vmovdqa	.LCPI0_1(%rip), %xmm3
	vmovdqa	.LCPI0_2(%rip), %xmm4
	vmovdqa	.LCPI0_3(%rip), %xmm5
	vmovdqa	.LCPI0_4(%rip), %xmm6
	vmovdqa	.LCPI0_5(%rip), %xmm7
	vmovdqa	.LCPI0_6(%rip), %xmm8
	vmovdqa	.LCPI0_7(%rip), %xmm9
	vmovdqa	.LCPI0_8(%rip), %xmm10
	.p2align	4
.LBB0_19:
	cmpq	%r13, %r15
	jae	.LBB0_21
	vmovdqu	(%rdi,%r15), %xmm11
	cmpq	%rbp, %r15
	jae	.LBB0_24
.LBB0_23:
	vmovdqu	(%rdx,%r15), %xmm12
	cmpq	%r14, %r15
	jae	.LBB0_27
.LBB0_26:
	vmovdqu	(%r8,%r15), %xmm13
.LBB0_28:
	leaq	-32(%r12), %rax
	vpshufb	%xmm2, %xmm11, %xmm0
	vpshufb	%xmm3, %xmm12, %xmm1
	vpor	%xmm0, %xmm1, %xmm0
	vpshufb	%xmm4, %xmm13, %xmm1
	vpor	%xmm1, %xmm0, %xmm0
	cmpq	%rbx, %rax
	jae	.LBB0_30
	vmovdqu	%xmm0, -32(%r11,%r12)
.LBB0_31:
	leaq	-16(%r12), %rax
	vpshufb	%xmm5, %xmm11, %xmm0
	vpshufb	%xmm6, %xmm12, %xmm1
	vpor	%xmm0, %xmm1, %xmm0
	vpshufb	%xmm7, %xmm13, %xmm1
	vpor	%xmm1, %xmm0, %xmm0
	cmpq	%rbx, %rax
	jae	.LBB0_33
	vmovdqu	%xmm0, -16(%r11,%r12)
.LBB0_34:
	vpshufb	%xmm8, %xmm11, %xmm0
	vpshufb	%xmm9, %xmm12, %xmm1
	vpor	%xmm0, %xmm1, %xmm0
	vpshufb	%xmm10, %xmm13, %xmm1
	vpor	%xmm1, %xmm0, %xmm0
	cmpq	%rbx, %r12
	jae	.LBB0_36
	vmovdqu	%xmm0, (%r11,%r12)
.LBB0_37:
	leaq	16(%r15), %r10
	addq	$32, %r15
	addq	$48, %r12
	cmpq	%rsi, %r15
	movq	%r10, %r15
	jbe	.LBB0_19
	jmp	.LBB0_2
.LBB0_21:
	movq	%rdi, 8(%rsp)
	movq	8(%rsp), %rdi
	movq	%rsi, (%rsp)
	movq	(%rsp), %rsi
	movq	%rdx, 40(%rsp)
	movq	%r15, %rdx
	movq	%r8, 32(%rsp)
	movq	%r9, 16(%rsp)
	movq	%rcx, 24(%rsp)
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
	movq	24(%rsp), %rcx
	movq	16(%rsp), %r9
	movq	8(%rsp), %rdi
	movq	(%rsp), %rsi
	movq	40(%rsp), %rdx
	movq	32(%rsp), %r8
	vmovdqa	%xmm0, %xmm11
	cmpq	%rbp, %r15
	jb	.LBB0_23
.LBB0_24:
	movq	%rdi, 8(%rsp)
	movq	%rdx, %rdi
	movq	%rsi, (%rsp)
	movq	%rcx, %rsi
	movq	%rdx, 40(%rsp)
	movq	%r15, %rdx
	movq	%r8, 32(%rsp)
	movq	%r9, 16(%rsp)
	movq	%rcx, 24(%rsp)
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
	movq	24(%rsp), %rcx
	movq	16(%rsp), %r9
	movq	8(%rsp), %rdi
	movq	(%rsp), %rsi
	movq	40(%rsp), %rdx
	movq	32(%rsp), %r8
	vmovdqa	%xmm0, %xmm12
	cmpq	%r14, %r15
	jb	.LBB0_26
.LBB0_27:
	movq	%rdi, 8(%rsp)
	movq	%r8, %rdi
	movq	%rsi, (%rsp)
	movq	%r9, %rsi
	movq	%rdx, 40(%rsp)
	movq	%r15, %rdx
	movq	%r8, 32(%rsp)
	movq	%r9, 16(%rsp)
	movq	%rcx, 24(%rsp)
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
	movq	24(%rsp), %rcx
	movq	16(%rsp), %r9
	movq	8(%rsp), %rdi
	movq	(%rsp), %rsi
	movq	40(%rsp), %rdx
	movq	32(%rsp), %r8
	vmovdqa	%xmm0, %xmm13
	jmp	.LBB0_28
.LBB0_30:
	movq	%rdi, 8(%rsp)
	movq	%r11, %rdi
	movq	%rsi, (%rsp)
	movq	168(%rsp), %rsi
	movq	%rdx, 40(%rsp)
	movq	%rax, %rdx
	movq	%r8, 32(%rsp)
	movq	%r9, 16(%rsp)
	movq	%rcx, 24(%rsp)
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
	movq	24(%rsp), %rcx
	movq	16(%rsp), %r9
	movq	8(%rsp), %rdi
	movq	(%rsp), %rsi
	movq	40(%rsp), %rdx
	movq	32(%rsp), %r8
	jmp	.LBB0_31
.LBB0_33:
	movq	%rdi, 8(%rsp)
	movq	%r11, %rdi
	movq	%rsi, (%rsp)
	movq	168(%rsp), %rsi
	movq	%rdx, 40(%rsp)
	movq	%rax, %rdx
	movq	%r8, 32(%rsp)
	movq	%r9, 16(%rsp)
	movq	%rcx, 24(%rsp)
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
	movq	24(%rsp), %rcx
	movq	16(%rsp), %r9
	movq	8(%rsp), %rdi
	movq	(%rsp), %rsi
	movq	40(%rsp), %rdx
	movq	32(%rsp), %r8
	jmp	.LBB0_34
.LBB0_36:
	movq	%rdi, 8(%rsp)
	movq	%r11, %rdi
	movq	%rsi, (%rsp)
	movq	168(%rsp), %rsi
	movq	%rdx, 40(%rsp)
	movq	%r12, %rdx
	movq	%r8, 32(%rsp)
	movq	%r9, 16(%rsp)
	movq	%rcx, 24(%rsp)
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
	movq	160(%rsp), %r11
	movq	24(%rsp), %rcx
	movq	16(%rsp), %r9
	movq	8(%rsp), %rdi
	movq	(%rsp), %rsi
	movq	40(%rsp), %rdx
	movq	32(%rsp), %r8
	jmp	.LBB0_37
.LBB0_7:
	cmpq	$32, %rax
	jae	.LBB0_13
	xorl	%ecx, %ecx
	jmp	.LBB0_9
.LBB0_13:
	movabsq	$281474976710624, %rcx
	andq	%rax, %rcx
	leaq	(%r8,%r10), %r9
	movq	%r11, %r15
	leaq	(%rdx,%r10), %r11
	leaq	(%rdi,%r10), %rbx
	leaq	(%r10,%r10,2), %r14
	movq	%r15, %r12
	addq	%r15, %r14
	xorl	%r15d, %r15d
	vmovdqa	.LCPI0_9(%rip), %ymm0
	.p2align	4
.LBB0_14:
	vmovdqu	(%rbx,%r15), %ymm1
	vmovdqu	(%r11,%r15), %ymm2
	vmovdqu	(%r9,%r15), %ymm3
	vpalignr	$6, %ymm1, %ymm1, %ymm1
	vpalignr	$11, %ymm2, %ymm2, %ymm4
	vpalignr	$5, %ymm1, %ymm3, %ymm5
	vpalignr	$5, %ymm4, %ymm1, %ymm1
	vpalignr	$5, %ymm3, %ymm4, %ymm3
	vpalignr	$5, %ymm5, %ymm2, %ymm2
	vpalignr	$5, %ymm1, %ymm3, %ymm1
	vpalignr	$5, %ymm3, %ymm5, %ymm3
	vinserti128	$1, %xmm1, %ymm2, %ymm4
	vpshufb	%ymm0, %ymm4, %ymm4
	vpblendd	$240, %ymm2, %ymm3, %ymm2
	vpshufb	%ymm0, %ymm2, %ymm2
	vperm2i128	$49, %ymm3, %ymm1, %ymm1
	vpshufb	%ymm0, %ymm1, %ymm1
	vmovdqu	%ymm1, 64(%r14)
	vmovdqu	%ymm2, 32(%r14)
	vmovdqu	%ymm4, (%r14)
	addq	$32, %r15
	addq	$96, %r14
	cmpq	%r15, %rcx
	jne	.LBB0_14
	cmpq	%rcx, %rax
	je	.LBB0_12
	movq	%r12, %r11
	testb	$24, %al
	je	.LBB0_17
.LBB0_9:
	movl	%esi, %r9d
	andl	$7, %r9d
	subq	%r9, %rax
	addq	%r10, %rax
	addq	%r10, %rcx
	leaq	(%rcx,%rcx,2), %r10
	addq	%r11, %r10
	vmovdqa	.LCPI0_10(%rip), %xmm0
	vmovdqa	.LCPI0_2(%rip), %xmm1
	vmovq	.LCPI0_13(%rip), %xmm2
	vmovq	.LCPI0_14(%rip), %xmm3
	.p2align	4
.LBB0_10:
	vmovq	(%r8,%rcx), %xmm4
	vmovq	(%rdx,%rcx), %xmm5
	vmovq	(%rdi,%rcx), %xmm6
	vpunpcklqdq	%xmm5, %xmm6, %xmm5
	vpshufb	%xmm0, %xmm5, %xmm6
	vpshufb	%xmm1, %xmm4, %xmm7
	vpor	%xmm7, %xmm6, %xmm6
	vpshufb	%xmm2, %xmm5, %xmm5
	vpshufb	%xmm3, %xmm4, %xmm4
	vpor	%xmm4, %xmm5, %xmm4
	vmovq	%xmm4, 16(%r10)
	vmovdqu	%xmm6, (%r10)
	addq	$8, %rcx
	addq	$24, %r10
	cmpq	%rcx, %rax
	jne	.LBB0_10
	testq	%r9, %r9
	je	.LBB0_12
.LBB0_5:
	leaq	(%rax,%rax,2), %rcx
	addq	%r11, %rcx
	addq	$2, %rcx
	.p2align	4
.LBB0_6:
	movzbl	(%rdi,%rax), %r9d
	movb	%r9b, -2(%rcx)
	movzbl	(%rdx,%rax), %r9d
	movb	%r9b, -1(%rcx)
	movzbl	(%r8,%rax), %r9d
	movb	%r9b, (%rcx)
	incq	%rax
	addq	$3, %rcx
	cmpq	%rax, %rsi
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
	addq	%rcx, %r10
	jmp	.LBB0_4
.Lfunc_end0:
	.size	ouro_join3_avx2, .Lfunc_end0-ouro_join3_avx2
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
