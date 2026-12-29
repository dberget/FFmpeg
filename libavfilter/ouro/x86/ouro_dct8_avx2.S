/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	0x3e8d42af
.LCPI0_1:
	.long	0x3fb18a86
.LCPI0_2:
	.long	0x3f49234e
.LCPI0_3:
	.long	0x3f968317
.LCPI0_4:
	.long	0x3eb504f3
.LCPI0_5:
	.long	0x3e43ef15
.LCPI0_6:
	.long	0x3eec835e
.LCPI0_7:
	.long	0x3f3504f3
.LCPI0_8:
	.long	0x7fffffff
.LCPI0_9:
	.long	0x3fb504f3
.LCPI0_10:
	.long	0x3f0a8bd4
.LCPI0_11:
	.long	0x3fa73d75
.LCPI0_12:
	.long	0x3f000000
.LCPI0_13:
	.long	0x3e800000
	.text
	.globl	ouro_dct8_avx2
	.p2align	4
	.type	ouro_dct8_avx2,@function
ouro_dct8_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$424, %rsp
	movl	$3758096384, %ecx
	movslq	(%rdx), %rax
	movq	%rax, 8(%rsp)
	shlq	$26, %rax
	addq	%rcx, %rax
	addq	$469762048, %rax
	sarq	$32, %rax
	movq	%rax, 216(%rsp)
	testq	%rax, %rax
	jle	.LBB0_28
	movq	496(%rsp), %r9
	movq	480(%rsp), %r10
	movq	8(%rsp), %rax
	shlq	$29, %rax
	addq	%rcx, %rax
	sarq	$29, %rax
	movslq	8(%rdx), %rbp
	movl	4(%rdx), %ecx
	leal	(,%rcx,8), %r11d
	andl	$56, %r11d
	leal	8(,%rcx,8), %ebx
	leal	16(,%rcx,8), %r14d
	leal	24(,%rcx,8), %r15d
	xorl	$32, %r11d
	leal	40(,%rcx,8), %r12d
	leal	48(,%rcx,8), %r13d
	leal	56(,%rcx,8), %esi
	vmovss	12(%rdx), %xmm0
	vbroadcastss	%xmm0, %ymm0
	vmovups	%ymm0, 384(%rsp)
	leaq	14336(%r10), %rdx
	movq	%rdx, 200(%rsp)
	shrq	$3, %rax
	imulq	%rax, %r11
	shlq	$5, %r11
	addq	%rdi, %r11
	movq	%r11, 72(%rsp)
	shrl	$3, %r15d
	andl	$7, %r15d
	imulq	%rax, %r15
	shrl	$3, %r12d
	andl	$7, %r12d
	imulq	%rax, %r12
	shrl	$3, %r14d
	andl	$7, %r14d
	imulq	%rax, %r14
	shrl	$3, %r13d
	andl	$7, %r13d
	imulq	%rax, %r13
	shrl	$3, %ebx
	andl	$7, %ebx
	imulq	%rax, %rbx
	shrl	$3, %esi
	andl	$7, %esi
	imulq	%rax, %rsi
	andl	$7, %ecx
	imulq	%rax, %rcx
	shlq	$5, %rax
	movq	%rax, 248(%rsp)
	shlq	$8, %r15
	addq	%rdi, %r15
	movq	%r15, 48(%rsp)
	shlq	$8, %r12
	addq	%rdi, %r12
	movq	%r12, 40(%rsp)
	shlq	$8, %r14
	addq	%rdi, %r14
	movq	%r14, 56(%rsp)
	shlq	$8, %r13
	addq	%rdi, %r13
	movq	%r13, 32(%rsp)
	shlq	$8, %rbx
	addq	%rdi, %rbx
	movq	%rbx, 64(%rsp)
	shlq	$8, %rsi
	addq	%rdi, %rsi
	movq	%rsi, 24(%rsp)
	shlq	$8, %rcx
	addq	%rdi, %rcx
	movq	%rcx, 80(%rsp)
	leaq	1792(%r9), %rax
	movq	%rax, 192(%rsp)
	leaq	1024(%r9), %rax
	movq	%rax, 184(%rsp)
	addq	$28, %r8
	addq	$16128, %r9
	movq	%r9, 208(%rsp)
	vmovss	.LCPI0_4(%rip), %xmm13
	vbroadcastss	.LCPI0_8(%rip), %ymm0
	vmovups	%ymm0, 352(%rsp)
	vbroadcastss	.LCPI0_4(%rip), %ymm0
	leaq	1792(%r10), %rax
	movq	%rax, 176(%rsp)
	leaq	1024(%r10), %rax
	movq	%rax, 168(%rsp)
	leaq	(,%rbp,4), %r13
	movq	8(%rsp), %r14
	xorl	%ecx, %ecx
	jmp	.LBB0_2
	.p2align	4
.LBB0_27:
	movq	232(%rsp), %rcx
	incq	%rcx
	addq	$-64, %r14
	addq	$256, 72(%rsp)
	addq	$256, 48(%rsp)
	addq	$256, 40(%rsp)
	addq	$256, 56(%rsp)
	addq	$256, 32(%rsp)
	addq	$256, 64(%rsp)
	addq	$256, 24(%rsp)
	addq	$256, 80(%rsp)
	addq	$256, %r8
	cmpq	216(%rsp), %rcx
	vbroadcastss	.LCPI0_4(%rip), %ymm0
	je	.LBB0_28
.LBB0_2:
	movq	%r8, 240(%rsp)
	cmpq	$64, %r14
	movl	$64, %edx
	cmovlq	%r14, %rdx
	addq	$7, %rdx
	andq	$-8, %rdx
	cmpq	$2, %rdx
	movl	$1, %eax
	cmovlq	%rax, %rdx
	movq	%rdx, 16(%rsp)
	movl	%edx, %r15d
	andl	$248, %r15d
	movq	%rcx, 232(%rsp)
	movq	%rcx, %rax
	shlq	$6, %rax
	movq	8(%rsp), %rcx
	subq	%rax, %rcx
	cmpq	$64, %rcx
	movl	$64, %eax
	cmovgeq	%rax, %rcx
	movq	%rcx, 224(%rsp)
	shlq	$29, %rcx
	movl	$3758096384, %eax
	addq	%rax, %rcx
	sarq	$29, %rcx
	movq	%rcx, 88(%rsp)
	cmpq	$8, %rcx
	jl	.LBB0_9
	movq	480(%rsp), %rax
	movq	%rax, 96(%rsp)
	movq	80(%rsp), %rcx
	movq	24(%rsp), %rdx
	movq	64(%rsp), %rsi
	movq	32(%rsp), %rdi
	movq	56(%rsp), %r8
	movq	40(%rsp), %r9
	movq	48(%rsp), %r10
	movq	72(%rsp), %r11
	movq	200(%rsp), %rbx
	xorl	%r12d, %r12d
	movq	%r14, 264(%rsp)
	movq	%r15, 256(%rsp)
	jmp	.LBB0_4
	.p2align	4
.LBB0_8:
	movq	272(%rsp), %r12
	incq	%r12
	addq	$256, %rbx
	movq	248(%rsp), %rax
	movq	104(%rsp), %r11
	addq	%rax, %r11
	movq	112(%rsp), %r10
	addq	%rax, %r10
	movq	120(%rsp), %r9
	addq	%rax, %r9
	movq	128(%rsp), %r8
	addq	%rax, %r8
	movq	136(%rsp), %rdi
	addq	%rax, %rdi
	movq	144(%rsp), %rsi
	addq	%rax, %rsi
	movq	152(%rsp), %rdx
	addq	%rax, %rdx
	movq	160(%rsp), %rcx
	addq	%rax, %rcx
	addq	$256, 96(%rsp)
	cmpq	$8, %r12
	vmovaps	%xmm14, %xmm13
	vbroadcastss	.LCPI0_4(%rip), %ymm0
	movq	264(%rsp), %r14
	movq	256(%rsp), %r15
	je	.LBB0_9
.LBB0_4:
	testq	%r14, %r14
	movq	%rcx, 160(%rsp)
	movq	%rdx, 152(%rsp)
	movq	%rsi, 144(%rsp)
	movq	%rdi, 136(%rsp)
	movq	%r8, 128(%rsp)
	movq	%r9, 120(%rsp)
	movq	%r10, 112(%rsp)
	movq	%r11, 104(%rsp)
	movq	%r12, 272(%rsp)
	jle	.LBB0_5
	xorl	%eax, %eax
	vmovaps	%ymm0, %ymm14
	vmovups	352(%rsp), %ymm15
	.p2align	4
.LBB0_16:
	vmovups	(%rcx,%rax,4), %ymm0
	vmovups	(%rdx,%rax,4), %ymm1
	vaddps	%ymm1, %ymm0, %ymm2
	vmovups	(%rsi,%rax,4), %ymm3
	vmovups	(%rdi,%rax,4), %ymm4
	vaddps	%ymm4, %ymm3, %ymm5
	vmovups	(%r8,%rax,4), %ymm6
	vmovups	(%r9,%rax,4), %ymm7
	vaddps	%ymm7, %ymm6, %ymm8
	vmovups	(%r10,%rax,4), %ymm9
	vmovups	(%r11,%rax,4), %ymm10
	vsubps	%ymm1, %ymm0, %ymm1
	vaddps	%ymm10, %ymm9, %ymm0
	vsubps	%ymm4, %ymm3, %ymm3
	vsubps	%ymm7, %ymm6, %ymm4
	vsubps	%ymm10, %ymm9, %ymm6
	vaddps	%ymm0, %ymm2, %ymm7
	vaddps	%ymm5, %ymm8, %ymm9
	vsubps	%ymm0, %ymm2, %ymm0
	vsubps	%ymm8, %ymm5, %ymm2
	vbroadcastss	.LCPI0_0(%rip), %ymm5
	vmulps	%ymm5, %ymm6, %ymm5
	vbroadcastss	.LCPI0_1(%rip), %ymm12
	vmulps	%ymm1, %ymm12, %ymm8
	vaddps	%ymm5, %ymm8, %ymm5
	vbroadcastss	.LCPI0_2(%rip), %ymm11
	vmulps	%ymm4, %ymm11, %ymm8
	vbroadcastss	.LCPI0_3(%rip), %ymm13
	vmulps	%ymm3, %ymm13, %ymm10
	vaddps	%ymm8, %ymm10, %ymm8
	vmulps	%ymm4, %ymm13, %ymm4
	vmulps	%ymm3, %ymm11, %ymm3
	vsubps	%ymm3, %ymm4, %ymm3
	vmulps	%ymm6, %ymm12, %ymm4
	vbroadcastss	.LCPI0_0(%rip), %ymm6
	vmulps	%ymm6, %ymm1, %ymm1
	vsubps	%ymm4, %ymm1, %ymm1
	vsubps	%ymm8, %ymm5, %ymm4
	vmulps	%ymm4, %ymm14, %ymm4
	vsubps	%ymm1, %ymm3, %ymm6
	vmulps	%ymm6, %ymm14, %ymm6
	vaddps	%ymm5, %ymm8, %ymm5
	vbroadcastss	.LCPI0_5(%rip), %ymm13
	vmulps	%ymm2, %ymm13, %ymm8
	vbroadcastss	.LCPI0_6(%rip), %ymm11
	vmulps	%ymm0, %ymm11, %ymm10
	vaddps	%ymm10, %ymm8, %ymm8
	vaddps	%ymm7, %ymm9, %ymm10
	vsubps	%ymm9, %ymm7, %ymm7
	vsubps	%ymm6, %ymm4, %ymm9
	vaddps	%ymm6, %ymm4, %ymm4
	vmulps	%ymm2, %ymm11, %ymm2
	vmulps	%ymm0, %ymm13, %ymm0
	vsubps	%ymm2, %ymm0, %ymm0
	vmulps	%ymm14, %ymm10, %ymm2
	vaddps	%ymm1, %ymm3, %ymm1
	vandps	%ymm2, %ymm15, %ymm3
	vmovdqu	384(%rsp), %ymm6
	vpcmpgtd	%ymm3, %ymm6, %ymm3
	vpandn	%ymm2, %ymm3, %ymm2
	vmulps	%ymm5, %ymm14, %ymm3
	vmovdqu	%ymm2, -14336(%rbx,%rax,4)
	vandps	%ymm3, %ymm15, %ymm2
	vpcmpgtd	%ymm2, %ymm6, %ymm2
	vpandn	%ymm3, %ymm2, %ymm2
	vmovdqu	%ymm2, -12288(%rbx,%rax,4)
	vandps	%ymm15, %ymm8, %ymm2
	vpcmpgtd	%ymm2, %ymm6, %ymm2
	vpandn	%ymm8, %ymm2, %ymm2
	vbroadcastss	.LCPI0_7(%rip), %ymm5
	vmulps	%ymm5, %ymm9, %ymm3
	vmovdqu	%ymm2, -10240(%rbx,%rax,4)
	vandps	%ymm3, %ymm15, %ymm2
	vpcmpgtd	%ymm2, %ymm6, %ymm2
	vpandn	%ymm3, %ymm2, %ymm2
	vmulps	%ymm7, %ymm14, %ymm3
	vmovdqu	%ymm2, -8192(%rbx,%rax,4)
	vandps	%ymm3, %ymm15, %ymm2
	vpcmpgtd	%ymm2, %ymm6, %ymm2
	vpandn	%ymm3, %ymm2, %ymm2
	vmulps	%ymm5, %ymm4, %ymm3
	vmovdqu	%ymm2, -6144(%rbx,%rax,4)
	vandps	%ymm3, %ymm15, %ymm2
	vpcmpgtd	%ymm2, %ymm6, %ymm2
	vpandn	%ymm3, %ymm2, %ymm2
	vmovdqu	%ymm2, -4096(%rbx,%rax,4)
	vandps	%ymm0, %ymm15, %ymm2
	vpcmpgtd	%ymm2, %ymm6, %ymm2
	vpandn	%ymm0, %ymm2, %ymm0
	vmulps	%ymm1, %ymm14, %ymm1
	vmovdqu	%ymm0, -2048(%rbx,%rax,4)
	vandps	%ymm1, %ymm15, %ymm0
	vpcmpgtd	%ymm0, %ymm6, %ymm0
	vpandn	%ymm1, %ymm0, %ymm0
	vmovdqu	%ymm0, (%rbx,%rax,4)
	addq	$8, %rax
	cmpq	%rax, %r15
	jne	.LBB0_16
	movq	%r15, %rax
	cmpq	%r15, 16(%rsp)
	vmovss	.LCPI0_4(%rip), %xmm14
	movl	$0, %r14d
	je	.LBB0_8
	jmp	.LBB0_6
	.p2align	4
.LBB0_5:
	xorl	%eax, %eax
	vmovaps	%xmm13, %xmm14
	xorl	%r14d, %r14d
.LBB0_6:
	movq	16(%rsp), %rdx
	movq	%rax, %rcx
	subq	%rax, %rdx
	movq	%rdx, 336(%rsp)
	shll	$2, %ecx
	movq	160(%rsp), %rax
	addq	%rcx, %rax
	movq	%rax, 328(%rsp)
	movq	152(%rsp), %rax
	leaq	(%rax,%rcx), %rax
	movq	%rax, 320(%rsp)
	movq	144(%rsp), %rax
	leaq	(%rax,%rcx), %rax
	movq	%rax, 312(%rsp)
	movq	136(%rsp), %rax
	leaq	(%rax,%rcx), %rax
	movq	%rax, 304(%rsp)
	movq	128(%rsp), %rax
	leaq	(%rax,%rcx), %rax
	movq	%rax, 296(%rsp)
	movq	120(%rsp), %rax
	addq	%rcx, %rax
	movq	%rax, 288(%rsp)
	movq	112(%rsp), %rax
	addq	%rcx, %rax
	movq	%rax, 280(%rsp)
	movq	96(%rsp), %rax
	leaq	(%rax,%rcx), %r9
	addq	104(%rsp), %rcx
	movq	%rcx, 344(%rsp)
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_7:
	movq	328(%rsp), %rax
	vmovss	(%rax,%r10,4), %xmm0
	movq	320(%rsp), %rax
	vmovss	(%rax,%r10,4), %xmm1
	vaddss	%xmm1, %xmm0, %xmm2
	movq	312(%rsp), %rax
	vmovss	(%rax,%r10,4), %xmm3
	movq	304(%rsp), %rax
	vmovss	(%rax,%r10,4), %xmm4
	vaddss	%xmm4, %xmm3, %xmm5
	movq	296(%rsp), %rax
	vmovss	(%rax,%r10,4), %xmm6
	movq	288(%rsp), %rax
	vmovss	(%rax,%r10,4), %xmm7
	vaddss	%xmm7, %xmm6, %xmm8
	movq	280(%rsp), %rax
	vmovss	(%rax,%r10,4), %xmm9
	movq	344(%rsp), %rax
	vmovss	(%rax,%r10,4), %xmm10
	vsubss	%xmm1, %xmm0, %xmm11
	vaddss	%xmm10, %xmm9, %xmm0
	vsubss	%xmm4, %xmm3, %xmm3
	vsubss	%xmm7, %xmm6, %xmm6
	vsubss	%xmm10, %xmm9, %xmm7
	vaddss	%xmm0, %xmm2, %xmm4
	vaddss	%xmm5, %xmm8, %xmm9
	vsubss	%xmm0, %xmm2, %xmm0
	vsubss	%xmm8, %xmm5, %xmm1
	vmovss	.LCPI0_0(%rip), %xmm10
	vmulss	%xmm7, %xmm10, %xmm2
	vmovss	.LCPI0_1(%rip), %xmm15
	vmulss	%xmm15, %xmm11, %xmm5
	vaddss	%xmm2, %xmm5, %xmm2
	vmovss	.LCPI0_2(%rip), %xmm12
	vmulss	%xmm6, %xmm12, %xmm5
	vmovss	.LCPI0_3(%rip), %xmm13
	vmulss	%xmm3, %xmm13, %xmm8
	vaddss	%xmm5, %xmm8, %xmm5
	vmulss	%xmm6, %xmm13, %xmm6
	vmulss	%xmm3, %xmm12, %xmm3
	vsubss	%xmm3, %xmm6, %xmm6
	vmulss	%xmm7, %xmm15, %xmm3
	vmovss	.LCPI0_6(%rip), %xmm15
	vmovss	.LCPI0_5(%rip), %xmm12
	vmulss	%xmm10, %xmm11, %xmm7
	vsubss	%xmm3, %xmm7, %xmm7
	vsubss	%xmm5, %xmm2, %xmm3
	vmulss	%xmm3, %xmm14, %xmm8
	vsubss	%xmm7, %xmm6, %xmm3
	vmulss	%xmm3, %xmm14, %xmm10
	vaddss	%xmm2, %xmm5, %xmm2
	vmulss	%xmm1, %xmm12, %xmm3
	vmulss	%xmm0, %xmm15, %xmm5
	vaddss	%xmm5, %xmm3, %xmm5
	vaddss	%xmm4, %xmm9, %xmm3
	vsubss	%xmm9, %xmm4, %xmm4
	vsubss	%xmm10, %xmm8, %xmm9
	vaddss	%xmm10, %xmm8, %xmm8
	vmulss	%xmm1, %xmm15, %xmm1
	vmovups	352(%rsp), %ymm15
	vmulss	%xmm0, %xmm12, %xmm0
	vsubss	%xmm1, %xmm0, %xmm0
	vaddss	%xmm7, %xmm6, %xmm1
	vmovss	.LCPI0_7(%rip), %xmm7
	vmulss	%xmm7, %xmm8, %xmm6
	vmovd	%xmm6, %eax
	vmulss	%xmm1, %xmm14, %xmm1
	vmovd	%xmm1, %r11d
	vinsertps	$16, %xmm0, %xmm1, %xmm1
	vinsertps	$32, %xmm6, %xmm1, %xmm1
	vmulss	%xmm4, %xmm14, %xmm4
	vmovd	%xmm4, %r12d
	vinsertps	$48, %xmm4, %xmm1, %xmm1
	vmulss	%xmm7, %xmm9, %xmm4
	vmovd	%xmm4, %ecx
	vmovd	%xmm5, %edi
	vinsertps	$16, %xmm5, %xmm4, %xmm4
	vmulss	%xmm2, %xmm14, %xmm2
	vmovd	%xmm2, %r15d
	vinsertps	$32, %xmm2, %xmm4, %xmm2
	vmulss	%xmm3, %xmm14, %xmm3
	vmovd	%xmm3, %r8d
	vinsertps	$48, %xmm3, %xmm2, %xmm2
	vinsertf128	$1, %xmm2, %ymm1, %ymm1
	vandps	%ymm1, %ymm15, %ymm1
	vmovdqu	384(%rsp), %ymm2
	vpcmpgtd	%ymm1, %ymm2, %ymm1
	vmovmskps	%ymm1, %edx
	testb	$-128, %dl
	cmovnel	%r14d, %r8d
	vmovd	%xmm0, %esi
	testb	$64, %dl
	cmovnel	%r14d, %r15d
	movl	%r8d, (%r9,%r10,4)
	testb	$32, %dl
	cmovnel	%r14d, %edi
	movl	%r15d, 2048(%r9,%r10,4)
	testb	$16, %dl
	cmovnel	%r14d, %ecx
	movl	%edi, 4096(%r9,%r10,4)
	testb	$8, %dl
	cmovnel	%r14d, %r12d
	movl	%ecx, 6144(%r9,%r10,4)
	testb	$4, %dl
	cmovnel	%r14d, %eax
	movl	%r12d, 8192(%r9,%r10,4)
	testb	$2, %dl
	cmovnel	%r14d, %esi
	movl	%eax, 10240(%r9,%r10,4)
	testb	$1, %dl
	cmovnel	%r14d, %r11d
	movl	%esi, 12288(%r9,%r10,4)
	movl	%r11d, 14336(%r9,%r10,4)
	incq	%r10
	cmpq	%r10, 336(%rsp)
	jne	.LBB0_7
	jmp	.LBB0_8
	.p2align	4
.LBB0_9:
	movq	88(%rsp), %rax
	andq	$-8, %rax
	movq	224(%rsp), %r12
	cmpq	%rax, %r12
	jge	.LBB0_11
	leaq	28(,%r12,4), %rdx
	shlq	$2, %r12
	andq	$-32, %rdx
	subq	%r12, %rdx
	movq	480(%rsp), %rbx
	leaq	(%rbx,%r12), %rdi
	xorl	%esi, %esi
	movq	%rdx, %rbx
	vzeroupper
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$256, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$512, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$768, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$1024, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$1280, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$1536, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$1792, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$2048, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$2304, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$2560, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$2816, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$3072, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$3328, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$3584, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$3840, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$4096, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$4352, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$4608, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$4864, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$5120, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$5376, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$5632, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$5888, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$6144, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$6400, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$6656, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$6912, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$7168, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$7424, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$7680, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$7936, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$8192, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$8448, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$8704, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$8960, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$9216, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$9472, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$9728, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$9984, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$10240, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$10496, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$10752, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$11008, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$11264, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$11520, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$11776, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$12032, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$12288, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$12544, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$12800, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$13056, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$13312, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$13568, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$13824, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$14080, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$14336, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$14592, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$14848, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$15104, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$15360, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$15616, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$15872, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	480(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$16128, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	vmovss	.LCPI0_4(%rip), %xmm13
.LBB0_11:
	cmpq	$8, 88(%rsp)
	movq	240(%rsp), %r8
	movq	16(%rsp), %r10
	jl	.LBB0_27
	movq	184(%rsp), %rax
	movq	168(%rsp), %rcx
	movq	176(%rsp), %rdx
	movq	192(%rsp), %rsi
	xorl	%edi, %edi
	vmovss	.LCPI0_11(%rip), %xmm15
	jmp	.LBB0_13
	.p2align	4
.LBB0_22:
	incq	%rdi
	addq	$2048, %rsi
	addq	$2048, %rdx
	addq	$2048, %rcx
	addq	$2048, %rax
	cmpq	$8, %rdi
	je	.LBB0_23
.LBB0_13:
	xorl	%r9d, %r9d
	testq	%r14, %r14
	jle	.LBB0_14
	vbroadcastss	.LCPI0_4(%rip), %ymm10
	vbroadcastss	.LCPI0_10(%rip), %ymm9
	.p2align	4
.LBB0_19:
	vmovups	(%rdx,%r9,4), %ymm0
	vbroadcastss	.LCPI0_0(%rip), %ymm11
	vmulps	%ymm0, %ymm11, %ymm1
	vmovups	-1536(%rdx,%r9,4), %ymm2
	vmovups	-1280(%rdx,%r9,4), %ymm3
	vmovups	-1024(%rdx,%r9,4), %ymm4
	vbroadcastss	.LCPI0_1(%rip), %ymm13
	vmulps	%ymm2, %ymm13, %ymm5
	vaddps	%ymm1, %ymm5, %ymm1
	vmovups	-256(%rdx,%r9,4), %ymm5
	vmulps	%ymm5, %ymm9, %ymm6
	vbroadcastss	.LCPI0_11(%rip), %ymm12
	vmulps	%ymm3, %ymm12, %ymm7
	vaddps	%ymm6, %ymm7, %ymm6
	vmovups	-512(%rdx,%r9,4), %ymm7
	vbroadcastss	.LCPI0_2(%rip), %ymm14
	vmulps	%ymm7, %ymm14, %ymm8
	vbroadcastss	.LCPI0_3(%rip), %ymm15
	vmulps	%ymm4, %ymm15, %ymm9
	vaddps	%ymm8, %ymm9, %ymm8
	vbroadcastss	.LCPI0_10(%rip), %ymm9
	vmulps	%ymm7, %ymm15, %ymm7
	vmulps	%ymm4, %ymm14, %ymm4
	vsubps	%ymm4, %ymm7, %ymm4
	vbroadcastss	.LCPI0_9(%rip), %ymm14
	vmulps	-1792(%rdx,%r9,4), %ymm14, %ymm7
	vmulps	%ymm5, %ymm12, %ymm5
	vmulps	%ymm3, %ymm9, %ymm3
	vsubps	%ymm5, %ymm3, %ymm3
	vmulps	-768(%rdx,%r9,4), %ymm14, %ymm5
	vmulps	%ymm0, %ymm13, %ymm0
	vmulps	%ymm2, %ymm11, %ymm2
	vsubps	%ymm2, %ymm0, %ymm0
	vaddps	%ymm5, %ymm7, %ymm2
	vsubps	%ymm5, %ymm7, %ymm5
	vaddps	%ymm1, %ymm8, %ymm7
	vmulps	%ymm6, %ymm14, %ymm6
	vsubps	%ymm8, %ymm1, %ymm1
	vaddps	%ymm1, %ymm5, %ymm8
	vsubps	%ymm1, %ymm5, %ymm1
	vmulps	%ymm3, %ymm14, %ymm3
	vaddps	%ymm4, %ymm0, %ymm5
	vsubps	%ymm0, %ymm4, %ymm0
	vaddps	%ymm5, %ymm3, %ymm4
	vsubps	%ymm5, %ymm3, %ymm3
	vsubps	%ymm6, %ymm2, %ymm5
	vmulps	%ymm10, %ymm8, %ymm8
	vmulps	%ymm3, %ymm10, %ymm3
	vaddps	%ymm2, %ymm6, %ymm2
	vbroadcastss	.LCPI0_13(%rip), %ymm6
	vmulps	%ymm6, %ymm2, %ymm2
	vmulps	%ymm7, %ymm10, %ymm6
	vaddps	%ymm2, %ymm6, %ymm7
	vmovups	%ymm7, -1792(%rsi,%r9,4)
	vaddps	%ymm3, %ymm8, %ymm7
	vbroadcastss	.LCPI0_7(%rip), %ymm11
	vmulps	%ymm7, %ymm11, %ymm7
	vmovups	%ymm7, -1536(%rsi,%r9,4)
	vsubps	%ymm3, %ymm8, %ymm3
	vmulps	%ymm5, %ymm10, %ymm5
	vbroadcastss	.LCPI0_12(%rip), %ymm7
	vmulps	%ymm7, %ymm0, %ymm0
	vmulps	%ymm3, %ymm11, %ymm3
	vmovups	%ymm3, -1280(%rsi,%r9,4)
	vaddps	%ymm5, %ymm0, %ymm3
	vmulps	%ymm3, %ymm11, %ymm3
	vmovups	%ymm3, -1024(%rsi,%r9,4)
	vsubps	%ymm0, %ymm5, %ymm0
	vmulps	%ymm1, %ymm10, %ymm1
	vmulps	%ymm4, %ymm10, %ymm3
	vmulps	%ymm0, %ymm11, %ymm0
	vmovups	%ymm0, -768(%rsi,%r9,4)
	vsubps	%ymm3, %ymm1, %ymm0
	vmulps	%ymm0, %ymm11, %ymm0
	vmovups	%ymm0, -512(%rsi,%r9,4)
	vaddps	%ymm3, %ymm1, %ymm0
	vmulps	%ymm0, %ymm11, %ymm0
	vmovups	%ymm0, -256(%rsi,%r9,4)
	vsubps	%ymm6, %ymm2, %ymm0
	vmovups	%ymm0, (%rsi,%r9,4)
	addq	$8, %r9
	cmpq	%r9, %r15
	jne	.LBB0_19
	movq	%r15, %r9
	cmpq	%r15, %r10
	vmovss	.LCPI0_9(%rip), %xmm14
	vmovss	.LCPI0_11(%rip), %xmm15
	vmovss	.LCPI0_13(%rip), %xmm13
	vmovss	.LCPI0_3(%rip), %xmm10
	jne	.LBB0_21
	jmp	.LBB0_22
	.p2align	4
.LBB0_14:
	vmovss	.LCPI0_13(%rip), %xmm13
	vmovss	.LCPI0_3(%rip), %xmm10
	.p2align	4
.LBB0_21:
	vmovss	768(%rcx,%r9,4), %xmm0
	vmovss	.LCPI0_0(%rip), %xmm11
	vmulss	%xmm0, %xmm11, %xmm1
	vmovss	-768(%rcx,%r9,4), %xmm2
	vmovss	-512(%rcx,%r9,4), %xmm3
	vmovss	.LCPI0_1(%rip), %xmm12
	vmulss	%xmm2, %xmm12, %xmm4
	vaddss	%xmm1, %xmm4, %xmm1
	vmovss	512(%rcx,%r9,4), %xmm4
	vmulss	.LCPI0_10(%rip), %xmm4, %xmm5
	vmulss	%xmm3, %xmm15, %xmm6
	vaddss	%xmm5, %xmm6, %xmm5
	vmovss	-256(%rcx,%r9,4), %xmm6
	vmovss	256(%rcx,%r9,4), %xmm7
	vmovss	.LCPI0_2(%rip), %xmm14
	vmulss	%xmm7, %xmm14, %xmm8
	vmulss	%xmm6, %xmm10, %xmm9
	vaddss	%xmm8, %xmm9, %xmm8
	vmulss	%xmm7, %xmm10, %xmm7
	vmulss	%xmm6, %xmm14, %xmm6
	vmovss	.LCPI0_9(%rip), %xmm14
	vsubss	%xmm6, %xmm7, %xmm6
	vmulss	-1024(%rcx,%r9,4), %xmm14, %xmm7
	vmulss	%xmm4, %xmm15, %xmm4
	vmulss	.LCPI0_10(%rip), %xmm3, %xmm3
	vsubss	%xmm4, %xmm3, %xmm3
	vmulss	(%rcx,%r9,4), %xmm14, %xmm4
	vmulss	%xmm0, %xmm12, %xmm0
	vmovss	.LCPI0_7(%rip), %xmm9
	vmulss	%xmm2, %xmm11, %xmm2
	vmovss	.LCPI0_4(%rip), %xmm12
	vsubss	%xmm2, %xmm0, %xmm0
	vaddss	%xmm4, %xmm7, %xmm2
	vsubss	%xmm4, %xmm7, %xmm4
	vaddss	%xmm1, %xmm8, %xmm7
	vmulss	%xmm5, %xmm14, %xmm5
	vsubss	%xmm8, %xmm1, %xmm1
	vaddss	%xmm1, %xmm4, %xmm8
	vsubss	%xmm1, %xmm4, %xmm1
	vmulss	%xmm3, %xmm14, %xmm3
	vaddss	%xmm6, %xmm0, %xmm4
	vsubss	%xmm0, %xmm6, %xmm0
	vaddss	%xmm4, %xmm3, %xmm6
	vsubss	%xmm4, %xmm3, %xmm3
	vsubss	%xmm5, %xmm2, %xmm4
	vmulss	%xmm12, %xmm8, %xmm8
	vmulss	%xmm3, %xmm12, %xmm3
	vaddss	%xmm2, %xmm5, %xmm2
	vmulss	%xmm2, %xmm13, %xmm2
	vmulss	%xmm7, %xmm12, %xmm5
	vaddss	%xmm2, %xmm5, %xmm7
	vmovss	%xmm7, -1024(%rax,%r9,4)
	vaddss	%xmm3, %xmm8, %xmm7
	vmulss	%xmm7, %xmm9, %xmm7
	vmovss	%xmm7, -768(%rax,%r9,4)
	vsubss	%xmm3, %xmm8, %xmm3
	vmulss	%xmm4, %xmm12, %xmm4
	vmulss	.LCPI0_12(%rip), %xmm0, %xmm0
	vmulss	%xmm3, %xmm9, %xmm3
	vmovss	%xmm3, -512(%rax,%r9,4)
	vaddss	%xmm4, %xmm0, %xmm3
	vmulss	%xmm3, %xmm9, %xmm3
	vmovss	%xmm3, -256(%rax,%r9,4)
	vsubss	%xmm0, %xmm4, %xmm0
	vmulss	%xmm1, %xmm12, %xmm1
	vmulss	%xmm6, %xmm12, %xmm3
	vmulss	%xmm0, %xmm9, %xmm0
	vmovss	%xmm0, (%rax,%r9,4)
	vsubss	%xmm3, %xmm1, %xmm0
	vmulss	%xmm0, %xmm9, %xmm0
	vmovss	%xmm0, 256(%rax,%r9,4)
	vaddss	%xmm3, %xmm1, %xmm0
	vmulss	%xmm0, %xmm9, %xmm0
	vmovss	%xmm0, 512(%rax,%r9,4)
	vsubss	%xmm5, %xmm2, %xmm0
	vmovss	%xmm0, 768(%rax,%r9,4)
	incq	%r9
	cmpq	%r9, %r10
	jne	.LBB0_21
	jmp	.LBB0_22
	.p2align	4
.LBB0_23:
	movq	208(%rsp), %rax
	movq	%r8, %rcx
	xorl	%edx, %edx
	.p2align	4
.LBB0_24:
	xorl	%esi, %esi
	.p2align	4
.LBB0_25:
	vmulss	-14336(%rax,%rsi,4), %xmm14, %xmm0
	vmovss	-12288(%rax,%rsi,4), %xmm1
	vmovss	(%rax,%rsi,4), %xmm2
	vmovss	.LCPI0_0(%rip), %xmm13
	vmulss	%xmm2, %xmm13, %xmm3
	vmovss	.LCPI0_1(%rip), %xmm12
	vmulss	%xmm1, %xmm12, %xmm4
	vmovss	-10240(%rax,%rsi,4), %xmm5
	vmovss	-2048(%rax,%rsi,4), %xmm6
	vaddss	%xmm3, %xmm4, %xmm7
	vmovss	.LCPI0_10(%rip), %xmm3
	vmulss	%xmm3, %xmm6, %xmm3
	vmovss	.LCPI0_11(%rip), %xmm15
	vmulss	%xmm5, %xmm15, %xmm4
	vmovss	-8192(%rax,%rsi,4), %xmm8
	vaddss	%xmm3, %xmm4, %xmm9
	vmovss	-4096(%rax,%rsi,4), %xmm3
	vmovss	.LCPI0_2(%rip), %xmm14
	vmulss	%xmm3, %xmm14, %xmm4
	vmulss	.LCPI0_3(%rip), %xmm8, %xmm10
	vaddss	%xmm4, %xmm10, %xmm10
	vmovss	.LCPI0_9(%rip), %xmm4
	vmulss	-6144(%rax,%rsi,4), %xmm4, %xmm11
	vmulss	.LCPI0_3(%rip), %xmm3, %xmm3
	vmulss	%xmm14, %xmm8, %xmm4
	vmovss	.LCPI0_9(%rip), %xmm14
	vsubss	%xmm4, %xmm3, %xmm3
	vmulss	%xmm6, %xmm15, %xmm4
	vmulss	.LCPI0_10(%rip), %xmm5, %xmm5
	vsubss	%xmm4, %xmm5, %xmm5
	vmulss	%xmm2, %xmm12, %xmm2
	vmovss	.LCPI0_7(%rip), %xmm12
	vmulss	%xmm1, %xmm13, %xmm1
	vmovss	.LCPI0_4(%rip), %xmm13
	vsubss	%xmm1, %xmm2, %xmm4
	vaddss	%xmm0, %xmm11, %xmm1
	vaddss	%xmm7, %xmm10, %xmm6
	vmulss	%xmm14, %xmm9, %xmm8
	vsubss	%xmm11, %xmm0, %xmm0
	vsubss	%xmm10, %xmm7, %xmm2
	vaddss	%xmm2, %xmm0, %xmm7
	vsubss	%xmm2, %xmm0, %xmm2
	vmulss	%xmm5, %xmm14, %xmm5
	vsubss	%xmm8, %xmm1, %xmm9
	vaddss	%xmm3, %xmm4, %xmm10
	vsubss	%xmm10, %xmm5, %xmm11
	vaddss	%xmm1, %xmm8, %xmm0
	vmulss	%xmm7, %xmm13, %xmm7
	vmulss	.LCPI0_13(%rip), %xmm0, %xmm0
	vaddss	(%rcx,%rsi,4), %xmm0, %xmm8
	vmulss	%xmm13, %xmm11, %xmm11
	leaq	(%rcx,%rsi,4), %rdi
	vmulss	%xmm6, %xmm13, %xmm1
	vaddss	%xmm1, %xmm8, %xmm6
	vmovss	%xmm6, (%rcx,%rsi,4)
	vaddss	%xmm7, %xmm11, %xmm6
	vmulss	%xmm6, %xmm12, %xmm6
	vaddss	(%rdi,%rbp,4), %xmm6, %xmm6
	vsubss	%xmm4, %xmm3, %xmm3
	vmovss	%xmm6, (%rdi,%rbp,4)
	vsubss	%xmm11, %xmm7, %xmm4
	vmovss	.LCPI0_12(%rip), %xmm6
	vaddss	%xmm5, %xmm10, %xmm5
	vmulss	%xmm6, %xmm3, %xmm3
	leaq	(%rdi,%r13), %r9
	addq	%r13, %r9
	vmulss	%xmm13, %xmm9, %xmm6
	vmulss	%xmm4, %xmm12, %xmm4
	vaddss	(%rdi,%rbp,8), %xmm4, %xmm4
	vmovss	%xmm4, (%rdi,%rbp,8)
	vaddss	%xmm6, %xmm3, %xmm4
	vmulss	%xmm4, %xmm12, %xmm4
	vaddss	(%r9,%rbp,4), %xmm4, %xmm4
	vmovss	%xmm4, (%r9,%rbp,4)
	vsubss	%xmm3, %xmm6, %xmm3
	vmulss	%xmm2, %xmm13, %xmm2
	vmulss	%xmm5, %xmm13, %xmm4
	vmulss	%xmm3, %xmm12, %xmm3
	vaddss	(%r9,%rbp,8), %xmm3, %xmm3
	vmovss	%xmm3, (%r9,%rbp,8)
	vsubss	%xmm4, %xmm2, %xmm3
	vaddss	%xmm4, %xmm2, %xmm2
	leaq	(,%r13,2), %rdi
	addq	%r9, %rdi
	vmulss	%xmm3, %xmm12, %xmm3
	vaddss	(%rdi,%rbp,4), %xmm3, %xmm3
	vmovss	%xmm3, (%rdi,%rbp,4)
	leaq	(%rdi,%rbp,4), %rdi
	vmulss	%xmm2, %xmm12, %xmm2
	vaddss	(%r13,%rdi), %xmm2, %xmm2
	vmovss	%xmm2, (%r13,%rdi)
	addq	%r13, %rdi
	vaddss	(%r13,%rdi), %xmm0, %xmm0
	vsubss	%xmm1, %xmm0, %xmm0
	vmovss	%xmm0, (%r13,%rdi)
	incq	%rsi
	cmpq	%rsi, %r10
	jne	.LBB0_25
	incq	%rdx
	addq	$-4, %rcx
	addq	$-256, %rax
	cmpq	$8, %rdx
	jne	.LBB0_24
	jmp	.LBB0_27
.LBB0_28:
	addq	$424, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_dct8_avx2, .Lfunc_end0-ouro_dct8_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
