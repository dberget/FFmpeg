/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_pgcut_any
	.p2align	4
	.type	ouro_pgcut_any,@function
ouro_pgcut_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$152, %rsp
	movq	%r8, 16(%rsp)
	movq	%rdx, 24(%rsp)
	movq	%rdi, %r15
	testq	%rsi, %rsi
	movq	%rdi, 48(%rsp)
	je	.LBB0_3
	xorl	%r11d, %r11d
	xorl	%r10d, %r10d
	xorl	%r9d, %r9d
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%edi, %edi
	xorl	%eax, %eax
	xorl	%ebx, %ebx
	.p2align	4
.LBB0_2:
	movq	%rax, 8(%rsp)
	movq	(%r15,%rbx,8), %rax
	movq	24(%rsp), %r8
	movq	(%r8,%rbx,8), %r15
	movq	%rax, %r8
	sarq	$34, %r8
	movq	%rax, %r14
	shrq	$17, %r14
	andl	$131071, %r14d
	andl	$131071, %eax
	movq	%r8, %rbp
	imulq	%r15, %rbp
	movq	%r14, %r13
	imulq	%r15, %r13
	movq	%rax, %r12
	imulq	%r15, %r12
	addq	%r15, %r11
	movq	48(%rsp), %r15
	addq	%rbp, %r10
	imulq	%r8, %rbp
	addq	%rbp, %rdx
	addq	%r13, %r9
	imulq	%r14, %r13
	addq	%r13, %rdi
	addq	%r12, %rcx
	imulq	%rax, %r12
	movq	8(%rsp), %rax
	addq	%r12, %rax
	incq	%rbx
	cmpq	%rbx, %rsi
	jne	.LBB0_2
	jmp	.LBB0_4
.LBB0_3:
	xorl	%eax, %eax
	xorl	%edi, %edi
	xorl	%edx, %edx
	xorl	%ecx, %ecx
	xorl	%r9d, %r9d
	xorl	%r10d, %r10d
	xorl	%r11d, %r11d
.LBB0_4:
	movq	336(%rsp), %r12
	movq	%r11, (%r12)
	movq	%r10, 8(%r12)
	movq	%r9, 16(%r12)
	movq	%rcx, 24(%r12)
	movq	%rdx, 32(%r12)
	movq	%rdi, 40(%r12)
	movq	%rax, 48(%r12)
	movq	272(%rsp), %rax
	movq	$0, (%rax)
	movq	288(%rsp), %r13
	movq	%rsi, (%r13)
	movq	16(%rsp), %rax
	movq	(%rax), %rax
	movq	%rax, 128(%rsp)
	movq	24(%rsp), %rax
	addq	$8, %rax
	movq	%rax, 120(%rsp)
	leaq	8(%r15), %rax
	movq	%rax, 112(%rsp)
	movl	$1, %eax
	movq	%rax, 88(%rsp)
	movq	$0, 80(%rsp)
	xorl	%r10d, %r10d
	jmp	.LBB0_6
	.p2align	4
.LBB0_5:
	movq	%rax, 32(%rsp)
	movq	8(%rsp), %r11
	addq	%r12, %r11
	movq	64(%rsp), %rax
	cmpq	16(%rsp), %rax
	movq	88(%rsp), %r10
	leaq	1(%r10), %rax
	movq	%rax, 8(%rsp)
	movq	272(%rsp), %rax
	movq	%r11, (%rax,%r10,8)
	movq	288(%rsp), %r11
	movq	96(%rsp), %rax
	movq	%rax, (%r11,%r10,8)
	movq	104(%rsp), %rax
	movq	%rax, %r11
	cmovgq	%r10, %r11
	cmovgq	%rax, %r10
	movq	336(%rsp), %rbx
	movq	144(%rsp), %rax
	movq	8(%rbx,%rax), %r14
	movq	16(%rbx,%rax), %r15
	movq	24(%rbx,%rax), %r13
	movq	32(%rbx,%rax), %rbp
	movq	%rbp, 40(%rsp)
	movq	40(%rbx,%rax), %rbp
	movq	%rbp, 56(%rsp)
	movq	48(%rbx,%rax), %rax
	movq	%rax, 16(%rsp)
	movq	136(%rsp), %rax
	subq	%r9, %rax
	shlq	$6, %r10
	movq	%rax, (%rbx,%r10)
	subq	%r8, %r14
	movq	%r14, 8(%rbx,%r10)
	subq	%rdi, %r15
	movq	%r15, 16(%rbx,%r10)
	subq	%rsi, %r13
	movq	%r13, 24(%rbx,%r10)
	movq	40(%rsp), %rax
	subq	%rdx, %rax
	movq	%rax, 32(%rbx,%r10)
	movq	56(%rsp), %rax
	subq	%rcx, %rax
	movq	%rax, 40(%rbx,%r10)
	movq	288(%rsp), %r13
	movq	32(%rsp), %rax
	movq	16(%rsp), %r14
	subq	%rax, %r14
	movq	%r14, 48(%rbx,%r10)
	movq	104(%rsp), %r10
	shlq	$6, %r11
	movq	%r9, (%rbx,%r11)
	movq	%r8, 8(%rbx,%r11)
	movq	%rdi, 16(%rbx,%r11)
	movq	%rsi, 24(%rbx,%r11)
	movq	%rdx, 32(%rbx,%r11)
	movq	%rcx, 40(%rbx,%r11)
	movq	%rax, 48(%rbx,%r11)
	movq	%r12, (%r13,%r10,8)
	movq	%rbx, %r12
	incq	80(%rsp)
	movq	8(%rsp), %rax
	movq	%rax, 88(%rsp)
.LBB0_6:
	movq	%r10, %r9
	shlq	$6, %r9
	movq	(%r12,%r9), %r8
	movq	8(%r12,%r9), %rcx
	movq	%r8, %rsi
	testq	%r8, %r8
	je	.LBB0_13
	cmpq	$-1, %r8
	jne	.LBB0_9
	movq	%rcx, %rsi
	negq	%rsi
	jmp	.LBB0_13
	.p2align	4
.LBB0_9:
	movq	%rcx, %rax
	orq	%r8, %rax
	shrq	$32, %rax
	je	.LBB0_11
	movq	%rcx, %rax
	cqto
	idivq	%r8
	movq	%rdx, %rsi
	jmp	.LBB0_12
.LBB0_11:
	movl	%ecx, %eax
	xorl	%edx, %edx
	divl	%r8d
	movl	%edx, %esi
.LBB0_12:
	xorl	%edx, %edx
	testq	%r8, %r8
	setle	%dl
	leaq	-1(,%rdx,2), %rdx
	sarq	$63, %rsi
	andq	%rdx, %rsi
	addq	%rax, %rsi
.LBB0_13:
	movq	%r10, %r15
	movq	16(%r12,%r9), %r11
	movq	24(%r12,%r9), %r10
	movq	%r8, %rbx
	shlq	$15, %rbx
	movq	%r11, %rax
	movq	%r8, %rdi
	subq	%rbx, %rax
	js	.LBB0_17
	testq	%r8, %r8
	movl	$0, %r14d
	je	.LBB0_29
	cmpq	$-1, %r8
	jne	.LBB0_20
	negq	%rax
	jmp	.LBB0_22
	.p2align	4
.LBB0_17:
	testq	%r8, %r8
	movl	$0, %r14d
	je	.LBB0_28
	cmpq	$-1, %r8
	jne	.LBB0_23
	movq	%rax, %rdi
	jmp	.LBB0_28
	.p2align	4
.LBB0_20:
	movq	%rax, %rdx
	orq	%r8, %rdx
	shrq	$32, %rdx
	je	.LBB0_25
	cqto
	idivq	%r8
.LBB0_22:
	movq	%rax, %rdi
	jmp	.LBB0_29
.LBB0_23:
	negq	%rax
	movq	%rax, %rdx
	orq	%r8, %rdx
	shrq	$32, %rdx
	je	.LBB0_26
	cqto
	idivq	%r8
	movq	%rdx, %rdi
	jmp	.LBB0_27
.LBB0_25:
	xorl	%edx, %edx
	divl	%r8d
	movl	%eax, %edi
	jmp	.LBB0_29
.LBB0_26:
	xorl	%edx, %edx
	divl	%r8d
	movl	%edx, %edi
.LBB0_27:
	xorl	%edx, %edx
	testq	%r8, %r8
	setle	%dl
	leaq	-1(,%rdx,2), %rdx
	sarq	$63, %rdi
	andq	%rdx, %rdi
	addq	%rax, %rdi
.LBB0_28:
	negq	%rdi
.LBB0_29:
	movq	%r10, %rax
	subq	%rbx, %rax
	leaq	32768(%rdi), %rbx
	movq	%r8, %rdx
	testq	%rax, %rax
	js	.LBB0_33
	testq	%r8, %r8
	je	.LBB0_45
	cmpq	$-1, %r8
	jne	.LBB0_36
	negq	%rax
	jmp	.LBB0_38
	.p2align	4
.LBB0_33:
	testq	%r8, %r8
	je	.LBB0_44
	cmpq	$-1, %r8
	jne	.LBB0_39
	movq	%rax, %rdx
	jmp	.LBB0_44
	.p2align	4
.LBB0_36:
	movq	%rax, %rdx
	orq	%r8, %rdx
	shrq	$32, %rdx
	je	.LBB0_41
	cqto
	idivq	%r8
.LBB0_38:
	movq	%rax, %rdx
	jmp	.LBB0_45
.LBB0_39:
	negq	%rax
	movq	%rax, %rdx
	orq	%r8, %rdx
	shrq	$32, %rdx
	je	.LBB0_42
	cqto
	idivq	%r8
	jmp	.LBB0_43
.LBB0_41:
	xorl	%edx, %edx
	divl	%r8d
	movl	%eax, %edx
	jmp	.LBB0_45
.LBB0_42:
	xorl	%edx, %edx
	divl	%r8d
.LBB0_43:
	xorl	%r14d, %r14d
	testq	%r8, %r8
	setle	%r14b
	leaq	-1(,%r14,2), %r14
	sarq	$63, %rdx
	andq	%r14, %rdx
	addq	%rax, %rdx
	xorl	%r14d, %r14d
.LBB0_44:
	negq	%rdx
.LBB0_45:
	leaq	(%r15,%r15,2), %rax
	movq	240(%rsp), %rbp
	movq	%rsi, (%rbp,%rax,8)
	movq	%rdi, 8(%rbp,%rax,8)
	movq	%rdx, 16(%rbp,%rax,8)
	imulq	%rsi, %rcx
	addq	%rcx, %rcx
	movq	32(%r12,%r9), %rdi
	subq	%rcx, %rdi
	movq	%rsi, %rax
	imulq	%r8, %rax
	imulq	%rsi, %rax
	addq	%rdi, %rax
	movq	40(%r12,%r9), %rsi
	imulq	%rbx, %r11
	addq	%r11, %r11
	subq	%r11, %rsi
	movq	%rbx, %rcx
	imulq	%r8, %rcx
	imulq	%rbx, %rcx
	addq	%rsi, %rcx
	addq	$32768, %rdx
	movq	48(%r12,%r9), %rsi
	imulq	%rdx, %r10
	addq	%r10, %r10
	subq	%r10, %rsi
	imulq	%rdx, %r8
	imulq	%rdx, %r8
	addq	%rsi, %r8
	xorl	%edx, %edx
	cmpq	%r8, %rax
	setl	%dl
	incq	%rdx
	xorl	%esi, %esi
	cmpq	%r8, %rcx
	movq	%r8, %rdi
	cmovgq	%rcx, %rdi
	setl	%sil
	cmovgeq	%r14, %rdx
	xorq	$5, %rsi
	cmpq	%r8, %rax
	movl	$3, %r8d
	cmovgeq	%r8, %rsi
	cmpq	%rdi, %rax
	cmovgq	%rax, %rdi
	cmpq	%rcx, %rax
	cmovgeq	%rdx, %rsi
	movq	304(%rsp), %rax
	movq	%rdi, (%rax,%r15,8)
	movq	320(%rsp), %rax
	movq	%rsi, (%rax,%r15,8)
	movq	80(%rsp), %r9
	shlq	$6, %r9
	movq	(%r12,%r9), %r8
	movq	8(%r12,%r9), %rcx
	movq	%r8, %rsi
	testq	%r8, %r8
	je	.LBB0_52
	cmpq	$-1, %r8
	jne	.LBB0_48
	movq	%rcx, %rsi
	negq	%rsi
	jmp	.LBB0_52
	.p2align	4
.LBB0_48:
	movq	%rcx, %rax
	orq	%r8, %rax
	shrq	$32, %rax
	je	.LBB0_50
	movq	%rcx, %rax
	cqto
	idivq	%r8
	movq	%rdx, %rsi
	jmp	.LBB0_51
.LBB0_50:
	movl	%ecx, %eax
	xorl	%edx, %edx
	divl	%r8d
	movl	%edx, %esi
.LBB0_51:
	xorl	%edx, %edx
	testq	%r8, %r8
	setle	%dl
	leaq	-1(,%rdx,2), %rdx
	sarq	$63, %rsi
	andq	%rdx, %rsi
	addq	%rax, %rsi
.LBB0_52:
	movq	16(%r12,%r9), %r11
	movq	24(%r12,%r9), %r10
	movq	%r8, %rbx
	shlq	$15, %rbx
	movq	%r11, %rax
	movq	%r8, %rdi
	subq	%rbx, %rax
	js	.LBB0_56
	testq	%r8, %r8
	je	.LBB0_67
	cmpq	$-1, %r8
	jne	.LBB0_59
	negq	%rax
	movq	%rax, %rdi
	jmp	.LBB0_67
	.p2align	4
.LBB0_56:
	testq	%r8, %r8
	je	.LBB0_66
	cmpq	$-1, %r8
	jne	.LBB0_61
	movq	%rax, %rdi
	jmp	.LBB0_66
	.p2align	4
.LBB0_59:
	movq	%rax, %rdx
	orq	%r8, %rdx
	shrq	$32, %rdx
	je	.LBB0_63
	cqto
	idivq	%r8
	movq	%rax, %rdi
	jmp	.LBB0_67
.LBB0_61:
	negq	%rax
	movq	%rax, %rdx
	orq	%r8, %rdx
	shrq	$32, %rdx
	je	.LBB0_64
	cqto
	idivq	%r8
	movq	%rdx, %rdi
	jmp	.LBB0_65
.LBB0_63:
	xorl	%edx, %edx
	divl	%r8d
	movl	%eax, %edi
	jmp	.LBB0_67
.LBB0_64:
	xorl	%edx, %edx
	divl	%r8d
	movl	%edx, %edi
.LBB0_65:
	xorl	%edx, %edx
	testq	%r8, %r8
	setle	%dl
	leaq	-1(,%rdx,2), %rdx
	sarq	$63, %rdi
	andq	%rdx, %rdi
	addq	%rax, %rdi
.LBB0_66:
	negq	%rdi
.LBB0_67:
	movq	%r10, %rax
	subq	%rbx, %rax
	leaq	32768(%rdi), %rbx
	movq	%r8, %rdx
	testq	%rax, %rax
	js	.LBB0_71
	testq	%r8, %r8
	je	.LBB0_82
	cmpq	$-1, %r8
	jne	.LBB0_74
	negq	%rax
	movq	%rax, %rdx
	jmp	.LBB0_82
	.p2align	4
.LBB0_71:
	testq	%r8, %r8
	je	.LBB0_81
	cmpq	$-1, %r8
	jne	.LBB0_76
	movq	%rax, %rdx
	jmp	.LBB0_81
	.p2align	4
.LBB0_74:
	movq	%rax, %rdx
	orq	%r8, %rdx
	shrq	$32, %rdx
	je	.LBB0_78
	cqto
	idivq	%r8
	movq	%rax, %rdx
	jmp	.LBB0_82
.LBB0_76:
	negq	%rax
	movq	%rax, %rdx
	orq	%r8, %rdx
	shrq	$32, %rdx
	je	.LBB0_79
	cqto
	idivq	%r8
	jmp	.LBB0_80
.LBB0_78:
	xorl	%edx, %edx
	divl	%r8d
	movl	%eax, %edx
	jmp	.LBB0_82
.LBB0_79:
	xorl	%edx, %edx
	divl	%r8d
.LBB0_80:
	xorl	%r14d, %r14d
	testq	%r8, %r8
	setle	%r14b
	leaq	-1(,%r14,2), %r14
	sarq	$63, %rdx
	andq	%r14, %rdx
	addq	%rax, %rdx
	xorl	%r14d, %r14d
.LBB0_81:
	negq	%rdx
.LBB0_82:
	movq	80(%rsp), %r15
	leaq	(%r15,%r15,2), %rax
	movq	%rsi, (%rbp,%rax,8)
	movq	%rdi, 8(%rbp,%rax,8)
	movq	%rdx, 16(%rbp,%rax,8)
	imulq	%rsi, %rcx
	addq	%rcx, %rcx
	movq	32(%r12,%r9), %rdi
	subq	%rcx, %rdi
	movq	%rsi, %rax
	imulq	%r8, %rax
	imulq	%rsi, %rax
	addq	%rdi, %rax
	movq	40(%r12,%r9), %rsi
	imulq	%rbx, %r11
	addq	%r11, %r11
	subq	%r11, %rsi
	movq	%rbx, %rcx
	imulq	%r8, %rcx
	imulq	%rbx, %rcx
	addq	%rsi, %rcx
	addq	$32768, %rdx
	movq	48(%r12,%r9), %rsi
	imulq	%rdx, %r10
	addq	%r10, %r10
	subq	%r10, %rsi
	imulq	%rdx, %r8
	imulq	%rdx, %r8
	addq	%rsi, %r8
	xorl	%edx, %edx
	cmpq	%r8, %rax
	setl	%dl
	incq	%rdx
	xorl	%esi, %esi
	cmpq	%r8, %rcx
	movq	%r8, %rdi
	cmovgq	%rcx, %rdi
	setl	%sil
	cmovgeq	%r14, %rdx
	xorq	$5, %rsi
	cmpq	%r8, %rax
	movl	$3, %r8d
	cmovgeq	%r8, %rsi
	cmpq	%rdi, %rax
	cmovgq	%rax, %rdi
	cmpq	%rcx, %rax
	movq	304(%rsp), %r8
	movq	%rdi, (%r8,%r15,8)
	cmovgeq	%rdx, %rsi
	movq	320(%rsp), %rax
	movq	%rsi, (%rax,%r15,8)
	movq	88(%rsp), %r9
	cmpq	128(%rsp), %r9
	setge	%al
	testq	%r9, %r9
	setle	%cl
	orb	%al, %cl
	movq	48(%rsp), %r15
	jne	.LBB0_136
	cmpq	$0, 80(%rsp)
	je	.LBB0_90
	movq	%r9, %rdx
	andq	$-2, %rdx
	movq	$-1, %r10
	movq	$-1, %rax
	xorl	%ecx, %ecx
	jmp	.LBB0_86
	.p2align	4
.LBB0_85:
	addq	$2, %rcx
	cmpq	%rcx, %rdx
	je	.LBB0_91
.LBB0_86:
	cmpq	$2, (%r13,%rcx,8)
	jl	.LBB0_87
	movq	(%r8,%rcx,8), %rsi
	cmpq	%rax, %rsi
	cmovgq	%rsi, %rax
	cmovgq	%rcx, %r10
	cmpq	$2, 8(%r13,%rcx,8)
	jl	.LBB0_85
	jmp	.LBB0_89
	.p2align	4
.LBB0_87:
	cmpq	$2, 8(%r13,%rcx,8)
	jl	.LBB0_85
.LBB0_89:
	leaq	1(%rcx), %rsi
	movq	8(%r8,%rcx,8), %rdi
	cmpq	%rax, %rdi
	cmovgq	%rdi, %rax
	cmovgq	%rsi, %r10
	jmp	.LBB0_85
	.p2align	4
.LBB0_90:
	movq	$-1, %r10
	movq	$-1, %rax
	xorl	%ecx, %ecx
.LBB0_91:
	testb	$1, %r9b
	je	.LBB0_94
	cmpq	$2, (%r13,%rcx,8)
	jl	.LBB0_94
	cmpq	%rax, (%r8,%rcx,8)
	cmovgq	%rcx, %r10
.LBB0_94:
	testq	%r10, %r10
	js	.LBB0_136
	movq	320(%rsp), %rax
	movq	(%rax,%r10,8), %rax
	movq	%r10, %rsi
	shlq	$6, %rsi
	cmpq	$4, %rax
	movl	$17, %ebp
	cmovel	%r14d, %ebp
	movl	$0, %ebx
	movl	$17, %edx
	cmovel	%edx, %ebx
	movq	272(%rsp), %rcx
	movq	(%rcx,%r10,8), %rcx
	movq	%rcx, 8(%rsp)
	movl	$34, %ecx
	cmovll	%ecx, %ebx
	cmpq	$2, %rax
	cmovel	%r14d, %ebp
	cmovll	%ecx, %ebp
	movq	%r10, 104(%rsp)
	movq	(%r13,%r10,8), %r13
	cmpq	$1, %rax
	cmovel	%r14d, %ebx
	movq	%rsi, 144(%rsp)
	movq	(%r12,%rsi), %r14
	testq	%rax, %rax
	cmovel	%edx, %ebx
	movl	$8192, %edx
	movq	256(%rsp), %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movl	%ebp, %r11d
	movq	%r13, 16(%rsp)
	testq	%r13, %r13
	movq	208(%rsp), %rsi
	jle	.LBB0_102
	movq	16(%rsp), %rdx
	cmpq	$1, %rdx
	jne	.LBB0_98
	xorl	%eax, %eax
	jmp	.LBB0_100
	.p2align	4
.LBB0_98:
	movabsq	$9223372036854775806, %rax
	andq	%rax, %rdx
	movq	120(%rsp), %rax
	movq	8(%rsp), %rcx
	leaq	(%rax,%rcx,8), %r10
	movq	112(%rsp), %rax
	leaq	(%rax,%rcx,8), %rdi
	xorl	%eax, %eax
	movq	256(%rsp), %r9
	.p2align	4
.LBB0_99:
	movq	-8(%rdi,%rax,8), %r8
	movl	%r11d, %ecx
	sarq	%cl, %r8
	shrl	$4, %r8d
	andl	$8184, %r8d
	movq	-8(%r10,%rax,8), %rcx
	addq	%rcx, (%r9,%r8)
	movq	(%rdi,%rax,8), %r8
	movl	%r11d, %ecx
	sarq	%cl, %r8
	shrl	$4, %r8d
	andl	$8184, %r8d
	movq	(%r10,%rax,8), %rcx
	addq	%rcx, (%r9,%r8)
	addq	$2, %rax
	cmpq	%rax, %rdx
	jne	.LBB0_99
.LBB0_100:
	testb	$1, 16(%rsp)
	movq	24(%rsp), %rdi
	je	.LBB0_102
	addq	8(%rsp), %rax
	movq	(%r15,%rax,8), %rdx
	movl	%r11d, %ecx
	sarq	%cl, %rdx
	shrl	$4, %edx
	andl	$8184, %edx
	movq	(%rdi,%rax,8), %rax
	movq	256(%rsp), %rcx
	addq	%rax, (%rcx,%rdx)
.LBB0_102:
	movq	%r11, 56(%rsp)
	movq	%r14, 136(%rsp)
	incq	%r14
	sarq	%r14
	addl	%ebx, %ebp
	movl	$51, %eax
	subl	%ebp, %eax
	movq	%rax, 32(%rsp)
	movq	$-1, %rdx
	xorl	%eax, %eax
	movq	256(%rsp), %rbp
	.p2align	4
.LBB0_103:
	movq	%rax, %r12
	movq	8(%rbp,%rdx,8), %rax
	addq	%r12, %rax
	incq	%rdx
	cmpq	%r14, %rax
	jle	.LBB0_103
	movl	%ebx, %eax
	movq	%rax, 64(%rsp)
	cmpq	$0, 16(%rsp)
	movq	224(%rsp), %rbx
	jle	.LBB0_124
	movq	32(%rsp), %rax
	andl	$63, %eax
	movq	%rax, 40(%rsp)
	movq	8(%rsp), %rdi
	movq	24(%rsp), %rax
	leaq	(%rax,%rdi,8), %rax
	movq	%rax, 72(%rsp)
	movq	48(%rsp), %rcx
	leaq	(%rcx,%rdi,8), %rax
	movq	%rax, 96(%rsp)
	xorl	%r13d, %r13d
	xorl	%r8d, %r8d
	movabsq	$17179738112, %rdi
	movq	16(%rsp), %rax
	movq	56(%rsp), %r15
	movq	64(%rsp), %rsi
	.p2align	4
.LBB0_106:
	movq	96(%rsp), %rcx
	movq	(%rcx,%r8,8), %r10
	movq	%r10, %r9
	movl	%r15d, %ecx
	sarq	%cl, %r9
	movq	%r10, %r11
	movl	%esi, %ecx
	sarq	%cl, %r11
	shlq	$17, %r11
	andq	%rdi, %r11
	movq	40(%rsp), %rcx
	sarq	%cl, %r10
	andl	$131071, %r10d
	orq	%r11, %r10
	movq	%r13, %rcx
	shlq	$34, %r9
	movabsq	$2251782633816064, %r11
	andq	%r11, %r9
	orq	%r9, %r10
	movq	208(%rsp), %r11
	movq	%r10, (%r11,%r13,8)
	movq	72(%rsp), %r10
	movq	(%r10,%r8,8), %r10
	movq	%r10, (%rbx,%r13,8)
	shrq	$41, %r9
	xorl	%r13d, %r13d
	cmpq	%rdx, %r9
	sete	%r13b
	addq	%rcx, %r13
	incq	%r8
	cmpq	%r8, %rax
	jne	.LBB0_106
	cmpq	$2, %r13
	movq	208(%rsp), %rsi
	jl	.LBB0_124
	movb	$41, %r15b
	jmp	.LBB0_110
	.p2align	4
.LBB0_109:
	movq	%rdx, %r13
	cmpq	$2, %rdx
	jl	.LBB0_124
.LBB0_110:
	movl	$8192, %edx
	movq	%rbp, %rdi
	xorl	%esi, %esi
	callq	memset@PLT
	movzbl	%r15b, %r15d
	cmpb	$11, %r15b
	movl	$10, %eax
	cmovll	%eax, %r15d
	addb	$-10, %r15b
	movzbl	%r15b, %ecx
	movq	%r13, %rdx
	decq	%rdx
	je	.LBB0_121
	movq	%r13, %r9
	movabsq	$9223372036854775806, %rax
	andq	%rax, %r9
	xorl	%eax, %eax
	movq	208(%rsp), %rsi
	.p2align	4
.LBB0_112:
	movq	(%rsi,%rax,8), %rdi
	sarq	%cl, %rdi
	andl	$1023, %edi
	movq	(%rbx,%rax,8), %r8
	addq	%r8, (%rbp,%rdi,8)
	movq	8(%rsi,%rax,8), %rdi
	sarq	%cl, %rdi
	andl	$1023, %edi
	movq	8(%rbx,%rax,8), %r8
	addq	%r8, (%rbp,%rdi,8)
	addq	$2, %rax
	cmpq	%rax, %r9
	jne	.LBB0_112
	testb	$1, %r13b
	je	.LBB0_115
.LBB0_114:
	movq	(%rsi,%rax,8), %rdi
	sarq	%cl, %rdi
	andl	$1023, %edi
	movq	(%rbx,%rax,8), %rax
	addq	%rax, (%rbp,%rdi,8)
.LBB0_115:
	movq	$-1, %rax
	movq	%r12, %rdi
	.p2align	4
.LBB0_116:
	movq	%rdi, %r12
	movq	8(%rbp,%rax,8), %rdi
	addq	%r12, %rdi
	incq	%rax
	cmpq	%r14, %rdi
	jle	.LBB0_116
	testq	%rdx, %rdx
	je	.LBB0_122
	movq	%r13, %rdi
	movabsq	$9223372036854775806, %rdx
	andq	%rdx, %rdi
	xorl	%r10d, %r10d
	xorl	%edx, %edx
	.p2align	4
.LBB0_119:
	movq	(%rsi,%r10,8), %r8
	movq	(%rbx,%r10,8), %r9
	movq	%r8, (%rsi,%rdx,8)
	movq	%r9, (%rbx,%rdx,8)
	sarq	%cl, %r8
	andl	$1023, %r8d
	xorl	%r9d, %r9d
	cmpq	%rax, %r8
	sete	%r9b
	addq	%rdx, %r9
	movq	8(%rsi,%r10,8), %r8
	movq	8(%rbx,%r10,8), %rdx
	movq	%r8, (%rsi,%r9,8)
	sarq	%cl, %r8
	movq	%rdx, (%rbx,%r9,8)
	andl	$1023, %r8d
	xorl	%edx, %edx
	cmpq	%rax, %r8
	sete	%dl
	addq	%r9, %rdx
	addq	$2, %r10
	cmpq	%r10, %rdi
	jne	.LBB0_119
	testb	$1, %r13b
	je	.LBB0_109
	jmp	.LBB0_123
	.p2align	4
.LBB0_121:
	xorl	%eax, %eax
	movq	208(%rsp), %rsi
	testb	$1, %r13b
	jne	.LBB0_114
	jmp	.LBB0_115
	.p2align	4
.LBB0_122:
	xorl	%r10d, %r10d
	xorl	%edx, %edx
	testb	$1, %r13b
	je	.LBB0_109
.LBB0_123:
	movq	(%rsi,%r10,8), %rdi
	movq	(%rbx,%r10,8), %r8
	movq	%rdi, (%rsi,%rdx,8)
	movq	%r8, (%rbx,%rdx,8)
	sarq	%cl, %rdi
	andl	$1023, %edi
	xorl	%ecx, %ecx
	cmpq	%rax, %rdi
	sete	%cl
	addq	%rcx, %rdx
	jmp	.LBB0_109
	.p2align	4
.LBB0_124:
	movq	(%rsi), %r10
	movq	32(%rsp), %rdx
	andl	$63, %edx
	movq	8(%rsp), %rcx
	movq	24(%rsp), %r8
	leaq	(%r8,%rcx,8), %rbx
	movq	48(%rsp), %rax
	leaq	(%rax,%rcx,8), %r9
	movq	16(%rsp), %rbp
	movq	64(%rsp), %rcx
	movq	%rbx, 40(%rsp)
	movq	%rdx, 32(%rsp)
	jmp	.LBB0_127
	.p2align	4
.LBB0_125:
	decq	%r10
	xorl	%r12d, %r12d
.LBB0_126:
	testq	%r12, %r12
	jne	.LBB0_133
.LBB0_127:
	testq	%rbp, %rbp
	jle	.LBB0_125
	xorl	%r12d, %r12d
	xorl	%r14d, %r14d
	xorl	%eax, %eax
	movq	%rcx, %r11
	.p2align	4
.LBB0_129:
	movq	%r14, %rdx
	movq	%r12, %rbp
	movq	(%r9,%rax,8), %rdi
	movq	%r8, %r14
	movq	%rdi, %r8
	movq	8(%rsp), %rcx
	movq	%r9, %r15
	leaq	(%r12,%rcx), %r9
	movq	48(%rsp), %rcx
	movq	%rdi, (%rcx,%r9,8)
	movq	%rdi, (%rsi,%rdx,8)
	movq	%r10, %r13
	movq	%rdi, %r10
	movq	56(%rsp), %rcx
	sarq	%cl, %r10
	shlq	$34, %r10
	movabsq	$2251782633816064, %rcx
	andq	%rcx, %r10
	movl	%r11d, %ecx
	sarq	%cl, %r8
	shlq	$17, %r8
	movq	32(%rsp), %rcx
	sarq	%cl, %rdi
	movabsq	$17179738112, %rcx
	andq	%rcx, %r8
	andl	$131071, %edi
	orq	%r8, %rdi
	movq	%r14, %r8
	orq	%r10, %rdi
	movq	%r13, %r10
	movq	208(%rsp), %rsi
	xorl	%r14d, %r14d
	xorl	%r12d, %r12d
	cmpq	%r13, %rdi
	movq	40(%rsp), %rcx
	movq	(%rcx,%rax,8), %rcx
	movq	%rcx, (%r8,%r9,8)
	movq	%r15, %r9
	movq	8(%rsp), %rdi
	movq	224(%rsp), %rbx
	movq	%rcx, (%rbx,%rdx,8)
	setg	%r14b
	setle	%r12b
	addq	%rbp, %r12
	movq	16(%rsp), %rbp
	addq	%rdx, %r14
	incq	%rax
	cmpq	%rax, %rbp
	jne	.LBB0_129
	testq	%r14, %r14
	movq	%r11, %rcx
	je	.LBB0_125
	jle	.LBB0_126
	leaq	(%rdi,%r12), %rcx
	movq	%rcx, 72(%rsp)
	movq	48(%rsp), %rax
	leaq	(%rax,%rcx,8), %rdi
	shlq	$3, %r14
	movq	%r14, %rdx
	callq	memcpy@PLT
	movq	24(%rsp), %rax
	movq	72(%rsp), %rcx
	leaq	(%rax,%rcx,8), %rdi
	movq	224(%rsp), %rsi
	movq	%r14, %rdx
	callq	memcpy@PLT
	movq	%r15, %r9
	movq	%r13, %r10
	movq	64(%rsp), %rcx
	movq	208(%rsp), %rsi
	movq	24(%rsp), %r8
	jmp	.LBB0_126
	.p2align	4
.LBB0_133:
	leaq	(%r12,%r12), %rcx
	movq	%rbp, %rax
	subq	%r12, %rax
	movq	%rcx, 64(%rsp)
	cmpq	%rbp, %rcx
	movl	$0, %r15d
	cmovgq	%r12, %r15
	movq	%r12, %r10
	movq	%rax, 96(%rsp)
	cmovgq	%rax, %r10
	movl	$0, %r9d
	movl	$0, %r8d
	movl	$0, %edi
	movl	$0, %esi
	movl	$0, %edx
	movl	$0, %ecx
	movl	$0, %eax
	testq	%r10, %r10
	jle	.LBB0_5
	addq	8(%rsp), %r15
	movq	24(%rsp), %rax
	leaq	(%rax,%r15,8), %rax
	movq	%rax, 40(%rsp)
	movq	48(%rsp), %rax
	leaq	(%rax,%r15,8), %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%esi, %esi
	xorl	%edi, %edi
	xorl	%r8d, %r8d
	xorl	%r13d, %r13d
	xorl	%r9d, %r9d
	movq	%r10, 56(%rsp)
	.p2align	4
.LBB0_135:
	movq	%rax, 32(%rsp)
	movq	72(%rsp), %rax
	movq	(%rax,%r13,8), %rbx
	movq	40(%rsp), %rax
	movq	(%rax,%r13,8), %r11
	movq	%rbx, %rax
	sarq	$34, %rax
	movq	%rbx, %r10
	shrq	$17, %r10
	andl	$131071, %r10d
	andl	$131071, %ebx
	movq	%rax, %r14
	imulq	%r11, %r14
	movq	%r10, %rbp
	imulq	%r11, %rbp
	movq	%rbx, %r15
	imulq	%r11, %r15
	addq	%r11, %r9
	addq	%r14, %r8
	imulq	%rax, %r14
	movq	32(%rsp), %rax
	addq	%r14, %rdx
	addq	%rbp, %rdi
	imulq	%r10, %rbp
	movq	56(%rsp), %r10
	addq	%rbp, %rcx
	addq	%r15, %rsi
	imulq	%rbx, %r15
	addq	%r15, %rax
	incq	%r13
	cmpq	%r10, %r13
	jl	.LBB0_135
	jmp	.LBB0_5
.LBB0_136:
	movq	240(%rsp), %rax
	movq	%r9, 6144(%rax)
	addq	$152, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_pgcut_any, .Lfunc_end0-ouro_pgcut_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
