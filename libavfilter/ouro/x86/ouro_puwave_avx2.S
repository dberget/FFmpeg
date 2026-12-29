/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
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
	.globl	ouro_puwave_avx2
	.p2align	4
	.type	ouro_puwave_avx2,@function
ouro_puwave_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$88, %rsp
	movq	(%rdx), %r11
	movq	8(%rdx), %rax
	movq	24(%rdx), %r10
	movq	%rax, -104(%rsp)
	cmpq	%rax, %r11
	jge	.LBB0_21
	movq	160(%rsp), %r15
	movq	144(%rsp), %r12
	movq	48(%rdx), %rax
	leaq	(%r15,%rax,8), %rsi
	addq	$-4, %rsi
	leaq	(%rax,%rax,2), %rcx
	leaq	(%r15,%rcx,4), %r13
	addq	$-12, %r13
	leaq	(%r15,%rax,4), %rbx
	shlq	$4, %rax
	leaq	(%r15,%rax), %r14
	addq	$-20, %r14
	movl	-8(%rsi,%r11,4), %ecx
	movq	%rsi, 8(%rsp)
	movl	-4(%rsi,%r11,4), %r9d
	shlq	$32, %r9
	movl	-4(%rbx,%r11,4), %eax
	movq	%rbx, -8(%rsp)
	movl	(%rbx,%r11,4), %esi
	orq	%r9, %rsi
	movl	-8(%r14,%r11,4), %r9d
	movq	%r14, -16(%rsp)
	movl	-4(%r14,%r11,4), %r14d
	shlq	$32, %r14
	movl	-4(%r13,%r11,4), %ebx
	orq	%r14, %rbx
	movq	%r13, (%rsp)
	movl	-8(%r13,%r11,4), %r14d
	vmovq	%rbx, %xmm0
	vmovq	%rsi, %xmm1
	vpunpcklqdq	%xmm0, %xmm1, %xmm6
	vpxor	%xmm0, %xmm0, %xmm0
	vpcmpgtb	%xmm6, %xmm0, %xmm1
	vpsubb	%xmm1, %xmm6, %xmm7
	vpbroadcastd	4(%r15,%r11,4), %xmm1
	vpcmpgtb	%xmm1, %xmm0, %xmm2
	vpsubb	%xmm2, %xmm1, %xmm1
	vpsrlw	$1, %xmm1, %xmm2
	vmovdqa	.LCPI0_0(%rip), %xmm1
	vpand	%xmm1, %xmm2, %xmm3
	vmovdqa	.LCPI0_1(%rip), %xmm2
	vpxor	%xmm2, %xmm3, %xmm3
	vpsubb	%xmm2, %xmm3, %xmm3
	shlq	$32, %rcx
	orq	%rcx, %rax
	shlq	$32, %r9
	orq	%r9, %r14
	vmovq	%r14, %xmm4
	movq	%r15, %r14
	vmovq	%rax, %xmm5
	vpunpcklqdq	%xmm4, %xmm5, %xmm4
	vpcmpgtb	%xmm4, %xmm0, %xmm5
	vpsubb	%xmm5, %xmm4, %xmm4
	vpsrlw	$1, %xmm4, %xmm4
	vpand	%xmm1, %xmm4, %xmm4
	vpxor	%xmm2, %xmm4, %xmm4
	vpsubb	%xmm2, %xmm4, %xmm4
	movq	32(%rdx), %rax
	movq	40(%rdx), %rcx
	leaq	(%rcx,%rcx,2), %rsi
	leaq	-8(%rdi,%rax,4), %r15
	leaq	-16(%rdi,%rax,8), %r9
	leaq	(%rax,%rax,2), %rax
	leaq	-24(%rdi,%rax,4), %rbx
	leaq	-2(%r12,%rcx), %rax
	movq	%rax, -40(%rsp)
	leaq	-4(%r12,%rcx,2), %rax
	movq	%rax, -48(%rsp)
	leaq	-6(%r12,%rsi), %rax
	movq	%rax, -56(%rsp)
	vmovdqa	.LCPI0_2(%rip), %xmm5
	movq	%r11, %rsi
	movq	208(%rsp), %r13
	movq	%rdx, -128(%rsp)
	movq	16(%rdx), %r11
	movq	%r9, -24(%rsp)
	movq	%rbx, -32(%rsp)
	movq	%r11, -96(%rsp)
	movq	%r8, 32(%rsp)
	movq	%rdi, 16(%rsp)
	movq	%r15, 24(%rsp)
.LBB0_2:
	vpalignr	$12, %xmm3, %xmm4, %xmm8
	vpsrlw	$1, %xmm7, %xmm3
	vpand	%xmm1, %xmm3, %xmm3
	vpxor	%xmm2, %xmm3, %xmm3
	vpsubb	%xmm2, %xmm3, %xmm4
	vpbroadcastd	8(%r14,%rsi,4), %xmm3
	vpcmpgtb	%xmm3, %xmm0, %xmm7
	vpsubb	%xmm7, %xmm3, %xmm3
	vpsrlw	$1, %xmm3, %xmm3
	vpand	%xmm1, %xmm3, %xmm3
	vpxor	%xmm2, %xmm3, %xmm3
	vpsubb	%xmm2, %xmm3, %xmm3
	movl	(%rdi,%rsi,4), %eax
	movl	(%r9,%rsi,4), %ecx
	movl	(%r15,%rsi,4), %edx
	shlq	$32, %rdx
	orq	%rax, %rdx
	movq	%rsi, -120(%rsp)
	movl	(%rbx,%rsi,4), %eax
	shlq	$32, %rax
	orq	%rcx, %rax
	vmovq	%rax, %xmm7
	vmovq	%rdx, %xmm9
	vpunpcklqdq	%xmm7, %xmm9, %xmm7
	vpxor	%xmm5, %xmm7, %xmm7
	vpaddsb	%xmm7, %xmm8, %xmm7
	vpalignr	$12, %xmm3, %xmm4, %xmm8
	vpaddsb	%xmm7, %xmm8, %xmm7
	vpaddsb	%xmm6, %xmm7, %xmm6
	vmovq	%xmm6, %rdi
	vpextrq	$1, %xmm6, %r12
	andl	$16777215, %edi
	vpextrd	$1, %xmm6, %r9d
	andl	$16777215, %r9d
	andl	$16777215, %r12d
	vpextrd	$3, %xmm6, %ebx
	andl	$16777215, %ebx
	movl	%edi, %eax
	movl	(%r8,%rax,4), %edx
	movl	(%r8,%r9,4), %eax
	testl	%edx, %edx
	sete	%cl
	testl	%eax, %eax
	sete	%sil
	orb	%cl, %sil
	movq	%rdi, -80(%rsp)
	movq	%r9, -88(%rsp)
	jne	.LBB0_4
	movl	(%r8,%rbx,4), %ecx
	movl	(%r8,%r12,4), %esi
	testl	%esi, %esi
	setne	%dil
	testl	%ecx, %ecx
	setne	%r9b
	testb	%dil, %r9b
	movq	-88(%rsp), %r9
	movq	-80(%rsp), %rdi
	jne	.LBB0_17
.LBB0_4:
	xorl	%esi, %esi
	movq	%rbx, 48(%rsp)
	movq	%r12, 40(%rsp)
	jmp	.LBB0_6
	.p2align	4
.LBB0_5:
	incq	%rsi
	cmpq	$4, %rsi
	je	.LBB0_16
.LBB0_6:
	testq	%rsi, %rsi
	movl	%r9d, %eax
	cmovel	%edi, %eax
	cmpq	$2, %rsi
	movl	%ebx, %r14d
	cmovel	%r12d, %r14d
	cmovbl	%eax, %r14d
	movl	%r14d, %edx
	cmpl	$0, (%r8,%rdx,4)
	setne	%al
	cmpq	%rdx, %r11
	sete	%cl
	orb	%al, %cl
	jne	.LBB0_5
	movq	%rdx, 80(%rsp)
	movl	%r14d, %eax
	shrl	$2, %eax
	andl	$63, %eax
	movl	%r14d, %ecx
	shrl	$4, %ecx
	andl	$4032, %ecx
	movl	%r14d, %edx
	shrl	$6, %edx
	andl	$258048, %edx
	orl	%ecx, %edx
	orl	%eax, %edx
	movq	176(%rsp), %rax
	movl	(%rax,%rdx,4), %ecx
	testq	%rcx, %rcx
	je	.LBB0_19
	movq	%rsi, 72(%rsp)
	movl	%r14d, -108(%rsp)
	movl	%r14d, %ebx
	xorl	$8421504, %ebx
	movl	%ecx, %edx
	shrl	$9, %edx
	movq	192(%rsp), %rax
	movzbl	(%rax,%rdx), %r14d
	testl	$510, %ecx
	je	.LBB0_13
	movq	%rdx, %r13
	movq	%r10, -72(%rsp)
	andl	$511, %ecx
	movq	%rcx, -64(%rsp)
	movl	%ebx, %eax
	shrl	$16, %eax
	movq	240(%rsp), %rcx
	movzwl	(%rcx,%rax,2), %edx
	movzbl	%bh, %eax
	movzwl	(%rcx,%rax,2), %esi
	movq	%rbx, 64(%rsp)
	movzbl	%bl, %edi
	movzwl	(%rcx,%rdi,2), %r9d
	imull	$27015, %edx, %eax
	imull	$35149, %esi, %r10d
	addl	%eax, %r10d
	imull	$3372, %r9d, %eax
	addl	%r10d, %eax
	addl	$32767, %eax
	movl	$2147516417, %r12d
	imulq	%r12, %rax
	shrq	$46, %rax
	andl	$-2, %eax
	movq	256(%rsp), %rcx
	movzwl	(%rcx,%rax), %eax
	imull	$13887, %edx, %r10d
	imull	$44610, %esi, %ebx
	addl	%r10d, %ebx
	imull	$7038, %r9d, %r10d
	addl	%ebx, %r10d
	addl	$32767, %r10d
	imulq	%r12, %r10
	shrq	$46, %r10
	andl	$-2, %r10d
	movzwl	(%rcx,%r10), %ebx
	imull	$5787, %edx, %edx
	imull	$18462, %esi, %esi
	addl	%edx, %esi
	imull	$41286, %r9d, %edx
	addl	%esi, %edx
	addl	$32767, %edx
	imulq	%r12, %rdx
	shrq	$46, %rdx
	andl	$-2, %edx
	movzwl	(%rcx,%rdx), %edx
	imulq	$13792, %rax, %rsi
	imulq	$52010, %rbx, %r8
	addq	%rsi, %r8
	imulq	$-267, %rdx, %rsi
	leaq	(%r8,%rsi), %r9
	imulq	$129628, %rax, %r10
	imulq	$-159158, %rbx, %r15
	addq	%r10, %r15
	imulq	$29530, %rdx, %r10
	imulq	$1698, %rax, %rax
	imulq	$51299, %rbx, %rcx
	addq	%rax, %rcx
	leaq	(%r15,%r10), %r11
	imulq	$-52997, %rdx, %rbx
	addq	%rcx, %rbx
	movl	$32767, %ecx
	subl	%r9d, %ecx
	imulq	%r12, %rcx
	shrq	$47, %rcx
	negq	%rcx
	leaq	(%rsi,%r8), %rax
	addq	$32767, %rax
	movabsq	$-9223231297218904063, %rsi
	mulq	%rsi
	movq	%rdx, %rbp
	shrq	$15, %rbp
	testq	%r9, %r9
	cmovsq	%rcx, %rbp
	movl	$32767, %eax
	movq	%r11, %rcx
	subq	%r11, %rax
	mulq	%rsi
	movq	%rdx, %r9
	shrq	$15, %r9
	negq	%r9
	leaq	(%r10,%r15), %rax
	addq	$32767, %rax
	mulq	%rsi
	movq	%rdx, %r11
	shrq	$15, %r11
	testq	%rcx, %rcx
	cmovsq	%r9, %r11
	movl	$32767, %eax
	subl	%ebx, %eax
	imulq	%r12, %rax
	shrq	$47, %rax
	negq	%rax
	leal	32767(%rbx), %r15d
	imulq	%r12, %r15
	shrq	$47, %r15
	testq	%rbx, %rbx
	cmovsq	%rax, %r15
	cmpl	$0, -64(%rsp)
	je	.LBB0_22
	movq	%rdi, 56(%rsp)
	movq	%r13, %r12
	addq	192(%rsp), %r12
	movl	$2147483646, %eax
	xorl	%r9d, %r9d
	xorl	%ebx, %ebx
	movq	208(%rsp), %r13
	movl	$1, %edi
	.p2align	4
.LBB0_11:
	movq	%rax, %r10
	movzbl	(%r12,%r9), %ecx
	movl	%ecx, %eax
	shll	$4, %eax
	movslq	(%r13,%rax), %r8
	movq	%rbp, %rsi
	subq	%r8, %rsi
	movslq	4(%r13,%rax), %r8
	movq	%r11, %rdx
	subq	%r8, %rdx
	movslq	8(%r13,%rax), %r8
	movq	%r15, %rax
	subq	%r8, %rax
	imulq	%rsi, %rsi
	imulq	%rdx, %rdx
	addq	%rsi, %rdx
	imulq	%rax, %rax
	addq	%rdx, %rax
	cmpq	%r10, %rax
	cmovlq	%rcx, %r14
	cmovgq	%r10, %rax
	cmovel	%edi, %ebx
	movl	$0, %ecx
	cmovll	%ecx, %ebx
	incq	%r9
	cmpq	%r9, -64(%rsp)
	jne	.LBB0_11
	testl	%ebx, %ebx
	setne	%cl
	cmpq	$2147483646, %rax
	sete	%al
	orb	%cl, %al
	movq	-72(%rsp), %r10
	movq	32(%rsp), %r8
	movq	24(%rsp), %r15
	movq	-96(%rsp), %r11
	movq	40(%rsp), %r12
	movq	-80(%rsp), %rdi
	movq	-88(%rsp), %r9
	movq	64(%rsp), %rbx
	movq	56(%rsp), %rbp
	je	.LBB0_14
	jmp	.LBB0_19
.LBB0_13:
	movzbl	%bl, %ebp
.LBB0_14:
	movl	%r14d, %eax
	shlq	$4, %rax
	movl	12(%r13,%rax), %r14d
	movzbl	%r14b, %ecx
	movq	224(%rsp), %rdx
	movq	%rbx, %rax
	movl	(%rdx,%rcx,4), %ebx
	movl	%r14d, %ecx
	sarl	$8, %ecx
	movzbl	%bl, %edx
	subl	%edx, %ebp
	imull	%ecx, %ebp
	movzbl	%ah, %edx
	movzbl	%bh, %esi
	subl	%esi, %edx
	movswl	%dx, %edx
	imull	%ecx, %edx
	shrl	$16, %eax
	shrl	$16, %ebx
	movzbl	%bl, %esi
	subl	%esi, %eax
	imull	%ecx, %eax
	notl	%r14d
	shll	$24, %r14d
	movl	%ebp, %ecx
	sarl	$31, %ecx
	andl	$15, %ecx
	addl	%ebp, %ecx
	shrl	$4, %ecx
	movzbl	%cl, %ecx
	movl	%edx, %esi
	sarl	$31, %esi
	andl	$15, %esi
	addl	%edx, %esi
	shll	$4, %esi
	andl	$65280, %esi
	movl	%eax, %edx
	sarl	$31, %edx
	andl	$15, %edx
	addl	%eax, %edx
	shll	$12, %edx
	andl	$16711680, %edx
	orl	%ecx, %edx
	orl	%esi, %edx
	orl	%r14d, %edx
	je	.LBB0_19
	movq	80(%rsp), %rax
	movl	%edx, (%r8,%rax,4)
	cmpq	$1048575, %r10
	movl	$1048575, %eax
	cmovlq	%r10, %rax
	movq	272(%rsp), %rcx
	movl	-108(%rsp), %edx
	movl	%edx, (%rcx,%rax,4)
	incq	%r10
	movq	48(%rsp), %rbx
	movq	72(%rsp), %rsi
	jmp	.LBB0_5
	.p2align	4
.LBB0_16:
	movl	(%r8,%rdi,4), %edx
	movl	(%r8,%r9,4), %eax
	movl	(%r8,%r12,4), %esi
	movl	(%r8,%rbx,4), %ecx
	movq	160(%rsp), %r14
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
	movq	-40(%rsp), %r11
	movb	%dil, (%r11,%r9)
	movl	%esi, %edi
	notl	%edi
	shrl	$24, %edi
	movq	-48(%rsp), %r11
	movb	%dil, (%r11,%r9)
	movl	%ecx, %edi
	notl	%edi
	shrl	$24, %edi
	movq	-56(%rsp), %r11
	movb	%dil, (%r11,%r9)
	leaq	1(%r9), %rdi
	movq	-8(%rsp), %r11
	movl	%edx, (%r11,%rdi,4)
	movq	8(%rsp), %r11
	movl	%eax, (%r11,%r9,4)
	movq	(%rsp), %r11
	movl	%esi, (%r11,%r9,4)
	movq	-16(%rsp), %r11
	movl	%ecx, (%r11,%r9,4)
	movl	%edx, %edx
	shlq	$32, %rax
	orq	%rdx, %rax
	movl	%esi, %edx
	shlq	$32, %rcx
	orq	%rdx, %rcx
	vmovq	%rcx, %xmm6
	vmovq	%rax, %xmm7
	vpunpcklqdq	%xmm6, %xmm7, %xmm6
	vpcmpgtb	%xmm6, %xmm0, %xmm7
	vpsubb	%xmm7, %xmm6, %xmm7
	movq	%rdi, %rsi
	cmpq	-104(%rsp), %rdi
	movq	16(%rsp), %rdi
	movq	-24(%rsp), %r9
	movq	-32(%rsp), %rbx
	movq	-96(%rsp), %r11
	jne	.LBB0_2
	movq	-104(%rsp), %r11
	movq	-128(%rsp), %rdx
	jmp	.LBB0_21
.LBB0_19:
	movq	-128(%rsp), %rdx
.LBB0_20:
	movq	-120(%rsp), %r11
.LBB0_21:
	movq	%r11, (%rdx)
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
	movq	-72(%rsp), %r10
	jmp	.LBB0_20
.Lfunc_end0:
	.size	ouro_puwave_avx2, .Lfunc_end0-ouro_puwave_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
