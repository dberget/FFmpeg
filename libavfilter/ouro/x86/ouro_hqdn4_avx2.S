/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_hqdn4_avx2
	.p2align	4
	.type	ouro_hqdn4_avx2,@function
ouro_hqdn4_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	344(%rsp), %rbx
	movq	184(%rsp), %rax
	movzwl	(%rax), %ecx
	movzwl	2(%rax), %r9d
	movzwl	4(%rax), %r10d
	movzwl	6(%rax), %r11d
	testq	%rsi, %rsi
	je	.LBB0_4
	movq	168(%rsp), %r14
	movq	152(%rsp), %r15
	movzwl	%cx, %ecx
	movzwl	%r9w, %r9d
	movzwl	%r10w, %r10d
	movzwl	%r11w, %r11d
	movq	56(%rsp), %r12
	xorl	%eax, %eax
	.p2align	4
.LBB0_2:
	movzbl	(%rdi,%rax), %ebx
	shll	$8, %ebx
	leal	127(%rbx), %r13d
	subl	%r13d, %ecx
	shrl	$3, %ecx
	andl	$16382, %ecx
	movswl	(%r15,%rcx), %ecx
	addl	%ebx, %ecx
	addl	$127, %ecx
	movzbl	(%rdx,%rax), %ebx
	shll	$8, %ebx
	leal	127(%rbx), %r13d
	subl	%r13d, %r9d
	shrl	$3, %r9d
	andl	$16382, %r9d
	movswl	(%r15,%r9), %r9d
	addl	%ebx, %r9d
	addl	$127, %r9d
	movzbl	(%r8,%rax), %ebx
	shll	$8, %ebx
	leal	127(%rbx), %r13d
	subl	%r13d, %r10d
	shrl	$3, %r10d
	andl	$16382, %r10d
	movswl	(%r15,%r10), %r10d
	addl	%ebx, %r10d
	addl	$127, %r10d
	movzbl	(%r12,%rax), %ebx
	shll	$8, %ebx
	leal	127(%rbx), %r13d
	subl	%r13d, %r11d
	shrl	$3, %r11d
	andl	$16382, %r11d
	movswl	(%r15,%r11), %r11d
	addl	%ebx, %r11d
	addl	$127, %r11d
	movq	136(%rsp), %rbx
	movzwl	(%rbx,%rax,2), %ebx
	subl	%ecx, %ebx
	shrl	$3, %ebx
	andl	$16382, %ebx
	movswl	(%r15,%rbx), %r13d
	addl	%ecx, %r13d
	movq	72(%rsp), %rbx
	movzwl	(%rbx,%rax,2), %ebx
	subl	%r13d, %ebx
	shrl	$3, %ebx
	andl	$16382, %ebx
	movzwl	(%r14,%rbx), %ebx
	addw	%r13w, %bx
	subl	%r9d, %r13d
	shrl	$3, %r13d
	andl	$16382, %r13d
	movswl	(%r15,%r13), %r13d
	addl	%r9d, %r13d
	movq	264(%rsp), %rbp
	movw	%bx, (%rbp,%rax,2)
	movq	200(%rsp), %rbp
	movb	%bh, (%rbp,%rax)
	movq	88(%rsp), %rbx
	movzwl	(%rbx,%rax,2), %ebx
	subl	%r13d, %ebx
	shrl	$3, %ebx
	andl	$16382, %ebx
	movzwl	(%r14,%rbx), %ebx
	addw	%r13w, %bx
	subl	%r10d, %r13d
	shrl	$3, %r13d
	andl	$16382, %r13d
	movswl	(%r15,%r13), %r13d
	addl	%r10d, %r13d
	movq	280(%rsp), %rbp
	movw	%bx, (%rbp,%rax,2)
	movq	216(%rsp), %rbp
	movb	%bh, (%rbp,%rax)
	movq	104(%rsp), %rbx
	movzwl	(%rbx,%rax,2), %ebx
	subl	%r13d, %ebx
	shrl	$3, %ebx
	andl	$16382, %ebx
	movzwl	(%r14,%rbx), %ebx
	addw	%r13w, %bx
	subl	%r11d, %r13d
	shrl	$3, %r13d
	andl	$16382, %r13d
	movswl	(%r15,%r13), %r13d
	addl	%r11d, %r13d
	movq	296(%rsp), %rbp
	movw	%bx, (%rbp,%rax,2)
	movq	232(%rsp), %rbp
	movb	%bh, (%rbp,%rax)
	movq	120(%rsp), %rbx
	movzwl	(%rbx,%rax,2), %ebx
	subl	%r13d, %ebx
	shrl	$3, %ebx
	andl	$16382, %ebx
	movzwl	(%r14,%rbx), %ebx
	addw	%r13w, %bx
	movq	312(%rsp), %rbp
	movw	%bx, (%rbp,%rax,2)
	movq	248(%rsp), %rbp
	movb	%bh, (%rbp,%rax)
	movq	328(%rsp), %rbx
	movw	%r13w, (%rbx,%rax,2)
	incq	%rax
	cmpq	%rax, %rsi
	jne	.LBB0_2
	movq	344(%rsp), %rbx
.LBB0_4:
	movw	%cx, (%rbx)
	movw	%r9w, 2(%rbx)
	movw	%r10w, 4(%rbx)
	movw	%r11w, 6(%rbx)
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_hqdn4_avx2, .Lfunc_end0-ouro_hqdn4_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
