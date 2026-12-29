/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.long	0x3e8d42af
	.long	0x3e8d42af
	.long	0x3e8d42af
	.long	0x3e8d42af
.LCPI0_1:
	.long	0x3fb18a86
	.long	0x3fb18a86
	.long	0x3fb18a86
	.long	0x3fb18a86
.LCPI0_2:
	.long	0x3f49234e
	.long	0x3f49234e
	.long	0x3f49234e
	.long	0x3f49234e
.LCPI0_3:
	.long	0x3f968317
	.long	0x3f968317
	.long	0x3f968317
	.long	0x3f968317
.LCPI0_4:
	.long	0x3eb504f3
	.long	0x3eb504f3
	.long	0x3eb504f3
	.long	0x3eb504f3
.LCPI0_5:
	.long	0x3e43ef15
	.long	0x3e43ef15
	.long	0x3e43ef15
	.long	0x3e43ef15
.LCPI0_6:
	.long	0x3eec835e
	.long	0x3eec835e
	.long	0x3eec835e
	.long	0x3eec835e
.LCPI0_7:
	.long	0x3f3504f3
	.long	0x3f3504f3
	.long	0x3f3504f3
	.long	0x3f3504f3
.LCPI0_8:
	.long	0x7fffffff
	.long	0x7fffffff
	.long	0x7fffffff
	.long	0x7fffffff
.LCPI0_9:
	.long	0x3f49234e
	.long	0x3fb18a86
	.zero	4
	.zero	4
.LCPI0_10:
	.long	0x3f968317
	.long	0x3e8d42af
	.zero	4
	.zero	4
.LCPI0_12:
	.long	0x3eb504f3
	.long	0x3eb504f3
	.zero	4
	.zero	4
.LCPI0_15:
	.long	0x3eb504f3
	.long	0x3f3504f3
	.zero	4
	.zero	4
.LCPI0_17:
	.long	0x3fb504f3
	.long	0x3fb504f3
	.long	0x3fb504f3
	.long	0x3fb504f3
.LCPI0_18:
	.long	0x3f0a8bd4
	.long	0x3f0a8bd4
	.long	0x3f0a8bd4
	.long	0x3f0a8bd4
.LCPI0_19:
	.long	0x3fa73d75
	.long	0x3fa73d75
	.long	0x3fa73d75
	.long	0x3fa73d75
.LCPI0_20:
	.long	0x3f000000
	.long	0x3f000000
	.long	0x3f000000
	.long	0x3f000000
.LCPI0_21:
	.long	0x3e800000
	.long	0x3e800000
	.long	0x3e800000
	.long	0x3e800000
.LCPI0_31:
	.long	0x3f49234e
	.long	0x3fb18a86
	.long	0x00000000
	.long	0x00000000
.LCPI0_32:
	.long	0x3f968317
	.long	0x3e8d42af
	.long	0x00000000
	.long	0x00000000
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_11:
	.long	0x3eb504f3
.LCPI0_13:
	.long	0x3e43ef15
.LCPI0_14:
	.long	0x3eec835e
.LCPI0_16:
	.long	0x3f3504f3
.LCPI0_22:
	.long	0x3fb504f3
.LCPI0_23:
	.long	0x3e8d42af
.LCPI0_24:
	.long	0x3fb18a86
.LCPI0_25:
	.long	0x3f0a8bd4
.LCPI0_26:
	.long	0x3fa73d75
.LCPI0_27:
	.long	0x3f49234e
.LCPI0_28:
	.long	0x3f968317
.LCPI0_29:
	.long	0x3f000000
.LCPI0_30:
	.long	0x3e800000
	.text
	.globl	ouro_dct8_any
	.p2align	4
	.type	ouro_dct8_any,@function
ouro_dct8_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$376, %rsp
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
	movq	448(%rsp), %r9
	movq	432(%rsp), %r10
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
	movd	12(%rdx), %xmm0
	pshufd	$0, %xmm0, %xmm0
	movdqa	%xmm0, 352(%rsp)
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
	movaps	.LCPI0_8(%rip), %xmm12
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
	movaps	.LCPI0_8(%rip), %xmm12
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
	movq	432(%rsp), %rax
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
	.p2align	4
.LBB0_16:
	movups	(%rcx,%rax,4), %xmm0
	movups	(%rdx,%rax,4), %xmm2
	movaps	%xmm0, %xmm1
	addps	%xmm2, %xmm1
	movups	(%rsi,%rax,4), %xmm5
	movups	(%rdi,%rax,4), %xmm6
	movaps	%xmm5, %xmm3
	addps	%xmm6, %xmm3
	movups	(%r8,%rax,4), %xmm4
	movups	(%r9,%rax,4), %xmm7
	movaps	%xmm4, %xmm9
	addps	%xmm7, %xmm9
	movups	(%r10,%rax,4), %xmm8
	movups	(%r11,%rax,4), %xmm10
	subps	%xmm2, %xmm0
	movaps	%xmm8, %xmm11
	addps	%xmm10, %xmm11
	subps	%xmm6, %xmm5
	subps	%xmm7, %xmm4
	subps	%xmm10, %xmm8
	movaps	%xmm1, %xmm2
	addps	%xmm11, %xmm2
	movaps	%xmm3, %xmm7
	addps	%xmm9, %xmm7
	subps	%xmm11, %xmm1
	subps	%xmm9, %xmm3
	movaps	%xmm8, %xmm6
	movaps	.LCPI0_0(%rip), %xmm13
	mulps	%xmm13, %xmm6
	movaps	%xmm0, %xmm9
	movaps	.LCPI0_1(%rip), %xmm11
	mulps	%xmm11, %xmm9
	addps	%xmm6, %xmm9
	movaps	%xmm4, %xmm10
	movaps	.LCPI0_2(%rip), %xmm15
	mulps	%xmm15, %xmm10
	movaps	%xmm5, %xmm6
	movaps	.LCPI0_3(%rip), %xmm14
	mulps	%xmm14, %xmm6
	addps	%xmm10, %xmm6
	mulps	%xmm14, %xmm4
	mulps	%xmm15, %xmm5
	subps	%xmm5, %xmm4
	mulps	%xmm11, %xmm8
	mulps	%xmm13, %xmm0
	subps	%xmm8, %xmm0
	movaps	%xmm9, %xmm10
	subps	%xmm6, %xmm10
	movaps	.LCPI0_4(%rip), %xmm13
	mulps	%xmm13, %xmm10
	movaps	%xmm4, %xmm5
	subps	%xmm0, %xmm5
	mulps	%xmm13, %xmm5
	addps	%xmm9, %xmm6
	movaps	%xmm3, %xmm9
	movaps	.LCPI0_5(%rip), %xmm11
	mulps	%xmm11, %xmm9
	movaps	%xmm1, %xmm8
	movaps	.LCPI0_6(%rip), %xmm14
	mulps	%xmm14, %xmm8
	addps	%xmm9, %xmm8
	movaps	%xmm7, %xmm9
	addps	%xmm2, %xmm9
	subps	%xmm7, %xmm2
	movaps	%xmm10, %xmm7
	subps	%xmm5, %xmm7
	addps	%xmm10, %xmm5
	mulps	%xmm13, %xmm9
	mulps	%xmm14, %xmm3
	mulps	%xmm11, %xmm1
	subps	%xmm3, %xmm1
	addps	%xmm4, %xmm0
	movaps	%xmm9, %xmm3
	andps	%xmm12, %xmm3
	movdqa	352(%rsp), %xmm10
	movdqa	%xmm10, %xmm4
	pcmpgtd	%xmm3, %xmm4
	mulps	%xmm13, %xmm6
	pandn	%xmm9, %xmm4
	movdqu	%xmm4, -14336(%rbx,%rax,4)
	movaps	%xmm6, %xmm3
	andps	%xmm12, %xmm3
	movdqa	%xmm10, %xmm4
	pcmpgtd	%xmm3, %xmm4
	pandn	%xmm6, %xmm4
	movdqu	%xmm4, -12288(%rbx,%rax,4)
	movaps	%xmm8, %xmm3
	andps	%xmm12, %xmm3
	movdqa	%xmm10, %xmm4
	pcmpgtd	%xmm3, %xmm4
	movaps	.LCPI0_7(%rip), %xmm6
	mulps	%xmm6, %xmm7
	pandn	%xmm8, %xmm4
	movdqu	%xmm4, -10240(%rbx,%rax,4)
	movaps	%xmm7, %xmm3
	andps	%xmm12, %xmm3
	movdqa	%xmm10, %xmm4
	pcmpgtd	%xmm3, %xmm4
	mulps	%xmm13, %xmm2
	pandn	%xmm7, %xmm4
	movdqu	%xmm4, -8192(%rbx,%rax,4)
	movaps	%xmm2, %xmm3
	andps	%xmm12, %xmm3
	movdqa	%xmm10, %xmm4
	pcmpgtd	%xmm3, %xmm4
	mulps	%xmm6, %xmm5
	pandn	%xmm2, %xmm4
	movdqu	%xmm4, -6144(%rbx,%rax,4)
	movaps	%xmm5, %xmm2
	andps	%xmm12, %xmm2
	movdqa	%xmm10, %xmm3
	pcmpgtd	%xmm2, %xmm3
	pandn	%xmm5, %xmm3
	movdqu	%xmm3, -4096(%rbx,%rax,4)
	movaps	%xmm1, %xmm2
	andps	%xmm12, %xmm2
	movdqa	%xmm10, %xmm3
	pcmpgtd	%xmm2, %xmm3
	mulps	%xmm13, %xmm0
	pandn	%xmm1, %xmm3
	movdqu	%xmm3, -2048(%rbx,%rax,4)
	movaps	%xmm0, %xmm1
	andps	%xmm12, %xmm1
	movdqa	%xmm10, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pandn	%xmm0, %xmm2
	movdqu	%xmm2, (%rbx,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %r15
	jne	.LBB0_16
	movq	%r15, %rax
	cmpq	%r15, 16(%rsp)
	movss	.LCPI0_14(%rip), %xmm11
	movss	.LCPI0_16(%rip), %xmm14
	movl	$0, %r14d
	je	.LBB0_8
	jmp	.LBB0_6
	.p2align	4
.LBB0_5:
	xorl	%eax, %eax
	movss	.LCPI0_14(%rip), %xmm11
	movss	.LCPI0_16(%rip), %xmm14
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
	movss	(%rax,%r10,4), %xmm0
	movq	320(%rsp), %rax
	movss	(%rax,%r10,4), %xmm4
	movq	296(%rsp), %rax
	movss	(%rax,%r10,4), %xmm1
	movaps	%xmm1, %xmm5
	unpcklps	%xmm0, %xmm1
	addss	%xmm4, %xmm0
	movq	312(%rsp), %rax
	movss	(%rax,%r10,4), %xmm6
	movq	304(%rsp), %rax
	movss	(%rax,%r10,4), %xmm8
	movaps	%xmm6, %xmm3
	addss	%xmm8, %xmm3
	movq	288(%rsp), %rax
	movss	(%rax,%r10,4), %xmm9
	addss	%xmm9, %xmm5
	movq	280(%rsp), %rax
	movss	(%rax,%r10,4), %xmm7
	movq	344(%rsp), %rax
	movss	(%rax,%r10,4), %xmm10
	unpcklps	%xmm7, %xmm6
	addss	%xmm10, %xmm7
	movaps	%xmm0, %xmm2
	addss	%xmm7, %xmm2
	subss	%xmm7, %xmm0
	movaps	%xmm3, %xmm7
	addss	%xmm5, %xmm7
	subss	%xmm5, %xmm3
	unpcklps	%xmm4, %xmm9
	subps	%xmm9, %xmm1
	unpcklps	%xmm10, %xmm8
	movss	.LCPI0_13(%rip), %xmm10
	subps	%xmm8, %xmm6
	movaps	%xmm1, %xmm4
	movsd	.LCPI0_31(%rip), %xmm5
	mulps	%xmm5, %xmm4
	movaps	%xmm6, %xmm9
	movsd	.LCPI0_32(%rip), %xmm8
	mulps	%xmm8, %xmm9
	addps	%xmm4, %xmm9
	mulps	%xmm5, %xmm6
	mulps	%xmm8, %xmm1
	subps	%xmm6, %xmm1
	movaps	%xmm9, %xmm5
	shufps	$85, %xmm9, %xmm5
	subss	%xmm9, %xmm5
	movss	.LCPI0_11(%rip), %xmm15
	mulss	%xmm15, %xmm5
	movaps	%xmm1, %xmm4
	shufps	$85, %xmm1, %xmm4
	movaps	%xmm7, %xmm6
	movlhps	%xmm9, %xmm6
	shufps	$226, %xmm9, %xmm6
	movaps	%xmm2, %xmm8
	shufps	$212, %xmm9, %xmm8
	shufps	$82, %xmm9, %xmm8
	addps	%xmm6, %xmm8
	movaps	%xmm3, %xmm9
	mulss	%xmm10, %xmm9
	movaps	%xmm0, %xmm6
	mulss	%xmm11, %xmm6
	addss	%xmm9, %xmm6
	movaps	%xmm1, %xmm9
	subss	%xmm4, %xmm9
	mulss	%xmm15, %xmm9
	unpcklps	%xmm5, %xmm2
	unpcklps	%xmm9, %xmm7
	subps	%xmm7, %xmm2
	mulps	.LCPI0_12(%rip), %xmm8
	movd	%xmm8, %r11d
	mulps	.LCPI0_15(%rip), %xmm2
	movd	%xmm6, %eax
	shufps	$212, %xmm2, %xmm6
	shufps	$66, %xmm8, %xmm6
	shufps	$85, %xmm8, %xmm8
	movd	%xmm8, %r12d
	movaps	%xmm2, %xmm7
	shufps	$85, %xmm2, %xmm7
	movd	%xmm7, %esi
	addss	%xmm5, %xmm9
	mulss	%xmm11, %xmm3
	mulss	%xmm10, %xmm0
	subss	%xmm3, %xmm0
	addss	%xmm1, %xmm4
	movd	%xmm2, %edi
	mulss	%xmm14, %xmm9
	movd	%xmm9, %edx
	movlhps	%xmm9, %xmm2
	mulss	%xmm15, %xmm4
	movd	%xmm4, %ecx
	unpcklps	%xmm0, %xmm4
	shufps	$36, %xmm2, %xmm4
	andps	%xmm12, %xmm4
	andps	%xmm12, %xmm6
	movdqa	352(%rsp), %xmm2
	movdqa	%xmm2, %xmm1
	pcmpgtd	%xmm6, %xmm1
	pcmpgtd	%xmm4, %xmm2
	packssdw	%xmm1, %xmm2
	packsswb	%xmm2, %xmm2
	pmovmskb	%xmm2, %r8d
	testb	$-128, %r8b
	cmovnel	%r14d, %r12d
	movd	%xmm0, %r15d
	testb	$64, %r8b
	cmovnel	%r14d, %r11d
	movl	%r12d, (%r9,%r10,4)
	testb	$32, %r8b
	cmovnel	%r14d, %eax
	movl	%r11d, 2048(%r9,%r10,4)
	testb	$16, %r8b
	cmovnel	%r14d, %esi
	movl	%eax, 4096(%r9,%r10,4)
	testb	$8, %r8b
	cmovnel	%r14d, %edi
	movl	%esi, 6144(%r9,%r10,4)
	testb	$4, %r8b
	cmovnel	%r14d, %edx
	movl	%edi, 8192(%r9,%r10,4)
	testb	$2, %r8b
	cmovnel	%r14d, %r15d
	movl	%edx, 10240(%r9,%r10,4)
	testb	$1, %r8b
	cmovnel	%r14d, %ecx
	movl	%r15d, 12288(%r9,%r10,4)
	movl	%ecx, 14336(%r9,%r10,4)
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
	movq	432(%rsp), %rbx
	leaq	(%rbx,%r12), %rdi
	xorl	%esi, %esi
	movq	%rdx, %rbx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$256, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$512, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$768, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$1024, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$1280, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$1536, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$1792, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$2048, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$2304, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$2560, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$2816, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$3072, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$3328, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$3584, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$3840, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$4096, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$4352, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$4608, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$4864, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$5120, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$5376, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$5632, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$5888, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$6144, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$6400, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$6656, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$6912, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$7168, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$7424, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$7680, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$7936, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$8192, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$8448, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$8704, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$8960, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$9216, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$9472, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$9728, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$9984, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$10240, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$10496, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$10752, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$11008, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$11264, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$11520, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$11776, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$12032, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$12288, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$12544, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$12800, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$13056, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$13312, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$13568, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$13824, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$14080, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$14336, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$14592, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$14848, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$15104, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$15360, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$15616, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$15872, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
	movq	432(%rsp), %rax
	leaq	(%rax,%r12), %rdi
	addq	$16128, %rdi
	xorl	%esi, %esi
	movq	%rbx, %rdx
	callq	memset@PLT
.LBB0_11:
	cmpq	$8, 88(%rsp)
	movq	240(%rsp), %r8
	movss	.LCPI0_16(%rip), %xmm10
	movss	.LCPI0_25(%rip), %xmm11
	movq	16(%rsp), %r10
	jl	.LBB0_27
	movq	184(%rsp), %rax
	movq	168(%rsp), %rcx
	movq	176(%rsp), %rdx
	movq	192(%rsp), %rsi
	xorl	%edi, %edi
	jmp	.LBB0_13
	.p2align	4
.LBB0_22:
	incq	%rdi
	addq	$2048, %rsi
	addq	$2048, %rdx
	addq	$2048, %rcx
	addq	$2048, %rax
	cmpq	$8, %rdi
	movaps	%xmm9, %xmm11
	je	.LBB0_23
.LBB0_13:
	xorl	%r9d, %r9d
	testq	%r14, %r14
	jle	.LBB0_14
	movaps	.LCPI0_7(%rip), %xmm13
	.p2align	4
.LBB0_19:
	movups	-1536(%rdx,%r9,4), %xmm4
	movups	-1280(%rdx,%r9,4), %xmm1
	movups	(%rdx,%r9,4), %xmm5
	movaps	%xmm5, %xmm0
	movaps	.LCPI0_0(%rip), %xmm2
	mulps	%xmm2, %xmm0
	movaps	%xmm4, %xmm6
	movaps	.LCPI0_1(%rip), %xmm2
	mulps	%xmm2, %xmm6
	addps	%xmm0, %xmm6
	movups	-256(%rdx,%r9,4), %xmm8
	movaps	%xmm8, %xmm2
	movaps	.LCPI0_18(%rip), %xmm14
	mulps	%xmm14, %xmm2
	movaps	%xmm1, %xmm0
	movaps	.LCPI0_19(%rip), %xmm11
	mulps	%xmm11, %xmm0
	addps	%xmm2, %xmm0
	movups	-1024(%rdx,%r9,4), %xmm3
	movups	-512(%rdx,%r9,4), %xmm2
	movaps	%xmm2, %xmm9
	movaps	.LCPI0_2(%rip), %xmm12
	mulps	%xmm12, %xmm9
	movaps	%xmm3, %xmm7
	movaps	.LCPI0_3(%rip), %xmm15
	mulps	%xmm15, %xmm7
	addps	%xmm9, %xmm7
	mulps	%xmm15, %xmm2
	mulps	%xmm12, %xmm3
	subps	%xmm3, %xmm2
	movups	-1792(%rdx,%r9,4), %xmm3
	movaps	.LCPI0_17(%rip), %xmm15
	mulps	%xmm15, %xmm3
	mulps	%xmm11, %xmm8
	mulps	%xmm14, %xmm1
	subps	%xmm8, %xmm1
	movups	-768(%rdx,%r9,4), %xmm9
	mulps	%xmm15, %xmm9
	mulps	.LCPI0_1(%rip), %xmm5
	mulps	.LCPI0_0(%rip), %xmm4
	subps	%xmm4, %xmm5
	movaps	%xmm3, %xmm8
	addps	%xmm9, %xmm8
	subps	%xmm9, %xmm3
	movaps	%xmm6, %xmm4
	addps	%xmm7, %xmm4
	mulps	%xmm15, %xmm0
	subps	%xmm7, %xmm6
	movaps	%xmm3, %xmm7
	addps	%xmm6, %xmm7
	subps	%xmm6, %xmm3
	mulps	%xmm15, %xmm1
	movaps	%xmm5, %xmm6
	addps	%xmm2, %xmm6
	subps	%xmm5, %xmm2
	movaps	%xmm1, %xmm5
	addps	%xmm6, %xmm5
	subps	%xmm6, %xmm1
	movaps	%xmm8, %xmm6
	subps	%xmm0, %xmm6
	movaps	.LCPI0_4(%rip), %xmm9
	mulps	%xmm9, %xmm7
	mulps	%xmm9, %xmm1
	addps	%xmm8, %xmm0
	mulps	.LCPI0_21(%rip), %xmm0
	mulps	%xmm9, %xmm4
	movaps	%xmm4, %xmm8
	addps	%xmm0, %xmm8
	movups	%xmm8, -1792(%rsi,%r9,4)
	movaps	%xmm7, %xmm8
	addps	%xmm1, %xmm8
	mulps	%xmm13, %xmm8
	movups	%xmm8, -1536(%rsi,%r9,4)
	subps	%xmm1, %xmm7
	mulps	%xmm9, %xmm6
	mulps	.LCPI0_20(%rip), %xmm2
	mulps	%xmm13, %xmm7
	movups	%xmm7, -1280(%rsi,%r9,4)
	movaps	%xmm2, %xmm1
	addps	%xmm6, %xmm1
	mulps	%xmm13, %xmm1
	movups	%xmm1, -1024(%rsi,%r9,4)
	subps	%xmm2, %xmm6
	mulps	%xmm9, %xmm3
	mulps	%xmm9, %xmm5
	mulps	%xmm13, %xmm6
	movups	%xmm6, -768(%rsi,%r9,4)
	movaps	%xmm3, %xmm1
	subps	%xmm5, %xmm1
	mulps	%xmm13, %xmm1
	movups	%xmm1, -512(%rsi,%r9,4)
	addps	%xmm3, %xmm5
	mulps	%xmm13, %xmm5
	movups	%xmm5, -256(%rsi,%r9,4)
	subps	%xmm4, %xmm0
	movups	%xmm0, (%rsi,%r9,4)
	addq	$4, %r9
	cmpq	%r9, %r15
	jne	.LBB0_19
	movq	%r15, %r9
	cmpq	%r15, %r10
	movss	.LCPI0_23(%rip), %xmm1
	movss	.LCPI0_24(%rip), %xmm15
	movss	.LCPI0_25(%rip), %xmm9
	movss	.LCPI0_26(%rip), %xmm14
	movss	.LCPI0_27(%rip), %xmm7
	movss	.LCPI0_28(%rip), %xmm11
	movss	.LCPI0_30(%rip), %xmm13
	jne	.LBB0_21
	jmp	.LBB0_22
	.p2align	4
.LBB0_14:
	movss	.LCPI0_23(%rip), %xmm1
	movaps	%xmm11, %xmm9
	movss	.LCPI0_24(%rip), %xmm15
	movss	.LCPI0_26(%rip), %xmm14
	movss	.LCPI0_27(%rip), %xmm7
	movss	.LCPI0_28(%rip), %xmm11
	movss	.LCPI0_30(%rip), %xmm13
	.p2align	4
.LBB0_21:
	movss	768(%rcx,%r9,4), %xmm5
	movaps	%xmm5, %xmm0
	mulss	%xmm1, %xmm0
	movss	-768(%rcx,%r9,4), %xmm4
	movss	-512(%rcx,%r9,4), %xmm1
	movaps	%xmm4, %xmm6
	mulss	%xmm15, %xmm6
	addss	%xmm0, %xmm6
	movss	512(%rcx,%r9,4), %xmm8
	movaps	%xmm8, %xmm2
	mulss	%xmm9, %xmm2
	movaps	%xmm1, %xmm0
	mulss	%xmm14, %xmm0
	addss	%xmm2, %xmm0
	movss	-256(%rcx,%r9,4), %xmm3
	movss	256(%rcx,%r9,4), %xmm2
	movaps	%xmm2, %xmm9
	mulss	%xmm7, %xmm9
	movaps	%xmm7, %xmm14
	movaps	%xmm3, %xmm7
	mulss	%xmm11, %xmm7
	addss	%xmm9, %xmm7
	mulss	%xmm11, %xmm2
	mulss	%xmm14, %xmm3
	subss	%xmm3, %xmm2
	movss	-1024(%rcx,%r9,4), %xmm3
	movaps	%xmm11, %xmm12
	movaps	%xmm10, %xmm11
	movss	.LCPI0_22(%rip), %xmm10
	mulss	%xmm10, %xmm3
	mulss	.LCPI0_26(%rip), %xmm8
	mulss	.LCPI0_25(%rip), %xmm1
	subss	%xmm8, %xmm1
	movss	(%rcx,%r9,4), %xmm9
	mulss	%xmm10, %xmm9
	mulss	%xmm15, %xmm5
	mulss	.LCPI0_23(%rip), %xmm4
	subss	%xmm4, %xmm5
	movaps	%xmm3, %xmm8
	addss	%xmm9, %xmm8
	subss	%xmm9, %xmm3
	movaps	%xmm6, %xmm4
	addss	%xmm7, %xmm4
	mulss	%xmm10, %xmm0
	subss	%xmm7, %xmm6
	movaps	%xmm3, %xmm7
	addss	%xmm6, %xmm7
	subss	%xmm6, %xmm3
	mulss	%xmm10, %xmm1
	movaps	%xmm11, %xmm10
	movaps	%xmm12, %xmm11
	movaps	%xmm5, %xmm6
	addss	%xmm2, %xmm6
	subss	%xmm5, %xmm2
	movaps	%xmm1, %xmm5
	addss	%xmm6, %xmm5
	subss	%xmm6, %xmm1
	movaps	%xmm8, %xmm6
	subss	%xmm0, %xmm6
	movss	.LCPI0_11(%rip), %xmm9
	mulss	%xmm9, %xmm7
	mulss	%xmm9, %xmm1
	addss	%xmm8, %xmm0
	mulss	%xmm13, %xmm0
	mulss	%xmm9, %xmm4
	movaps	%xmm4, %xmm8
	addss	%xmm0, %xmm8
	movss	%xmm8, -1024(%rax,%r9,4)
	movaps	%xmm7, %xmm8
	addss	%xmm1, %xmm8
	mulss	%xmm10, %xmm8
	movss	%xmm8, -768(%rax,%r9,4)
	movss	.LCPI0_29(%rip), %xmm8
	subss	%xmm1, %xmm7
	mulss	%xmm9, %xmm6
	mulss	%xmm8, %xmm2
	mulss	%xmm10, %xmm7
	movss	%xmm7, -512(%rax,%r9,4)
	movaps	%xmm14, %xmm7
	movaps	%xmm2, %xmm1
	addss	%xmm6, %xmm1
	mulss	%xmm10, %xmm1
	movss	%xmm1, -256(%rax,%r9,4)
	subss	%xmm2, %xmm6
	mulss	%xmm9, %xmm3
	mulss	%xmm9, %xmm5
	mulss	%xmm10, %xmm6
	movss	%xmm6, (%rax,%r9,4)
	movaps	%xmm3, %xmm1
	subss	%xmm5, %xmm1
	mulss	%xmm10, %xmm1
	movss	%xmm1, 256(%rax,%r9,4)
	movss	.LCPI0_23(%rip), %xmm1
	addss	%xmm3, %xmm5
	movss	.LCPI0_26(%rip), %xmm14
	movss	.LCPI0_25(%rip), %xmm9
	mulss	%xmm10, %xmm5
	movss	%xmm5, 512(%rax,%r9,4)
	subss	%xmm4, %xmm0
	movss	%xmm0, 768(%rax,%r9,4)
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
	movss	-12288(%rax,%rsi,4), %xmm7
	movss	(%rax,%rsi,4), %xmm4
	movaps	%xmm4, %xmm1
	movss	.LCPI0_23(%rip), %xmm14
	mulss	%xmm14, %xmm1
	movaps	%xmm7, %xmm5
	movss	-10240(%rax,%rsi,4), %xmm3
	movss	-2048(%rax,%rsi,4), %xmm8
	movss	.LCPI0_24(%rip), %xmm13
	mulss	%xmm13, %xmm5
	movaps	%xmm8, %xmm2
	mulss	%xmm11, %xmm2
	movaps	%xmm3, %xmm0
	addss	%xmm1, %xmm5
	movss	.LCPI0_26(%rip), %xmm15
	movss	.LCPI0_22(%rip), %xmm12
	mulss	%xmm15, %xmm0
	movss	-8192(%rax,%rsi,4), %xmm9
	movss	-4096(%rax,%rsi,4), %xmm1
	addss	%xmm2, %xmm0
	movaps	%xmm1, %xmm2
	movaps	%xmm9, %xmm6
	movss	.LCPI0_28(%rip), %xmm10
	mulss	%xmm10, %xmm1
	movss	.LCPI0_27(%rip), %xmm14
	mulss	%xmm14, %xmm9
	subss	%xmm9, %xmm1
	mulss	%xmm14, %xmm2
	mulss	%xmm10, %xmm6
	addss	%xmm2, %xmm6
	movss	-14336(%rax,%rsi,4), %xmm2
	mulss	%xmm12, %xmm2
	mulss	%xmm15, %xmm8
	mulss	%xmm11, %xmm3
	subss	%xmm8, %xmm3
	movss	-6144(%rax,%rsi,4), %xmm9
	mulss	%xmm12, %xmm9
	mulss	%xmm13, %xmm4
	mulss	.LCPI0_23(%rip), %xmm7
	movss	.LCPI0_16(%rip), %xmm10
	subss	%xmm7, %xmm4
	movaps	%xmm2, %xmm8
	addss	%xmm9, %xmm8
	subss	%xmm9, %xmm2
	movaps	%xmm4, %xmm9
	addss	%xmm1, %xmm9
	subss	%xmm4, %xmm1
	movaps	%xmm5, %xmm4
	mulss	%xmm12, %xmm0
	subss	%xmm6, %xmm5
	addss	%xmm6, %xmm4
	movaps	%xmm2, %xmm7
	addss	%xmm5, %xmm7
	mulss	%xmm12, %xmm3
	subss	%xmm5, %xmm2
	movaps	%xmm3, %xmm5
	addss	%xmm9, %xmm5
	subss	%xmm9, %xmm3
	movaps	%xmm8, %xmm6
	subss	%xmm0, %xmm6
	movss	.LCPI0_11(%rip), %xmm9
	mulss	%xmm9, %xmm7
	addss	%xmm8, %xmm0
	mulss	%xmm9, %xmm3
	mulss	.LCPI0_30(%rip), %xmm0
	movss	(%rcx,%rsi,4), %xmm8
	mulss	%xmm9, %xmm4
	addss	%xmm0, %xmm8
	addss	%xmm4, %xmm8
	movss	%xmm8, (%rcx,%rsi,4)
	movaps	%xmm7, %xmm8
	leaq	(%rcx,%rsi,4), %r9
	addss	%xmm3, %xmm8
	mulss	%xmm10, %xmm8
	addss	(%r9,%rbp,4), %xmm8
	movss	%xmm8, (%r9,%rbp,4)
	subss	%xmm3, %xmm7
	mulss	.LCPI0_29(%rip), %xmm1
	mulss	%xmm9, %xmm6
	mulss	%xmm10, %xmm7
	addss	(%r9,%rbp,8), %xmm7
	leaq	(%r9,%r13), %rdi
	movss	%xmm7, (%r9,%rbp,8)
	movaps	%xmm1, %xmm3
	addss	%xmm6, %xmm3
	addq	%r13, %rdi
	mulss	%xmm10, %xmm3
	addss	(%rdi,%rbp,4), %xmm3
	movss	%xmm3, (%rdi,%rbp,4)
	subss	%xmm1, %xmm6
	mulss	%xmm9, %xmm2
	mulss	%xmm9, %xmm5
	mulss	%xmm10, %xmm6
	addss	(%rdi,%rbp,8), %xmm6
	movss	%xmm6, (%rdi,%rbp,8)
	movaps	%xmm2, %xmm1
	subss	%xmm5, %xmm1
	addss	%xmm2, %xmm5
	leaq	(,%r13,2), %r9
	addq	%rdi, %r9
	mulss	%xmm10, %xmm1
	addss	(%r9,%rbp,4), %xmm1
	movss	%xmm1, (%r9,%rbp,4)
	leaq	(%r9,%rbp,4), %rdi
	mulss	%xmm10, %xmm5
	addss	(%r13,%rdi), %xmm5
	movss	%xmm5, (%r13,%rdi)
	addq	%r13, %rdi
	addss	(%r13,%rdi), %xmm0
	subss	%xmm4, %xmm0
	movss	%xmm0, (%r13,%rdi)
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
	addq	$376, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_dct8_any, .Lfunc_end0-ouro_dct8_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
