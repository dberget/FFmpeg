/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.zero	16,127
.LCPI0_1:
	.zero	16,64
.LCPI0_2:
	.zero	16,128
	.text
	.globl	ouro_puwave_any
	.p2align	4
	.type	ouro_puwave_any,@function
ouro_puwave_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$88, %rsp
	movq	(%rdx), %r14
	movq	8(%rdx), %rax
	movq	24(%rdx), %r10
	movq	%rax, -104(%rsp)
	cmpq	%rax, %r14
	jge	.LBB0_21
	movq	160(%rsp), %r13
	movq	144(%rsp), %r15
	movq	48(%rdx), %rax
	leaq	-4(,%rax,8), %rsi
	addq	%r13, %rsi
	leaq	(%rax,%rax,2), %rcx
	leaq	-12(,%rcx,4), %r12
	addq	%r13, %r12
	leaq	(,%rax,4), %r9
	addq	%r13, %r9
	shlq	$4, %rax
	leaq	(%rax,%r13), %r11
	addq	$-20, %r11
	movl	-8(%rsi,%r14,4), %ecx
	movq	%rsi, -8(%rsp)
	movl	-4(%rsi,%r14,4), %esi
	shlq	$32, %rsi
	movl	-4(%r9,%r14,4), %eax
	movq	%r9, -24(%rsp)
	movl	(%r9,%r14,4), %ebx
	orq	%rsi, %rbx
	movl	-8(%r11,%r14,4), %r9d
	movq	%r11, -32(%rsp)
	movl	-4(%r11,%r14,4), %esi
	shlq	$32, %rsi
	movl	-4(%r12,%r14,4), %r11d
	orq	%rsi, %r11
	movq	%r12, -16(%rsp)
	movl	-8(%r12,%r14,4), %esi
	movq	%r13, %r12
	movq	%r11, %xmm0
	movq	%rbx, %xmm5
	punpcklqdq	%xmm0, %xmm5
	pxor	%xmm2, %xmm2
	pxor	%xmm0, %xmm0
	pcmpgtb	%xmm5, %xmm0
	movdqa	%xmm5, %xmm6
	psubb	%xmm0, %xmm6
	movd	4(%r13,%r14,4), %xmm0
	pshufd	$0, %xmm0, %xmm3
	pxor	%xmm0, %xmm0
	pcmpgtb	%xmm3, %xmm0
	psubb	%xmm0, %xmm3
	psrlw	$1, %xmm3
	movdqa	.LCPI0_0(%rip), %xmm0
	pand	%xmm0, %xmm3
	movdqa	.LCPI0_1(%rip), %xmm1
	pxor	%xmm1, %xmm3
	psubb	%xmm1, %xmm3
	shlq	$32, %rcx
	orq	%rcx, %rax
	shlq	$32, %r9
	orq	%r9, %rsi
	movq	%rsi, %xmm7
	movq	%rax, %xmm4
	punpcklqdq	%xmm7, %xmm4
	pcmpgtb	%xmm4, %xmm2
	psubb	%xmm2, %xmm4
	psrlw	$1, %xmm4
	pand	%xmm0, %xmm4
	pxor	%xmm1, %xmm4
	psubb	%xmm1, %xmm4
	movq	32(%rdx), %rax
	movq	40(%rdx), %rcx
	leaq	(%rcx,%rcx,2), %rsi
	leaq	-8(%rdi,%rax,4), %rbp
	leaq	-16(%rdi,%rax,8), %r9
	leaq	(%rax,%rax,2), %rax
	leaq	-24(%rdi,%rax,4), %r11
	leaq	-2(%r15,%rcx), %rax
	movq	%rax, -48(%rsp)
	leaq	-4(%r15,%rcx,2), %rax
	movq	%rax, -56(%rsp)
	leaq	-6(%r15,%rsi), %rax
	movq	%rax, -64(%rsp)
	movdqa	.LCPI0_2(%rip), %xmm2
	movq	%r14, %rsi
	movq	%r9, %r14
	movq	208(%rsp), %r13
	movq	%rdx, -128(%rsp)
	movq	16(%rdx), %rax
	movq	%rax, -96(%rsp)
	movq	%r11, -40(%rsp)
	movq	%r8, 24(%rsp)
	movq	%rdi, (%rsp)
	movq	%rbp, 16(%rsp)
	movq	%r9, 8(%rsp)
.LBB0_2:
	movdqa	%xmm3, %xmm7
	psrlw	$1, %xmm6
	pand	%xmm0, %xmm6
	pxor	%xmm1, %xmm6
	shufps	$3, %xmm4, %xmm7
	shufps	$152, %xmm4, %xmm7
	movdqa	%xmm6, %xmm4
	psubb	%xmm1, %xmm4
	movd	8(%r12,%rsi,4), %xmm3
	pshufd	$0, %xmm3, %xmm3
	pxor	%xmm6, %xmm6
	pcmpgtb	%xmm3, %xmm6
	psubb	%xmm6, %xmm3
	psrlw	$1, %xmm3
	pand	%xmm0, %xmm3
	pxor	%xmm1, %xmm3
	psubb	%xmm1, %xmm3
	movl	(%rdi,%rsi,4), %eax
	movl	(%r14,%rsi,4), %ecx
	movl	(%rbp,%rsi,4), %edx
	shlq	$32, %rdx
	orq	%rax, %rdx
	movq	%rsi, -120(%rsp)
	movl	(%r11,%rsi,4), %eax
	shlq	$32, %rax
	orq	%rcx, %rax
	movq	%rax, %xmm6
	movq	%rdx, %xmm8
	punpcklqdq	%xmm6, %xmm8
	pxor	%xmm2, %xmm8
	paddsb	%xmm8, %xmm7
	movdqa	%xmm3, %xmm6
	shufps	$3, %xmm4, %xmm6
	shufps	$152, %xmm4, %xmm6
	paddsb	%xmm7, %xmm6
	paddsb	%xmm5, %xmm6
	movq	%xmm6, %r12
	pshufd	$238, %xmm6, %xmm5
	movq	%xmm5, %r11
	andl	$16777215, %r12d
	pshufd	$85, %xmm6, %xmm5
	movd	%xmm5, %r15d
	andl	$16777215, %r15d
	andl	$16777215, %r11d
	pshufd	$255, %xmm6, %xmm5
	movd	%xmm5, %edi
	andl	$16777215, %edi
	movl	%r12d, %eax
	movl	(%r8,%rax,4), %edx
	movl	(%r8,%r15,4), %eax
	testl	%edx, %edx
	sete	%cl
	testl	%eax, %eax
	sete	%sil
	orb	%cl, %sil
	movq	%rdi, -80(%rsp)
	jne	.LBB0_4
	movl	(%r8,%rdi,4), %ecx
	movl	(%r8,%r11,4), %esi
	testl	%esi, %esi
	setne	%dil
	testl	%ecx, %ecx
	setne	%r9b
	testb	%dil, %r9b
	movq	-80(%rsp), %rdi
	jne	.LBB0_17
.LBB0_4:
	xorl	%esi, %esi
	movq	-96(%rsp), %r9
	movq	%r12, 40(%rsp)
	movq	%r11, 32(%rsp)
	movq	%r15, 48(%rsp)
	jmp	.LBB0_6
	.p2align	4
.LBB0_5:
	incq	%rsi
	cmpq	$4, %rsi
	je	.LBB0_16
.LBB0_6:
	testq	%rsi, %rsi
	movl	%r15d, %eax
	cmovel	%r12d, %eax
	cmpq	$2, %rsi
	movl	%edi, %edx
	cmovel	%r11d, %edx
	cmovbl	%eax, %edx
	movl	%edx, %ecx
	cmpl	$0, (%r8,%rcx,4)
	setne	%al
	movq	%rcx, 80(%rsp)
	cmpq	%rcx, %r9
	sete	%cl
	orb	%al, %cl
	jne	.LBB0_5
	movl	%edx, %eax
	shrl	$2, %eax
	andl	$63, %eax
	movl	%edx, %ecx
	shrl	$4, %ecx
	andl	$4032, %ecx
	movl	%edx, %edi
	shrl	$6, %edx
	andl	$258048, %edx
	orl	%ecx, %edx
	orl	%eax, %edx
	movq	176(%rsp), %rax
	movl	(%rax,%rdx,4), %edx
	testq	%rdx, %rdx
	je	.LBB0_19
	movq	%rsi, 72(%rsp)
	movl	%edi, -108(%rsp)
	movl	%edi, %ebx
	xorl	$8421504, %ebx
	movl	%edx, %esi
	shrl	$9, %esi
	movq	192(%rsp), %rax
	movzbl	(%rax,%rsi), %r15d
	testl	$510, %edx
	je	.LBB0_13
	movq	%rsi, %r13
	movq	%r10, -88(%rsp)
	andl	$511, %edx
	movq	%rdx, -72(%rsp)
	movl	%ebx, %eax
	shrl	$16, %eax
	movq	240(%rsp), %rcx
	movzwl	(%rcx,%rax,2), %edx
	movzbl	%bh, %eax
	movzwl	(%rcx,%rax,2), %esi
	movq	%rbx, 64(%rsp)
	movzbl	%bl, %eax
	movq	%rax, 56(%rsp)
	movzwl	(%rcx,%rax,2), %r9d
	imull	$27015, %edx, %eax
	imull	$35149, %esi, %ecx
	addl	%eax, %ecx
	imull	$3372, %r9d, %eax
	addl	%ecx, %eax
	addl	$32767, %eax
	movl	$2147516417, %edi
	imulq	%rdi, %rax
	shrq	$46, %rax
	andl	$-2, %eax
	movq	256(%rsp), %r8
	movzwl	(%r8,%rax), %eax
	imull	$13887, %edx, %ecx
	imull	$44610, %esi, %r10d
	addl	%ecx, %r10d
	imull	$7038, %r9d, %ecx
	addl	%r10d, %ecx
	addl	$32767, %ecx
	imulq	%rdi, %rcx
	shrq	$46, %rcx
	andl	$-2, %ecx
	movzwl	(%r8,%rcx), %r11d
	imull	$5787, %edx, %ecx
	imull	$18462, %esi, %edx
	addl	%ecx, %edx
	imull	$41286, %r9d, %ecx
	addl	%edx, %ecx
	addl	$32767, %ecx
	imulq	%rdi, %rcx
	shrq	$46, %rcx
	andl	$-2, %ecx
	movzwl	(%r8,%rcx), %ecx
	imulq	$13792, %rax, %rdx
	imulq	$52010, %r11, %rsi
	addq	%rdx, %rsi
	imulq	$-267, %rcx, %rdx
	leaq	(%rsi,%rdx), %r9
	imulq	$129628, %rax, %r10
	imulq	$-159158, %r11, %r14
	addq	%r10, %r14
	imulq	$29530, %rcx, %r10
	imulq	$1698, %rax, %rax
	imulq	$51299, %r11, %r8
	addq	%rax, %r8
	leaq	(%r14,%r10), %rbx
	imulq	$-52997, %rcx, %r11
	addq	%r8, %r11
	movl	$32767, %ecx
	subl	%r9d, %ecx
	imulq	%rdi, %rcx
	shrq	$47, %rcx
	negq	%rcx
	leaq	(%rdx,%rsi), %rax
	addq	$32767, %rax
	movabsq	$-9223231297218904063, %rsi
	mulq	%rsi
	movq	%rdx, %rbp
	shrq	$15, %rbp
	testq	%r9, %r9
	cmovsq	%rcx, %rbp
	movl	$32767, %eax
	movq	%rbx, %rcx
	subq	%rbx, %rax
	mulq	%rsi
	movq	%rdx, %r9
	shrq	$15, %r9
	negq	%r9
	leaq	(%r10,%r14), %rax
	addq	$32767, %rax
	mulq	%rsi
	movq	%rdx, %rbx
	shrq	$15, %rbx
	testq	%rcx, %rcx
	cmovsq	%r9, %rbx
	movl	$32767, %eax
	subl	%r11d, %eax
	imulq	%rdi, %rax
	shrq	$47, %rax
	negq	%rax
	leal	32767(%r11), %r14d
	imulq	%rdi, %r14
	shrq	$47, %r14
	testq	%r11, %r11
	cmovsq	%rax, %r14
	cmpl	$0, -72(%rsp)
	je	.LBB0_22
	movq	%r13, %rdi
	addq	192(%rsp), %rdi
	movl	$2147483646, %eax
	xorl	%r9d, %r9d
	xorl	%r11d, %r11d
	movq	208(%rsp), %r13
	movl	$1, %r12d
	.p2align	4
.LBB0_11:
	movq	%rax, %r10
	movzbl	(%rdi,%r9), %ecx
	movl	%ecx, %eax
	shll	$4, %eax
	movslq	(%r13,%rax), %r8
	movq	%rbp, %rsi
	subq	%r8, %rsi
	movslq	4(%r13,%rax), %r8
	movq	%rbx, %rdx
	subq	%r8, %rdx
	movslq	8(%r13,%rax), %r8
	movq	%r14, %rax
	subq	%r8, %rax
	imulq	%rsi, %rsi
	imulq	%rdx, %rdx
	addq	%rsi, %rdx
	imulq	%rax, %rax
	addq	%rdx, %rax
	cmpq	%r10, %rax
	cmovlq	%rcx, %r15
	cmovgq	%r10, %rax
	cmovel	%r12d, %r11d
	movl	$0, %ecx
	cmovll	%ecx, %r11d
	incq	%r9
	cmpq	%r9, -72(%rsp)
	jne	.LBB0_11
	testl	%r11d, %r11d
	setne	%cl
	cmpq	$2147483646, %rax
	sete	%al
	orb	%cl, %al
	movq	-88(%rsp), %r10
	movq	24(%rsp), %r8
	movq	16(%rsp), %rbp
	movq	8(%rsp), %r14
	movq	-96(%rsp), %r9
	movq	40(%rsp), %r12
	movq	32(%rsp), %r11
	movq	64(%rsp), %rbx
	movq	56(%rsp), %rdi
	je	.LBB0_14
	jmp	.LBB0_19
.LBB0_13:
	movzbl	%bl, %edi
.LBB0_14:
	movl	%r15d, %eax
	shlq	$4, %rax
	movl	12(%r13,%rax), %eax
	movzbl	%al, %ecx
	movq	224(%rsp), %rdx
	movl	(%rdx,%rcx,4), %ecx
	movl	%eax, %esi
	sarl	$8, %esi
	movzbl	%cl, %edx
	subl	%edx, %edi
	imull	%esi, %edi
	movzbl	%bh, %edx
	movq	%rdi, %r15
	movzbl	%ch, %edi
	subl	%edi, %edx
	movswl	%dx, %edx
	imull	%esi, %edx
	shrl	$16, %ebx
	shrl	$16, %ecx
	movzbl	%cl, %ecx
	subl	%ecx, %ebx
	imull	%esi, %ebx
	notl	%eax
	shll	$24, %eax
	movl	%r15d, %ecx
	sarl	$31, %ecx
	andl	$15, %ecx
	addl	%r15d, %ecx
	shrl	$4, %ecx
	movzbl	%cl, %esi
	movl	%edx, %edi
	sarl	$31, %edi
	andl	$15, %edi
	addl	%edx, %edi
	shll	$4, %edi
	andl	$65280, %edi
	movl	%ebx, %ecx
	sarl	$31, %ecx
	andl	$15, %ecx
	addl	%ebx, %ecx
	shll	$12, %ecx
	andl	$16711680, %ecx
	orl	%esi, %ecx
	orl	%edi, %ecx
	orl	%eax, %ecx
	je	.LBB0_19
	movq	80(%rsp), %rax
	movl	%ecx, (%r8,%rax,4)
	cmpq	$1048575, %r10
	movl	$1048575, %eax
	cmovlq	%r10, %rax
	movq	272(%rsp), %rcx
	movl	-108(%rsp), %edx
	movl	%edx, (%rcx,%rax,4)
	incq	%r10
	movq	48(%rsp), %r15
	movq	-80(%rsp), %rdi
	movq	72(%rsp), %rsi
	jmp	.LBB0_5
	.p2align	4
.LBB0_16:
	movl	(%r8,%r12,4), %edx
	movl	(%r8,%r15,4), %eax
	movl	(%r8,%r11,4), %esi
	movl	(%r8,%rdi,4), %ecx
.LBB0_17:
	movl	%edx, %edi
	notl	%edi
	shrl	$24, %edi
	movq	-120(%rsp), %r9
	movq	144(%rsp), %r11
	movb	%dil, (%r11,%r9)
	movl	%eax, %edi
	notl	%edi
	shrl	$24, %edi
	movq	-48(%rsp), %r11
	movb	%dil, (%r11,%r9)
	movl	%esi, %edi
	notl	%edi
	shrl	$24, %edi
	movq	-56(%rsp), %r11
	movb	%dil, (%r11,%r9)
	movl	%ecx, %edi
	notl	%edi
	shrl	$24, %edi
	movq	-64(%rsp), %r11
	movb	%dil, (%r11,%r9)
	leaq	1(%r9), %rdi
	movq	-24(%rsp), %r11
	movl	%edx, (%r11,%rdi,4)
	movq	-8(%rsp), %r11
	movl	%eax, (%r11,%r9,4)
	movq	-16(%rsp), %r11
	movl	%esi, (%r11,%r9,4)
	movq	-32(%rsp), %r11
	movl	%ecx, (%r11,%r9,4)
	movl	%edx, %edx
	shlq	$32, %rax
	orq	%rdx, %rax
	movl	%esi, %edx
	shlq	$32, %rcx
	orq	%rdx, %rcx
	movq	%rcx, %xmm6
	movq	%rax, %xmm5
	punpcklqdq	%xmm6, %xmm5
	pxor	%xmm7, %xmm7
	pcmpgtb	%xmm5, %xmm7
	movdqa	%xmm5, %xmm6
	psubb	%xmm7, %xmm6
	movq	%rdi, %rsi
	cmpq	-104(%rsp), %rdi
	movq	(%rsp), %rdi
	movq	-40(%rsp), %r11
	movq	160(%rsp), %r12
	jne	.LBB0_2
	movq	-104(%rsp), %r14
	movq	-128(%rsp), %rdx
	jmp	.LBB0_21
.LBB0_19:
	movq	-128(%rsp), %rdx
.LBB0_20:
	movq	-120(%rsp), %r14
.LBB0_21:
	movq	%r14, (%rdx)
	movq	%r10, 24(%rdx)
	addq	$88, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.LBB0_22:
	movq	-128(%rsp), %rdx
	movq	-88(%rsp), %r10
	jmp	.LBB0_20
.Lfunc_end0:
	.size	ouro_puwave_any, .Lfunc_end0-ouro_puwave_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
