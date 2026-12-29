/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.byte	0
	.byte	2
	.byte	4
	.byte	6
	.byte	8
	.byte	10
	.byte	12
	.byte	14
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.byte	0
	.byte	2
	.byte	4
	.byte	6
	.byte	8
	.byte	10
	.byte	12
	.byte	14
.LCPI0_1:
	.byte	0
	.byte	2
	.byte	4
	.byte	6
	.byte	8
	.byte	10
	.byte	12
	.byte	14
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.byte	0
	.byte	2
	.byte	4
	.byte	6
	.byte	8
	.byte	10
	.byte	12
	.byte	14
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_2:
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_3:
	.byte	0
	.byte	2
	.byte	4
	.byte	6
	.byte	8
	.byte	10
	.byte	12
	.byte	14
	.text
	.globl	ouro_michroma_avx2
	.p2align	4
	.type	ouro_michroma_avx2,@function
ouro_michroma_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$152, %rsp
	movq	%rdx, %r14
	movq	224(%rsp), %rax
	movslq	(%rax), %rdx
	movq	%rdx, 8(%rsp)
	testq	%rdx, %rdx
	jle	.LBB0_46
	movq	%r8, %rbx
	movq	%rdi, %r15
	movq	240(%rsp), %r12
	movq	208(%rsp), %rbp
	movl	20(%rax), %edi
	movl	$1024, %r8d
	subl	%edi, %r8d
	movslq	28(%rax), %rcx
	movq	%rcx, 64(%rsp)
	movslq	16(%rax), %rcx
	movq	%rcx, 56(%rsp)
	movslq	12(%rax), %rcx
	movq	%rcx, 48(%rsp)
	movslq	8(%rax), %rcx
	movq	%rcx, 16(%rsp)
	movslq	4(%rax), %r13
	cmpl	$2, 24(%rax)
	movl	%edi, 24(%rsp)
	movl	%r8d, 36(%rsp)
	jne	.LBB0_24
	movl	%r13d, %ecx
	andl	$127, %ecx
	testb	$127, %r13b
	movl	$128, %eax
	cmovneq	%rcx, %rax
	movl	%r13d, %ecx
	andl	$15, %ecx
	testb	$15, %r13b
	movl	$16, %esi
	cmovneq	%rcx, %rsi
	testl	%r13d, %r13d
	jle	.LBB0_6
	movq	%r13, %r10
	movq	%rax, 80(%rsp)
	subq	%rax, %r10
	movq	%r13, %rdx
	subq	%rsi, %rdx
	movl	%r13d, %esi
	andl	$2147483640, %esi
	vmovd	%r8d, %xmm0
	vpbroadcastd	%xmm0, %ymm0
	vmovd	%edi, %xmm1
	vpbroadcastd	%xmm1, %ymm1
	leaq	192(%r14), %rdi
	shlq	$2, 16(%rsp)
	xorl	%r9d, %r9d
	vmovdqa	.LCPI0_2(%rip), %xmm2
	vpbroadcastq	.LCPI0_3(%rip), %ymm3
	vpbroadcastq	.LCPI0_3(%rip), %ymm4
	movq	%r10, 112(%rsp)
	jmp	.LBB0_4
	.p2align	4
.LBB0_23:
	movq	40(%rsp), %r9
	incq	%r9
	movq	64(%rsp), %rax
	addq	%rax, %rdi
	addq	%rax, %r14
	addq	56(%rsp), %rbp
	addq	48(%rsp), %rbx
	addq	16(%rsp), %r15
	cmpq	8(%rsp), %r9
	movl	%ecx, %r8d
	movq	112(%rsp), %r10
	je	.LBB0_46
.LBB0_4:
	cmpl	$17, %r13d
	movq	%r9, 40(%rsp)
	jae	.LBB0_12
	xorl	%r10d, %r10d
	jmp	.LBB0_17
	.p2align	4
.LBB0_12:
	xorl	%r9d, %r9d
	cmpl	$129, %r13d
	jb	.LBB0_15
	.p2align	4
.LBB0_13:
	vmovdqu	-192(%rdi,%r9,2), %ymm5
	vmovdqu	-160(%rdi,%r9,2), %ymm6
	vmovdqu	-128(%rdi,%r9,2), %ymm7
	vmovdqu	-96(%rdi,%r9,2), %ymm8
	vpshufb	%ymm3, %ymm6, %ymm6
	vpshufb	%ymm4, %ymm5, %ymm5
	vpblendd	$204, %ymm6, %ymm5, %ymm5
	vpermq	$216, %ymm5, %ymm5
	vpshufb	%ymm3, %ymm8, %ymm6
	vpshufb	%ymm4, %ymm7, %ymm7
	vpblendd	$204, %ymm6, %ymm7, %ymm6
	vpermq	$216, %ymm6, %ymm6
	vmovdqu	-64(%rdi,%r9,2), %ymm7
	vmovdqu	-32(%rdi,%r9,2), %ymm8
	vpshufb	%ymm3, %ymm8, %ymm8
	vpshufb	%ymm4, %ymm7, %ymm7
	vpblendd	$204, %ymm8, %ymm7, %ymm7
	vpermq	$216, %ymm7, %ymm7
	vmovdqu	(%rdi,%r9,2), %ymm8
	vmovdqu	32(%rdi,%r9,2), %ymm9
	vpshufb	%ymm3, %ymm9, %ymm9
	vpshufb	%ymm4, %ymm8, %ymm8
	vpblendd	$204, %ymm9, %ymm8, %ymm8
	vpermq	$216, %ymm8, %ymm8
	vmovdqu	%ymm5, (%r12,%r9)
	vmovdqu	%ymm6, 32(%r12,%r9)
	vmovdqu	%ymm7, 64(%r12,%r9)
	vmovdqu	%ymm8, 96(%r12,%r9)
	subq	$-128, %r9
	cmpq	%r9, %r10
	jne	.LBB0_13
	movq	%r10, %r9
	cmpl	$17, 80(%rsp)
	jb	.LBB0_17
	.p2align	4
.LBB0_15:
	vpand	16(%r14,%r9,2), %xmm2, %xmm5
	vpand	(%r14,%r9,2), %xmm2, %xmm6
	vpackuswb	%xmm5, %xmm6, %xmm5
	vmovdqu	%xmm5, (%r12,%r9)
	addq	$16, %r9
	cmpq	%r9, %rdx
	jne	.LBB0_15
	movq	%rdx, %r10
	.p2align	4
.LBB0_17:
	movzbl	(%r14,%r10,2), %r9d
	movb	%r9b, (%r12,%r10)
	incq	%r10
	cmpq	%r10, %r13
	jne	.LBB0_17
	xorl	%r9d, %r9d
	cmpl	$8, %r13d
	jae	.LBB0_20
	movl	%r8d, %ecx
	movl	24(%rsp), %r8d
	jmp	.LBB0_22
	.p2align	4
.LBB0_20:
	vpmovzxbd	(%r12,%r9), %ymm5
	vpmovzxbd	(%rbx,%r9), %ymm6
	vpmulld	%ymm6, %ymm0, %ymm6
	vpmovzxbd	(%rbp,%r9), %ymm7
	vpmulld	%ymm7, %ymm1, %ymm7
	vpaddd	%ymm6, %ymm7, %ymm6
	vpmulld	%ymm5, %ymm6, %ymm5
	vpaddd	(%r15,%r9,4), %ymm5, %ymm5
	vmovdqu	%ymm5, (%r15,%r9,4)
	addq	$8, %r9
	cmpq	%r9, %rsi
	jne	.LBB0_20
	movq	%rsi, %r9
	cmpq	%r13, %rsi
	movl	24(%rsp), %r8d
	movl	36(%rsp), %ecx
	je	.LBB0_23
	.p2align	4
.LBB0_22:
	movzbl	(%r12,%r9), %r10d
	movzbl	(%rbx,%r9), %r11d
	imull	%ecx, %r11d
	movzbl	(%rbp,%r9), %eax
	imull	%r8d, %eax
	addl	%r11d, %eax
	imull	%r10d, %eax
	addl	%eax, (%r15,%r9,4)
	incq	%r9
	cmpq	%r9, %r13
	jne	.LBB0_22
	jmp	.LBB0_23
.LBB0_24:
	testl	%r13d, %r13d
	jle	.LBB0_46
	cmpl	$7, %r13d
	ja	.LBB0_35
	addq	$6, %rbp
	addq	$6, %rbx
	addq	$24, %r15
	shlq	$2, 16(%rsp)
	jmp	.LBB0_27
	.p2align	4
.LBB0_34:
	addq	64(%rsp), %r14
	addq	56(%rsp), %rbp
	addq	48(%rsp), %rbx
	addq	16(%rsp), %r15
	decq	8(%rsp)
	je	.LBB0_46
.LBB0_27:
	movq	%r12, %rdi
	movq	%r14, %rsi
	movq	%r13, %rdx
	callq	memcpy@PLT
	movl	36(%rsp), %edi
	movzbl	(%r12), %eax
	movzbl	-6(%rbx), %ecx
	imull	%edi, %ecx
	movzbl	-6(%rbp), %edx
	movl	24(%rsp), %esi
	imull	%esi, %edx
	addl	%ecx, %edx
	imull	%eax, %edx
	addl	%edx, -24(%r15)
	cmpl	$1, %r13d
	je	.LBB0_34
	movzbl	1(%r12), %eax
	movzbl	-5(%rbx), %ecx
	imull	%edi, %ecx
	movzbl	-5(%rbp), %edx
	imull	%esi, %edx
	addl	%ecx, %edx
	imull	%eax, %edx
	addl	%edx, -20(%r15)
	cmpl	$2, %r13d
	je	.LBB0_34
	movzbl	2(%r12), %eax
	movzbl	-4(%rbx), %ecx
	imull	%edi, %ecx
	movzbl	-4(%rbp), %edx
	imull	%esi, %edx
	addl	%ecx, %edx
	imull	%eax, %edx
	addl	%edx, -16(%r15)
	cmpl	$3, %r13d
	je	.LBB0_34
	movzbl	3(%r12), %eax
	movzbl	-3(%rbx), %ecx
	imull	%edi, %ecx
	movzbl	-3(%rbp), %edx
	imull	%esi, %edx
	addl	%ecx, %edx
	imull	%eax, %edx
	addl	%edx, -12(%r15)
	cmpl	$4, %r13d
	je	.LBB0_34
	movzbl	4(%r12), %eax
	movzbl	-2(%rbx), %ecx
	imull	%edi, %ecx
	movzbl	-2(%rbp), %edx
	imull	%esi, %edx
	addl	%ecx, %edx
	imull	%eax, %edx
	addl	%edx, -8(%r15)
	cmpl	$5, %r13d
	je	.LBB0_34
	movzbl	5(%r12), %eax
	movzbl	-1(%rbx), %ecx
	imull	%edi, %ecx
	movzbl	-1(%rbp), %edx
	imull	%esi, %edx
	addl	%ecx, %edx
	imull	%eax, %edx
	addl	%edx, -4(%r15)
	cmpl	$6, %r13d
	je	.LBB0_34
	movzbl	6(%r12), %eax
	movzbl	(%rbx), %ecx
	imull	%edi, %ecx
	movzbl	(%rbp), %edx
	imull	%esi, %edx
	addl	%ecx, %edx
	imull	%eax, %edx
	addl	%edx, (%r15)
	jmp	.LBB0_34
.LBB0_6:
	cmpl	$8, 8(%rsp)
	jb	.LBB0_9
	movq	8(%rsp), %rax
	andl	$2147483640, %eax
	.p2align	4
.LBB0_8:
	addq	$-8, %rax
	jne	.LBB0_8
.LBB0_9:
	testb	$7, 8(%rsp)
	je	.LBB0_46
	movq	8(%rsp), %rax
	andl	$7, %eax
	movq	%rax, 8(%rsp)
	.p2align	4
.LBB0_11:
	decq	8(%rsp)
	jne	.LBB0_11
	jmp	.LBB0_46
.LBB0_35:
	movl	%r13d, %eax
	andl	$2147483640, %eax
	movq	%rax, 40(%rsp)
	vmovd	%r8d, %xmm0
	vpbroadcastd	%xmm0, %ymm0
	vmovdqu	%ymm0, 112(%rsp)
	vmovd	24(%rsp), %xmm0
	vpbroadcastd	%xmm0, %ymm0
	vmovdqu	%ymm0, 80(%rsp)
	cmpq	%r13, %rax
	jne	.LBB0_36
	shlq	$2, 16(%rsp)
	xorl	%esi, %esi
	.p2align	4
.LBB0_43:
	movq	%rsi, 24(%rsp)
	imulq	64(%rsp), %rsi
	addq	%r14, %rsi
	movq	%r12, %rdi
	movq	%r13, %rdx
	vzeroupper
	callq	memcpy@PLT
	movq	40(%rsp), %rcx
	xorl	%eax, %eax
	vmovdqu	112(%rsp), %ymm3
	vmovdqu	80(%rsp), %ymm4
	.p2align	4
.LBB0_44:
	vpmovzxbd	(%r12,%rax), %ymm0
	vpmovzxbd	(%rbx,%rax), %ymm1
	vpmulld	%ymm1, %ymm3, %ymm1
	vpmovzxbd	(%rbp,%rax), %ymm2
	vpmulld	%ymm2, %ymm4, %ymm2
	vpaddd	%ymm1, %ymm2, %ymm1
	vpmulld	%ymm0, %ymm1, %ymm0
	vpaddd	(%r15,%rax,4), %ymm0, %ymm0
	vmovdqu	%ymm0, (%r15,%rax,4)
	addq	$8, %rax
	cmpq	%rax, %rcx
	jne	.LBB0_44
	movq	24(%rsp), %rsi
	incq	%rsi
	addq	56(%rsp), %rbp
	addq	48(%rsp), %rbx
	addq	16(%rsp), %r15
	cmpq	8(%rsp), %rsi
	jne	.LBB0_43
	jmp	.LBB0_46
.LBB0_36:
	shlq	$2, 16(%rsp)
	xorl	%esi, %esi
	.p2align	4
.LBB0_37:
	movq	%rsi, 72(%rsp)
	imulq	64(%rsp), %rsi
	addq	%r14, %rsi
	movq	%r12, %rdi
	movq	%r13, %rdx
	vzeroupper
	callq	memcpy@PLT
	movq	40(%rsp), %rcx
	xorl	%eax, %eax
	vmovdqu	112(%rsp), %ymm3
	vmovdqu	80(%rsp), %ymm4
	.p2align	4
.LBB0_38:
	vpmovzxbd	(%r12,%rax), %ymm0
	vpmovzxbd	(%rbx,%rax), %ymm1
	vpmulld	%ymm1, %ymm3, %ymm1
	vpmovzxbd	(%rbp,%rax), %ymm2
	vpmulld	%ymm2, %ymm4, %ymm2
	vpaddd	%ymm1, %ymm2, %ymm1
	vpmulld	%ymm0, %ymm1, %ymm0
	vpaddd	(%r15,%rax,4), %ymm0, %ymm0
	vmovdqu	%ymm0, (%r15,%rax,4)
	addq	$8, %rax
	cmpq	%rax, %rcx
	jne	.LBB0_38
	movq	%rcx, %rax
	movl	24(%rsp), %edi
	movl	36(%rsp), %r8d
	.p2align	4
.LBB0_40:
	movzbl	(%r12,%rax), %ecx
	movzbl	(%rbx,%rax), %edx
	imull	%r8d, %edx
	movzbl	(%rbp,%rax), %esi
	imull	%edi, %esi
	addl	%edx, %esi
	imull	%ecx, %esi
	addl	%esi, (%r15,%rax,4)
	incq	%rax
	cmpq	%rax, %r13
	jne	.LBB0_40
	movq	72(%rsp), %rsi
	incq	%rsi
	addq	56(%rsp), %rbp
	addq	48(%rsp), %rbx
	addq	16(%rsp), %r15
	cmpq	8(%rsp), %rsi
	jne	.LBB0_37
.LBB0_46:
	addq	$152, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_michroma_avx2, .Lfunc_end0-ouro_michroma_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
