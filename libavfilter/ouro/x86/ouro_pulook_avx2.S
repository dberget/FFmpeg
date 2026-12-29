/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_pulook_avx2
	.p2align	4
	.type	ouro_pulook_avx2,@function
ouro_pulook_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	(%r8), %rbx
	movq	16(%r8), %r9
	cmpq	%rsi, %rbx
	jge	.LBB0_15
	movq	%rdi, %r14
	movq	120(%rsp), %r15
	movq	104(%rsp), %r12
	movq	88(%rsp), %r13
	movq	56(%rsp), %rdi
	movq	%r8, -96(%rsp)
	movq	8(%r8), %r8
	movq	%r8, -16(%rsp)
	movq	%rsi, -64(%rsp)
	movq	%rdx, -72(%rsp)
	movq	%r14, -80(%rsp)
	jmp	.LBB0_2
	.p2align	4
.LBB0_12:
	notl	%ecx
	shrl	$24, %ecx
	movb	%cl, (%rdi,%rbx)
	incq	%rbx
	cmpq	%rsi, %rbx
	je	.LBB0_13
.LBB0_2:
	movl	(%r14,%rbx,4), %eax
	movl	%eax, %r10d
	andl	$16777215, %r10d
	movl	%r10d, %ecx
	movl	(%rdx,%rcx,4), %ecx
	testl	%ecx, %ecx
	jne	.LBB0_12
	xorl	%ecx, %ecx
	cmpq	%r10, %r8
	je	.LBB0_12
	movl	%eax, %ecx
	shrl	$2, %ecx
	andl	$63, %ecx
	movl	%eax, %r8d
	shrl	$4, %r8d
	andl	$4032, %r8d
	shrl	$6, %eax
	andl	$258048, %eax
	orl	%r8d, %eax
	orl	%ecx, %eax
	movq	72(%rsp), %rcx
	movl	(%rcx,%rax,4), %eax
	testq	%rax, %rax
	je	.LBB0_14
	movq	%rax, %rcx
	movq	%r10, -8(%rsp)
	movl	%r10d, %eax
	xorl	$8421504, %eax
	movl	%ecx, %edi
	andl	$511, %edi
	shrl	$9, %ecx
	movq	%rcx, -88(%rsp)
	movzbl	(%r13,%rcx), %r8d
	cmpl	$1, %edi
	jbe	.LBB0_6
	movq	%rbx, -32(%rsp)
	movq	%r9, -24(%rsp)
	addq	%r13, -88(%rsp)
	movl	%eax, %edx
	shrl	$16, %edx
	movq	136(%rsp), %rcx
	movq	%rdx, -40(%rsp)
	movzwl	(%rcx,%rdx,2), %edx
	movzbl	%ah, %esi
	movq	%rsi, -48(%rsp)
	movzwl	(%rcx,%rsi,2), %esi
	movzbl	%al, %eax
	movq	%rax, -56(%rsp)
	movzwl	(%rcx,%rax,2), %r9d
	imull	$27015, %edx, %eax
	imull	$35149, %esi, %ecx
	addl	%eax, %ecx
	imull	$3372, %r9d, %eax
	addl	%ecx, %eax
	addl	$32767, %eax
	movl	$2147516417, %r13d
	imulq	%r13, %rax
	shrq	$46, %rax
	andl	$-2, %eax
	movq	152(%rsp), %r11
	movzwl	(%r11,%rax), %eax
	imull	$13887, %edx, %ecx
	imull	$44610, %esi, %r10d
	addl	%ecx, %r10d
	imull	$7038, %r9d, %ecx
	addl	%r10d, %ecx
	addl	$32767, %ecx
	imulq	%r13, %rcx
	shrq	$46, %rcx
	andl	$-2, %ecx
	movzwl	(%r11,%rcx), %ecx
	imull	$5787, %edx, %edx
	imull	$18462, %esi, %esi
	addl	%edx, %esi
	imull	$41286, %r9d, %edx
	addl	%esi, %edx
	addl	$32767, %edx
	imulq	%r13, %rdx
	shrq	$46, %rdx
	andl	$-2, %edx
	movzwl	(%r11,%rdx), %edx
	imulq	$13792, %rax, %rsi
	imulq	$52010, %rcx, %r9
	addq	%rsi, %r9
	imulq	$-267, %rdx, %r11
	leaq	(%r9,%r11), %r10
	imulq	$129628, %rax, %rsi
	imulq	$-159158, %rcx, %r14
	addq	%rsi, %r14
	imulq	$29530, %rdx, %r15
	imulq	$1698, %rax, %rax
	imulq	$51299, %rcx, %rcx
	addq	%rax, %rcx
	leaq	(%r14,%r15), %rbx
	imulq	$-52997, %rdx, %rsi
	addq	%rcx, %rsi
	movl	$32767, %ecx
	subl	%r10d, %ecx
	imulq	%r13, %rcx
	shrq	$47, %rcx
	negq	%rcx
	leaq	(%r11,%r9), %rax
	addq	$32767, %rax
	movabsq	$-9223231297218904063, %r9
	mulq	%r9
	movq	%rdx, %rbp
	shrq	$15, %rbp
	testq	%r10, %r10
	cmovsq	%rcx, %rbp
	movl	$32767, %eax
	subq	%rbx, %rax
	mulq	%r9
	movq	%rdx, %r10
	shrq	$15, %r10
	negq	%r10
	leaq	(%r15,%r14), %rax
	addq	$32767, %rax
	mulq	%r9
	movq	%rdx, %r15
	shrq	$15, %r15
	testq	%rbx, %rbx
	cmovsq	%r10, %r15
	movl	$32767, %eax
	subl	%esi, %eax
	imulq	%r13, %rax
	shrq	$47, %rax
	negq	%rax
	leal	32767(%rsi), %r14d
	imulq	%r13, %r14
	shrq	$47, %r14
	testq	%rsi, %rsi
	cmovsq	%rax, %r14
	xorl	%esi, %esi
	movl	$2147483646, %eax
	xorl	%r10d, %r10d
	movl	$1, %ebx
	.p2align	4
.LBB0_8:
	movq	%rax, %rcx
	movq	-88(%rsp), %rax
	movzbl	(%rax,%r10), %r11d
	movl	%r11d, %eax
	shll	$4, %eax
	movslq	(%r12,%rax), %r13
	movq	%rbp, %r9
	subq	%r13, %r9
	movslq	4(%r12,%rax), %r13
	movq	%r15, %rdx
	subq	%r13, %rdx
	movslq	8(%r12,%rax), %r13
	movq	%r14, %rax
	subq	%r13, %rax
	imulq	%r9, %r9
	imulq	%rdx, %rdx
	addq	%r9, %rdx
	imulq	%rax, %rax
	addq	%rdx, %rax
	cmpq	%rcx, %rax
	cmovlq	%r11, %r8
	cmovgq	%rcx, %rax
	cmovel	%ebx, %esi
	movl	$0, %ecx
	cmovll	%ecx, %esi
	incq	%r10
	cmpq	%r10, %rdi
	jne	.LBB0_8
	testl	%esi, %esi
	setne	%cl
	cmpq	$2147483646, %rax
	sete	%al
	orb	%cl, %al
	movq	-24(%rsp), %r9
	movq	-64(%rsp), %rsi
	movq	-72(%rsp), %rdx
	movq	-80(%rsp), %r14
	movq	120(%rsp), %r15
	movq	88(%rsp), %r13
	movq	-32(%rsp), %rbx
	movq	-40(%rsp), %r11
	movq	-48(%rsp), %rdi
	movq	-56(%rsp), %rbp
	je	.LBB0_10
	jmp	.LBB0_14
.LBB0_6:
	movzbl	%al, %ebp
	movzbl	%ah, %edi
	shrl	$16, %eax
	movl	%eax, %r11d
.LBB0_10:
	movl	%r8d, %eax
	shlq	$4, %rax
	movl	12(%r12,%rax), %eax
	movzbl	%al, %ecx
	movl	(%r15,%rcx,4), %ecx
	movl	%eax, %r8d
	sarl	$8, %r8d
	movzbl	%cl, %r10d
	subl	%r10d, %ebp
	imull	%r8d, %ebp
	movq	%rbp, %r10
	movzbl	%ch, %ebp
	subl	%ebp, %edi
	imull	%r8d, %edi
	shrl	$16, %ecx
	movzbl	%cl, %ecx
	subl	%ecx, %r11d
	imull	%r8d, %r11d
	notl	%eax
	shll	$24, %eax
	movl	%r10d, %ecx
	sarl	$31, %ecx
	andl	$15, %ecx
	addl	%r10d, %ecx
	shrl	$4, %ecx
	movzbl	%cl, %r8d
	movl	%edi, %r10d
	sarl	$31, %r10d
	andl	$15, %r10d
	addl	%edi, %r10d
	shll	$4, %r10d
	andl	$65280, %r10d
	movl	%r11d, %ecx
	sarl	$31, %ecx
	andl	$15, %ecx
	addl	%r11d, %ecx
	shll	$12, %ecx
	andl	$16711680, %ecx
	orl	%r8d, %ecx
	orl	%r10d, %ecx
	orl	%eax, %ecx
	je	.LBB0_14
	movq	-8(%rsp), %rdi
	movl	%ecx, (%rdx,%rdi,4)
	cmpq	$1048575, %r9
	movl	$1048575, %eax
	cmovlq	%r9, %rax
	movq	168(%rsp), %r8
	movl	%edi, (%r8,%rax,4)
	incq	%r9
	movq	56(%rsp), %rdi
	movq	-16(%rsp), %r8
	jmp	.LBB0_12
.LBB0_13:
	movq	%rsi, %rbx
.LBB0_14:
	movq	-96(%rsp), %r8
.LBB0_15:
	movq	%rbx, (%r8)
	movq	%r9, 16(%r8)
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_pulook_avx2, .Lfunc_end0-ouro_pulook_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
