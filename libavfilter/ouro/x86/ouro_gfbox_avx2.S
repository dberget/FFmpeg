/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_gfbox_avx2
	.p2align	4
	.type	ouro_gfbox_avx2,@function
ouro_gfbox_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$104, %rsp
	movq	%rdx, 96(%rsp)
	movq	%rdi, 40(%rsp)
	movq	160(%rsp), %rbx
	movslq	(%r8), %r12
	movslq	4(%r8), %r14
	testq	%r12, %r12
	jle	.LBB0_2
	leaq	(,%r12,4), %rdx
	movq	%rbx, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
.LBB0_2:
	leaq	1(,%r14,2), %rbp
	testl	%r14d, %r14d
	js	.LBB0_19
	movq	%r14, %rcx
	addq	%r14, %rcx
	leaq	-7(%rcx), %rdx
	cmpq	$7, %rdx
	movl	$7, %eax
	cmovlq	%rdx, %rax
	movq	%rcx, 88(%rsp)
	subq	%rax, %rcx
	andq	$-8, %rcx
	subq	%rcx, %rdx
	addq	$8, %rcx
	xorl	%edi, %edi
	cmpl	$4, %r14d
	cmovbq	%rbp, %rdx
	setb	%al
	cmovbq	%rdi, %rcx
	testl	%r12d, %r12d
	setle	%sil
	orb	%al, %sil
	movb	%sil, 3(%rsp)
	movl	%r12d, %r9d
	andl	$2147483640, %r9d
	movl	%r12d, %eax
	andl	$2147483616, %eax
	movq	%rax, 8(%rsp)
	vmovd	%r12d, %xmm0
	movl	$28, %eax
	vmovd	%eax, %xmm1
	vpand	%xmm1, %xmm0, %xmm0
	movl	%r12d, %r11d
	andl	$2147483644, %r11d
	vpxor	%xmm1, %xmm1, %xmm1
	vpcmpeqd	%xmm1, %xmm0, %xmm0
	vmovd	%xmm0, 4(%rsp)
	movl	%r12d, %r13d
	shrl	$3, %r13d
	andl	$268435455, %r13d
	shlq	$5, %r13
	movq	40(%rsp), %rax
	leaq	28(%rax), %rsi
	movq	%rsi, 80(%rsp)
	leaq	16(%rax), %rsi
	movq	%rsi, 16(%rsp)
	movl	%r12d, %r15d
	shrl	$5, %r15d
	andl	$67108863, %r15d
	shlq	$7, %r15
	leaq	104(%rax), %rsi
	movq	%rsi, 72(%rsp)
	leaq	8(%rax), %rsi
	movq	%rsi, 32(%rsp)
	leaq	112(%rax), %rsi
	movq	%rsi, 64(%rsp)
	leaq	120(%rax), %rsi
	movq	%rsi, 56(%rsp)
	leaq	24(%rax), %rsi
	movq	%rsi, 24(%rsp)
	addq	$96, %rax
	movq	%rax, 48(%rsp)
	jmp	.LBB0_4
	.p2align	4
.LBB0_82:
	cmpq	88(%rsp), %rdi
	leaq	1(%rdi), %rdi
	je	.LBB0_19
.LBB0_4:
	movq	96(%rsp), %rax
	movslq	(%rax,%rdi,4), %r10
	movq	%rcx, %rsi
	movq	%rdx, %rax
	cmpb	$0, 3(%rsp)
	je	.LBB0_5
.LBB0_11:
	addq	%r10, %rsi
	cmpq	$7, %rax
	je	.LBB0_56
	cmpq	$5, %rax
	je	.LBB0_42
	cmpq	$3, %rax
	jne	.LBB0_70
	testl	%r12d, %r12d
	jle	.LBB0_82
	cmpl	$3, %r12d
	ja	.LBB0_33
	xorl	%eax, %eax
	jmp	.LBB0_17
	.p2align	4
.LBB0_5:
	movq	80(%rsp), %rax
	leaq	(%rax,%r10,4), %r14
	movq	16(%rsp), %rax
	leaq	(%rax,%r10,4), %r8
	xorl	%esi, %esi
	jmp	.LBB0_6
	.p2align	4
.LBB0_10:
	addq	$8, %rsi
	movq	%rbp, %rax
	subq	%rsi, %rax
	addq	$32, %r14
	addq	$32, %r8
	cmpq	$7, %rax
	jle	.LBB0_11
.LBB0_6:
	xorl	%eax, %eax
	cmpl	$8, %r12d
	jb	.LBB0_9
	.p2align	4
.LBB0_7:
	vmovups	(%rbx,%rax), %ymm0
	vaddps	-28(%r14,%rax), %ymm0, %ymm0
	vaddps	-24(%r14,%rax), %ymm0, %ymm0
	vaddps	-20(%r14,%rax), %ymm0, %ymm0
	vaddps	-16(%r14,%rax), %ymm0, %ymm0
	vaddps	-12(%r14,%rax), %ymm0, %ymm0
	vaddps	-8(%r14,%rax), %ymm0, %ymm0
	vaddps	-4(%r14,%rax), %ymm0, %ymm0
	vaddps	(%r14,%rax), %ymm0, %ymm0
	vmovups	%ymm0, (%rbx,%rax)
	addq	$32, %rax
	cmpq	%rax, %r13
	jne	.LBB0_7
	movq	%r9, %rax
	cmpq	%r12, %r9
	je	.LBB0_10
	.p2align	4
.LBB0_9:
	vmovss	(%rbx,%rax,4), %xmm0
	vaddss	-16(%r8,%rax,4), %xmm0, %xmm0
	vaddss	-12(%r8,%rax,4), %xmm0, %xmm0
	vaddss	-8(%r8,%rax,4), %xmm0, %xmm0
	vaddss	-4(%r8,%rax,4), %xmm0, %xmm0
	vaddss	(%r8,%rax,4), %xmm0, %xmm0
	vaddss	4(%r8,%rax,4), %xmm0, %xmm0
	vaddss	8(%r8,%rax,4), %xmm0, %xmm0
	vaddss	12(%r8,%rax,4), %xmm0, %xmm0
	vmovss	%xmm0, (%rbx,%rax,4)
	incq	%rax
	cmpq	%rax, %r12
	jne	.LBB0_9
	jmp	.LBB0_10
	.p2align	4
.LBB0_42:
	testl	%r12d, %r12d
	jle	.LBB0_82
	cmpl	$3, %r12d
	ja	.LBB0_47
	xorl	%eax, %eax
	jmp	.LBB0_45
	.p2align	4
.LBB0_56:
	testl	%r12d, %r12d
	jle	.LBB0_82
	cmpl	$3, %r12d
	ja	.LBB0_61
	xorl	%r8d, %r8d
	jmp	.LBB0_59
	.p2align	4
.LBB0_70:
	testl	%r12d, %r12d
	jle	.LBB0_82
	movq	40(%rsp), %rax
	leaq	(%rax,%rsi,4), %r10
	cmpl	$3, %r12d
	ja	.LBB0_73
	xorl	%eax, %eax
	jmp	.LBB0_81
.LBB0_47:
	cmpl	$32, %r12d
	jae	.LBB0_49
	xorl	%r8d, %r8d
.LBB0_53:
	movq	16(%rsp), %rax
	leaq	(%rax,%rsi,4), %rax
	.p2align	4
.LBB0_54:
	vmovups	(%rbx,%r8,4), %xmm0
	vaddps	-16(%rax,%r8,4), %xmm0, %xmm0
	vaddps	-12(%rax,%r8,4), %xmm0, %xmm0
	vaddps	-8(%rax,%r8,4), %xmm0, %xmm0
	vaddps	-4(%rax,%r8,4), %xmm0, %xmm0
	vaddps	(%rax,%r8,4), %xmm0, %xmm0
	vmovups	%xmm0, (%rbx,%r8,4)
	addq	$4, %r8
	cmpq	%r8, %r11
	jne	.LBB0_54
	movq	%r11, %rax
	cmpq	%r12, %r11
	je	.LBB0_82
	jmp	.LBB0_45
.LBB0_61:
	cmpl	$32, %r12d
	jae	.LBB0_63
	xorl	%eax, %eax
.LBB0_67:
	movq	24(%rsp), %r8
	leaq	(%r8,%rsi,4), %r8
	.p2align	4
.LBB0_68:
	vmovups	(%rbx,%rax,4), %xmm0
	vaddps	-24(%r8,%rax,4), %xmm0, %xmm0
	vaddps	-20(%r8,%rax,4), %xmm0, %xmm0
	vaddps	-16(%r8,%rax,4), %xmm0, %xmm0
	vaddps	-12(%r8,%rax,4), %xmm0, %xmm0
	vaddps	-8(%r8,%rax,4), %xmm0, %xmm0
	vaddps	-4(%r8,%rax,4), %xmm0, %xmm0
	vaddps	(%r8,%rax,4), %xmm0, %xmm0
	vmovups	%xmm0, (%rbx,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %r11
	jne	.LBB0_68
	movq	%r11, %r8
	cmpq	%r12, %r11
	je	.LBB0_82
	jmp	.LBB0_59
.LBB0_33:
	cmpl	$32, %r12d
	jae	.LBB0_35
	xorl	%r8d, %r8d
.LBB0_39:
	movq	32(%rsp), %rax
	leaq	(%rax,%rsi,4), %rax
	.p2align	4
.LBB0_40:
	vmovups	(%rbx,%r8,4), %xmm0
	vaddps	-8(%rax,%r8,4), %xmm0, %xmm0
	vaddps	-4(%rax,%r8,4), %xmm0, %xmm0
	vaddps	(%rax,%r8,4), %xmm0, %xmm0
	vmovups	%xmm0, (%rbx,%r8,4)
	addq	$4, %r8
	cmpq	%r8, %r11
	jne	.LBB0_40
	movq	%r11, %rax
	cmpq	%r12, %r11
	je	.LBB0_82
	jmp	.LBB0_17
.LBB0_73:
	cmpl	$32, %r12d
	jae	.LBB0_75
	xorl	%esi, %esi
	.p2align	4
.LBB0_79:
	vmovups	(%rbx,%rsi,4), %xmm0
	vaddps	(%r10,%rsi,4), %xmm0, %xmm0
	vmovups	%xmm0, (%rbx,%rsi,4)
	addq	$4, %rsi
	cmpq	%rsi, %r11
	jne	.LBB0_79
	movq	%r11, %rax
	cmpq	%r12, %r11
	jne	.LBB0_81
	jmp	.LBB0_82
.LBB0_49:
	movq	64(%rsp), %rax
	leaq	(%rax,%rsi,4), %r8
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_50:
	vmovups	(%rbx,%r10), %ymm0
	vmovups	32(%rbx,%r10), %ymm1
	vmovups	64(%rbx,%r10), %ymm2
	vmovups	96(%rbx,%r10), %ymm3
	vaddps	-112(%r8,%r10), %ymm0, %ymm0
	vaddps	-80(%r8,%r10), %ymm1, %ymm1
	vaddps	-48(%r8,%r10), %ymm2, %ymm2
	vaddps	-16(%r8,%r10), %ymm3, %ymm3
	vaddps	-108(%r8,%r10), %ymm0, %ymm0
	vaddps	-76(%r8,%r10), %ymm1, %ymm1
	vaddps	-44(%r8,%r10), %ymm2, %ymm2
	vaddps	-12(%r8,%r10), %ymm3, %ymm3
	vaddps	-104(%r8,%r10), %ymm0, %ymm0
	vaddps	-72(%r8,%r10), %ymm1, %ymm1
	vaddps	-40(%r8,%r10), %ymm2, %ymm2
	vaddps	-8(%r8,%r10), %ymm3, %ymm3
	vaddps	-100(%r8,%r10), %ymm0, %ymm0
	vaddps	-68(%r8,%r10), %ymm1, %ymm1
	vaddps	-36(%r8,%r10), %ymm2, %ymm2
	vaddps	-4(%r8,%r10), %ymm3, %ymm3
	vaddps	-96(%r8,%r10), %ymm0, %ymm0
	vaddps	-64(%r8,%r10), %ymm1, %ymm1
	vaddps	-32(%r8,%r10), %ymm2, %ymm2
	vaddps	(%r8,%r10), %ymm3, %ymm3
	vmovups	%ymm0, (%rbx,%r10)
	vmovups	%ymm1, 32(%rbx,%r10)
	vmovups	%ymm2, 64(%rbx,%r10)
	vmovups	%ymm3, 96(%rbx,%r10)
	subq	$-128, %r10
	cmpq	%r10, %r15
	jne	.LBB0_50
	cmpq	%r12, 8(%rsp)
	je	.LBB0_82
	movq	8(%rsp), %r8
	movq	%r8, %rax
	testb	$1, 4(%rsp)
	je	.LBB0_53
.LBB0_45:
	movq	16(%rsp), %r8
	leaq	(%r8,%rsi,4), %rsi
	.p2align	4
.LBB0_46:
	vmovss	(%rbx,%rax,4), %xmm0
	vaddss	-16(%rsi,%rax,4), %xmm0, %xmm0
	vaddss	-12(%rsi,%rax,4), %xmm0, %xmm0
	vaddss	-8(%rsi,%rax,4), %xmm0, %xmm0
	vaddss	-4(%rsi,%rax,4), %xmm0, %xmm0
	vaddss	(%rsi,%rax,4), %xmm0, %xmm0
	vmovss	%xmm0, (%rbx,%rax,4)
	incq	%rax
	cmpq	%rax, %r12
	jne	.LBB0_46
	jmp	.LBB0_82
.LBB0_63:
	movq	56(%rsp), %rax
	leaq	(%rax,%rsi,4), %r8
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_64:
	vmovups	(%rbx,%r10), %ymm0
	vmovups	32(%rbx,%r10), %ymm1
	vmovups	64(%rbx,%r10), %ymm2
	vmovups	96(%rbx,%r10), %ymm3
	vaddps	-120(%r8,%r10), %ymm0, %ymm0
	vaddps	-88(%r8,%r10), %ymm1, %ymm1
	vaddps	-56(%r8,%r10), %ymm2, %ymm2
	vaddps	-24(%r8,%r10), %ymm3, %ymm3
	vaddps	-116(%r8,%r10), %ymm0, %ymm0
	vaddps	-84(%r8,%r10), %ymm1, %ymm1
	vaddps	-52(%r8,%r10), %ymm2, %ymm2
	vaddps	-20(%r8,%r10), %ymm3, %ymm3
	vaddps	-112(%r8,%r10), %ymm0, %ymm0
	vaddps	-80(%r8,%r10), %ymm1, %ymm1
	vaddps	-48(%r8,%r10), %ymm2, %ymm2
	vaddps	-16(%r8,%r10), %ymm3, %ymm3
	vaddps	-108(%r8,%r10), %ymm0, %ymm0
	vaddps	-76(%r8,%r10), %ymm1, %ymm1
	vaddps	-44(%r8,%r10), %ymm2, %ymm2
	vaddps	-12(%r8,%r10), %ymm3, %ymm3
	vaddps	-104(%r8,%r10), %ymm0, %ymm0
	vaddps	-72(%r8,%r10), %ymm1, %ymm1
	vaddps	-40(%r8,%r10), %ymm2, %ymm2
	vaddps	-8(%r8,%r10), %ymm3, %ymm3
	vaddps	-100(%r8,%r10), %ymm0, %ymm0
	vaddps	-68(%r8,%r10), %ymm1, %ymm1
	vaddps	-36(%r8,%r10), %ymm2, %ymm2
	vaddps	-4(%r8,%r10), %ymm3, %ymm3
	vaddps	-96(%r8,%r10), %ymm0, %ymm0
	vaddps	-64(%r8,%r10), %ymm1, %ymm1
	vaddps	-32(%r8,%r10), %ymm2, %ymm2
	vaddps	(%r8,%r10), %ymm3, %ymm3
	vmovups	%ymm0, (%rbx,%r10)
	vmovups	%ymm1, 32(%rbx,%r10)
	vmovups	%ymm2, 64(%rbx,%r10)
	vmovups	%ymm3, 96(%rbx,%r10)
	subq	$-128, %r10
	cmpq	%r10, %r15
	jne	.LBB0_64
	cmpq	%r12, 8(%rsp)
	je	.LBB0_82
	movq	8(%rsp), %rax
	movq	%rax, %r8
	testb	$1, 4(%rsp)
	je	.LBB0_67
.LBB0_59:
	movq	24(%rsp), %rax
	leaq	(%rax,%rsi,4), %rax
	.p2align	4
.LBB0_60:
	vmovss	(%rbx,%r8,4), %xmm0
	vaddss	-24(%rax,%r8,4), %xmm0, %xmm0
	vaddss	-20(%rax,%r8,4), %xmm0, %xmm0
	vaddss	-16(%rax,%r8,4), %xmm0, %xmm0
	vaddss	-12(%rax,%r8,4), %xmm0, %xmm0
	vaddss	-8(%rax,%r8,4), %xmm0, %xmm0
	vaddss	-4(%rax,%r8,4), %xmm0, %xmm0
	vaddss	(%rax,%r8,4), %xmm0, %xmm0
	vmovss	%xmm0, (%rbx,%r8,4)
	incq	%r8
	cmpq	%r8, %r12
	jne	.LBB0_60
	jmp	.LBB0_82
.LBB0_35:
	movq	72(%rsp), %rax
	leaq	(%rax,%rsi,4), %r8
	xorl	%eax, %eax
	.p2align	4
.LBB0_36:
	vmovups	(%rbx,%rax), %ymm0
	vmovups	32(%rbx,%rax), %ymm1
	vmovups	64(%rbx,%rax), %ymm2
	vmovups	96(%rbx,%rax), %ymm3
	vaddps	-104(%r8,%rax), %ymm0, %ymm0
	vaddps	-72(%r8,%rax), %ymm1, %ymm1
	vaddps	-40(%r8,%rax), %ymm2, %ymm2
	vaddps	-8(%r8,%rax), %ymm3, %ymm3
	vaddps	-100(%r8,%rax), %ymm0, %ymm0
	vaddps	-68(%r8,%rax), %ymm1, %ymm1
	vaddps	-36(%r8,%rax), %ymm2, %ymm2
	vaddps	-4(%r8,%rax), %ymm3, %ymm3
	vaddps	-96(%r8,%rax), %ymm0, %ymm0
	vaddps	-64(%r8,%rax), %ymm1, %ymm1
	vaddps	-32(%r8,%rax), %ymm2, %ymm2
	vaddps	(%r8,%rax), %ymm3, %ymm3
	vmovups	%ymm0, (%rbx,%rax)
	vmovups	%ymm1, 32(%rbx,%rax)
	vmovups	%ymm2, 64(%rbx,%rax)
	vmovups	%ymm3, 96(%rbx,%rax)
	subq	$-128, %rax
	cmpq	%rax, %r15
	jne	.LBB0_36
	cmpq	%r12, 8(%rsp)
	je	.LBB0_82
	movq	8(%rsp), %r8
	movq	%r8, %rax
	testb	$1, 4(%rsp)
	je	.LBB0_39
.LBB0_17:
	movq	32(%rsp), %r8
	leaq	(%r8,%rsi,4), %rsi
	.p2align	4
.LBB0_18:
	vmovss	(%rbx,%rax,4), %xmm0
	vaddss	-8(%rsi,%rax,4), %xmm0, %xmm0
	vaddss	-4(%rsi,%rax,4), %xmm0, %xmm0
	vaddss	(%rsi,%rax,4), %xmm0, %xmm0
	vmovss	%xmm0, (%rbx,%rax,4)
	incq	%rax
	cmpq	%rax, %r12
	jne	.LBB0_18
	jmp	.LBB0_82
.LBB0_75:
	movq	48(%rsp), %rax
	leaq	(%rax,%rsi,4), %rax
	xorl	%esi, %esi
	.p2align	4
.LBB0_76:
	vmovups	(%rbx,%rsi), %ymm0
	vmovups	32(%rbx,%rsi), %ymm1
	vmovups	64(%rbx,%rsi), %ymm2
	vmovups	96(%rbx,%rsi), %ymm3
	vaddps	-96(%rax,%rsi), %ymm0, %ymm0
	vaddps	-64(%rax,%rsi), %ymm1, %ymm1
	vaddps	-32(%rax,%rsi), %ymm2, %ymm2
	vaddps	(%rax,%rsi), %ymm3, %ymm3
	vmovups	%ymm0, (%rbx,%rsi)
	vmovups	%ymm1, 32(%rbx,%rsi)
	vmovups	%ymm2, 64(%rbx,%rsi)
	vmovups	%ymm3, 96(%rbx,%rsi)
	subq	$-128, %rsi
	cmpq	%rsi, %r15
	jne	.LBB0_76
	cmpq	%r12, 8(%rsp)
	je	.LBB0_82
	movq	8(%rsp), %rsi
	movq	%rsi, %rax
	testb	$1, 4(%rsp)
	je	.LBB0_79
	.p2align	4
.LBB0_81:
	vmovss	(%rbx,%rax,4), %xmm0
	vaddss	(%r10,%rax,4), %xmm0, %xmm0
	vmovss	%xmm0, (%rbx,%rax,4)
	incq	%rax
	cmpq	%rax, %r12
	jne	.LBB0_81
	jmp	.LBB0_82
.LBB0_19:
	testl	%r12d, %r12d
	jle	.LBB0_32
	imulq	%rbp, %rbp
	vcvtsi2sd	%rbp, %xmm15, %xmm0
	vcvtsd2ss	%xmm0, %xmm0, %xmm0
	cmpl	$3, %r12d
	ja	.LBB0_22
	xorl	%eax, %eax
	jmp	.LBB0_31
.LBB0_22:
	cmpl	$32, %r12d
	jae	.LBB0_24
	xorl	%eax, %eax
	jmp	.LBB0_28
.LBB0_24:
	movl	%r12d, %eax
	andl	$2147483616, %eax
	vbroadcastss	%xmm0, %ymm1
	movl	%r12d, %ecx
	shrl	$5, %ecx
	andl	$67108863, %ecx
	shlq	$7, %rcx
	xorl	%edx, %edx
	.p2align	4
.LBB0_25:
	vmovups	(%rbx,%rdx), %ymm2
	vdivps	%ymm1, %ymm2, %ymm2
	vmovups	32(%rbx,%rdx), %ymm3
	vdivps	%ymm1, %ymm3, %ymm3
	vmovups	64(%rbx,%rdx), %ymm4
	vdivps	%ymm1, %ymm4, %ymm4
	vmovups	96(%rbx,%rdx), %ymm5
	vdivps	%ymm1, %ymm5, %ymm5
	vmovups	%ymm2, (%rbx,%rdx)
	vmovups	%ymm3, 32(%rbx,%rdx)
	vmovups	%ymm4, 64(%rbx,%rdx)
	vmovups	%ymm5, 96(%rbx,%rdx)
	subq	$-128, %rdx
	cmpq	%rdx, %rcx
	jne	.LBB0_25
	cmpq	%r12, %rax
	je	.LBB0_32
	testb	$28, %r12b
	je	.LBB0_31
.LBB0_28:
	movq	%rax, %rcx
	movl	%r12d, %eax
	andl	$2147483644, %eax
	vbroadcastss	%xmm0, %xmm1
	.p2align	4
.LBB0_29:
	vmovups	(%rbx,%rcx,4), %xmm2
	vdivps	%xmm1, %xmm2, %xmm2
	vmovups	%xmm2, (%rbx,%rcx,4)
	addq	$4, %rcx
	cmpq	%rcx, %rax
	jne	.LBB0_29
	cmpq	%r12, %rax
	je	.LBB0_32
	.p2align	4
.LBB0_31:
	vmovss	(%rbx,%rax,4), %xmm1
	vdivss	%xmm0, %xmm1, %xmm1
	vmovss	%xmm1, (%rbx,%rax,4)
	incq	%rax
	cmpq	%rax, %r12
	jne	.LBB0_31
.LBB0_32:
	addq	$104, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_gfbox_avx2, .Lfunc_end0-ouro_gfbox_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
