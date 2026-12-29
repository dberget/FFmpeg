/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.byte	0
	.byte	1
	.byte	2
	.byte	128
	.byte	3
	.byte	4
	.byte	5
	.byte	128
	.byte	6
	.byte	7
	.byte	8
	.byte	128
	.byte	9
	.byte	10
	.byte	11
	.byte	128
.LCPI0_2:
	.zero	4
	.zero	4
	.long	0
	.long	4
.LCPI0_10:
	.byte	0
	.byte	4
	.byte	8
	.byte	12
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_11:
	.byte	1
	.byte	5
	.byte	9
	.byte	13
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_12:
	.byte	2
	.byte	6
	.byte	10
	.byte	14
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_13:
	.short	257
	.short	0
	.short	257
	.short	0
	.short	257
	.short	0
	.short	257
	.short	0
.LCPI0_14:
	.short	255
	.short	255
	.short	255
	.short	255
	.zero	2
	.zero	2
	.zero	2
	.zero	2
.LCPI0_15:
	.byte	0
	.byte	8
	.byte	1
	.byte	9
	.byte	2
	.byte	10
	.byte	3
	.byte	11
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_16:
	.byte	0
	.byte	1
	.byte	2
	.byte	4
	.byte	5
	.byte	6
	.byte	8
	.byte	9
	.byte	10
	.byte	12
	.byte	13
	.byte	14
	.byte	128
	.byte	128
	.byte	128
	.byte	128
.LCPI0_17:
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.byte	0
	.byte	1
	.byte	2
	.byte	4
	.byte	5
	.byte	6
	.byte	8
	.byte	9
.LCPI0_20:
	.byte	5
	.byte	6
	.byte	8
	.byte	9
	.byte	10
	.byte	12
	.byte	13
	.byte	14
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_22:
	.long	0
	.long	5
	.long	6
	.long	4
.LCPI0_25:
	.long	0
	.long	1
	.long	2
	.long	4
.LCPI0_26:
	.byte	0
	.byte	1
	.byte	2
	.byte	4
	.byte	5
	.byte	6
	.byte	8
	.byte	9
	.byte	10
	.byte	12
	.byte	13
	.byte	14
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_30:
	.byte	5
	.byte	6
	.byte	8
	.byte	9
	.byte	10
	.byte	12
	.byte	13
	.byte	14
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
.LCPI0_1:
	.byte	0
	.byte	4
	.byte	8
	.byte	12
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.byte	0
	.byte	4
	.byte	8
	.byte	12
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_3:
	.byte	1
	.byte	5
	.byte	9
	.byte	13
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.byte	1
	.byte	5
	.byte	9
	.byte	13
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_4:
	.byte	2
	.byte	6
	.byte	10
	.byte	14
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.byte	2
	.byte	6
	.byte	10
	.byte	14
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_5:
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
.LCPI0_6:
	.byte	1
	.byte	128
	.byte	128
	.byte	128
	.byte	5
	.byte	128
	.byte	128
	.byte	128
	.byte	9
	.byte	128
	.byte	128
	.byte	128
	.byte	13
	.byte	128
	.byte	128
	.byte	128
	.byte	17
	.byte	128
	.byte	128
	.byte	128
	.byte	21
	.byte	128
	.byte	128
	.byte	128
	.byte	25
	.byte	128
	.byte	128
	.byte	128
	.byte	29
	.byte	128
	.byte	128
	.byte	128
.LCPI0_7:
	.byte	2
	.byte	128
	.byte	128
	.byte	128
	.byte	6
	.byte	128
	.byte	128
	.byte	128
	.byte	10
	.byte	128
	.byte	128
	.byte	128
	.byte	14
	.byte	128
	.byte	128
	.byte	128
	.byte	18
	.byte	128
	.byte	128
	.byte	128
	.byte	22
	.byte	128
	.byte	128
	.byte	128
	.byte	26
	.byte	128
	.byte	128
	.byte	128
	.byte	30
	.byte	128
	.byte	128
	.byte	128
.LCPI0_18:
	.byte	0
	.byte	1
	.byte	2
	.byte	4
	.byte	5
	.byte	6
	.byte	8
	.byte	9
	.byte	10
	.byte	12
	.byte	13
	.byte	14
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.byte	0
	.byte	1
	.byte	2
	.byte	4
	.byte	5
	.byte	6
	.byte	8
	.byte	9
	.byte	10
	.byte	12
	.byte	13
	.byte	14
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_19:
	.long	0
	.long	1
	.long	2
	.long	4
	.long	5
	.long	6
	.zero	4
	.zero	4
.LCPI0_21:
	.zero	4
	.zero	4
	.long	0
	.long	1
	.long	2
	.long	4
	.long	5
	.long	6
.LCPI0_23:
	.byte	10
	.byte	12
	.byte	13
	.byte	14
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.byte	10
	.byte	12
	.byte	13
	.byte	14
	.byte	0
	.byte	1
	.byte	2
	.byte	4
	.byte	5
	.byte	6
	.byte	8
	.byte	9
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_24:
	.byte	0
	.byte	1
	.byte	2
	.byte	4
	.byte	5
	.byte	6
	.byte	8
	.byte	9
	.byte	10
	.byte	12
	.byte	13
	.byte	14
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.byte	0
	.byte	1
	.byte	2
	.byte	4
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_8:
	.short	257
	.short	0
.LCPI0_9:
	.long	32896
.LCPI0_27:
	.byte	0
	.byte	4
	.byte	8
	.byte	12
.LCPI0_28:
	.byte	1
	.byte	5
	.byte	9
	.byte	13
.LCPI0_29:
	.byte	2
	.byte	6
	.byte	10
	.byte	14
	.text
	.globl	ouro_huesat3_avx2
	.p2align	4
	.type	ouro_huesat3_avx2,@function
ouro_huesat3_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$536, %rsp
	movl	(%rdx), %ecx
	cmpl	$-1999999, %ecx
	movl	$-2000000, %r12d
	cmovll	%r12d, %ecx
	cmpl	$2000000, %ecx
	movl	$2000000, %eax
	cmovgel	%eax, %ecx
	movl	%ecx, 12(%rsp)
	movl	4(%rdx), %ecx
	cmpl	$-1999999, %ecx
	cmovll	%r12d, %ecx
	cmpl	$2000000, %ecx
	cmovgel	%eax, %ecx
	movl	%ecx, 36(%rsp)
	movl	8(%rdx), %ecx
	cmpl	$-1999999, %ecx
	cmovll	%r12d, %ecx
	cmpl	$2000000, %ecx
	cmovgel	%eax, %ecx
	movl	%ecx, 32(%rsp)
	movl	12(%rdx), %ecx
	cmpl	$-1999999, %ecx
	cmovll	%r12d, %ecx
	cmpl	$2000000, %ecx
	cmovgel	%eax, %ecx
	movl	%ecx, 28(%rsp)
	movl	16(%rdx), %ecx
	cmpl	$-1999999, %ecx
	cmovll	%r12d, %ecx
	cmpl	$2000000, %ecx
	cmovgel	%eax, %ecx
	movl	%ecx, 24(%rsp)
	movl	20(%rdx), %ecx
	cmpl	$-1999999, %ecx
	cmovll	%r12d, %ecx
	cmpl	$2000000, %ecx
	cmovgel	%eax, %ecx
	movl	%ecx, 20(%rsp)
	movl	24(%rdx), %ecx
	cmpl	$-1999999, %ecx
	cmovll	%r12d, %ecx
	movq	%r9, 88(%rsp)
	cmpl	$2000000, %ecx
	cmovgel	%eax, %ecx
	movl	%ecx, 16(%rsp)
	movl	28(%rdx), %ecx
	cmpl	$-1999999, %ecx
	cmovll	%r12d, %ecx
	cmpl	$2000000, %ecx
	cmovgel	%eax, %ecx
	movl	%ecx, 8(%rsp)
	movl	32(%rdx), %ecx
	cmpl	$-1999999, %ecx
	cmovgel	%ecx, %r12d
	movq	%rsi, %rbp
	cmpl	$2000000, %r12d
	cmovgel	%eax, %r12d
	movabsq	$-6148914691236517205, %rcx
	movq	%rsi, %rax
	mulq	%rcx
	movq	%rdx, 40(%rsp)
	movq	592(%rsp), %r14
	cmpq	$16, %rsi
	jae	.LBB0_10
	xorl	%r15d, %r15d
.LBB0_2:
	leaq	(%r15,%r15,2), %rax
	addq	$3, %rax
	cmpq	%rbp, %rax
	movl	8(%rsp), %esi
	jg	.LBB0_7
	leaq	(%r15,%r15,2), %r11
	leaq	1(%rbp), %rcx
	leaq	6(%r11), %r13
	movq	%r13, %rax
	sarq	$63, %rax
	xorl	%r9d, %r9d
	cmpq	%rcx, %r13
	movq	%rax, %rdx
	sbbq	$0, %rdx
	cmovgeq	%rax, %r9
	cmovgeq	%r13, %rcx
	xorl	%ebx, %ebx
	cmpq	%rbp, %r13
	setle	%bl
	movq	%rbx, %rdx
	addq	%r13, %rdx
	adcq	$0, %rax
	subq	%rdx, %rcx
	sbbq	%rax, %r9
	movq	%rcx, %r10
	addq	%r9, %r10
	adcq	$0, %r10
	movq	%r10, %rax
	movabsq	$-6148914691236517205, %rsi
	mulq	%rsi
	shrq	%rdx
	leaq	(%rdx,%rdx,2), %rax
	subq	%rax, %r10
	subq	%r10, %rcx
	sbbq	$0, %r9
	movq	%rcx, %r10
	movabsq	$-6148914691236517206, %rax
	imulq	%rax, %r10
	movq	%rcx, %rax
	mulq	%rsi
	movq	%rax, %rcx
	addq	%r10, %rdx
	imulq	%rsi, %r9
	addq	%rbx, %rcx
	adcq	%rdx, %r9
	leaq	1(%rcx), %rax
	cmpq	$15, %rax
	ja	.LBB0_17
	movq	%r15, %rdx
	movl	8(%rsp), %esi
	jmp	.LBB0_5
.LBB0_10:
	movq	600(%rsp), %rsi
	leaq	-15(%rbp), %r13
	xorl	%edx, %edx
	movq	%rsi, %rbx
	subq	$15, %rbx
	cmovbq	%rdx, %rbx
	vmovdqa	.LCPI0_0(%rip), %xmm1
	xorl	%r15d, %r15d
	.p2align	4
.LBB0_11:
	cmpq	%r13, %rdx
	jae	.LBB0_15
	vmovdqu	(%rdi,%rdx), %xmm0
	vpshufb	%xmm1, %xmm0, %xmm0
	leaq	(,%r15,4), %rdx
	cmpq	%rbx, %rdx
	jae	.LBB0_16
.LBB0_13:
	vmovdqu	%xmm0, (%r14,%rdx)
.LBB0_14:
	addq	$4, %r15
	leaq	(%r15,%r15,2), %rdx
	leaq	(%r15,%r15,2), %rax
	addq	$16, %rax
	cmpq	%rbp, %rax
	jle	.LBB0_11
	jmp	.LBB0_2
.LBB0_15:
	movq	%rdi, 96(%rsp)
	movq	96(%rsp), %rdi
	movq	%rbp, 48(%rsp)
	movq	48(%rsp), %rsi
	movq	%r8, 128(%rsp)
	callq	ouro.sixteen.i8
	vmovdqa	.LCPI0_0(%rip), %xmm1
	movq	600(%rsp), %rsi
	movq	96(%rsp), %rdi
	movq	48(%rsp), %rbp
	movq	128(%rsp), %r8
	vpshufb	%xmm1, %xmm0, %xmm0
	leaq	(,%r15,4), %rdx
	cmpq	%rbx, %rdx
	jb	.LBB0_13
.LBB0_16:
	movq	%rdi, 96(%rsp)
	movq	%r14, %rdi
	movq	%rbp, 48(%rsp)
	movq	%r8, 128(%rsp)
	movq	%rsi, %rbp
	callq	ouro.lay.sixteen.i8
	vmovdqa	.LCPI0_0(%rip), %xmm1
	movq	%rbp, %rsi
	movq	96(%rsp), %rdi
	movq	48(%rsp), %rbp
	movq	128(%rsp), %r8
	jmp	.LBB0_14
.LBB0_17:
	movq	%rax, 96(%rsp)
	movl	$3, %edx
	movq	%rcx, %rax
	mulq	%rdx
	seto	48(%rsp)
	leaq	(%r14,%r15,4), %rdx
	leaq	(%r14,%r15,4), %rbx
	addq	$2, %rbx
	leaq	(%rdx,%rcx,4), %r10
	addq	$2, %r10
	cmpq	%rbx, %r10
	movl	8(%rsp), %esi
	jb	.LBB0_80
	addq	%r13, %rax
	cmpq	%r13, %rax
	jl	.LBB0_80
	cmpb	$0, 48(%rsp)
	jne	.LBB0_80
	leaq	(%r14,%r15,4), %rax
	incq	%rax
	leaq	(%rdx,%rcx,4), %rdx
	incq	%rdx
	cmpq	%rax, %rdx
	jb	.LBB0_80
	shrq	$62, %rcx
	orq	%r9, %rcx
	jne	.LBB0_80
	movabsq	$9223372036854775776, %rax
	movq	96(%rsp), %rbx
	cmpq	$32, %rbx
	jae	.LBB0_65
	xorl	%ecx, %ecx
.LBB0_24:
	addq	$16, %rax
	andq	%rbx, %rax
	leaq	(%r15,%rax), %rdx
	leaq	(%rdx,%rdx,2), %r11
	leaq	(%r14,%r15,4), %r9
	addq	$62, %r9
	addq	%rcx, %r15
	leaq	(%r15,%r15,2), %r10
	addq	%rdi, %r10
	.p2align	4
.LBB0_25:
	vmovdqu	(%r10), %xmm0
	vpextrb	$0, %xmm0, -62(%r9,%rcx,4)
	vpextrb	$3, %xmm0, -58(%r9,%rcx,4)
	vpextrb	$6, %xmm0, -54(%r9,%rcx,4)
	vpextrb	$9, %xmm0, -50(%r9,%rcx,4)
	vpextrb	$12, %xmm0, -46(%r9,%rcx,4)
	vpextrb	$15, %xmm0, -42(%r9,%rcx,4)
	vmovdqu	16(%r10), %xmm1
	vpextrb	$2, %xmm1, -38(%r9,%rcx,4)
	vpextrb	$5, %xmm1, -34(%r9,%rcx,4)
	vpextrb	$8, %xmm1, -30(%r9,%rcx,4)
	vpextrb	$11, %xmm1, -26(%r9,%rcx,4)
	vpextrb	$14, %xmm1, -22(%r9,%rcx,4)
	vmovdqu	32(%r10), %xmm2
	vpextrb	$1, %xmm2, -18(%r9,%rcx,4)
	vpextrb	$4, %xmm2, -14(%r9,%rcx,4)
	vpextrb	$7, %xmm2, -10(%r9,%rcx,4)
	vpextrb	$10, %xmm2, -6(%r9,%rcx,4)
	vpextrb	$13, %xmm2, -2(%r9,%rcx,4)
	vpextrb	$1, %xmm0, -61(%r9,%rcx,4)
	vpextrb	$4, %xmm0, -57(%r9,%rcx,4)
	vpextrb	$7, %xmm0, -53(%r9,%rcx,4)
	vpextrb	$10, %xmm0, -49(%r9,%rcx,4)
	vpextrb	$13, %xmm0, -45(%r9,%rcx,4)
	vpextrb	$0, %xmm1, -41(%r9,%rcx,4)
	vpextrb	$3, %xmm1, -37(%r9,%rcx,4)
	vpextrb	$6, %xmm1, -33(%r9,%rcx,4)
	vpextrb	$9, %xmm1, -29(%r9,%rcx,4)
	vpextrb	$12, %xmm1, -25(%r9,%rcx,4)
	vpextrb	$15, %xmm1, -21(%r9,%rcx,4)
	vpextrb	$2, %xmm2, -17(%r9,%rcx,4)
	vpextrb	$5, %xmm2, -13(%r9,%rcx,4)
	vpextrb	$8, %xmm2, -9(%r9,%rcx,4)
	vpextrb	$11, %xmm2, -5(%r9,%rcx,4)
	vpextrb	$14, %xmm2, -1(%r9,%rcx,4)
	vpextrb	$2, %xmm0, -60(%r9,%rcx,4)
	vpextrb	$5, %xmm0, -56(%r9,%rcx,4)
	vpextrb	$8, %xmm0, -52(%r9,%rcx,4)
	vpextrb	$11, %xmm0, -48(%r9,%rcx,4)
	vpextrb	$14, %xmm0, -44(%r9,%rcx,4)
	vpextrb	$1, %xmm1, -40(%r9,%rcx,4)
	vpextrb	$4, %xmm1, -36(%r9,%rcx,4)
	vpextrb	$7, %xmm1, -32(%r9,%rcx,4)
	vpextrb	$10, %xmm1, -28(%r9,%rcx,4)
	vpextrb	$13, %xmm1, -24(%r9,%rcx,4)
	vpextrb	$0, %xmm2, -20(%r9,%rcx,4)
	vpextrb	$3, %xmm2, -16(%r9,%rcx,4)
	vpextrb	$6, %xmm2, -12(%r9,%rcx,4)
	vpextrb	$9, %xmm2, -8(%r9,%rcx,4)
	vpextrb	$12, %xmm2, -4(%r9,%rcx,4)
	vpextrb	$15, %xmm2, (%r9,%rcx,4)
	addq	$16, %rcx
	addq	$48, %r10
	cmpq	%rcx, %rax
	jne	.LBB0_25
	cmpq	%rax, %rbx
	jne	.LBB0_5
	jmp	.LBB0_7
.LBB0_80:
	movq	%r15, %rdx
.LBB0_5:
	leaq	(%rdx,%rdx,2), %rax
	addq	$3, %rax
	leaq	(%r14,%rdx,4), %rcx
	addq	$2, %rcx
	.p2align	4
.LBB0_6:
	movzbl	(%rdi,%r11), %r9d
	movb	%r9b, -2(%rcx)
	movzbl	1(%rdi,%r11), %r9d
	movb	%r9b, -1(%rcx)
	movzbl	2(%rdi,%r11), %r9d
	movb	%r9b, (%rcx)
	incq	%rdx
	leaq	(%rdx,%rdx,2), %r11
	addq	$3, %rax
	addq	$4, %rcx
	cmpq	%rbp, %rax
	jle	.LBB0_6
.LBB0_7:
	movq	608(%rsp), %r15
	cmpq	$3, %rbp
	jb	.LBB0_48
	shrq	40(%rsp)
	cmpq	$14, %rbp
	ja	.LBB0_27
	xorl	%eax, %eax
	movl	12(%rsp), %r13d
	jmp	.LBB0_35
.LBB0_27:
	movl	12(%rsp), %r13d
	vmovd	%r13d, %xmm0
	vmovd	36(%rsp), %xmm1
	vmovd	32(%rsp), %xmm2
	vmovd	28(%rsp), %xmm3
	vmovd	24(%rsp), %xmm4
	vmovd	20(%rsp), %xmm5
	vmovd	16(%rsp), %xmm6
	vmovd	%esi, %xmm7
	vmovd	%r12d, %xmm8
	cmpq	$51, %rbp
	jae	.LBB0_29
	xorl	%eax, %eax
	jmp	.LBB0_32
.LBB0_29:
	movq	40(%rsp), %rdx
	movl	%edx, %eax
	andl	$15, %eax
	movl	$16, %ecx
	cmovneq	%rax, %rcx
	movq	%rdx, %rax
	subq	%rcx, %rax
	vmovdqa	%xmm0, 288(%rsp)
	vpbroadcastd	%xmm0, %ymm0
	vmovdqu	%ymm0, 48(%rsp)
	vmovdqa	%xmm1, 272(%rsp)
	vpbroadcastd	%xmm1, %ymm0
	vmovdqu	%ymm0, 96(%rsp)
	vmovdqa	%xmm2, 256(%rsp)
	vpbroadcastd	%xmm2, %ymm0
	vmovdqu	%ymm0, 128(%rsp)
	vmovdqa	%xmm3, 240(%rsp)
	vpbroadcastd	%xmm3, %ymm0
	vmovdqu	%ymm0, 336(%rsp)
	vmovdqa	%xmm4, 224(%rsp)
	vpbroadcastd	%xmm4, %ymm0
	vmovdqu	%ymm0, 304(%rsp)
	vmovdqa	%xmm5, 208(%rsp)
	vpbroadcastd	%xmm5, %ymm0
	vmovdqu	%ymm0, 496(%rsp)
	vmovdqa	%xmm6, 192(%rsp)
	vpbroadcastd	%xmm6, %ymm0
	vmovdqu	%ymm0, 464(%rsp)
	vmovdqa	%xmm7, 176(%rsp)
	vpbroadcastd	%xmm7, %ymm0
	vmovdqu	%ymm0, 432(%rsp)
	vmovdqa	%xmm8, 160(%rsp)
	vpbroadcastd	%xmm8, %ymm0
	vmovdqu	%ymm0, 400(%rsp)
	xorl	%edx, %edx
	vpbroadcastd	.LCPI0_8(%rip), %ymm0
	vmovdqu	%ymm0, 368(%rsp)
	vpbroadcastd	.LCPI0_9(%rip), %ymm7
	.p2align	4
.LBB0_30:
	vmovdqu	(%r14,%rdx,4), %ymm4
	vmovdqu	32(%r14,%rdx,4), %ymm10
	vpbroadcastd	.LCPI0_27(%rip), %ymm0
	vpshufb	%ymm0, %ymm4, %ymm2
	vextracti128	$1, %ymm2, %xmm3
	vpunpckldq	%xmm3, %xmm2, %xmm3
	vpshufb	%ymm0, %ymm10, %ymm2
	vmovdqa	.LCPI0_2(%rip), %xmm0
	vpermd	%ymm2, %ymm0, %ymm2
	vpblendd	$12, %xmm2, %xmm3, %xmm12
	vpbroadcastd	.LCPI0_28(%rip), %ymm1
	vpshufb	%ymm1, %ymm4, %ymm2
	vextracti128	$1, %ymm2, %xmm5
	vpunpckldq	%xmm5, %xmm2, %xmm9
	vpshufb	%ymm1, %ymm10, %ymm2
	vpermd	%ymm2, %ymm0, %ymm2
	vpblendd	$12, %xmm2, %xmm9, %xmm2
	vpbroadcastd	.LCPI0_29(%rip), %ymm1
	vpshufb	%ymm1, %ymm4, %ymm4
	vextracti128	$1, %ymm4, %xmm5
	vpunpckldq	%xmm5, %xmm4, %xmm11
	vpshufb	%ymm1, %ymm10, %ymm4
	vpermd	%ymm4, %ymm0, %ymm4
	vpblendd	$12, %xmm4, %xmm11, %xmm6
	vpminub	%xmm6, %xmm2, %xmm4
	vpminub	%xmm4, %xmm12, %xmm4
	vpmaxub	%xmm6, %xmm2, %xmm5
	vpmaxub	%xmm5, %xmm12, %xmm5
	vpminub	%xmm2, %xmm12, %xmm13
	vpmaxub	%xmm2, %xmm12, %xmm14
	vpminub	%xmm6, %xmm14, %xmm14
	vpmaxub	%xmm14, %xmm13, %xmm13
	vpmovzxbw	%xmm5, %ymm5
	vpmovzxbw	%xmm13, %ymm13
	vpsubw	%ymm13, %ymm5, %ymm5
	vpmovzxbw	%xmm4, %ymm4
	vpsubw	%ymm4, %ymm13, %ymm4
	vpmaxsw	%ymm4, %ymm5, %ymm13
	vpmovzxbd	%xmm3, %ymm5
	vpand	.LCPI0_5(%rip), %ymm10, %ymm4
	vmovdqu	48(%rsp), %ymm0
	vpmulld	%ymm5, %ymm0, %ymm14
	vpmulld	%ymm4, %ymm0, %ymm15
	vpmovzxbd	%xmm9, %ymm9
	vpshufb	.LCPI0_6(%rip), %ymm10, %ymm3
	vmovdqu	96(%rsp), %ymm1
	vpmulld	%ymm9, %ymm1, %ymm0
	vpaddd	%ymm0, %ymm14, %ymm0
	vpmulld	%ymm3, %ymm1, %ymm14
	vpaddd	%ymm15, %ymm14, %ymm14
	vpmovzxbd	%xmm11, %ymm11
	vpshufb	.LCPI0_7(%rip), %ymm10, %ymm10
	vmovdqu	128(%rsp), %ymm1
	vpmulld	%ymm11, %ymm1, %ymm15
	vpaddd	%ymm0, %ymm15, %ymm0
	vpmulld	%ymm10, %ymm1, %ymm15
	vpaddd	%ymm15, %ymm14, %ymm14
	vpsrld	$16, %ymm0, %ymm0
	vpsrld	$16, %ymm14, %ymm14
	vpackusdw	%ymm14, %ymm0, %ymm0
	vpermq	$216, %ymm0, %ymm0
	vpmovzxbw	%xmm12, %ymm14
	vpsubw	%ymm14, %ymm0, %ymm0
	vpmovsxwd	%xmm0, %ymm15
	vextracti128	$1, %ymm0, %xmm0
	vpmovsxwd	%xmm0, %ymm0
	vextracti128	$1, %ymm13, %xmm12
	vpmovzxwd	%xmm12, %ymm1
	vpmovzxwd	%xmm13, %ymm12
	vmovdqu	368(%rsp), %ymm8
	vpmaddwd	%ymm8, %ymm12, %ymm12
	vpmaddwd	%ymm1, %ymm8, %ymm13
	vpmulld	%ymm0, %ymm13, %ymm0
	vpmulld	%ymm15, %ymm12, %ymm1
	vpaddd	%ymm7, %ymm1, %ymm1
	vpaddd	%ymm7, %ymm0, %ymm0
	vpsrld	$16, %ymm0, %ymm0
	vpsrld	$16, %ymm1, %ymm1
	vpackusdw	%ymm0, %ymm1, %ymm0
	vpermq	$216, %ymm0, %ymm0
	vpaddw	%ymm0, %ymm14, %ymm0
	vmovdqu	336(%rsp), %ymm14
	vpmulld	%ymm5, %ymm14, %ymm1
	vpmulld	%ymm4, %ymm14, %ymm14
	vmovdqu	304(%rsp), %ymm8
	vpmulld	%ymm9, %ymm8, %ymm15
	vpaddd	%ymm1, %ymm15, %ymm1
	vpmulld	%ymm3, %ymm8, %ymm15
	vpaddd	%ymm14, %ymm15, %ymm14
	vmovdqu	496(%rsp), %ymm8
	vpmulld	%ymm11, %ymm8, %ymm15
	vpaddd	%ymm1, %ymm15, %ymm1
	vpmulld	%ymm10, %ymm8, %ymm15
	vpaddd	%ymm15, %ymm14, %ymm14
	vpsrld	$16, %ymm1, %ymm1
	vpsrld	$16, %ymm14, %ymm14
	vpackusdw	%ymm14, %ymm1, %ymm1
	vpermq	$216, %ymm1, %ymm1
	vpmovzxbw	%xmm2, %ymm2
	vpsubw	%ymm2, %ymm1, %ymm1
	vpmovsxwd	%xmm1, %ymm14
	vextracti128	$1, %ymm1, %xmm1
	vpmovsxwd	%xmm1, %ymm1
	vpmulld	%ymm1, %ymm13, %ymm1
	vpmulld	%ymm14, %ymm12, %ymm14
	vpaddd	%ymm7, %ymm14, %ymm14
	vpaddd	%ymm7, %ymm1, %ymm1
	vpsrld	$16, %ymm1, %ymm1
	vpsrld	$16, %ymm14, %ymm14
	vpackusdw	%ymm1, %ymm14, %ymm1
	vpermq	$216, %ymm1, %ymm1
	vpaddw	%ymm2, %ymm1, %ymm1
	vpackuswb	%ymm1, %ymm0, %ymm2
	vmovdqu	464(%rsp), %ymm8
	vpmulld	%ymm5, %ymm8, %ymm0
	vmovdqu	432(%rsp), %ymm5
	vpmulld	%ymm9, %ymm5, %ymm1
	vpaddd	%ymm0, %ymm1, %ymm0
	vpmulld	%ymm4, %ymm8, %ymm1
	vpmulld	%ymm3, %ymm5, %ymm3
	vpaddd	%ymm1, %ymm3, %ymm1
	vmovdqu	400(%rsp), %ymm4
	vpmulld	%ymm11, %ymm4, %ymm3
	vpaddd	%ymm3, %ymm0, %ymm0
	vpmulld	%ymm10, %ymm4, %ymm3
	vpaddd	%ymm3, %ymm1, %ymm1
	vpsrld	$16, %ymm0, %ymm0
	vpsrld	$16, %ymm1, %ymm1
	vpackusdw	%ymm1, %ymm0, %ymm0
	vpermq	$216, %ymm0, %ymm0
	vpmovzxbw	%xmm6, %ymm1
	vpsubw	%ymm1, %ymm0, %ymm0
	vextracti128	$1, %ymm0, %xmm3
	vpmovsxwd	%xmm3, %ymm3
	vpmulld	%ymm3, %ymm13, %ymm3
	vpmovsxwd	%xmm0, %ymm0
	vpmulld	%ymm0, %ymm12, %ymm0
	vpaddd	%ymm7, %ymm0, %ymm0
	vpaddd	%ymm7, %ymm3, %ymm3
	vpsrld	$16, %ymm3, %ymm3
	vpsrld	$16, %ymm0, %ymm0
	vpackusdw	%ymm3, %ymm0, %ymm0
	vpermq	$216, %ymm0, %ymm0
	vpaddw	%ymm1, %ymm0, %ymm0
	vextracti128	$1, %ymm0, %xmm1
	vpackuswb	%xmm1, %xmm0, %xmm0
	vpermq	$216, %ymm2, %ymm1
	vextracti128	$1, %ymm1, %xmm2
	vpunpcklbw	%xmm2, %xmm1, %xmm3
	vpunpckhbw	%xmm2, %xmm1, %xmm1
	vpmovzxbw	%xmm0, %xmm2
	vpxor	%xmm4, %xmm4, %xmm4
	vpunpckhbw	%xmm4, %xmm0, %xmm0
	vpunpcklwd	%xmm2, %xmm3, %xmm4
	vpunpckhwd	%xmm2, %xmm3, %xmm2
	vpunpcklwd	%xmm0, %xmm1, %xmm3
	vpunpckhwd	%xmm0, %xmm1, %xmm0
	vmovdqu	%xmm0, 48(%r15,%rdx,4)
	vmovdqu	%xmm3, 32(%r15,%rdx,4)
	vmovdqu	%xmm2, 16(%r15,%rdx,4)
	vmovdqu	%xmm4, (%r15,%rdx,4)
	addq	$16, %rdx
	cmpq	%rdx, %rax
	jne	.LBB0_30
	cmpl	$5, %ecx
	vmovdqa	288(%rsp), %xmm0
	vmovdqa	272(%rsp), %xmm1
	vmovdqa	256(%rsp), %xmm2
	vmovdqa	240(%rsp), %xmm3
	vmovdqa	224(%rsp), %xmm4
	vmovdqa	208(%rsp), %xmm5
	vmovdqa	192(%rsp), %xmm6
	vmovdqa	176(%rsp), %xmm7
	vmovdqa	160(%rsp), %xmm8
	jb	.LBB0_35
.LBB0_32:
	movq	%rax, %rcx
	movq	40(%rsp), %rdi
	movl	%edi, %eax
	andl	$3, %eax
	movl	$4, %edx
	cmovneq	%rax, %rdx
	movq	%rdi, %rax
	subq	%rdx, %rax
	vpbroadcastd	%xmm0, %xmm0
	vmovdqa	%xmm0, 48(%rsp)
	vpbroadcastd	%xmm1, %xmm0
	vmovdqa	%xmm0, 96(%rsp)
	vpbroadcastd	%xmm2, %xmm0
	vmovdqa	%xmm0, 128(%rsp)
	vpbroadcastd	%xmm3, %xmm0
	vmovdqa	%xmm0, 336(%rsp)
	vpbroadcastd	%xmm4, %xmm0
	vmovdqa	%xmm0, 304(%rsp)
	vpbroadcastd	%xmm5, %xmm5
	vpbroadcastd	%xmm6, %xmm6
	vpbroadcastd	%xmm7, %xmm7
	vpbroadcastd	%xmm8, %xmm8
	vpbroadcastd	.LCPI0_9(%rip), %xmm12
	vpxor	%xmm14, %xmm14, %xmm14
	vmovdqa	.LCPI0_14(%rip), %xmm15
	.p2align	4
.LBB0_33:
	vmovdqu	(%r14,%rcx,4), %xmm0
	vpshufb	.LCPI0_10(%rip), %xmm0, %xmm1
	vpshufb	.LCPI0_11(%rip), %xmm0, %xmm11
	vpshufb	.LCPI0_12(%rip), %xmm0, %xmm10
	vpminub	%xmm10, %xmm11, %xmm0
	vpminub	%xmm0, %xmm1, %xmm0
	vpmaxub	%xmm10, %xmm11, %xmm9
	vpmaxub	%xmm1, %xmm9, %xmm9
	vpminub	%xmm1, %xmm11, %xmm13
	vpmaxub	%xmm1, %xmm11, %xmm2
	vpminub	%xmm2, %xmm10, %xmm2
	vpmaxub	%xmm2, %xmm13, %xmm2
	vpmovzxbw	%xmm9, %xmm9
	vpmovzxbw	%xmm2, %xmm2
	vpsubw	%xmm2, %xmm9, %xmm9
	vpmovzxbw	%xmm0, %xmm0
	vpsubw	%xmm0, %xmm2, %xmm0
	vpmaxsw	%xmm0, %xmm9, %xmm2
	vpmovzxbd	%xmm1, %xmm13
	vpmulld	48(%rsp), %xmm13, %xmm0
	vpmovzxbd	%xmm11, %xmm9
	vpmulld	96(%rsp), %xmm9, %xmm3
	vpaddd	%xmm0, %xmm3, %xmm3
	vpmovzxbd	%xmm10, %xmm0
	vpmulld	128(%rsp), %xmm0, %xmm4
	vpaddd	%xmm4, %xmm3, %xmm3
	vpsrld	$16, %xmm3, %xmm3
	vpackusdw	%xmm3, %xmm3, %xmm3
	vpmovzxbw	%xmm1, %xmm4
	vpsubw	%xmm4, %xmm3, %xmm1
	vpmovsxwd	%xmm1, %xmm3
	vpmovzxwd	%xmm2, %xmm1
	vpmaddwd	.LCPI0_13(%rip), %xmm1, %xmm1
	vpmulld	%xmm3, %xmm1, %xmm2
	vpaddd	%xmm2, %xmm12, %xmm2
	vpsrld	$16, %xmm2, %xmm2
	vpackusdw	%xmm2, %xmm2, %xmm2
	vpaddw	%xmm4, %xmm2, %xmm2
	vpmulld	336(%rsp), %xmm13, %xmm3
	vpmulld	304(%rsp), %xmm9, %xmm4
	vpaddd	%xmm3, %xmm4, %xmm3
	vpmulld	%xmm0, %xmm5, %xmm4
	vpaddd	%xmm4, %xmm3, %xmm3
	vpsrld	$16, %xmm3, %xmm3
	vpackusdw	%xmm3, %xmm3, %xmm3
	vpmovzxbw	%xmm11, %xmm4
	vpsubw	%xmm4, %xmm3, %xmm3
	vpmovsxwd	%xmm3, %xmm3
	vpmulld	%xmm3, %xmm1, %xmm3
	vpaddd	%xmm3, %xmm12, %xmm3
	vpsrld	$16, %xmm3, %xmm3
	vpackusdw	%xmm3, %xmm3, %xmm3
	vpaddw	%xmm4, %xmm3, %xmm3
	vpmaxsw	%xmm2, %xmm14, %xmm2
	vpminsw	%xmm2, %xmm15, %xmm2
	vpmaxsw	%xmm3, %xmm14, %xmm3
	vpminsw	%xmm3, %xmm15, %xmm3
	vpackuswb	%xmm3, %xmm2, %xmm2
	vpmulld	%xmm13, %xmm6, %xmm3
	vpmulld	%xmm9, %xmm7, %xmm4
	vpaddd	%xmm3, %xmm4, %xmm3
	vpmulld	%xmm0, %xmm8, %xmm0
	vpaddd	%xmm0, %xmm3, %xmm0
	vpsrld	$16, %xmm0, %xmm0
	vpackusdw	%xmm0, %xmm0, %xmm0
	vpmovzxbw	%xmm10, %xmm3
	vpsubw	%xmm3, %xmm0, %xmm0
	vpmovsxwd	%xmm0, %xmm0
	vpmulld	%xmm0, %xmm1, %xmm0
	vpaddd	%xmm0, %xmm12, %xmm0
	vpsrld	$16, %xmm0, %xmm0
	vpackusdw	%xmm0, %xmm0, %xmm0
	vpaddw	%xmm3, %xmm0, %xmm0
	vpshufb	.LCPI0_15(%rip), %xmm2, %xmm1
	vpackuswb	%xmm0, %xmm0, %xmm0
	vpmovzxbw	%xmm0, %xmm0
	vpunpcklwd	%xmm0, %xmm1, %xmm0
	vmovdqu	%xmm0, (%r15,%rcx,4)
	addq	$4, %rcx
	cmpq	%rcx, %rax
	jne	.LBB0_33
	jmp	.LBB0_35
	.p2align	4
.LBB0_34:
	movb	%r9b, 2(%r15,%rax,4)
	movb	$0, 3(%r15,%rax,4)
	incq	%rax
	cmpq	%rax, 40(%rsp)
	je	.LBB0_47
.LBB0_35:
	movzbl	1(%r14,%rax,4), %edx
	movzbl	2(%r14,%rax,4), %ecx
	cmpb	%cl, %dl
	movl	%ecx, %r9d
	cmovbw	%dx, %r9w
	movl	%ecx, %r10d
	cmovaw	%dx, %r10w
	movzbl	(%r14,%rax,4), %edi
	cmpb	%r9b, %dil
	cmovbl	%edi, %r9d
	cmpb	%r10b, %dil
	cmoval	%edi, %r10d
	cmpb	%dl, %dil
	movl	%edx, %r11d
	cmovbw	%di, %r11w
	movl	%edx, %ebx
	cmovaw	%di, %bx
	cmpb	%cl, %bl
	cmovael	%ecx, %ebx
	cmpb	%bl, %r11b
	cmovbel	%ebx, %r11d
	movzwl	%r10w, %r10d
	movzwl	%r11w, %r11d
	subl	%r11d, %r10d
	movzwl	%r9w, %r9d
	subl	%r9d, %r11d
	cmpw	%r11w, %r10w
	cmovgl	%r10d, %r11d
	movl	%r13d, %r9d
	imull	%edi, %r9d
	movl	36(%rsp), %r10d
	imull	%edx, %r10d
	addl	%r9d, %r10d
	movl	32(%rsp), %r9d
	imull	%ecx, %r9d
	addl	%r10d, %r9d
	shrl	$16, %r9d
	subl	%edi, %r9d
	movswl	%r9w, %r10d
	movswl	%r11w, %r11d
	movl	%r11d, %r9d
	shll	$8, %r9d
	addl	%r11d, %r9d
	imull	%r9d, %r10d
	addl	$32896, %r10d
	shrl	$16, %r10d
	addl	%edi, %r10d
	testw	%r10w, %r10w
	jg	.LBB0_37
	xorl	%r10d, %r10d
.LBB0_37:
	movswl	%r10w, %r11d
	cmpl	$255, %r11d
	jl	.LBB0_39
	movl	$255, %r10d
.LBB0_39:
	movb	%r10b, (%r15,%rax,4)
	movl	28(%rsp), %r10d
	imull	%edi, %r10d
	movl	24(%rsp), %r11d
	imull	%edx, %r11d
	addl	%r10d, %r11d
	movl	20(%rsp), %r10d
	imull	%ecx, %r10d
	addl	%r11d, %r10d
	shrl	$16, %r10d
	subl	%edx, %r10d
	movswl	%r10w, %r10d
	imull	%r9d, %r10d
	addl	$32896, %r10d
	shrl	$16, %r10d
	addl	%edx, %r10d
	testw	%r10w, %r10w
	jg	.LBB0_41
	xorl	%r10d, %r10d
.LBB0_41:
	movswl	%r10w, %r11d
	cmpl	$255, %r11d
	jl	.LBB0_43
	movl	$255, %r10d
.LBB0_43:
	movb	%r10b, 1(%r15,%rax,4)
	imull	16(%rsp), %edi
	imull	%esi, %edx
	addl	%edi, %edx
	movl	%r12d, %edi
	imull	%ecx, %edi
	addl	%edx, %edi
	shrl	$16, %edi
	subl	%ecx, %edi
	movswl	%di, %edx
	imull	%edx, %r9d
	addl	$32896, %r9d
	shrl	$16, %r9d
	addl	%ecx, %r9d
	testw	%r9w, %r9w
	jg	.LBB0_45
	xorl	%r9d, %r9d
.LBB0_45:
	movswl	%r9w, %ecx
	cmpl	$255, %ecx
	jl	.LBB0_34
	movl	$255, %r9d
	jmp	.LBB0_34
.LBB0_47:
	cmpq	$16, %rbp
	jae	.LBB0_58
.LBB0_48:
	xorl	%r14d, %r14d
.LBB0_49:
	leaq	(%r14,%r14,2), %rax
	addq	$3, %rax
	cmpq	%rbp, %rax
	jg	.LBB0_79
	leaq	(%r14,%r14,2), %r10
	leaq	1(%rbp), %rcx
	leaq	6(%r10), %r11
	movq	%r11, %rax
	sarq	$63, %rax
	xorl	%ebx, %ebx
	cmpq	%rcx, %r11
	movq	%rax, %rdx
	sbbq	$0, %rdx
	cmovgeq	%rax, %rbx
	cmovgeq	%r11, %rcx
	xorl	%edi, %edi
	cmpq	%rbp, %r11
	setle	%dil
	movq	%rdi, %rdx
	addq	%r11, %rdx
	adcq	$0, %rax
	subq	%rdx, %rcx
	sbbq	%rax, %rbx
	movq	%rcx, %r9
	addq	%rbx, %r9
	adcq	$0, %r9
	movq	%r9, %rax
	movabsq	$-6148914691236517205, %r12
	mulq	%r12
	shrq	%rdx
	leaq	(%rdx,%rdx,2), %rax
	subq	%rax, %r9
	subq	%r9, %rcx
	sbbq	$0, %rbx
	movabsq	$-6148914691236517206, %r9
	imulq	%rcx, %r9
	movq	%rcx, %rax
	mulq	%r12
	addq	%r9, %rdx
	imulq	%r12, %rbx
	addq	%rax, %rdi
	adcq	%rdx, %rbx
	leaq	1(%rdi), %r9
	cmpq	$4, %r9
	jbe	.LBB0_77
	movq	%rax, %rcx
	movl	$3, %edx
	movq	%rdi, %rax
	mulq	%rdx
	seto	%dil
	leaq	(%r8,%r10), %rdx
	leaq	(%r8,%r10), %r12
	addq	$2, %r12
	leaq	(%rax,%rdx), %r13
	addq	$2, %r13
	cmpq	%r12, %r13
	jb	.LBB0_77
	leaq	(%r8,%r10), %r12
	incq	%r12
	leaq	(%rax,%rdx), %r13
	incq	%r13
	cmpq	%r12, %r13
	jb	.LBB0_77
	testq	%rbx, %rbx
	jne	.LBB0_77
	addq	%r11, %rax
	cmpq	%r11, %rax
	jl	.LBB0_77
	testb	%dil, %dil
	jne	.LBB0_77
	cmpq	$33, %r9
	jae	.LBB0_70
	xorl	%eax, %eax
	jmp	.LBB0_74
.LBB0_58:
	xorl	%ebx, %ebx
	movq	616(%rsp), %r12
	subq	$15, %r12
	cmovbq	%rbx, %r12
	movq	88(%rsp), %r13
	subq	$15, %r13
	cmovbq	%rbx, %r13
	vmovdqa	.LCPI0_16(%rip), %xmm1
	xorl	%r14d, %r14d
	.p2align	4
.LBB0_59:
	leaq	(,%r14,4), %rdx
	cmpq	%r12, %rdx
	jae	.LBB0_63
	vmovdqu	(%r15,%rdx), %xmm0
	vpshufb	%xmm1, %xmm0, %xmm0
	cmpq	%r13, %rbx
	jae	.LBB0_64
.LBB0_61:
	vmovdqu	%xmm0, (%r8,%rbx)
.LBB0_62:
	addq	$4, %r14
	leaq	(%r14,%r14,2), %rbx
	leaq	(%r14,%r14,2), %rax
	addq	$16, %rax
	cmpq	%rbp, %rax
	jle	.LBB0_59
	jmp	.LBB0_49
.LBB0_63:
	movq	%r15, %rdi
	movq	%rbp, 48(%rsp)
	movq	616(%rsp), %rsi
	movq	%r8, 128(%rsp)
	vzeroupper
	callq	ouro.sixteen.i8
	vmovdqa	.LCPI0_16(%rip), %xmm1
	movq	48(%rsp), %rbp
	movq	128(%rsp), %r8
	vpshufb	%xmm1, %xmm0, %xmm0
	cmpq	%r13, %rbx
	jb	.LBB0_61
.LBB0_64:
	movq	%r8, %rdi
	movq	88(%rsp), %rsi
	movq	%rbx, %rdx
	movq	%r8, %rbx
	vzeroupper
	callq	ouro.lay.sixteen.i8
	vmovdqa	.LCPI0_16(%rip), %xmm1
	movq	%rbx, %r8
	jmp	.LBB0_62
.LBB0_65:
	leaq	(,%r15,4), %rdx
	movq	%rbx, %rcx
	andq	%rax, %rcx
	addq	%r14, %rdx
	addq	$126, %rdx
	addq	%rdi, %r11
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_66:
	vmovdqu	(%r11), %xmm0
	vpextrb	$0, %xmm0, -126(%rdx,%r10,4)
	vpextrb	$3, %xmm0, -122(%rdx,%r10,4)
	vpextrb	$6, %xmm0, -118(%rdx,%r10,4)
	vpextrb	$9, %xmm0, -114(%rdx,%r10,4)
	vpextrb	$12, %xmm0, -110(%rdx,%r10,4)
	vpextrb	$15, %xmm0, -106(%rdx,%r10,4)
	vmovdqu	16(%r11), %xmm1
	vpextrb	$2, %xmm1, -102(%rdx,%r10,4)
	vpextrb	$5, %xmm1, -98(%rdx,%r10,4)
	vpextrb	$8, %xmm1, -94(%rdx,%r10,4)
	vpextrb	$11, %xmm1, -90(%rdx,%r10,4)
	vpextrb	$14, %xmm1, -86(%rdx,%r10,4)
	vmovdqu	32(%r11), %xmm2
	vpextrb	$1, %xmm2, -82(%rdx,%r10,4)
	vpextrb	$4, %xmm2, -78(%rdx,%r10,4)
	vpextrb	$7, %xmm2, -74(%rdx,%r10,4)
	vpextrb	$10, %xmm2, -70(%rdx,%r10,4)
	vpextrb	$13, %xmm2, -66(%rdx,%r10,4)
	vmovdqu	48(%r11), %xmm3
	vpextrb	$0, %xmm3, -62(%rdx,%r10,4)
	vpextrb	$3, %xmm3, -58(%rdx,%r10,4)
	vpextrb	$6, %xmm3, -54(%rdx,%r10,4)
	vpextrb	$9, %xmm3, -50(%rdx,%r10,4)
	vpextrb	$12, %xmm3, -46(%rdx,%r10,4)
	vpextrb	$15, %xmm3, -42(%rdx,%r10,4)
	vmovdqu	64(%r11), %xmm4
	vpextrb	$2, %xmm4, -38(%rdx,%r10,4)
	vpextrb	$5, %xmm4, -34(%rdx,%r10,4)
	vpextrb	$8, %xmm4, -30(%rdx,%r10,4)
	vpextrb	$11, %xmm4, -26(%rdx,%r10,4)
	vpextrb	$14, %xmm4, -22(%rdx,%r10,4)
	vmovdqu	80(%r11), %xmm5
	vpextrb	$1, %xmm5, -18(%rdx,%r10,4)
	vpextrb	$4, %xmm5, -14(%rdx,%r10,4)
	vpextrb	$7, %xmm5, -10(%rdx,%r10,4)
	vpextrb	$10, %xmm5, -6(%rdx,%r10,4)
	vpextrb	$13, %xmm5, -2(%rdx,%r10,4)
	vpextrb	$1, %xmm0, -125(%rdx,%r10,4)
	vpextrb	$4, %xmm0, -121(%rdx,%r10,4)
	vpextrb	$7, %xmm0, -117(%rdx,%r10,4)
	vpextrb	$10, %xmm0, -113(%rdx,%r10,4)
	vpextrb	$13, %xmm0, -109(%rdx,%r10,4)
	vpextrb	$0, %xmm1, -105(%rdx,%r10,4)
	vpextrb	$3, %xmm1, -101(%rdx,%r10,4)
	vpextrb	$6, %xmm1, -97(%rdx,%r10,4)
	vpextrb	$9, %xmm1, -93(%rdx,%r10,4)
	vpextrb	$12, %xmm1, -89(%rdx,%r10,4)
	vpextrb	$15, %xmm1, -85(%rdx,%r10,4)
	vpextrb	$2, %xmm2, -81(%rdx,%r10,4)
	vpextrb	$5, %xmm2, -77(%rdx,%r10,4)
	vpextrb	$8, %xmm2, -73(%rdx,%r10,4)
	vpextrb	$11, %xmm2, -69(%rdx,%r10,4)
	vpextrb	$14, %xmm2, -65(%rdx,%r10,4)
	vpextrb	$1, %xmm3, -61(%rdx,%r10,4)
	vpextrb	$4, %xmm3, -57(%rdx,%r10,4)
	vpextrb	$7, %xmm3, -53(%rdx,%r10,4)
	vpextrb	$10, %xmm3, -49(%rdx,%r10,4)
	vpextrb	$13, %xmm3, -45(%rdx,%r10,4)
	vpextrb	$0, %xmm4, -41(%rdx,%r10,4)
	vpextrb	$3, %xmm4, -37(%rdx,%r10,4)
	vpextrb	$6, %xmm4, -33(%rdx,%r10,4)
	vpextrb	$9, %xmm4, -29(%rdx,%r10,4)
	vpextrb	$12, %xmm4, -25(%rdx,%r10,4)
	vpextrb	$15, %xmm4, -21(%rdx,%r10,4)
	vpextrb	$2, %xmm5, -17(%rdx,%r10,4)
	vpextrb	$5, %xmm5, -13(%rdx,%r10,4)
	vpextrb	$8, %xmm5, -9(%rdx,%r10,4)
	vpextrb	$11, %xmm5, -5(%rdx,%r10,4)
	vpextrb	$14, %xmm5, -1(%rdx,%r10,4)
	vpextrb	$2, %xmm0, -124(%rdx,%r10,4)
	vpextrb	$5, %xmm0, -120(%rdx,%r10,4)
	vpextrb	$8, %xmm0, -116(%rdx,%r10,4)
	vpextrb	$11, %xmm0, -112(%rdx,%r10,4)
	vpextrb	$14, %xmm0, -108(%rdx,%r10,4)
	vpextrb	$1, %xmm1, -104(%rdx,%r10,4)
	vpextrb	$4, %xmm1, -100(%rdx,%r10,4)
	vpextrb	$7, %xmm1, -96(%rdx,%r10,4)
	vpextrb	$10, %xmm1, -92(%rdx,%r10,4)
	vpextrb	$13, %xmm1, -88(%rdx,%r10,4)
	vpextrb	$0, %xmm2, -84(%rdx,%r10,4)
	vpextrb	$3, %xmm2, -80(%rdx,%r10,4)
	vpextrb	$6, %xmm2, -76(%rdx,%r10,4)
	vpextrb	$9, %xmm2, -72(%rdx,%r10,4)
	vpextrb	$12, %xmm2, -68(%rdx,%r10,4)
	vpextrb	$15, %xmm2, -64(%rdx,%r10,4)
	vpextrb	$2, %xmm3, -60(%rdx,%r10,4)
	vpextrb	$5, %xmm3, -56(%rdx,%r10,4)
	vpextrb	$8, %xmm3, -52(%rdx,%r10,4)
	vpextrb	$11, %xmm3, -48(%rdx,%r10,4)
	vpextrb	$14, %xmm3, -44(%rdx,%r10,4)
	vpextrb	$1, %xmm4, -40(%rdx,%r10,4)
	vpextrb	$4, %xmm4, -36(%rdx,%r10,4)
	vpextrb	$7, %xmm4, -32(%rdx,%r10,4)
	vpextrb	$10, %xmm4, -28(%rdx,%r10,4)
	vpextrb	$13, %xmm4, -24(%rdx,%r10,4)
	vpextrb	$0, %xmm5, -20(%rdx,%r10,4)
	vpextrb	$3, %xmm5, -16(%rdx,%r10,4)
	vpextrb	$6, %xmm5, -12(%rdx,%r10,4)
	vpextrb	$9, %xmm5, -8(%rdx,%r10,4)
	vpextrb	$12, %xmm5, -4(%rdx,%r10,4)
	vpextrb	$15, %xmm5, (%rdx,%r10,4)
	addq	$32, %r10
	addq	$96, %r11
	cmpq	%r10, %rcx
	jne	.LBB0_66
	cmpq	%rcx, %rbx
	je	.LBB0_7
	testb	$16, %bl
	jne	.LBB0_24
	addq	%rcx, %r15
	leaq	(%r15,%r15,2), %r11
	movq	%r15, %rdx
	jmp	.LBB0_5
.LBB0_70:
	movl	%r9d, %eax
	andl	$31, %eax
	movl	$32, %edi
	cmovneq	%rax, %rdi
	movq	%r9, %rax
	subq	%rdi, %rax
	leaq	(%r15,%r14,4), %r10
	xorl	%ebx, %ebx
	vmovdqa	.LCPI0_17(%rip), %xmm0
	vmovdqa	.LCPI0_18(%rip), %ymm1
	vmovdqa	.LCPI0_19(%rip), %ymm2
	vmovq	.LCPI0_30(%rip), %xmm3
	vmovdqa	.LCPI0_21(%rip), %ymm4
	vmovdqa	.LCPI0_22(%rip), %xmm5
	vmovdqa	.LCPI0_23(%rip), %ymm6
	vmovdqa	.LCPI0_24(%rip), %ymm7
	vbroadcasti128	.LCPI0_25(%rip), %ymm8
	.p2align	4
.LBB0_71:
	vmovdqu	96(%r10,%rbx,4), %ymm9
	vmovdqu	(%r10,%rbx,4), %ymm10
	vmovdqu	32(%r10,%rbx,4), %ymm11
	vpshufb	%ymm6, %ymm11, %ymm11
	vpermd	%ymm11, %ymm5, %ymm11
	vmovdqu	64(%r10,%rbx,4), %ymm12
	vpshufb	%ymm7, %ymm12, %ymm12
	vpermd	%ymm12, %ymm8, %ymm12
	vpblendd	$240, %ymm12, %ymm11, %ymm11
	vmovdqu	32(%r10,%rbx,4), %xmm12
	vpshufb	%xmm0, %xmm12, %xmm12
	vinserti128	$1, %xmm12, %ymm0, %ymm12
	vpshufb	%ymm1, %ymm10, %ymm10
	vpermd	%ymm10, %ymm2, %ymm10
	vpblendd	$192, %ymm12, %ymm10, %ymm10
	vmovdqu	80(%r10,%rbx,4), %xmm12
	vpshufb	%xmm3, %xmm12, %xmm12
	vpshufb	%ymm1, %ymm9, %ymm9
	vpermd	%ymm9, %ymm4, %ymm9
	vpblendd	$3, %ymm12, %ymm9, %ymm9
	vmovdqu	%ymm11, 32(%rdx)
	vmovdqu	%ymm9, 64(%rdx)
	vmovdqu	%ymm10, (%rdx)
	addq	$32, %rbx
	addq	$96, %rdx
	cmpq	%rbx, %rax
	jne	.LBB0_71
	cmpl	$5, %edi
	jae	.LBB0_74
	addq	%rax, %r14
	leaq	(%r14,%r14,2), %r10
	jmp	.LBB0_77
.LBB0_74:
	xorl	%edx, %edx
	cmpq	%rbp, %r11
	setle	%dl
	movl	%r9d, %edi
	andl	$3, %edi
	movl	$4, %ebx
	cmovneq	%rdi, %rbx
	subq	%rbx, %r9
	addq	%r14, %r9
	leaq	(%r9,%r9,2), %r10
	addq	%rax, %r14
	leaq	(%r15,%r14,4), %rdi
	leaq	(%r14,%r14,2), %r11
	addq	%r8, %r11
	addq	%rcx, %rdx
	subq	%rbx, %rdx
	subq	%rax, %rdx
	incq	%rdx
	xorl	%eax, %eax
	vmovdqa	.LCPI0_26(%rip), %xmm0
	.p2align	4
.LBB0_75:
	vmovdqu	(%rdi,%rax,4), %xmm1
	vpshufb	%xmm0, %xmm1, %xmm1
	vpextrd	$2, %xmm1, 8(%r11)
	vmovq	%xmm1, (%r11)
	addq	$4, %rax
	addq	$12, %r11
	cmpq	%rax, %rdx
	jne	.LBB0_75
	movq	%r9, %r14
.LBB0_77:
	leaq	(%r14,%r14,2), %rax
	addq	$3, %rax
	leaq	(%r15,%r14,4), %rcx
	addq	$2, %rcx
	.p2align	4
.LBB0_78:
	movzbl	-2(%rcx), %edx
	movb	%dl, (%r8,%r10)
	movzbl	-1(%rcx), %edx
	movb	%dl, 1(%r8,%r10)
	movzbl	(%rcx), %edx
	movb	%dl, 2(%r8,%r10)
	incq	%r14
	leaq	(%r14,%r14,2), %r10
	addq	$3, %rax
	addq	$4, %rcx
	cmpq	%rbp, %rax
	jle	.LBB0_78
.LBB0_79:
	addq	$536, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_huesat3_avx2, .Lfunc_end0-ouro_huesat3_avx2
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
