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
	.long	0x3e800000
.LCPI0_5:
	.long	0x3e0df1a9
.LCPI0_6:
	.long	0x3fb425ce
.LCPI0_7:
	.long	0x3ed23045
.LCPI0_8:
	.long	0x3fad3986
.LCPI0_9:
	.long	0x3f2aa9f2
.LCPI0_10:
	.long	0x3f9fa512
.LCPI0_11:
	.long	0x3f65acc6
.LCPI0_12:
	.long	0x3f8bee0a
.LCPI0_13:
	.long	0x3e0a8bd4
.LCPI0_14:
	.long	0x3ea73d75
.LCPI0_15:
	.long	0x3f3504f3
.LCPI0_16:
	.long	0x7fffffff
.LCPI0_22:
	.long	0x3fb504f3
.LCPI0_23:
	.long	0x3f0a8bd4
.LCPI0_24:
	.long	0x3fa73d75
.LCPI0_25:
	.long	0x3e3504f3
.LCPI0_26:
	.long	0x3eb504f3
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_17:
	.long	0x3f3504f3
	.long	0x3f3504f3
	.long	0x3f3504f3
	.long	0x3e800000
.LCPI0_18:
	.long	0
	.long	7
	.long	0
	.long	5
	.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_19:
	.long	0x3e800000
	.long	0x3e800000
	.long	0x3f3504f3
	.long	0x3f3504f3
	.long	0x3f3504f3
	.long	0x3f3504f3
	.long	0x3e800000
	.long	0x3f3504f3
.LCPI0_20:
	.long	0
	.long	1
	.long	2
	.zero	4
	.long	3
	.long	4
	.long	5
	.long	6
.LCPI0_21:
	.long	7
	.long	0
	.long	1
	.zero	4
	.long	2
	.long	3
	.zero	4
	.zero	4
	.text
	.globl	ouro_dct16_avx2
	.p2align	4
	.type	ouro_dct16_avx2,@function
ouro_dct16_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$1128, %rsp
	movl	$3758096384, %ecx
	movslq	(%rdx), %rax
	movq	%rax, 280(%rsp)
	shlq	$26, %rax
	addq	%rcx, %rax
	addq	$469762048, %rax
	sarq	$32, %rax
	movq	%rax, 864(%rsp)
	testq	%rax, %rax
	jle	.LBB0_28
	movq	280(%rsp), %rbx
	shlq	$29, %rbx
	addq	%rcx, %rbx
	sarq	$29, %rbx
	movl	4(%rdx), %r9d
	movq	%r9, 136(%rsp)
	shll	$4, %r9d
	movzbl	%r9b, %r10d
	leal	16(%r9), %eax
	movq	%rax, 128(%rsp)
	leal	32(%r9), %eax
	movq	%rax, 120(%rsp)
	leal	48(%r9), %eax
	movq	%rax, 112(%rsp)
	leal	64(%r9), %r15d
	leal	80(%r9), %r12d
	leal	96(%r9), %r13d
	leal	112(%r9), %ebp
	xorl	$128, %r10d
	leal	144(%r9), %eax
	movq	%rdx, 176(%rsp)
	leal	160(%r9), %esi
	leal	176(%r9), %ecx
	movq	%rdi, %rdx
	leal	192(%r9), %edi
	leal	208(%r9), %r11d
	leal	224(%r9), %r14d
	movq	%r14, 104(%rsp)
	addl	$240, %r9d
	shrq	$3, %rbx
	imulq	%rbx, %r10
	shlq	$5, %r10
	addq	%rdx, %r10
	movq	%r10, 552(%rsp)
	shrl	$4, %ebp
	andl	$15, %ebp
	imulq	%rbx, %rbp
	shlq	$9, %rbp
	addq	%rdx, %rbp
	movq	%rbp, 520(%rsp)
	shrl	$4, %eax
	andl	$15, %eax
	imulq	%rbx, %rax
	shlq	$9, %rax
	addq	%rdx, %rax
	movq	%rax, 512(%rsp)
	shrl	$4, %r13d
	andl	$15, %r13d
	imulq	%rbx, %r13
	shlq	$9, %r13
	addq	%rdx, %r13
	movq	%r13, 528(%rsp)
	shrl	$4, %esi
	andl	$15, %esi
	imulq	%rbx, %rsi
	shlq	$9, %rsi
	addq	%rdx, %rsi
	movq	%rsi, 504(%rsp)
	shrl	$4, %r12d
	andl	$15, %r12d
	imulq	%rbx, %r12
	shlq	$9, %r12
	addq	%rdx, %r12
	movq	%r12, 536(%rsp)
	shrl	$4, %ecx
	andl	$15, %ecx
	imulq	%rbx, %rcx
	shlq	$9, %rcx
	addq	%rdx, %rcx
	movq	%rcx, 496(%rsp)
	shrl	$4, %r15d
	andl	$15, %r15d
	imulq	%rbx, %r15
	shlq	$9, %r15
	addq	%rdx, %r15
	movq	%r15, 544(%rsp)
	shrl	$4, %edi
	andl	$15, %edi
	imulq	%rbx, %rdi
	shlq	$9, %rdi
	addq	%rdx, %rdi
	movq	%rdi, 488(%rsp)
	movq	112(%rsp), %rax
	shrl	$4, %eax
	andl	$15, %eax
	imulq	%rbx, %rax
	shlq	$9, %rax
	addq	%rdx, %rax
	movq	%rax, 112(%rsp)
	shrl	$4, %r11d
	andl	$15, %r11d
	imulq	%rbx, %r11
	shlq	$9, %r11
	addq	%rdx, %r11
	movq	%r11, 480(%rsp)
	movq	120(%rsp), %rax
	shrl	$4, %eax
	andl	$15, %eax
	imulq	%rbx, %rax
	shlq	$9, %rax
	addq	%rdx, %rax
	movq	%rax, 120(%rsp)
	movq	104(%rsp), %rax
	shrl	$4, %eax
	andl	$15, %eax
	imulq	%rbx, %rax
	shlq	$9, %rax
	addq	%rdx, %rax
	movq	%rax, 104(%rsp)
	movq	128(%rsp), %rax
	shrl	$4, %eax
	andl	$15, %eax
	imulq	%rbx, %rax
	shlq	$9, %rax
	addq	%rdx, %rax
	movq	%rax, 128(%rsp)
	shrl	$4, %r9d
	andl	$15, %r9d
	imulq	%rbx, %r9
	shlq	$9, %r9
	addq	%rdx, %r9
	movq	%r9, 560(%rsp)
	movq	136(%rsp), %rax
	andl	$15, %eax
	imulq	%rbx, %rax
	shlq	$9, %rax
	addq	%rdx, %rax
	movq	%rax, 136(%rsp)
	movq	176(%rsp), %rax
	vmovd	12(%rax), %xmm0
	movslq	8(%rax), %r10
	vpbroadcastd	%xmm0, %ymm0
	vmovdqu	%ymm0, 176(%rsp)
	shlq	$5, %rbx
	movq	%rbx, 904(%rsp)
	addq	$60, %r8
	movq	1200(%rsp), %rax
	leaq	3840(%rax), %rcx
	movq	%rcx, 832(%rsp)
	leaq	2048(%rax), %rcx
	movq	%rcx, 824(%rsp)
	addq	$65280, %rax
	movq	%rax, 840(%rsp)
	movq	1184(%rsp), %rax
	leaq	61440(%rax), %rcx
	movq	%rcx, 816(%rsp)
	leaq	1792(%rax), %rcx
	movq	%rcx, 808(%rsp)
	leaq	3840(%rax), %rcx
	movq	%rcx, 800(%rsp)
	addq	$2048, %rax
	movq	%rax, 792(%rsp)
	leaq	(,%r10,4), %r11
	movq	280(%rsp), %r12
	xorl	%ecx, %ecx
	movq	%r10, 856(%rsp)
	movq	%r11, 848(%rsp)
	jmp	.LBB0_2
	.p2align	4
.LBB0_27:
	movq	888(%rsp), %rcx
	incq	%rcx
	addq	$-64, %r12
	addq	$256, 552(%rsp)
	addq	$256, 520(%rsp)
	addq	$256, 512(%rsp)
	addq	$256, 528(%rsp)
	addq	$256, 504(%rsp)
	addq	$256, 536(%rsp)
	addq	$256, 496(%rsp)
	addq	$256, 544(%rsp)
	addq	$256, 488(%rsp)
	addq	$256, 112(%rsp)
	addq	$256, 480(%rsp)
	addq	$256, 120(%rsp)
	addq	$256, 104(%rsp)
	addq	$256, 128(%rsp)
	addq	$256, 560(%rsp)
	addq	$256, 136(%rsp)
	addq	$256, %r8
	cmpq	864(%rsp), %rcx
	je	.LBB0_28
.LBB0_2:
	movq	%r8, 896(%rsp)
	cmpq	$64, %r12
	movl	$64, %edx
	cmovlq	%r12, %rdx
	movq	%rdx, 872(%rsp)
	leaq	7(%rdx), %r13
	andq	$-8, %r13
	cmpq	$2, %r13
	movl	$1, %eax
	cmovlq	%rax, %r13
	movl	%r13d, %ebp
	andl	$248, %ebp
	movq	%rcx, 888(%rsp)
	movq	%rcx, %rax
	shlq	$6, %rax
	movq	280(%rsp), %rcx
	subq	%rax, %rcx
	cmpq	$64, %rcx
	movl	$64, %eax
	cmovgeq	%rax, %rcx
	movq	%rcx, 880(%rsp)
	shlq	$29, %rcx
	movl	$3758096384, %eax
	addq	%rax, %rcx
	sarq	$29, %rcx
	movq	%rcx, 568(%rsp)
	cmpq	$8, %rcx
	jl	.LBB0_9
	movq	1184(%rsp), %rax
	movq	%rax, 584(%rsp)
	movq	136(%rsp), %rcx
	movq	560(%rsp), %rdx
	movq	128(%rsp), %rsi
	movq	104(%rsp), %rdi
	movq	120(%rsp), %r8
	movq	480(%rsp), %r9
	movq	112(%rsp), %r10
	movq	488(%rsp), %r11
	movq	544(%rsp), %rbx
	movq	496(%rsp), %r14
	movq	536(%rsp), %r15
	movq	504(%rsp), %rax
	movq	%rax, 336(%rsp)
	movq	528(%rsp), %rax
	movq	%rax, 328(%rsp)
	movq	512(%rsp), %rax
	movq	%rax, 288(%rsp)
	movq	520(%rsp), %rax
	movq	%rax, 320(%rsp)
	movq	552(%rsp), %rax
	movq	%rax, 312(%rsp)
	movq	816(%rsp), %rax
	movq	%rax, 576(%rsp)
	movq	$0, 592(%rsp)
	movq	%r12, 912(%rsp)
	movq	%r13, 296(%rsp)
	movq	%rbp, 304(%rsp)
	jmp	.LBB0_4
	.p2align	4
.LBB0_8:
	movq	592(%rsp), %r12
	incq	%r12
	addq	$256, 576(%rsp)
	movq	904(%rsp), %rax
	addq	%rax, 312(%rsp)
	addq	%rax, 320(%rsp)
	addq	%rax, 288(%rsp)
	addq	%rax, 328(%rsp)
	addq	%rax, 336(%rsp)
	movq	600(%rsp), %r15
	addq	%rax, %r15
	movq	608(%rsp), %r14
	addq	%rax, %r14
	movq	616(%rsp), %rbx
	addq	%rax, %rbx
	movq	624(%rsp), %r11
	addq	%rax, %r11
	movq	632(%rsp), %r10
	addq	%rax, %r10
	movq	640(%rsp), %r9
	addq	%rax, %r9
	movq	648(%rsp), %r8
	addq	%rax, %r8
	movq	656(%rsp), %rdi
	addq	%rax, %rdi
	movq	664(%rsp), %rsi
	addq	%rax, %rsi
	movq	672(%rsp), %rdx
	addq	%rax, %rdx
	movq	680(%rsp), %rcx
	addq	%rax, %rcx
	addq	$256, 584(%rsp)
	movq	%r12, 592(%rsp)
	cmpq	$16, %r12
	movq	912(%rsp), %r12
	movq	296(%rsp), %r13
	movq	304(%rsp), %rbp
	je	.LBB0_9
.LBB0_4:
	testq	%r12, %r12
	movq	%rcx, 680(%rsp)
	movq	%rdx, 672(%rsp)
	movq	%rsi, 664(%rsp)
	movq	%rdi, 656(%rsp)
	movq	%r8, 648(%rsp)
	movq	%r9, 640(%rsp)
	movq	%r10, 632(%rsp)
	movq	%r11, 624(%rsp)
	movq	%rbx, 616(%rsp)
	movq	%r14, 608(%rsp)
	movq	%r15, 600(%rsp)
	jle	.LBB0_5
	xorl	%eax, %eax
	movq	288(%rsp), %rbp
	movq	576(%rsp), %r12
	.p2align	4
.LBB0_17:
	vmovups	(%rcx,%rax,4), %ymm5
	vmovups	(%rdx,%rax,4), %ymm6
	vaddps	%ymm6, %ymm5, %ymm0
	vmovups	%ymm0, (%rsp)
	vmovups	(%rsi,%rax,4), %ymm7
	vmovups	(%rdi,%rax,4), %ymm8
	vaddps	%ymm7, %ymm8, %ymm1
	vmovups	(%r8,%rax,4), %ymm10
	vmovups	(%r9,%rax,4), %ymm11
	vaddps	%ymm11, %ymm10, %ymm2
	vmovups	(%r10,%rax,4), %ymm12
	vmovups	(%r11,%rax,4), %ymm13
	vaddps	%ymm13, %ymm12, %ymm3
	vmovups	(%rbx,%rax,4), %ymm14
	vmovups	(%r14,%rax,4), %ymm15
	vaddps	%ymm15, %ymm14, %ymm4
	vmovups	(%r15,%rax,4), %ymm9
	vsubps	%ymm6, %ymm5, %ymm0
	vmovups	%ymm0, 688(%rsp)
	movq	336(%rsp), %r13
	vmovups	(%r13,%rax,4), %ymm0
	vsubps	%ymm8, %ymm7, %ymm5
	vmovups	%ymm5, 720(%rsp)
	vaddps	%ymm0, %ymm9, %ymm7
	vsubps	%ymm11, %ymm10, %ymm5
	vmovups	%ymm5, 416(%rsp)
	movq	328(%rsp), %r13
	vmovups	(%r13,%rax,4), %ymm8
	vsubps	%ymm13, %ymm12, %ymm5
	vmovups	%ymm5, 448(%rsp)
	vmovups	(%rbp,%rax,4), %ymm12
	vsubps	%ymm15, %ymm14, %ymm5
	vmovups	%ymm5, 752(%rsp)
	vaddps	%ymm12, %ymm8, %ymm13
	vsubps	%ymm0, %ymm9, %ymm10
	movq	320(%rsp), %r13
	vmovups	(%r13,%rax,4), %ymm0
	vsubps	%ymm12, %ymm8, %ymm14
	movq	312(%rsp), %r13
	vmovups	(%r13,%rax,4), %ymm8
	vaddps	%ymm0, %ymm8, %ymm9
	vsubps	%ymm8, %ymm0, %ymm12
	vmovups	(%rsp), %ymm0
	vaddps	%ymm0, %ymm9, %ymm8
	vsubps	%ymm9, %ymm0, %ymm9
	vaddps	%ymm1, %ymm13, %ymm0
	vsubps	%ymm13, %ymm1, %ymm13
	vaddps	%ymm7, %ymm2, %ymm1
	vsubps	%ymm7, %ymm2, %ymm2
	vaddps	%ymm4, %ymm3, %ymm7
	vsubps	%ymm4, %ymm3, %ymm3
	vaddps	%ymm7, %ymm8, %ymm4
	vmovups	%ymm4, 64(%rsp)
	vsubps	%ymm7, %ymm8, %ymm4
	vmovups	%ymm4, 240(%rsp)
	vaddps	%ymm0, %ymm1, %ymm4
	vmovups	%ymm4, 32(%rsp)
	vsubps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, 384(%rsp)
	vbroadcastss	.LCPI0_0(%rip), %ymm7
	vmulps	%ymm7, %ymm3, %ymm0
	vbroadcastss	.LCPI0_1(%rip), %ymm6
	vmulps	%ymm6, %ymm9, %ymm1
	vaddps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, 208(%rsp)
	vbroadcastss	.LCPI0_2(%rip), %ymm5
	vmulps	%ymm5, %ymm2, %ymm0
	vbroadcastss	.LCPI0_3(%rip), %ymm4
	vmulps	%ymm4, %ymm13, %ymm1
	vaddps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, 352(%rsp)
	vmulps	%ymm4, %ymm2, %ymm0
	vmulps	%ymm5, %ymm13, %ymm1
	vsubps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, (%rsp)
	vmulps	%ymm6, %ymm3, %ymm0
	vmulps	%ymm7, %ymm9, %ymm1
	vsubps	%ymm0, %ymm1, %ymm0
	vmovups	%ymm0, 144(%rsp)
	vbroadcastss	.LCPI0_5(%rip), %ymm0
	vmovaps	%ymm12, %ymm5
	vmulps	%ymm0, %ymm12, %ymm0
	vbroadcastss	.LCPI0_6(%rip), %ymm1
	vmovups	688(%rsp), %ymm8
	vmulps	%ymm1, %ymm8, %ymm1
	vaddps	%ymm0, %ymm1, %ymm13
	vbroadcastss	.LCPI0_7(%rip), %ymm1
	vmulps	%ymm1, %ymm14, %ymm0
	vbroadcastss	.LCPI0_8(%rip), %ymm2
	vmovups	720(%rsp), %ymm4
	vmulps	%ymm2, %ymm4, %ymm2
	vaddps	%ymm0, %ymm2, %ymm12
	vbroadcastss	.LCPI0_9(%rip), %ymm2
	vmulps	%ymm2, %ymm10, %ymm0
	vbroadcastss	.LCPI0_10(%rip), %ymm15
	vmovups	416(%rsp), %ymm2
	vmulps	%ymm2, %ymm15, %ymm3
	vaddps	%ymm0, %ymm3, %ymm7
	vbroadcastss	.LCPI0_11(%rip), %ymm11
	vmovups	752(%rsp), %ymm1
	vmulps	%ymm1, %ymm11, %ymm3
	vbroadcastss	.LCPI0_12(%rip), %ymm6
	vmovups	448(%rsp), %ymm0
	vmulps	%ymm6, %ymm0, %ymm9
	vaddps	%ymm3, %ymm9, %ymm3
	vmulps	%ymm6, %ymm1, %ymm9
	vmulps	%ymm0, %ymm11, %ymm11
	vsubps	%ymm11, %ymm9, %ymm9
	vmulps	%ymm15, %ymm10, %ymm11
	vbroadcastss	.LCPI0_9(%rip), %ymm0
	vmulps	%ymm0, %ymm2, %ymm10
	vsubps	%ymm11, %ymm10, %ymm11
	vbroadcastss	.LCPI0_8(%rip), %ymm0
	vmulps	%ymm0, %ymm14, %ymm10
	vbroadcastss	.LCPI0_7(%rip), %ymm0
	vmulps	%ymm0, %ymm4, %ymm6
	vsubps	%ymm6, %ymm10, %ymm6
	vbroadcastss	.LCPI0_6(%rip), %ymm0
	vmulps	%ymm0, %ymm5, %ymm5
	vbroadcastss	.LCPI0_5(%rip), %ymm0
	vmulps	%ymm0, %ymm8, %ymm10
	vsubps	%ymm5, %ymm10, %ymm5
	vaddps	%ymm3, %ymm13, %ymm4
	vsubps	%ymm3, %ymm13, %ymm0
	vaddps	%ymm7, %ymm12, %ymm3
	vsubps	%ymm7, %ymm12, %ymm1
	vbroadcastss	.LCPI0_13(%rip), %ymm14
	vmulps	%ymm1, %ymm14, %ymm2
	vbroadcastss	.LCPI0_14(%rip), %ymm13
	vmulps	%ymm0, %ymm13, %ymm10
	vaddps	%ymm2, %ymm10, %ymm12
	vmulps	%ymm1, %ymm13, %ymm1
	vmulps	%ymm0, %ymm14, %ymm0
	vsubps	%ymm1, %ymm0, %ymm10
	vaddps	%ymm5, %ymm9, %ymm0
	vmovups	%ymm0, 688(%rsp)
	vsubps	%ymm5, %ymm9, %ymm1
	vaddps	%ymm6, %ymm11, %ymm15
	vsubps	%ymm6, %ymm11, %ymm5
	vmulps	%ymm5, %ymm14, %ymm0
	vmulps	%ymm1, %ymm13, %ymm6
	vaddps	%ymm6, %ymm0, %ymm9
	vmulps	%ymm5, %ymm13, %ymm5
	vmulps	%ymm1, %ymm14, %ymm1
	vsubps	%ymm5, %ymm1, %ymm1
	vsubps	%ymm3, %ymm4, %ymm0
	vaddps	%ymm4, %ymm3, %ymm2
	vmovups	%ymm2, 752(%rsp)
	vmovups	208(%rsp), %ymm2
	vmovups	352(%rsp), %ymm5
	vsubps	%ymm5, %ymm2, %ymm3
	vaddps	%ymm2, %ymm5, %ymm2
	vmovups	%ymm2, 416(%rsp)
	vmovups	384(%rsp), %ymm7
	vmulps	%ymm7, %ymm14, %ymm5
	vmovups	240(%rsp), %ymm6
	vmulps	%ymm6, %ymm13, %ymm8
	vaddps	%ymm5, %ymm8, %ymm11
	vsubps	%ymm1, %ymm12, %ymm2
	vmovups	%ymm2, 720(%rsp)
	vaddps	%ymm1, %ymm12, %ymm1
	vmovups	%ymm1, 352(%rsp)
	vmovups	64(%rsp), %ymm1
	vmovups	32(%rsp), %ymm2
	vaddps	%ymm1, %ymm2, %ymm12
	vsubps	%ymm2, %ymm1, %ymm1
	vmovups	%ymm1, 64(%rsp)
	vbroadcastss	.LCPI0_4(%rip), %ymm8
	vmulps	%ymm0, %ymm8, %ymm1
	vmovups	688(%rsp), %ymm5
	vsubps	%ymm15, %ymm5, %ymm4
	vmulps	%ymm4, %ymm8, %ymm4
	vaddps	%ymm4, %ymm1, %ymm0
	vmovups	%ymm0, 448(%rsp)
	vsubps	%ymm4, %ymm1, %ymm0
	vmovups	%ymm0, 32(%rsp)
	vmulps	%ymm3, %ymm8, %ymm1
	vmovups	(%rsp), %ymm2
	vmovups	144(%rsp), %ymm0
	vsubps	%ymm0, %ymm2, %ymm3
	vmulps	%ymm3, %ymm8, %ymm4
	vsubps	%ymm4, %ymm1, %ymm3
	vaddps	%ymm4, %ymm1, %ymm1
	vmovups	%ymm1, 208(%rsp)
	vmulps	%ymm7, %ymm13, %ymm1
	vmulps	%ymm6, %ymm14, %ymm4
	vsubps	%ymm1, %ymm4, %ymm4
	vsubps	%ymm9, %ymm10, %ymm13
	vaddps	%ymm9, %ymm10, %ymm14
	vaddps	%ymm0, %ymm2, %ymm0
	vmovups	%ymm0, (%rsp)
	vaddps	%ymm5, %ymm15, %ymm9
	vbroadcastss	.LCPI0_16(%rip), %ymm1
	vmulps	%ymm8, %ymm12, %ymm2
	vandps	%ymm1, %ymm2, %ymm15
	vmovdqu	176(%rsp), %ymm10
	vpcmpgtd	%ymm15, %ymm10, %ymm15
	vpandn	%ymm2, %ymm15, %ymm2
	vmovdqu	%ymm2, -61440(%r12,%rax,4)
	vmulps	752(%rsp), %ymm8, %ymm2
	vandps	%ymm1, %ymm2, %ymm6
	vmovdqu	176(%rsp), %ymm10
	vpcmpgtd	%ymm6, %ymm10, %ymm6
	vpandn	%ymm2, %ymm6, %ymm2
	vmulps	416(%rsp), %ymm8, %ymm6
	vmovdqu	%ymm2, -57344(%r12,%rax,4)
	vandps	%ymm1, %ymm6, %ymm2
	vmovdqu	176(%rsp), %ymm7
	vpcmpgtd	%ymm2, %ymm7, %ymm2
	vpandn	%ymm6, %ymm2, %ymm2
	vbroadcastss	.LCPI0_15(%rip), %ymm7
	vmulps	720(%rsp), %ymm7, %ymm5
	vmovdqu	%ymm2, -53248(%r12,%rax,4)
	vandps	%ymm1, %ymm5, %ymm2
	vmovdqu	176(%rsp), %ymm6
	vpcmpgtd	%ymm2, %ymm6, %ymm2
	vpandn	%ymm5, %ymm2, %ymm2
	vmovdqu	%ymm2, -49152(%r12,%rax,4)
	vandps	%ymm1, %ymm11, %ymm2
	vmovdqu	176(%rsp), %ymm5
	vpcmpgtd	%ymm2, %ymm5, %ymm2
	vpandn	%ymm11, %ymm2, %ymm2
	vmulps	352(%rsp), %ymm7, %ymm5
	vmovdqu	%ymm2, -45056(%r12,%rax,4)
	vandps	%ymm1, %ymm5, %ymm2
	vmovdqu	176(%rsp), %ymm6
	vpcmpgtd	%ymm2, %ymm6, %ymm2
	vpandn	%ymm5, %ymm2, %ymm2
	vmulps	%ymm7, %ymm3, %ymm3
	vmovdqu	%ymm2, -40960(%r12,%rax,4)
	vandps	%ymm1, %ymm3, %ymm2
	vmovdqu	176(%rsp), %ymm5
	vpcmpgtd	%ymm2, %ymm5, %ymm2
	vpandn	%ymm3, %ymm2, %ymm2
	vmulps	448(%rsp), %ymm7, %ymm3
	vmovdqu	%ymm2, -36864(%r12,%rax,4)
	vandps	%ymm1, %ymm3, %ymm2
	vmovdqu	176(%rsp), %ymm5
	vpcmpgtd	%ymm2, %ymm5, %ymm2
	vpandn	%ymm3, %ymm2, %ymm2
	vmulps	64(%rsp), %ymm8, %ymm3
	vmovdqu	%ymm2, -32768(%r12,%rax,4)
	vandps	%ymm1, %ymm3, %ymm2
	vmovdqu	176(%rsp), %ymm5
	vpcmpgtd	%ymm2, %ymm5, %ymm2
	vpandn	%ymm3, %ymm2, %ymm2
	vmulps	32(%rsp), %ymm7, %ymm3
	vmovdqu	%ymm2, -28672(%r12,%rax,4)
	vandps	%ymm1, %ymm3, %ymm2
	vmovdqu	176(%rsp), %ymm5
	vpcmpgtd	%ymm2, %ymm5, %ymm2
	vpandn	%ymm3, %ymm2, %ymm2
	vmulps	208(%rsp), %ymm7, %ymm3
	vmovdqu	%ymm2, -24576(%r12,%rax,4)
	vandps	%ymm1, %ymm3, %ymm2
	vmovdqu	176(%rsp), %ymm5
	vpcmpgtd	%ymm2, %ymm5, %ymm2
	vpandn	%ymm3, %ymm2, %ymm2
	vmulps	%ymm7, %ymm13, %ymm3
	vmovdqu	%ymm2, -20480(%r12,%rax,4)
	vandps	%ymm1, %ymm3, %ymm2
	vmovdqu	176(%rsp), %ymm5
	vpcmpgtd	%ymm2, %ymm5, %ymm2
	vpandn	%ymm3, %ymm2, %ymm2
	vmovdqu	%ymm2, -16384(%r12,%rax,4)
	vandps	%ymm1, %ymm4, %ymm2
	vmovdqu	176(%rsp), %ymm3
	vpcmpgtd	%ymm2, %ymm3, %ymm2
	vpandn	%ymm4, %ymm2, %ymm2
	vmovdqu	176(%rsp), %ymm3
	vmulps	%ymm7, %ymm14, %ymm0
	vmovdqu	%ymm2, -12288(%r12,%rax,4)
	vandps	%ymm1, %ymm0, %ymm2
	vpcmpgtd	%ymm2, %ymm3, %ymm2
	vpandn	%ymm0, %ymm2, %ymm0
	vmulps	(%rsp), %ymm8, %ymm2
	vmovdqu	%ymm0, -8192(%r12,%rax,4)
	vandps	%ymm1, %ymm2, %ymm0
	vpcmpgtd	%ymm0, %ymm3, %ymm0
	vpandn	%ymm2, %ymm0, %ymm0
	vmovdqu	%ymm0, -4096(%r12,%rax,4)
	vmulps	%ymm8, %ymm9, %ymm0
	vandps	%ymm1, %ymm0, %ymm1
	vpcmpgtd	%ymm1, %ymm3, %ymm1
	vpandn	%ymm0, %ymm1, %ymm0
	vmovdqu	%ymm0, (%r12,%rax,4)
	addq	$8, %rax
	cmpq	%rax, 304(%rsp)
	jne	.LBB0_17
	movq	304(%rsp), %rcx
	movq	%rcx, %rax
	cmpq	%rcx, 296(%rsp)
	movl	$0, %r9d
	je	.LBB0_8
	jmp	.LBB0_6
	.p2align	4
.LBB0_5:
	xorl	%eax, %eax
	xorl	%r9d, %r9d
.LBB0_6:
	movq	296(%rsp), %rcx
	movq	%rax, %rdx
	subq	%rax, %rcx
	movq	%rcx, 1040(%rsp)
	shll	$2, %edx
	movq	680(%rsp), %rax
	addq	%rdx, %rax
	movq	%rax, 1032(%rsp)
	movq	672(%rsp), %rax
	leaq	(%rax,%rdx), %rax
	movq	%rax, 1024(%rsp)
	movq	664(%rsp), %rax
	leaq	(%rax,%rdx), %rax
	movq	%rax, 1016(%rsp)
	movq	656(%rsp), %rax
	leaq	(%rax,%rdx), %rax
	movq	%rax, 1008(%rsp)
	movq	648(%rsp), %rax
	leaq	(%rax,%rdx), %rax
	movq	%rax, 1000(%rsp)
	movq	640(%rsp), %rax
	leaq	(%rax,%rdx), %rax
	movq	%rax, 992(%rsp)
	movq	632(%rsp), %rax
	leaq	(%rax,%rdx), %rax
	movq	%rax, 984(%rsp)
	movq	624(%rsp), %rax
	leaq	(%rax,%rdx), %rax
	movq	%rax, 976(%rsp)
	movq	616(%rsp), %rax
	leaq	(%rax,%rdx), %rax
	movq	%rax, 968(%rsp)
	movq	608(%rsp), %rax
	leaq	(%rax,%rdx), %rax
	movq	%rax, 960(%rsp)
	movq	600(%rsp), %rax
	leaq	(%rax,%rdx), %rax
	movq	%rax, 952(%rsp)
	movq	336(%rsp), %rax
	leaq	(%rax,%rdx), %rax
	movq	%rax, 944(%rsp)
	movq	328(%rsp), %rax
	leaq	(%rax,%rdx), %rax
	movq	%rax, 936(%rsp)
	movq	288(%rsp), %rax
	addq	%rdx, %rax
	movq	%rax, 928(%rsp)
	movq	320(%rsp), %rax
	addq	%rdx, %rax
	movq	%rax, 920(%rsp)
	movq	584(%rsp), %rax
	leaq	(%rax,%rdx), %rcx
	addq	312(%rsp), %rdx
	movq	%rdx, 1048(%rsp)
	xorl	%r8d, %r8d
	.p2align	4
.LBB0_7:
	movq	1032(%rsp), %rax
	vmovss	(%rax,%r8,4), %xmm0
	movq	1024(%rsp), %rax
	vmovss	(%rax,%r8,4), %xmm6
	vaddss	%xmm6, %xmm0, %xmm9
	movq	1016(%rsp), %rax
	vmovss	(%rax,%r8,4), %xmm7
	movq	1008(%rsp), %rax
	vmovss	(%rax,%r8,4), %xmm8
	vaddss	%xmm7, %xmm8, %xmm2
	movq	1000(%rsp), %rax
	vmovss	(%rax,%r8,4), %xmm10
	movq	992(%rsp), %rax
	vmovss	(%rax,%r8,4), %xmm11
	vaddss	%xmm11, %xmm10, %xmm3
	movq	984(%rsp), %rax
	vmovss	(%rax,%r8,4), %xmm12
	movq	976(%rsp), %rax
	vmovss	(%rax,%r8,4), %xmm13
	vaddss	%xmm13, %xmm12, %xmm1
	vmovss	%xmm1, 64(%rsp)
	movq	968(%rsp), %rax
	vmovss	(%rax,%r8,4), %xmm14
	movq	960(%rsp), %rax
	vmovss	(%rax,%r8,4), %xmm15
	vaddss	%xmm15, %xmm14, %xmm5
	movq	952(%rsp), %rax
	vmovss	(%rax,%r8,4), %xmm1
	vsubss	%xmm6, %xmm0, %xmm0
	vmovss	%xmm0, (%rsp)
	movq	944(%rsp), %rax
	vmovss	(%rax,%r8,4), %xmm0
	vsubss	%xmm8, %xmm7, %xmm4
	vmovss	%xmm4, 720(%rsp)
	vaddss	%xmm0, %xmm1, %xmm7
	vsubss	%xmm11, %xmm10, %xmm4
	vmovss	%xmm4, 752(%rsp)
	movq	936(%rsp), %rax
	vmovss	(%rax,%r8,4), %xmm8
	vsubss	%xmm13, %xmm12, %xmm4
	vmovss	%xmm4, 416(%rsp)
	movq	928(%rsp), %rax
	vmovss	(%rax,%r8,4), %xmm12
	vsubss	%xmm15, %xmm14, %xmm11
	vaddss	%xmm12, %xmm8, %xmm13
	vsubss	%xmm0, %xmm1, %xmm0
	vmovss	%xmm0, 688(%rsp)
	movq	920(%rsp), %rax
	vmovss	(%rax,%r8,4), %xmm0
	vsubss	%xmm12, %xmm8, %xmm10
	vmovss	%xmm10, 344(%rsp)
	movq	1048(%rsp), %rax
	vmovss	(%rax,%r8,4), %xmm1
	vaddss	%xmm1, %xmm0, %xmm8
	vsubss	%xmm1, %xmm0, %xmm12
	vmovss	%xmm12, 1056(%rsp)
	vaddss	%xmm8, %xmm9, %xmm0
	vsubss	%xmm8, %xmm9, %xmm9
	vaddss	%xmm2, %xmm13, %xmm8
	vsubss	%xmm13, %xmm2, %xmm13
	vaddss	%xmm7, %xmm3, %xmm2
	vsubss	%xmm7, %xmm3, %xmm4
	vmovss	64(%rsp), %xmm1
	vaddss	%xmm5, %xmm1, %xmm3
	vsubss	%xmm5, %xmm1, %xmm6
	vaddss	%xmm0, %xmm3, %xmm1
	vmovaps	%xmm1, 144(%rsp)
	vsubss	%xmm3, %xmm0, %xmm0
	vmovss	%xmm0, 32(%rsp)
	vaddss	%xmm2, %xmm8, %xmm0
	vmovaps	%xmm0, 64(%rsp)
	vsubss	%xmm2, %xmm8, %xmm0
	vmovss	%xmm0, 384(%rsp)
	vmovss	.LCPI0_0(%rip), %xmm3
	vmulss	%xmm3, %xmm6, %xmm0
	vmovss	.LCPI0_1(%rip), %xmm2
	vmulss	%xmm2, %xmm9, %xmm5
	vaddss	%xmm5, %xmm0, %xmm0
	vmovaps	%xmm0, 240(%rsp)
	vmovss	.LCPI0_2(%rip), %xmm1
	vmulss	%xmm1, %xmm4, %xmm5
	vmovss	.LCPI0_3(%rip), %xmm0
	vmulss	%xmm0, %xmm13, %xmm7
	vaddss	%xmm7, %xmm5, %xmm5
	vmovaps	%xmm5, 208(%rsp)
	vmulss	%xmm0, %xmm4, %xmm4
	vmulss	%xmm1, %xmm13, %xmm5
	vsubss	%xmm5, %xmm4, %xmm0
	vmovaps	%xmm0, 352(%rsp)
	vmulss	%xmm2, %xmm6, %xmm1
	vmulss	%xmm3, %xmm9, %xmm4
	vsubss	%xmm1, %xmm4, %xmm0
	vmovaps	%xmm0, 448(%rsp)
	vmovss	.LCPI0_5(%rip), %xmm14
	vmulss	%xmm14, %xmm12, %xmm0
	vmovss	.LCPI0_6(%rip), %xmm12
	vmulss	(%rsp), %xmm12, %xmm9
	vaddss	%xmm0, %xmm9, %xmm0
	vmovss	%xmm0, 1088(%rsp)
	vmovss	.LCPI0_7(%rip), %xmm7
	vmulss	%xmm7, %xmm10, %xmm0
	vmovss	.LCPI0_8(%rip), %xmm6
	vmovss	720(%rsp), %xmm15
	vmulss	%xmm6, %xmm15, %xmm13
	vaddss	%xmm0, %xmm13, %xmm0
	vmovss	%xmm0, 348(%rsp)
	vmovss	.LCPI0_9(%rip), %xmm5
	vmovss	688(%rsp), %xmm9
	vmulss	%xmm5, %xmm9, %xmm13
	vmovss	.LCPI0_10(%rip), %xmm2
	vmovss	752(%rsp), %xmm8
	vmulss	%xmm2, %xmm8, %xmm3
	vaddss	%xmm3, %xmm13, %xmm3
	vmovss	.LCPI0_11(%rip), %xmm1
	vmulss	%xmm1, %xmm11, %xmm13
	vmovss	.LCPI0_12(%rip), %xmm0
	vmovss	416(%rsp), %xmm10
	vmulss	%xmm0, %xmm10, %xmm4
	vaddss	%xmm4, %xmm13, %xmm4
	vmulss	%xmm0, %xmm11, %xmm13
	vmulss	%xmm1, %xmm10, %xmm11
	vsubss	%xmm11, %xmm13, %xmm11
	vmulss	%xmm2, %xmm9, %xmm13
	vmulss	%xmm5, %xmm8, %xmm10
	vsubss	%xmm13, %xmm10, %xmm10
	vmulss	344(%rsp), %xmm6, %xmm0
	vmulss	%xmm7, %xmm15, %xmm13
	vsubss	%xmm13, %xmm0, %xmm5
	vmulss	1056(%rsp), %xmm12, %xmm6
	vmulss	(%rsp), %xmm14, %xmm12
	vsubss	%xmm6, %xmm12, %xmm6
	vmovss	1088(%rsp), %xmm0
	vaddss	%xmm0, %xmm4, %xmm12
	vsubss	%xmm4, %xmm0, %xmm1
	vmovss	348(%rsp), %xmm0
	vaddss	%xmm0, %xmm3, %xmm4
	vsubss	%xmm3, %xmm0, %xmm3
	vmovss	.LCPI0_13(%rip), %xmm0
	vmulss	%xmm0, %xmm3, %xmm9
	vmovss	.LCPI0_14(%rip), %xmm2
	vmulss	%xmm2, %xmm1, %xmm13
	vaddss	%xmm13, %xmm9, %xmm14
	vmulss	%xmm2, %xmm3, %xmm3
	vmulss	%xmm0, %xmm1, %xmm1
	vsubss	%xmm3, %xmm1, %xmm3
	vaddss	%xmm6, %xmm11, %xmm9
	vsubss	%xmm6, %xmm11, %xmm1
	vaddss	%xmm5, %xmm10, %xmm13
	vsubss	%xmm5, %xmm10, %xmm6
	vmulss	%xmm0, %xmm6, %xmm10
	vmulss	%xmm2, %xmm1, %xmm11
	vaddss	%xmm11, %xmm10, %xmm11
	vmulss	%xmm2, %xmm6, %xmm6
	vmulss	%xmm0, %xmm1, %xmm1
	vsubss	%xmm6, %xmm1, %xmm6
	vsubss	%xmm4, %xmm12, %xmm15
	vaddss	%xmm4, %xmm12, %xmm10
	vmovss	384(%rsp), %xmm7
	vmulss	%xmm0, %xmm7, %xmm1
	vmovss	32(%rsp), %xmm5
	vmulss	%xmm2, %xmm5, %xmm4
	vaddss	%xmm4, %xmm1, %xmm1
	vmulss	%xmm2, %xmm7, %xmm4
	vmulss	%xmm0, %xmm5, %xmm0
	vsubss	%xmm4, %xmm0, %xmm0
	vmovaps	%xmm0, 32(%rsp)
	vmovaps	240(%rsp), %xmm2
	vmovaps	208(%rsp), %xmm7
	vsubss	%xmm7, %xmm2, %xmm4
	vmulss	.LCPI0_4(%rip), %xmm4, %xmm4
	vmovaps	448(%rsp), %xmm0
	vmovaps	352(%rsp), %xmm5
	vsubss	%xmm0, %xmm5, %xmm8
	vmulss	.LCPI0_4(%rip), %xmm8, %xmm8
	vshufps	$0, %xmm7, %xmm6, %xmm7
	vinsertps	$32, %xmm6, %xmm8, %xmm6
	vinsertps	$32, %xmm14, %xmm4, %xmm12
	vsubps	%xmm6, %xmm12, %xmm6
	vshufps	$0, %xmm2, %xmm14, %xmm2
	vaddps	%xmm2, %xmm7, %xmm2
	vblendps	$10, %xmm2, %xmm6, %xmm6
	vmulss	.LCPI0_4(%rip), %xmm15, %xmm2
	vinsertps	$16, %xmm2, %xmm4, %xmm2
	vinsertps	$16, %xmm5, %xmm13, %xmm4
	vinsertps	$32, %xmm3, %xmm4, %xmm3
	vsubss	%xmm13, %xmm9, %xmm4
	vmulss	.LCPI0_4(%rip), %xmm4, %xmm4
	vmovaps	144(%rsp), %xmm12
	vinsertps	$32, %xmm12, %xmm2, %xmm2
	vinsertf128	$1, %xmm2, %ymm3, %ymm2
	vbroadcastss	%xmm4, %ymm3
	vblendps	$128, %ymm3, %ymm2, %ymm3
	vblendps	$15, %ymm8, %ymm3, %ymm4
	vbroadcastf128	.LCPI0_18(%rip), %ymm5
	vpermps	%ymm4, %ymm5, %ymm4
	vblendps	$3, %xmm9, %xmm4, %xmm5
	vinsertps	$16, %xmm0, %xmm5, %xmm5
	vinsertps	$32, %xmm11, %xmm5, %xmm5
	vmovss	.LCPI0_4(%rip), %xmm8
	vblendps	$15, %ymm5, %ymm4, %ymm4
	vmovaps	64(%rsp), %xmm7
	vaddss	%xmm7, %xmm12, %xmm5
	vbroadcastss	%xmm7, %ymm7
	vblendps	$64, %ymm7, %ymm4, %ymm7
	vaddps	%ymm4, %ymm3, %ymm3
	vshufps	$164, %ymm7, %ymm7, %ymm4
	vshufps	$164, %ymm2, %ymm2, %ymm2
	vsubps	%ymm4, %ymm2, %ymm2
	vmulss	%xmm5, %xmm8, %xmm4
	vmovd	%xmm4, %ebp
	vmulss	%xmm8, %xmm10, %xmm5
	vmovd	%xmm5, %r11d
	vblendps	$104, %ymm2, %ymm3, %ymm2
	vmulps	.LCPI0_19(%rip), %ymm2, %ymm2
	vextractf128	$1, %ymm2, %xmm3
	vextractps	$3, %xmm3, %esi
	vextractps	$2, %xmm3, %r13d
	vextractps	$1, %xmm3, %edx
	vextractps	$0, %xmm3, 64(%rsp)
	vmovddup	%xmm5, %xmm3
	vinsertps	$48, %xmm4, %xmm3, %xmm3
	vmovaps	%xmm1, %xmm0
	vbroadcastss	%xmm1, %xmm4
	vinsertf128	$1, %xmm3, %ymm4, %ymm3
	vmovaps	32(%rsp), %xmm1
	vbroadcastss	%xmm1, %xmm4
	vmovaps	.LCPI0_20(%rip), %ymm5
	vpermps	%ymm2, %ymm5, %ymm5
	vblendps	$8, %ymm4, %ymm5, %ymm4
	vmulps	.LCPI0_17(%rip), %xmm6, %xmm5
	vextractps	$3, %xmm5, %edi
	vextractps	$2, %xmm5, %eax
	vextractps	$1, %xmm5, %ebx
	vextractps	$0, %xmm5, %r10d
	vextractps	$3, %xmm2, %r14d
	vextractps	$2, %xmm2, %r15d
	vextractps	$1, %xmm2, 144(%rsp)
	vextractps	$0, %xmm2, (%rsp)
	vblendps	$240, %ymm2, %ymm5, %ymm2
	vmovaps	.LCPI0_21(%rip), %ymm5
	vpermps	%ymm2, %ymm5, %ymm2
	vblendps	$200, %ymm3, %ymm2, %ymm2
	vbroadcastss	.LCPI0_16(%rip), %ymm3
	vandps	%ymm3, %ymm2, %ymm2
	vandps	%ymm3, %ymm4, %ymm3
	vmovdqu	176(%rsp), %ymm4
	vpcmpgtd	%ymm3, %ymm4, %ymm3
	vpcmpgtd	%ymm2, %ymm4, %ymm2
	vpackssdw	%ymm2, %ymm3, %ymm2
	vextracti128	$1, %ymm2, %xmm3
	vpacksswb	%xmm3, %xmm2, %xmm2
	vpshufd	$216, %xmm2, %xmm2
	vpmovmskb	%xmm2, %r12d
	testl	$32768, %r12d
	cmovnel	%r9d, %ebp
	movl	%ebp, (%rcx,%r8,4)
	vmovd	%xmm0, %ebp
	testl	$16384, %r12d
	cmovnel	%r9d, %r11d
	testl	$8192, %r12d
	cmovnel	%r9d, %edi
	movl	%r11d, 4096(%rcx,%r8,4)
	vmovd	%xmm1, %r11d
	testl	$4096, %r12d
	cmovnel	%r9d, %eax
	movl	%edi, 8192(%rcx,%r8,4)
	testl	$2048, %r12d
	cmovnel	%r9d, %ebp
	movl	%eax, 12288(%rcx,%r8,4)
	testl	$1024, %r12d
	cmovnel	%r9d, %ebx
	movl	%ebp, 16384(%rcx,%r8,4)
	testl	$512, %r12d
	cmovnel	%r9d, %r10d
	movl	%ebx, 20480(%rcx,%r8,4)
	testl	$256, %r12d
	cmovnel	%r9d, %esi
	movl	%r10d, 24576(%rcx,%r8,4)
	testb	%r12b, %r12b
	cmovsl	%r9d, %r13d
	movl	%esi, 28672(%rcx,%r8,4)
	testb	$64, %r12b
	cmovnel	%r9d, %edx
	movl	%r13d, 32768(%rcx,%r8,4)
	testb	$32, %r12b
	movl	64(%rsp), %eax
	cmovnel	%r9d, %eax
	movl	%edx, 36864(%rcx,%r8,4)
	testb	$16, %r12b
	cmovnel	%r9d, %r14d
	movl	%eax, 40960(%rcx,%r8,4)
	testb	$8, %r12b
	cmovnel	%r9d, %r11d
	movl	%r14d, 45056(%rcx,%r8,4)
	testb	$4, %r12b
	cmovnel	%r9d, %r15d
	movl	%r11d, 49152(%rcx,%r8,4)
	testb	$2, %r12b
	movl	144(%rsp), %eax
	cmovnel	%r9d, %eax
	movl	%r15d, 53248(%rcx,%r8,4)
	testb	$1, %r12b
	movl	(%rsp), %edx
	cmovnel	%r9d, %edx
	movl	%eax, 57344(%rcx,%r8,4)
	movl	%edx, 61440(%rcx,%r8,4)
	incq	%r8
	cmpq	%r8, 1040(%rsp)
	jne	.LBB0_7
	jmp	.LBB0_8
	.p2align	4
.LBB0_9:
	movq	568(%rsp), %rax
	andq	$-8, %rax
	movq	880(%rsp), %rcx
	cmpq	%rax, %rcx
	jge	.LBB0_12
	movq	%rcx, %rdx
	movq	808(%rsp), %rax
	movq	872(%rsp), %rcx
	leaq	(%rax,%rcx,4), %r15
	leaq	28(,%rdx,4), %r14
	shlq	$2, %rdx
	andq	$-32, %r14
	subq	%rdx, %r14
	xorl	%ebx, %ebx
	.p2align	4
.LBB0_11:
	leaq	(%r15,%rbx), %rax
	movq	%rax, (%rsp)
	leaq	(%r15,%rbx), %rdi
	addq	$-1792, %rdi
	xorl	%esi, %esi
	movq	%r14, %rdx
	vzeroupper
	callq	memset@PLT
	leaq	(%r15,%rbx), %rdi
	addq	$-1536, %rdi
	xorl	%esi, %esi
	movq	%r14, %rdx
	callq	memset@PLT
	leaq	(%r15,%rbx), %rdi
	addq	$-1280, %rdi
	xorl	%esi, %esi
	movq	%r14, %rdx
	callq	memset@PLT
	leaq	(%r15,%rbx), %rdi
	addq	$-1024, %rdi
	xorl	%esi, %esi
	movq	%r14, %rdx
	callq	memset@PLT
	leaq	(%r15,%rbx), %rdi
	addq	$-768, %rdi
	xorl	%esi, %esi
	movq	%r14, %rdx
	callq	memset@PLT
	leaq	(%r15,%rbx), %rdi
	addq	$-512, %rdi
	xorl	%esi, %esi
	movq	%r14, %rdx
	callq	memset@PLT
	leaq	(%r15,%rbx), %rdi
	addq	$-256, %rdi
	xorl	%esi, %esi
	movq	%r14, %rdx
	callq	memset@PLT
	movq	(%rsp), %rdi
	xorl	%esi, %esi
	movq	%r14, %rdx
	callq	memset@PLT
	addq	$2048, %rbx
	cmpq	$65536, %rbx
	jne	.LBB0_11
.LBB0_12:
	cmpq	$8, 568(%rsp)
	movq	896(%rsp), %r8
	movq	856(%rsp), %r10
	vmovss	.LCPI0_5(%rip), %xmm1
	vmovss	.LCPI0_6(%rip), %xmm2
	movq	848(%rsp), %r11
	jl	.LBB0_27
	movq	824(%rsp), %rax
	movq	792(%rsp), %rcx
	movq	800(%rsp), %rdx
	movq	832(%rsp), %rsi
	xorl	%edi, %edi
	jmp	.LBB0_14
	.p2align	4
.LBB0_22:
	incq	%rdi
	addq	$4096, %rsi
	addq	$4096, %rdx
	addq	$4096, %rcx
	addq	$4096, %rax
	cmpq	$16, %rdi
	je	.LBB0_23
.LBB0_14:
	xorl	%r9d, %r9d
	testq	%r12, %r12
	jle	.LBB0_15
	.p2align	4
.LBB0_19:
	vmovups	(%rdx,%r9,4), %ymm1
	vmovups	%ymm1, 32(%rsp)
	vbroadcastss	.LCPI0_5(%rip), %ymm0
	vmulps	%ymm0, %ymm1, %ymm0
	vmovups	-3584(%rdx,%r9,4), %ymm2
	vmovups	%ymm2, 384(%rsp)
	vmovups	-3328(%rdx,%r9,4), %ymm4
	vmovups	%ymm4, 688(%rsp)
	vmovups	-3072(%rdx,%r9,4), %ymm3
	vmovups	%ymm3, 720(%rsp)
	vbroadcastss	.LCPI0_6(%rip), %ymm1
	vmulps	%ymm1, %ymm2, %ymm1
	vaddps	%ymm0, %ymm1, %ymm0
	vmovups	%ymm0, 144(%rsp)
	vmovups	-256(%rdx,%r9,4), %ymm1
	vmovups	%ymm1, 352(%rsp)
	vbroadcastss	.LCPI0_0(%rip), %ymm0
	vmulps	%ymm0, %ymm1, %ymm0
	vbroadcastss	.LCPI0_1(%rip), %ymm1
	vmulps	%ymm1, %ymm4, %ymm1
	vaddps	%ymm0, %ymm1, %ymm0
	vmovups	%ymm0, 240(%rsp)
	vmovups	-512(%rdx,%r9,4), %ymm14
	vbroadcastss	.LCPI0_7(%rip), %ymm0
	vmulps	%ymm0, %ymm14, %ymm0
	vbroadcastss	.LCPI0_8(%rip), %ymm1
	vmulps	%ymm1, %ymm3, %ymm3
	vaddps	%ymm0, %ymm3, %ymm0
	vmovups	%ymm0, 208(%rsp)
	vmovups	-2816(%rdx,%r9,4), %ymm15
	vmovups	-768(%rdx,%r9,4), %ymm5
	vbroadcastss	.LCPI0_23(%rip), %ymm0
	vmulps	%ymm0, %ymm5, %ymm1
	vbroadcastss	.LCPI0_24(%rip), %ymm0
	vmulps	%ymm0, %ymm15, %ymm8
	vaddps	%ymm1, %ymm8, %ymm0
	vmovups	%ymm0, (%rsp)
	vmovups	-2560(%rdx,%r9,4), %ymm10
	vmovups	-1024(%rdx,%r9,4), %ymm3
	vbroadcastss	.LCPI0_9(%rip), %ymm0
	vmulps	%ymm0, %ymm3, %ymm1
	vbroadcastss	.LCPI0_10(%rip), %ymm0
	vmulps	%ymm0, %ymm10, %ymm8
	vaddps	%ymm1, %ymm8, %ymm0
	vmovups	%ymm0, 1088(%rsp)
	vmovups	-2304(%rdx,%r9,4), %ymm8
	vmovups	-1280(%rdx,%r9,4), %ymm1
	vbroadcastss	.LCPI0_2(%rip), %ymm13
	vmulps	%ymm1, %ymm13, %ymm0
	vbroadcastss	.LCPI0_3(%rip), %ymm12
	vmulps	%ymm12, %ymm8, %ymm9
	vaddps	%ymm0, %ymm9, %ymm0
	vmovups	%ymm0, 1056(%rsp)
	vmovups	-2048(%rdx,%r9,4), %ymm9
	vmovups	-1536(%rdx,%r9,4), %ymm0
	vbroadcastss	.LCPI0_11(%rip), %ymm6
	vmulps	%ymm6, %ymm0, %ymm2
	vbroadcastss	.LCPI0_12(%rip), %ymm4
	vmulps	%ymm4, %ymm9, %ymm7
	vaddps	%ymm2, %ymm7, %ymm11
	vmulps	%ymm4, %ymm0, %ymm0
	vmulps	%ymm6, %ymm9, %ymm7
	vsubps	%ymm7, %ymm0, %ymm0
	vmovups	%ymm0, 448(%rsp)
	vmulps	%ymm1, %ymm12, %ymm0
	vmulps	%ymm13, %ymm8, %ymm1
	vsubps	%ymm0, %ymm1, %ymm0
	vmovups	%ymm0, 416(%rsp)
	vbroadcastss	.LCPI0_10(%rip), %ymm0
	vmulps	%ymm0, %ymm3, %ymm0
	vbroadcastss	.LCPI0_9(%rip), %ymm1
	vmulps	%ymm1, %ymm10, %ymm1
	vsubps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, 752(%rsp)
	vbroadcastss	.LCPI0_24(%rip), %ymm8
	vmulps	%ymm5, %ymm8, %ymm0
	vbroadcastss	.LCPI0_23(%rip), %ymm13
	vmulps	%ymm13, %ymm15, %ymm1
	vsubps	%ymm0, %ymm1, %ymm0
	vmovups	%ymm0, 64(%rsp)
	vbroadcastss	.LCPI0_8(%rip), %ymm0
	vmulps	%ymm0, %ymm14, %ymm0
	vbroadcastss	.LCPI0_7(%rip), %ymm1
	vmulps	720(%rsp), %ymm1, %ymm1
	vsubps	%ymm1, %ymm0, %ymm10
	vbroadcastss	.LCPI0_1(%rip), %ymm0
	vmulps	352(%rsp), %ymm0, %ymm0
	vbroadcastss	.LCPI0_0(%rip), %ymm1
	vmulps	688(%rsp), %ymm1, %ymm1
	vbroadcastss	.LCPI0_22(%rip), %ymm2
	vmulps	-3840(%rdx,%r9,4), %ymm2, %ymm3
	vsubps	%ymm0, %ymm1, %ymm14
	vbroadcastss	.LCPI0_6(%rip), %ymm0
	vmulps	32(%rsp), %ymm0, %ymm0
	vbroadcastss	.LCPI0_5(%rip), %ymm1
	vmulps	384(%rsp), %ymm1, %ymm1
	vsubps	%ymm1, %ymm0, %ymm15
	vmulps	-1792(%rdx,%r9,4), %ymm2, %ymm0
	vaddps	%ymm0, %ymm3, %ymm1
	vsubps	%ymm0, %ymm3, %ymm4
	vmovups	144(%rsp), %ymm3
	vaddps	%ymm3, %ymm11, %ymm0
	vsubps	%ymm11, %ymm3, %ymm7
	vmovups	240(%rsp), %ymm5
	vmovups	1056(%rsp), %ymm6
	vaddps	%ymm6, %ymm5, %ymm3
	vmovups	%ymm3, 384(%rsp)
	vsubps	%ymm6, %ymm5, %ymm9
	vmovups	208(%rsp), %ymm5
	vmovups	1088(%rsp), %ymm6
	vaddps	%ymm6, %ymm5, %ymm3
	vsubps	%ymm6, %ymm5, %ymm12
	vmulps	(%rsp), %ymm2, %ymm5
	vaddps	%ymm1, %ymm5, %ymm6
	vmovups	%ymm6, 352(%rsp)
	vsubps	%ymm5, %ymm1, %ymm1
	vaddps	%ymm0, %ymm3, %ymm5
	vmovups	%ymm5, 208(%rsp)
	vsubps	%ymm3, %ymm0, %ymm0
	vaddps	%ymm0, %ymm1, %ymm3
	vmovups	%ymm3, 32(%rsp)
	vsubps	%ymm0, %ymm1, %ymm0
	vmovups	%ymm0, (%rsp)
	vmovaps	%ymm13, %ymm0
	vmulps	%ymm13, %ymm12, %ymm1
	vmulps	%ymm7, %ymm8, %ymm13
	vaddps	%ymm1, %ymm13, %ymm1
	vmulps	%ymm8, %ymm12, %ymm12
	vmovaps	%ymm8, %ymm5
	vmulps	%ymm0, %ymm7, %ymm7
	vmovaps	%ymm0, %ymm11
	vsubps	%ymm7, %ymm12, %ymm7
	vmulps	%ymm2, %ymm4, %ymm6
	vmulps	%ymm2, %ymm9, %ymm9
	vaddps	%ymm6, %ymm9, %ymm12
	vsubps	%ymm9, %ymm6, %ymm6
	vbroadcastss	.LCPI0_4(%rip), %ymm4
	vmulps	%ymm4, %ymm1, %ymm1
	vbroadcastss	.LCPI0_25(%rip), %ymm3
	vmulps	%ymm3, %ymm12, %ymm9
	vaddps	%ymm1, %ymm9, %ymm13
	vsubps	%ymm1, %ymm9, %ymm12
	vmulps	%ymm4, %ymm6, %ymm6
	vbroadcastss	.LCPI0_26(%rip), %ymm1
	vmulps	%ymm1, %ymm7, %ymm7
	vsubps	%ymm7, %ymm6, %ymm0
	vmovups	%ymm0, 240(%rsp)
	vaddps	%ymm7, %ymm6, %ymm0
	vmovups	%ymm0, 144(%rsp)
	vmovups	448(%rsp), %ymm0
	vaddps	%ymm0, %ymm15, %ymm7
	vsubps	%ymm15, %ymm0, %ymm15
	vmovups	416(%rsp), %ymm6
	vaddps	%ymm6, %ymm14, %ymm0
	vsubps	%ymm14, %ymm6, %ymm9
	vmovups	752(%rsp), %ymm6
	vaddps	%ymm6, %ymm10, %ymm8
	vsubps	%ymm10, %ymm6, %ymm10
	vmovaps	%ymm11, %ymm6
	vmulps	%ymm7, %ymm11, %ymm11
	vmulps	%ymm5, %ymm8, %ymm14
	vaddps	%ymm11, %ymm14, %ymm11
	vmulps	%ymm5, %ymm7, %ymm7
	vmulps	%ymm6, %ymm8, %ymm8
	vsubps	%ymm8, %ymm7, %ymm8
	vmulps	64(%rsp), %ymm2, %ymm7
	vmulps	%ymm2, %ymm7, %ymm7
	vmulps	%ymm2, %ymm0, %ymm0
	vaddps	%ymm0, %ymm7, %ymm14
	vsubps	%ymm0, %ymm7, %ymm0
	vmulps	%ymm4, %ymm11, %ymm11
	vmulps	%ymm3, %ymm14, %ymm14
	vaddps	%ymm11, %ymm14, %ymm7
	vsubps	%ymm11, %ymm14, %ymm11
	vmulps	%ymm4, %ymm0, %ymm0
	vmulps	%ymm1, %ymm8, %ymm14
	vsubps	%ymm14, %ymm0, %ymm8
	vaddps	%ymm0, %ymm14, %ymm0
	vaddps	%ymm15, %ymm10, %ymm14
	vsubps	%ymm10, %ymm15, %ymm10
	vmulps	%ymm2, %ymm9, %ymm15
	vaddps	%ymm14, %ymm15, %ymm9
	vsubps	%ymm14, %ymm15, %ymm14
	vmulps	384(%rsp), %ymm2, %ymm2
	vmovups	352(%rsp), %ymm1
	vsubps	%ymm2, %ymm1, %ymm15
	vaddps	%ymm1, %ymm2, %ymm2
	vmulps	%ymm3, %ymm2, %ymm6
	vmulps	208(%rsp), %ymm4, %ymm2
	vaddps	%ymm6, %ymm2, %ymm5
	vmovups	%ymm5, -3840(%rsi,%r9,4)
	vaddps	%ymm11, %ymm13, %ymm5
	vbroadcastss	.LCPI0_15(%rip), %ymm1
	vmulps	%ymm1, %ymm5, %ymm5
	vmovups	%ymm5, -3584(%rsi,%r9,4)
	vsubps	%ymm11, %ymm13, %ymm5
	vmulps	32(%rsp), %ymm4, %ymm3
	vmulps	%ymm4, %ymm14, %ymm11
	vmulps	%ymm1, %ymm5, %ymm5
	vmovups	%ymm5, -3328(%rsi,%r9,4)
	vsubps	%ymm11, %ymm3, %ymm5
	vmulps	%ymm1, %ymm5, %ymm5
	vmovups	%ymm5, -3072(%rsi,%r9,4)
	vaddps	%ymm3, %ymm11, %ymm3
	vmulps	240(%rsp), %ymm1, %ymm5
	vmulps	%ymm1, %ymm0, %ymm0
	vmulps	%ymm1, %ymm3, %ymm3
	vmovups	%ymm3, -2816(%rsi,%r9,4)
	vsubps	%ymm0, %ymm5, %ymm3
	vmulps	%ymm1, %ymm3, %ymm3
	vmovups	%ymm3, -2560(%rsi,%r9,4)
	vaddps	%ymm0, %ymm5, %ymm0
	vmulps	%ymm4, %ymm15, %ymm3
	vbroadcastss	.LCPI0_26(%rip), %ymm5
	vmulps	%ymm5, %ymm10, %ymm5
	vmulps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, -2304(%rsi,%r9,4)
	vaddps	%ymm3, %ymm5, %ymm0
	vmulps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, -2048(%rsi,%r9,4)
	vsubps	%ymm5, %ymm3, %ymm0
	vmulps	144(%rsp), %ymm1, %ymm3
	vmulps	%ymm1, %ymm8, %ymm5
	vmulps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, -1792(%rsi,%r9,4)
	vaddps	%ymm5, %ymm3, %ymm0
	vmulps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, -1536(%rsi,%r9,4)
	vsubps	%ymm5, %ymm3, %ymm0
	vmulps	(%rsp), %ymm4, %ymm3
	vmulps	%ymm4, %ymm9, %ymm5
	vmulps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, -1280(%rsi,%r9,4)
	vaddps	%ymm5, %ymm3, %ymm0
	vmulps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, -1024(%rsi,%r9,4)
	vsubps	%ymm5, %ymm3, %ymm0
	vmulps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, -768(%rsi,%r9,4)
	vsubps	%ymm7, %ymm12, %ymm0
	vmulps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, -512(%rsi,%r9,4)
	vaddps	%ymm7, %ymm12, %ymm0
	vmulps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, -256(%rsi,%r9,4)
	vsubps	%ymm2, %ymm6, %ymm0
	vmovups	%ymm0, (%rsi,%r9,4)
	addq	$8, %r9
	cmpq	%r9, %rbp
	jne	.LBB0_19
	movq	%rbp, %r9
	cmpq	%rbp, %r13
	vmovss	.LCPI0_0(%rip), %xmm5
	vmovss	.LCPI0_1(%rip), %xmm6
	vmovss	.LCPI0_2(%rip), %xmm7
	vmovss	.LCPI0_5(%rip), %xmm1
	vmovss	.LCPI0_6(%rip), %xmm2
	vmovss	.LCPI0_7(%rip), %xmm8
	vmovd	.LCPI0_8(%rip), %xmm3
	vmovss	.LCPI0_9(%rip), %xmm9
	vmovss	.LCPI0_10(%rip), %xmm13
	vmovss	.LCPI0_22(%rip), %xmm10
	jne	.LBB0_21
	jmp	.LBB0_22
	.p2align	4
.LBB0_15:
	vmovss	.LCPI0_0(%rip), %xmm5
	vmovss	.LCPI0_1(%rip), %xmm6
	vmovss	.LCPI0_2(%rip), %xmm7
	vmovss	.LCPI0_7(%rip), %xmm8
	vmovss	.LCPI0_9(%rip), %xmm9
	vmovss	.LCPI0_10(%rip), %xmm13
	vmovss	.LCPI0_22(%rip), %xmm10
	.p2align	4
.LBB0_21:
	vmovss	1792(%rcx,%r9,4), %xmm0
	vmovss	%xmm0, 144(%rsp)
	vmulss	%xmm1, %xmm0, %xmm0
	vmovss	-1792(%rcx,%r9,4), %xmm1
	vmovss	%xmm1, 416(%rsp)
	vmovss	-1536(%rcx,%r9,4), %xmm3
	vmovss	%xmm3, 752(%rsp)
	vmulss	%xmm2, %xmm1, %xmm1
	vaddss	%xmm0, %xmm1, %xmm0
	vmovss	%xmm0, 64(%rsp)
	vmovss	1536(%rcx,%r9,4), %xmm0
	vmovss	%xmm0, 688(%rsp)
	vmulss	%xmm5, %xmm0, %xmm0
	vmulss	%xmm6, %xmm3, %xmm1
	vaddss	%xmm0, %xmm1, %xmm0
	vmovss	%xmm0, 32(%rsp)
	vmovss	-1280(%rcx,%r9,4), %xmm1
	vmovss	%xmm1, 1056(%rsp)
	vmovss	1280(%rcx,%r9,4), %xmm14
	vmulss	%xmm8, %xmm14, %xmm0
	vmulss	.LCPI0_8(%rip), %xmm1, %xmm3
	vaddss	%xmm0, %xmm3, %xmm0
	vmovss	%xmm0, 240(%rsp)
	vmovss	-1024(%rcx,%r9,4), %xmm12
	vmovss	1024(%rcx,%r9,4), %xmm11
	vmovss	.LCPI0_23(%rip), %xmm15
	vmulss	%xmm15, %xmm11, %xmm1
	vmovss	.LCPI0_24(%rip), %xmm15
	vmulss	%xmm15, %xmm12, %xmm8
	vaddss	%xmm1, %xmm8, %xmm0
	vmovss	%xmm0, (%rsp)
	vmovss	-768(%rcx,%r9,4), %xmm6
	vmovss	768(%rcx,%r9,4), %xmm5
	vmulss	%xmm5, %xmm9, %xmm1
	vmulss	%xmm6, %xmm13, %xmm8
	vaddss	%xmm1, %xmm8, %xmm0
	vmovss	%xmm0, 720(%rsp)
	vmovss	-512(%rcx,%r9,4), %xmm8
	vmovss	512(%rcx,%r9,4), %xmm1
	vmulss	%xmm7, %xmm1, %xmm0
	vmulss	.LCPI0_3(%rip), %xmm8, %xmm9
	vaddss	%xmm0, %xmm9, %xmm13
	vmovss	-256(%rcx,%r9,4), %xmm9
	vmovss	256(%rcx,%r9,4), %xmm0
	vmovss	.LCPI0_11(%rip), %xmm4
	vmulss	%xmm4, %xmm0, %xmm2
	vmovss	.LCPI0_12(%rip), %xmm7
	vmovaps	%xmm10, %xmm3
	vmovaps	%xmm7, %xmm10
	vmulss	%xmm7, %xmm9, %xmm7
	vaddss	%xmm2, %xmm7, %xmm2
	vmulss	%xmm0, %xmm10, %xmm0
	vmovaps	%xmm3, %xmm10
	vmulss	%xmm4, %xmm9, %xmm7
	vsubss	%xmm7, %xmm0, %xmm0
	vmovss	%xmm0, 448(%rsp)
	vmulss	.LCPI0_3(%rip), %xmm1, %xmm0
	vmulss	.LCPI0_2(%rip), %xmm8, %xmm1
	vsubss	%xmm0, %xmm1, %xmm0
	vmovss	%xmm0, 352(%rsp)
	vmulss	.LCPI0_10(%rip), %xmm5, %xmm0
	vmulss	.LCPI0_9(%rip), %xmm6, %xmm1
	vsubss	%xmm1, %xmm0, %xmm0
	vmovss	%xmm0, 208(%rsp)
	vmulss	%xmm15, %xmm11, %xmm0
	vmovss	.LCPI0_23(%rip), %xmm6
	vmulss	%xmm6, %xmm12, %xmm1
	vsubss	%xmm0, %xmm1, %xmm0
	vmovss	%xmm0, 384(%rsp)
	vmulss	.LCPI0_8(%rip), %xmm14, %xmm0
	vmovss	1056(%rsp), %xmm1
	vmulss	.LCPI0_7(%rip), %xmm1, %xmm1
	vsubss	%xmm1, %xmm0, %xmm11
	vmovss	688(%rsp), %xmm0
	vmulss	.LCPI0_1(%rip), %xmm0, %xmm0
	vmovss	752(%rsp), %xmm1
	vmulss	.LCPI0_0(%rip), %xmm1, %xmm1
	vmulss	-2048(%rcx,%r9,4), %xmm3, %xmm3
	vsubss	%xmm0, %xmm1, %xmm14
	vmovss	144(%rsp), %xmm0
	vmulss	.LCPI0_6(%rip), %xmm0, %xmm0
	vmovss	416(%rsp), %xmm1
	vmulss	.LCPI0_5(%rip), %xmm1, %xmm1
	vsubss	%xmm1, %xmm0, %xmm4
	vmulss	(%rcx,%r9,4), %xmm10, %xmm0
	vaddss	%xmm0, %xmm3, %xmm1
	vsubss	%xmm0, %xmm3, %xmm8
	vmovss	64(%rsp), %xmm3
	vaddss	%xmm2, %xmm3, %xmm0
	vsubss	%xmm2, %xmm3, %xmm7
	vmovss	32(%rsp), %xmm3
	vaddss	%xmm3, %xmm13, %xmm2
	vmovss	%xmm2, 144(%rsp)
	vsubss	%xmm13, %xmm3, %xmm9
	vmovss	240(%rsp), %xmm2
	vmovss	720(%rsp), %xmm5
	vaddss	%xmm5, %xmm2, %xmm3
	vsubss	%xmm5, %xmm2, %xmm12
	vmulss	(%rsp), %xmm10, %xmm5
	vaddss	%xmm1, %xmm5, %xmm2
	vmovss	%xmm2, 240(%rsp)
	vsubss	%xmm5, %xmm1, %xmm1
	vaddss	%xmm0, %xmm3, %xmm5
	vsubss	%xmm3, %xmm0, %xmm0
	vaddss	%xmm0, %xmm1, %xmm2
	vmovss	%xmm2, 64(%rsp)
	vsubss	%xmm0, %xmm1, %xmm0
	vmovss	%xmm0, (%rsp)
	vmovaps	%xmm6, %xmm2
	vmulss	%xmm6, %xmm12, %xmm1
	vmulss	%xmm7, %xmm15, %xmm13
	vaddss	%xmm1, %xmm13, %xmm1
	vmulss	%xmm15, %xmm12, %xmm12
	vmulss	%xmm6, %xmm7, %xmm7
	vsubss	%xmm7, %xmm12, %xmm7
	vmulss	%xmm10, %xmm8, %xmm6
	vmulss	%xmm10, %xmm9, %xmm9
	vaddss	%xmm6, %xmm9, %xmm12
	vsubss	%xmm9, %xmm6, %xmm6
	vmulss	.LCPI0_4(%rip), %xmm1, %xmm1
	vmovss	.LCPI0_25(%rip), %xmm3
	vmulss	%xmm3, %xmm12, %xmm9
	vaddss	%xmm1, %xmm9, %xmm13
	vsubss	%xmm1, %xmm9, %xmm1
	vmulss	.LCPI0_4(%rip), %xmm6, %xmm6
	vmulss	.LCPI0_26(%rip), %xmm7, %xmm7
	vsubss	%xmm7, %xmm6, %xmm12
	vaddss	%xmm7, %xmm6, %xmm0
	vmovss	%xmm0, 32(%rsp)
	vmovss	448(%rsp), %xmm0
	vaddss	%xmm0, %xmm4, %xmm7
	vsubss	%xmm4, %xmm0, %xmm6
	vmovss	352(%rsp), %xmm4
	vaddss	%xmm4, %xmm14, %xmm0
	vsubss	%xmm14, %xmm4, %xmm9
	vmovss	208(%rsp), %xmm4
	vaddss	%xmm4, %xmm11, %xmm8
	vsubss	%xmm11, %xmm4, %xmm4
	vmulss	%xmm2, %xmm7, %xmm11
	vmulss	%xmm15, %xmm8, %xmm14
	vaddss	%xmm11, %xmm14, %xmm11
	vmulss	%xmm7, %xmm15, %xmm7
	vmulss	%xmm2, %xmm8, %xmm8
	vsubss	%xmm8, %xmm7, %xmm8
	vmulss	384(%rsp), %xmm10, %xmm7
	vmulss	%xmm7, %xmm10, %xmm7
	vmulss	%xmm0, %xmm10, %xmm0
	vaddss	%xmm0, %xmm7, %xmm14
	vsubss	%xmm0, %xmm7, %xmm0
	vmulss	.LCPI0_4(%rip), %xmm11, %xmm11
	vmulss	%xmm3, %xmm14, %xmm14
	vaddss	%xmm11, %xmm14, %xmm7
	vsubss	%xmm11, %xmm14, %xmm11
	vmulss	.LCPI0_4(%rip), %xmm0, %xmm0
	vmulss	.LCPI0_26(%rip), %xmm8, %xmm14
	vsubss	%xmm14, %xmm0, %xmm8
	vaddss	%xmm0, %xmm14, %xmm0
	vaddss	%xmm6, %xmm4, %xmm14
	vsubss	%xmm4, %xmm6, %xmm4
	vmulss	%xmm10, %xmm9, %xmm15
	vaddss	%xmm14, %xmm15, %xmm9
	vsubss	%xmm14, %xmm15, %xmm14
	vmulss	144(%rsp), %xmm10, %xmm2
	vmovss	240(%rsp), %xmm6
	vsubss	%xmm2, %xmm6, %xmm15
	vaddss	%xmm6, %xmm2, %xmm2
	vmulss	%xmm3, %xmm2, %xmm6
	vmulss	.LCPI0_4(%rip), %xmm5, %xmm2
	vaddss	%xmm6, %xmm2, %xmm5
	vmovss	%xmm5, -2048(%rax,%r9,4)
	vaddss	%xmm11, %xmm13, %xmm5
	vmulss	.LCPI0_15(%rip), %xmm5, %xmm5
	vmovss	%xmm5, -1792(%rax,%r9,4)
	vsubss	%xmm11, %xmm13, %xmm5
	vmovss	64(%rsp), %xmm3
	vmulss	.LCPI0_4(%rip), %xmm3, %xmm3
	vmulss	.LCPI0_4(%rip), %xmm14, %xmm11
	vmulss	.LCPI0_15(%rip), %xmm5, %xmm5
	vmovss	%xmm5, -1536(%rax,%r9,4)
	vsubss	%xmm11, %xmm3, %xmm5
	vmulss	.LCPI0_15(%rip), %xmm5, %xmm5
	vmovss	%xmm5, -1280(%rax,%r9,4)
	vaddss	%xmm3, %xmm11, %xmm3
	vmovss	.LCPI0_26(%rip), %xmm11
	vmulss	.LCPI0_15(%rip), %xmm12, %xmm5
	vmovss	.LCPI0_10(%rip), %xmm13
	vmulss	.LCPI0_15(%rip), %xmm0, %xmm0
	vmulss	.LCPI0_15(%rip), %xmm3, %xmm3
	vmovss	%xmm3, -1024(%rax,%r9,4)
	vsubss	%xmm0, %xmm5, %xmm3
	vmulss	.LCPI0_15(%rip), %xmm3, %xmm3
	vmovss	%xmm3, -768(%rax,%r9,4)
	vaddss	%xmm0, %xmm5, %xmm0
	vmulss	.LCPI0_4(%rip), %xmm15, %xmm3
	vmulss	%xmm4, %xmm11, %xmm5
	vmovss	.LCPI0_15(%rip), %xmm4
	vmulss	%xmm4, %xmm0, %xmm0
	vmovss	%xmm0, -512(%rax,%r9,4)
	vaddss	%xmm3, %xmm5, %xmm0
	vmulss	%xmm4, %xmm0, %xmm0
	vmovss	%xmm0, -256(%rax,%r9,4)
	vsubss	%xmm5, %xmm3, %xmm0
	vmulss	32(%rsp), %xmm4, %xmm3
	vmulss	%xmm4, %xmm8, %xmm5
	vmovss	.LCPI0_4(%rip), %xmm8
	vmulss	%xmm4, %xmm0, %xmm0
	vmovss	%xmm0, (%rax,%r9,4)
	vaddss	%xmm5, %xmm3, %xmm0
	vmulss	%xmm4, %xmm0, %xmm0
	vmovss	%xmm0, 256(%rax,%r9,4)
	vsubss	%xmm5, %xmm3, %xmm0
	vmulss	(%rsp), %xmm8, %xmm3
	vmulss	%xmm8, %xmm9, %xmm5
	vmovss	.LCPI0_9(%rip), %xmm9
	vmovss	.LCPI0_7(%rip), %xmm8
	vmulss	%xmm4, %xmm0, %xmm0
	vmovss	%xmm0, 512(%rax,%r9,4)
	vaddss	%xmm5, %xmm3, %xmm0
	vmulss	%xmm4, %xmm0, %xmm0
	vmovss	%xmm0, 768(%rax,%r9,4)
	vsubss	%xmm5, %xmm3, %xmm0
	vmovss	.LCPI0_0(%rip), %xmm5
	vmovd	.LCPI0_8(%rip), %xmm3
	vmulss	%xmm4, %xmm0, %xmm0
	vmovss	%xmm0, 1024(%rax,%r9,4)
	vsubss	%xmm7, %xmm1, %xmm0
	vmulss	%xmm4, %xmm0, %xmm0
	vmovss	%xmm0, 1280(%rax,%r9,4)
	vaddss	%xmm7, %xmm1, %xmm0
	vmovss	.LCPI0_2(%rip), %xmm7
	vmovss	.LCPI0_5(%rip), %xmm1
	vmulss	%xmm4, %xmm0, %xmm0
	vmovss	%xmm0, 1536(%rax,%r9,4)
	vsubss	%xmm2, %xmm6, %xmm0
	vmovss	.LCPI0_1(%rip), %xmm6
	vmovss	.LCPI0_6(%rip), %xmm2
	vmovss	%xmm0, 1792(%rax,%r9,4)
	incq	%r9
	cmpq	%r9, %r13
	jne	.LBB0_21
	jmp	.LBB0_22
	.p2align	4
.LBB0_23:
	movq	840(%rsp), %rax
	movq	%r8, %rcx
	xorl	%edx, %edx
	vmovss	.LCPI0_0(%rip), %xmm6
	vmovss	.LCPI0_1(%rip), %xmm13
	vmovss	.LCPI0_2(%rip), %xmm11
	vmovss	.LCPI0_7(%rip), %xmm14
	vmovss	.LCPI0_9(%rip), %xmm8
	.p2align	4
.LBB0_24:
	xorl	%esi, %esi
	.p2align	4
.LBB0_25:
	vmovss	-57344(%rax,%rsi,4), %xmm4
	vmovss	%xmm4, 352(%rsp)
	vmovss	(%rax,%rsi,4), %xmm0
	vmovss	%xmm0, 240(%rsp)
	vmulss	%xmm1, %xmm0, %xmm0
	vmovss	-53248(%rax,%rsi,4), %xmm5
	vmovss	%xmm5, 448(%rsp)
	vmulss	%xmm2, %xmm4, %xmm1
	vmovss	-4096(%rax,%rsi,4), %xmm2
	vmovss	%xmm2, 416(%rsp)
	vmulss	%xmm6, %xmm2, %xmm2
	vmulss	%xmm5, %xmm13, %xmm5
	vaddss	%xmm0, %xmm1, %xmm0
	vmovss	%xmm0, 144(%rsp)
	vmovss	-49152(%rax,%rsi,4), %xmm10
	vmovss	-8192(%rax,%rsi,4), %xmm9
	vmulss	%xmm14, %xmm9, %xmm0
	vaddss	%xmm2, %xmm5, %xmm1
	vmovss	%xmm1, 32(%rsp)
	vmulss	%xmm3, %xmm10, %xmm2
	vmovss	-45056(%rax,%rsi,4), %xmm15
	vmovss	-12288(%rax,%rsi,4), %xmm5
	vaddss	%xmm0, %xmm2, %xmm0
	vmovss	%xmm0, 208(%rsp)
	vmovss	.LCPI0_23(%rip), %xmm0
	vmulss	%xmm0, %xmm5, %xmm0
	vmovss	.LCPI0_24(%rip), %xmm1
	vmulss	%xmm1, %xmm15, %xmm2
	vmovss	-40960(%rax,%rsi,4), %xmm7
	vaddss	%xmm0, %xmm2, %xmm0
	vmovss	%xmm0, (%rsp)
	vmovss	-16384(%rax,%rsi,4), %xmm3
	vmulss	%xmm3, %xmm8, %xmm2
	vmovss	.LCPI0_10(%rip), %xmm0
	vmulss	%xmm0, %xmm7, %xmm8
	vaddss	%xmm2, %xmm8, %xmm12
	vmovss	-36864(%rax,%rsi,4), %xmm8
	vmovss	-20480(%rax,%rsi,4), %xmm1
	vmulss	%xmm1, %xmm11, %xmm14
	vmovss	.LCPI0_3(%rip), %xmm0
	vmulss	%xmm0, %xmm8, %xmm13
	vaddss	%xmm14, %xmm13, %xmm14
	vmovss	-32768(%rax,%rsi,4), %xmm13
	vmovss	-24576(%rax,%rsi,4), %xmm0
	vmovss	.LCPI0_11(%rip), %xmm6
	vmulss	%xmm6, %xmm0, %xmm2
	vmovss	.LCPI0_12(%rip), %xmm4
	vmulss	%xmm4, %xmm13, %xmm11
	vaddss	%xmm2, %xmm11, %xmm2
	vmulss	%xmm4, %xmm0, %xmm0
	vmulss	%xmm6, %xmm13, %xmm11
	vsubss	%xmm11, %xmm0, %xmm0
	vmovss	%xmm0, 64(%rsp)
	vmulss	.LCPI0_3(%rip), %xmm1, %xmm0
	vmulss	.LCPI0_2(%rip), %xmm8, %xmm1
	vsubss	%xmm0, %xmm1, %xmm8
	vmulss	.LCPI0_10(%rip), %xmm3, %xmm0
	vmulss	.LCPI0_9(%rip), %xmm7, %xmm1
	vsubss	%xmm1, %xmm0, %xmm7
	vmulss	.LCPI0_24(%rip), %xmm5, %xmm0
	vmovss	.LCPI0_23(%rip), %xmm11
	vmulss	%xmm11, %xmm15, %xmm1
	vsubss	%xmm0, %xmm1, %xmm0
	vmovss	%xmm0, 384(%rsp)
	vmulss	.LCPI0_8(%rip), %xmm9, %xmm0
	vmulss	.LCPI0_7(%rip), %xmm10, %xmm1
	vsubss	%xmm1, %xmm0, %xmm9
	vmovss	416(%rsp), %xmm0
	vmulss	.LCPI0_1(%rip), %xmm0, %xmm0
	vmovss	448(%rsp), %xmm1
	vmulss	.LCPI0_0(%rip), %xmm1, %xmm1
	vsubss	%xmm0, %xmm1, %xmm10
	vmovss	.LCPI0_22(%rip), %xmm4
	vmulss	-61440(%rax,%rsi,4), %xmm4, %xmm0
	vmovss	240(%rsp), %xmm1
	vmulss	.LCPI0_6(%rip), %xmm1, %xmm1
	vmovss	352(%rsp), %xmm3
	vmulss	.LCPI0_5(%rip), %xmm3, %xmm3
	vsubss	%xmm3, %xmm1, %xmm3
	vmulss	-28672(%rax,%rsi,4), %xmm4, %xmm1
	vaddss	%xmm1, %xmm0, %xmm6
	vsubss	%xmm1, %xmm0, %xmm13
	vmovss	144(%rsp), %xmm0
	vaddss	%xmm2, %xmm0, %xmm1
	vsubss	%xmm2, %xmm0, %xmm15
	vmovss	32(%rsp), %xmm2
	vaddss	%xmm2, %xmm14, %xmm0
	vmovss	%xmm0, 240(%rsp)
	vsubss	%xmm14, %xmm2, %xmm14
	vmovss	208(%rsp), %xmm0
	vaddss	%xmm0, %xmm12, %xmm2
	vsubss	%xmm12, %xmm0, %xmm0
	vaddss	%xmm1, %xmm2, %xmm5
	vmovss	%xmm5, 32(%rsp)
	vsubss	%xmm2, %xmm1, %xmm1
	vmulss	(%rsp), %xmm4, %xmm2
	vaddss	%xmm6, %xmm2, %xmm5
	vmovss	%xmm5, 208(%rsp)
	vsubss	%xmm2, %xmm6, %xmm2
	vaddss	%xmm1, %xmm2, %xmm5
	vmovss	%xmm5, 144(%rsp)
	vsubss	%xmm1, %xmm2, %xmm1
	vmovss	%xmm1, (%rsp)
	vmulss	%xmm0, %xmm11, %xmm1
	vmovaps	%xmm11, %xmm6
	vmovss	.LCPI0_24(%rip), %xmm5
	vmulss	%xmm5, %xmm15, %xmm2
	vaddss	%xmm2, %xmm1, %xmm1
	vmovss	64(%rsp), %xmm11
	vaddss	%xmm3, %xmm11, %xmm2
	vsubss	%xmm3, %xmm11, %xmm11
	vaddss	%xmm8, %xmm10, %xmm12
	vsubss	%xmm10, %xmm8, %xmm3
	vmulss	%xmm5, %xmm0, %xmm0
	vmovaps	%xmm5, %xmm8
	vmovaps	%xmm6, %xmm5
	vmulss	%xmm6, %xmm15, %xmm6
	vsubss	%xmm6, %xmm0, %xmm6
	vmulss	%xmm4, %xmm13, %xmm0
	vmulss	%xmm4, %xmm14, %xmm10
	vaddss	%xmm0, %xmm10, %xmm13
	vsubss	%xmm10, %xmm0, %xmm10
	vaddss	%xmm7, %xmm9, %xmm14
	vsubss	%xmm9, %xmm7, %xmm0
	vmulss	%xmm5, %xmm2, %xmm7
	vmulss	%xmm8, %xmm14, %xmm9
	vaddss	%xmm7, %xmm9, %xmm7
	vmulss	%xmm2, %xmm8, %xmm2
	vmulss	%xmm5, %xmm14, %xmm9
	vsubss	%xmm9, %xmm2, %xmm9
	vmovss	.LCPI0_4(%rip), %xmm8
	vmulss	%xmm1, %xmm8, %xmm1
	vmovss	.LCPI0_25(%rip), %xmm5
	vmulss	%xmm5, %xmm13, %xmm2
	vaddss	%xmm2, %xmm1, %xmm14
	vsubss	%xmm1, %xmm2, %xmm1
	vmovss	%xmm1, 64(%rsp)
	vmulss	%xmm8, %xmm10, %xmm2
	vmovss	.LCPI0_26(%rip), %xmm1
	vmulss	%xmm1, %xmm6, %xmm6
	vsubss	%xmm6, %xmm2, %xmm10
	vaddss	%xmm6, %xmm2, %xmm6
	vmulss	384(%rsp), %xmm4, %xmm2
	vmulss	%xmm4, %xmm2, %xmm2
	vmulss	%xmm4, %xmm12, %xmm12
	vaddss	%xmm2, %xmm12, %xmm15
	vsubss	%xmm12, %xmm2, %xmm13
	vmulss	%xmm7, %xmm8, %xmm7
	vmulss	%xmm5, %xmm15, %xmm12
	vaddss	%xmm7, %xmm12, %xmm2
	vsubss	%xmm7, %xmm12, %xmm7
	vaddss	%xmm0, %xmm11, %xmm12
	vsubss	%xmm0, %xmm11, %xmm11
	vmulss	%xmm4, %xmm3, %xmm0
	vaddss	%xmm0, %xmm12, %xmm3
	vmovss	%xmm3, 384(%rsp)
	vsubss	%xmm12, %xmm0, %xmm0
	vmulss	240(%rsp), %xmm4, %xmm4
	vmovss	208(%rsp), %xmm3
	vsubss	%xmm4, %xmm3, %xmm12
	vaddss	%xmm3, %xmm4, %xmm3
	vmulss	%xmm5, %xmm3, %xmm3
	vaddss	(%rcx,%rsi,4), %xmm3, %xmm15
	vmulss	32(%rsp), %xmm8, %xmm4
	vaddss	%xmm4, %xmm15, %xmm5
	vmovss	%xmm5, (%rcx,%rsi,4)
	leaq	(%rcx,%rsi,4), %rdi
	vaddss	%xmm7, %xmm14, %xmm5
	vmovss	.LCPI0_15(%rip), %xmm15
	vmulss	%xmm5, %xmm15, %xmm5
	vaddss	(%rdi,%r10,4), %xmm5, %xmm5
	vmovss	%xmm5, (%rdi,%r10,4)
	vsubss	%xmm7, %xmm14, %xmm5
	vmovss	.LCPI0_7(%rip), %xmm14
	vmulss	144(%rsp), %xmm8, %xmm7
	vmulss	%xmm0, %xmm8, %xmm0
	vmulss	%xmm5, %xmm15, %xmm5
	vaddss	(%rdi,%r10,8), %xmm5, %xmm5
	leaq	(%rdi,%r11), %r9
	addq	%r11, %r9
	vmovss	%xmm5, (%rdi,%r10,8)
	vsubss	%xmm0, %xmm7, %xmm5
	vmulss	%xmm5, %xmm15, %xmm5
	vaddss	(%r9,%r10,4), %xmm5, %xmm5
	vmovss	%xmm5, (%r9,%r10,4)
	vmulss	%xmm8, %xmm13, %xmm5
	vmulss	%xmm1, %xmm9, %xmm9
	vaddss	%xmm0, %xmm7, %xmm7
	vaddss	%xmm5, %xmm9, %xmm13
	vsubss	%xmm9, %xmm5, %xmm0
	vmulss	%xmm15, %xmm10, %xmm5
	leaq	(%r11,%r11), %rdi
	addq	%r9, %rdi
	vmulss	%xmm15, %xmm13, %xmm9
	vmovss	.LCPI0_1(%rip), %xmm13
	vmulss	%xmm7, %xmm15, %xmm7
	vaddss	(%r9,%r10,8), %xmm7, %xmm7
	vmovss	%xmm7, (%r9,%r10,8)
	vsubss	%xmm9, %xmm5, %xmm7
	vmulss	%xmm7, %xmm15, %xmm7
	vaddss	(%rdi,%r10,4), %xmm7, %xmm7
	vmovss	%xmm7, (%rdi,%r10,4)
	vaddss	%xmm5, %xmm9, %xmm5
	leaq	(%rdi,%r10,4), %rdi
	vmulss	%xmm1, %xmm11, %xmm7
	vmovss	.LCPI0_2(%rip), %xmm11
	vmulss	%xmm5, %xmm15, %xmm5
	vaddss	(%r11,%rdi), %xmm5, %xmm5
	vmulss	%xmm8, %xmm12, %xmm9
	vmovss	%xmm5, (%r11,%rdi)
	vaddss	%xmm7, %xmm9, %xmm5
	vsubss	%xmm7, %xmm9, %xmm7
	leaq	(%rdi,%r11), %rdi
	vmulss	%xmm5, %xmm15, %xmm5
	vaddss	(%r11,%rdi), %xmm5, %xmm5
	vmovss	%xmm5, (%r11,%rdi)
	vmulss	%xmm6, %xmm15, %xmm5
	leaq	(%rdi,%r11), %rdi
	leaq	(%rdi,%r11), %r9
	vmulss	%xmm0, %xmm15, %xmm0
	vmulss	%xmm7, %xmm15, %xmm6
	vaddss	(%r11,%rdi), %xmm6, %xmm6
	vmovss	%xmm6, (%r11,%rdi)
	vaddss	%xmm0, %xmm5, %xmm6
	vmulss	%xmm6, %xmm15, %xmm6
	vaddss	(%r11,%r9), %xmm6, %xmm6
	vmovss	%xmm6, (%r11,%r9)
	vsubss	%xmm0, %xmm5, %xmm0
	leaq	(%r9,%r11), %rdi
	vmulss	(%rsp), %xmm8, %xmm5
	vmulss	%xmm0, %xmm15, %xmm0
	vaddss	(%r11,%rdi), %xmm0, %xmm0
	vmulss	384(%rsp), %xmm8, %xmm6
	vmovss	.LCPI0_9(%rip), %xmm8
	vmovss	%xmm0, (%r11,%rdi)
	vaddss	%xmm6, %xmm5, %xmm0
	vsubss	%xmm6, %xmm5, %xmm5
	vmovd	.LCPI0_0(%rip), %xmm6
	leaq	(%rdi,%r11), %rdi
	vmulss	%xmm0, %xmm15, %xmm0
	vaddss	(%r11,%rdi), %xmm0, %xmm0
	vmovss	%xmm0, (%r11,%rdi)
	leaq	(%rdi,%r11), %rdi
	vmulss	%xmm5, %xmm15, %xmm0
	vaddss	(%r11,%rdi), %xmm0, %xmm0
	vmovss	%xmm0, (%r11,%rdi)
	vmovss	64(%rsp), %xmm1
	vsubss	%xmm2, %xmm1, %xmm0
	vaddss	%xmm2, %xmm1, %xmm1
	vmovss	.LCPI0_6(%rip), %xmm2
	leaq	(%rdi,%r11), %rdi
	vmulss	%xmm0, %xmm15, %xmm0
	vaddss	(%r11,%rdi), %xmm0, %xmm0
	vmovss	%xmm0, (%r11,%rdi)
	leaq	(%rdi,%r11), %rdi
	vmulss	%xmm1, %xmm15, %xmm0
	vmovss	.LCPI0_5(%rip), %xmm1
	vaddss	(%r11,%rdi), %xmm0, %xmm0
	vmovss	%xmm0, (%r11,%rdi)
	addq	%r11, %rdi
	vaddss	(%r11,%rdi), %xmm3, %xmm0
	vmovd	.LCPI0_8(%rip), %xmm3
	vsubss	%xmm4, %xmm0, %xmm0
	vmovss	%xmm0, (%r11,%rdi)
	incq	%rsi
	cmpq	%rsi, %r13
	jne	.LBB0_25
	incq	%rdx
	addq	$-4, %rcx
	addq	$-256, %rax
	cmpq	$16, %rdx
	jne	.LBB0_24
	jmp	.LBB0_27
.LBB0_28:
	addq	$1128, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_dct16_avx2, .Lfunc_end0-ouro_dct16_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
