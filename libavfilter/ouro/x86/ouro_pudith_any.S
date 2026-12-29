/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_pudith_any
	.p2align	4
	.type	ouro_pudith_any,@function
ouro_pudith_any:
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
	movq	136(%rsp), %r15
	movq	120(%rsp), %r12
	movq	104(%rsp), %r10
	movq	72(%rsp), %rdi
	movq	56(%rsp), %r13
	movq	%r8, -88(%rsp)
	movq	8(%r8), %r8
	movd	(%rdi,%rbx,4), %xmm0
	pshufd	$0, %xmm0, %xmm0
	movq	%r8, -16(%rsp)
	movq	%rsi, -56(%rsp)
	movq	%rdx, -64(%rsp)
	movq	%r14, -72(%rsp)
	jmp	.LBB0_2
	.p2align	4
.LBB0_12:
	movd	%ecx, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movl	%ecx, %eax
	notl	%eax
	shrl	$24, %eax
	movb	%al, (%r13,%rbx)
	movl	%ecx, 4(%rdi,%rbx,4)
	incq	%rbx
	cmpq	%rsi, %rbx
	je	.LBB0_13
.LBB0_2:
	movd	(%r14,%rbx,4), %xmm1
	pshufd	$0, %xmm1, %xmm1
	paddsb	%xmm0, %xmm1
	movd	%xmm1, %eax
	movl	%eax, %ebp
	andl	$16777215, %ebp
	movl	(%rdx,%rbp,4), %ecx
	testl	%ecx, %ecx
	jne	.LBB0_12
	xorl	%ecx, %ecx
	cmpq	%rbp, %r8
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
	movq	88(%rsp), %rcx
	movl	(%rcx,%rax,4), %eax
	testq	%rax, %rax
	je	.LBB0_14
	movq	%rax, %rcx
	movq	%rbp, -8(%rsp)
	movl	%ebp, %eax
	xorl	$8421504, %eax
	movl	%ecx, %edi
	andl	$511, %edi
	shrl	$9, %ecx
	movq	%rcx, -80(%rsp)
	movzbl	(%r10,%rcx), %r13d
	cmpl	$1, %edi
	jbe	.LBB0_6
	movq	%r9, -24(%rsp)
	addq	%r10, -80(%rsp)
	movl	%eax, %edx
	shrl	$16, %edx
	movq	152(%rsp), %rcx
	movq	%rdx, -32(%rsp)
	movzwl	(%rcx,%rdx,2), %edx
	movzbl	%ah, %esi
	movq	%rsi, -40(%rsp)
	movzwl	(%rcx,%rsi,2), %esi
	movzbl	%al, %eax
	movq	%rax, -48(%rsp)
	movzwl	(%rcx,%rax,2), %r9d
	imull	$27015, %edx, %eax
	imull	$35149, %esi, %ecx
	addl	%eax, %ecx
	imull	$3372, %r9d, %eax
	addl	%ecx, %eax
	addl	$32767, %eax
	movl	$2147516417, %ecx
	imulq	%rcx, %rax
	movl	$2147516417, %ebp
	shrq	$46, %rax
	andl	$-2, %eax
	movq	168(%rsp), %r8
	movzwl	(%r8,%rax), %eax
	imull	$13887, %edx, %ecx
	imull	$44610, %esi, %r10d
	addl	%ecx, %r10d
	imull	$7038, %r9d, %ecx
	addl	%r10d, %ecx
	addl	$32767, %ecx
	imulq	%rbp, %rcx
	shrq	$46, %rcx
	andl	$-2, %ecx
	movzwl	(%r8,%rcx), %ecx
	imull	$5787, %edx, %edx
	imull	$18462, %esi, %esi
	addl	%edx, %esi
	imull	$41286, %r9d, %edx
	addl	%esi, %edx
	addl	$32767, %edx
	imulq	%rbp, %rdx
	shrq	$46, %rdx
	andl	$-2, %edx
	movzwl	(%r8,%rdx), %edx
	imulq	$13792, %rax, %rsi
	imulq	$52010, %rcx, %r9
	addq	%rsi, %r9
	imulq	$-267, %rdx, %r11
	leaq	(%r9,%r11), %r10
	imulq	$129628, %rax, %rsi
	imulq	$-159158, %rcx, %r8
	addq	%rsi, %r8
	imulq	$29530, %rdx, %r14
	imulq	$1698, %rax, %rax
	imulq	$51299, %rcx, %rcx
	addq	%rax, %rcx
	leaq	(%r8,%r14), %r15
	imulq	$-52997, %rdx, %rsi
	addq	%rcx, %rsi
	movl	$32767, %ecx
	subl	%r10d, %ecx
	imulq	%rbp, %rcx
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
	movq	%r15, %rcx
	subq	%r15, %rax
	mulq	%r9
	movq	%rdx, %r10
	shrq	$15, %r10
	negq	%r10
	leaq	(%r14,%r8), %rax
	addq	$32767, %rax
	mulq	%r9
	movq	%rdx, %r15
	shrq	$15, %r15
	testq	%rcx, %rcx
	cmovsq	%r10, %r15
	movl	$32767, %eax
	subl	%esi, %eax
	movl	$2147516417, %ecx
	imulq	%rcx, %rax
	shrq	$47, %rax
	negq	%rax
	leal	32767(%rsi), %r14d
	imulq	%rcx, %r14
	shrq	$47, %r14
	testq	%rsi, %rsi
	cmovsq	%rax, %r14
	xorl	%esi, %esi
	movl	$2147483646, %eax
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_8:
	movq	%rax, %rcx
	movq	-80(%rsp), %rax
	movzbl	(%rax,%r10), %r11d
	movl	%r11d, %eax
	shll	$4, %eax
	movslq	(%r12,%rax), %r8
	movq	%rbp, %r9
	subq	%r8, %r9
	movslq	4(%r12,%rax), %r8
	movq	%r15, %rdx
	subq	%r8, %rdx
	movslq	8(%r12,%rax), %r8
	movq	%r14, %rax
	subq	%r8, %rax
	imulq	%r9, %r9
	imulq	%rdx, %rdx
	addq	%r9, %rdx
	imulq	%rax, %rax
	addq	%rdx, %rax
	cmpq	%rcx, %rax
	cmovlq	%r11, %r13
	cmovgq	%rcx, %rax
	movl	$1, %ecx
	cmovel	%ecx, %esi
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
	movq	-56(%rsp), %rsi
	movq	-64(%rsp), %rdx
	movq	-72(%rsp), %r14
	movq	136(%rsp), %r15
	movq	-32(%rsp), %r11
	movq	-40(%rsp), %rdi
	movq	-48(%rsp), %rbp
	je	.LBB0_10
	jmp	.LBB0_14
.LBB0_6:
	movzbl	%al, %ebp
	movzbl	%ah, %edi
	shrl	$16, %eax
	movl	%eax, %r11d
.LBB0_10:
	movl	%r13d, %eax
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
	movq	184(%rsp), %r8
	movl	%edi, (%r8,%rax,4)
	incq	%r9
	movq	104(%rsp), %r10
	movq	72(%rsp), %rdi
	movq	56(%rsp), %r13
	movq	-16(%rsp), %r8
	jmp	.LBB0_12
.LBB0_13:
	movq	%rsi, %rbx
.LBB0_14:
	movq	-88(%rsp), %r8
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
	.size	ouro_pudith_any, .Lfunc_end0-ouro_pudith_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
