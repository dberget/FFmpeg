/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_normalize_any
	.p2align	4
	.type	ouro_normalize_any,@function
ouro_normalize_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	movq	%rdx, %rcx
	movabsq	$-6148914691236517205, %r14
	movq	%rsi, %rax
	mulq	%r14
	cmpq	$3, %rsi
	jae	.LBB0_2
	movb	$-1, %bpl
	xorl	%r10d, %r10d
	xorl	%r12d, %r12d
	movb	$-1, %sil
	xorl	%r11d, %r11d
	movb	$-1, %al
	jmp	.LBB0_16
.LBB0_2:
	shrq	%rdx
	cmpq	$24, %rsi
	jae	.LBB0_4
	movb	$-1, %al
	xorl	%ebx, %ebx
	movb	$-1, %sil
	xorl	%r9d, %r9d
	xorl	%r14d, %r14d
	movb	$-1, %bpl
	xorl	%r15d, %r15d
	jmp	.LBB0_14
.LBB0_4:
	movabsq	$140737488355296, %r10
	cmpq	$96, %rsi
	jae	.LBB0_6
	movb	$-1, %al
	xorl	%r9d, %r9d
	xorl	%ebx, %ebx
	movb	$-1, %sil
	xorl	%r14d, %r14d
	movb	$-1, %bpl
	xorl	%r15d, %r15d
	jmp	.LBB0_11
.LBB0_6:
	movq	%rdx, %r11
	movq	%rdx, %r9
	andq	%r10, %r9
	leaq	95(%rdi), %rbx
	movq	%rsi, %rax
	mulq	%r14
	shrq	%rdx
	andq	%r10, %rdx
	leaq	(%rdx,%rdx,2), %rax
	pxor	%xmm8, %xmm8
	pcmpeqd	%xmm10, %xmm10
	xorl	%edx, %edx
	pcmpeqd	%xmm11, %xmm11
	pxor	%xmm9, %xmm9
	pcmpeqd	%xmm6, %xmm6
	pcmpeqd	%xmm7, %xmm7
	pxor	%xmm4, %xmm4
	pxor	%xmm5, %xmm5
	pcmpeqd	%xmm2, %xmm2
	pcmpeqd	%xmm3, %xmm3
	pxor	%xmm0, %xmm0
	movdqa	%xmm0, -16(%rsp)
	movdqa	%xmm0, -32(%rsp)
	.p2align	4
.LBB0_7:
	movzbl	-50(%rbx,%rdx), %esi
	movd	%esi, %xmm12
	movzbl	-53(%rbx,%rdx), %esi
	movd	%esi, %xmm13
	punpcklbw	%xmm12, %xmm13
	movzbl	-56(%rbx,%rdx), %esi
	movd	%esi, %xmm12
	movzbl	-59(%rbx,%rdx), %esi
	movd	%esi, %xmm14
	punpcklbw	%xmm12, %xmm14
	punpcklwd	%xmm13, %xmm14
	movzbl	-62(%rbx,%rdx), %esi
	movd	%esi, %xmm12
	movzbl	-65(%rbx,%rdx), %esi
	movd	%esi, %xmm15
	punpcklbw	%xmm12, %xmm15
	movzbl	-68(%rbx,%rdx), %esi
	movd	%esi, %xmm12
	movzbl	-71(%rbx,%rdx), %esi
	movd	%esi, %xmm13
	punpcklbw	%xmm12, %xmm13
	punpcklwd	%xmm15, %xmm13
	punpckldq	%xmm14, %xmm13
	movzbl	-74(%rbx,%rdx), %esi
	movd	%esi, %xmm12
	movzbl	-77(%rbx,%rdx), %esi
	movd	%esi, %xmm14
	punpcklbw	%xmm12, %xmm14
	movzbl	-80(%rbx,%rdx), %esi
	movd	%esi, %xmm12
	movzbl	-83(%rbx,%rdx), %esi
	movd	%esi, %xmm15
	punpcklbw	%xmm12, %xmm15
	punpcklwd	%xmm14, %xmm15
	movzbl	-86(%rbx,%rdx), %esi
	movd	%esi, %xmm12
	movzbl	-89(%rbx,%rdx), %esi
	movd	%esi, %xmm14
	punpcklbw	%xmm12, %xmm14
	movzbl	-92(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	movzbl	-95(%rbx,%rdx), %esi
	movd	%esi, %xmm12
	punpcklbw	%xmm1, %xmm12
	punpcklwd	%xmm14, %xmm12
	punpckldq	%xmm15, %xmm12
	punpcklqdq	%xmm13, %xmm12
	movzbl	-2(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	movzbl	-5(%rbx,%rdx), %esi
	movd	%esi, %xmm13
	punpcklbw	%xmm1, %xmm13
	movzbl	-8(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	movzbl	-11(%rbx,%rdx), %esi
	movd	%esi, %xmm14
	punpcklbw	%xmm1, %xmm14
	punpcklwd	%xmm13, %xmm14
	movzbl	-14(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	movzbl	-17(%rbx,%rdx), %esi
	movd	%esi, %xmm15
	punpcklbw	%xmm1, %xmm15
	movzbl	-20(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	movzbl	-23(%rbx,%rdx), %esi
	movd	%esi, %xmm13
	punpcklbw	%xmm1, %xmm13
	punpcklwd	%xmm15, %xmm13
	punpckldq	%xmm14, %xmm13
	movzbl	-26(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	movzbl	-29(%rbx,%rdx), %esi
	movd	%esi, %xmm14
	punpcklbw	%xmm1, %xmm14
	movzbl	-32(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	movzbl	-35(%rbx,%rdx), %esi
	movd	%esi, %xmm15
	punpcklbw	%xmm1, %xmm15
	punpcklwd	%xmm14, %xmm15
	movzbl	-38(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	movzbl	-41(%rbx,%rdx), %esi
	movd	%esi, %xmm14
	punpcklbw	%xmm1, %xmm14
	movzbl	-44(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	movzbl	-47(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	punpcklbw	%xmm1, %xmm0
	punpcklwd	%xmm14, %xmm0
	punpckldq	%xmm15, %xmm0
	punpcklqdq	%xmm13, %xmm0
	pminub	%xmm12, %xmm10
	pminub	%xmm0, %xmm11
	pmaxub	%xmm12, %xmm8
	pmaxub	%xmm0, %xmm9
	movzbl	-49(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-52(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	punpcklbw	%xmm0, %xmm1
	movzbl	-55(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-58(%rbx,%rdx), %esi
	movd	%esi, %xmm12
	punpcklbw	%xmm0, %xmm12
	punpcklwd	%xmm1, %xmm12
	movzbl	-61(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-64(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	punpcklbw	%xmm0, %xmm1
	movzbl	-67(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-70(%rbx,%rdx), %esi
	movd	%esi, %xmm13
	punpcklbw	%xmm0, %xmm13
	punpcklwd	%xmm1, %xmm13
	punpckldq	%xmm12, %xmm13
	movzbl	-73(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-76(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	punpcklbw	%xmm0, %xmm1
	movzbl	-79(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-82(%rbx,%rdx), %esi
	movd	%esi, %xmm14
	punpcklbw	%xmm0, %xmm14
	punpcklwd	%xmm1, %xmm14
	movzbl	-85(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-88(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	punpcklbw	%xmm0, %xmm1
	movzbl	-91(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-94(%rbx,%rdx), %esi
	movd	%esi, %xmm12
	punpcklbw	%xmm0, %xmm12
	punpcklwd	%xmm1, %xmm12
	punpckldq	%xmm14, %xmm12
	punpcklqdq	%xmm13, %xmm12
	movzbl	-1(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-4(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	punpcklbw	%xmm0, %xmm1
	movzbl	-7(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-10(%rbx,%rdx), %esi
	movd	%esi, %xmm14
	punpcklbw	%xmm0, %xmm14
	punpcklwd	%xmm1, %xmm14
	movzbl	-13(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-16(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	punpcklbw	%xmm0, %xmm1
	movzbl	-19(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-22(%rbx,%rdx), %esi
	movd	%esi, %xmm13
	punpcklbw	%xmm0, %xmm13
	punpcklwd	%xmm1, %xmm13
	punpckldq	%xmm14, %xmm13
	movzbl	-25(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-28(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	punpcklbw	%xmm0, %xmm1
	movzbl	-31(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-34(%rbx,%rdx), %esi
	movd	%esi, %xmm14
	punpcklbw	%xmm0, %xmm14
	punpcklwd	%xmm1, %xmm14
	movzbl	-37(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-40(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	punpcklbw	%xmm0, %xmm1
	movzbl	-43(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-46(%rbx,%rdx), %esi
	movd	%esi, %xmm15
	punpcklbw	%xmm0, %xmm15
	punpcklwd	%xmm1, %xmm15
	punpckldq	%xmm14, %xmm15
	punpcklqdq	%xmm13, %xmm15
	pminub	%xmm12, %xmm6
	pminub	%xmm15, %xmm7
	movdqa	-16(%rsp), %xmm0
	pmaxub	%xmm12, %xmm0
	movdqa	%xmm0, -16(%rsp)
	movdqa	-32(%rsp), %xmm0
	pmaxub	%xmm15, %xmm0
	movdqa	%xmm0, -32(%rsp)
	movzbl	-48(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-51(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	punpcklbw	%xmm0, %xmm1
	movzbl	-54(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-57(%rbx,%rdx), %esi
	movd	%esi, %xmm12
	punpcklbw	%xmm0, %xmm12
	punpcklwd	%xmm1, %xmm12
	movzbl	-60(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-63(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	punpcklbw	%xmm0, %xmm1
	movzbl	-66(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-69(%rbx,%rdx), %esi
	movd	%esi, %xmm13
	punpcklbw	%xmm0, %xmm13
	punpcklwd	%xmm1, %xmm13
	punpckldq	%xmm12, %xmm13
	movzbl	-72(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-75(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	punpcklbw	%xmm0, %xmm1
	movzbl	-78(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-81(%rbx,%rdx), %esi
	movd	%esi, %xmm14
	punpcklbw	%xmm0, %xmm14
	punpcklwd	%xmm1, %xmm14
	movzbl	-84(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-87(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	punpcklbw	%xmm0, %xmm1
	movzbl	-90(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-93(%rbx,%rdx), %esi
	movd	%esi, %xmm12
	punpcklbw	%xmm0, %xmm12
	punpcklwd	%xmm1, %xmm12
	punpckldq	%xmm14, %xmm12
	punpcklqdq	%xmm13, %xmm12
	movzbl	(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-3(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	punpcklbw	%xmm0, %xmm1
	movzbl	-6(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-9(%rbx,%rdx), %esi
	movd	%esi, %xmm14
	punpcklbw	%xmm0, %xmm14
	punpcklwd	%xmm1, %xmm14
	movzbl	-12(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-15(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	punpcklbw	%xmm0, %xmm1
	movzbl	-18(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-21(%rbx,%rdx), %esi
	movd	%esi, %xmm13
	punpcklbw	%xmm0, %xmm13
	punpcklwd	%xmm1, %xmm13
	punpckldq	%xmm14, %xmm13
	movzbl	-24(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-27(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	punpcklbw	%xmm0, %xmm1
	movzbl	-30(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-33(%rbx,%rdx), %esi
	movd	%esi, %xmm14
	punpcklbw	%xmm0, %xmm14
	punpcklwd	%xmm1, %xmm14
	movzbl	-36(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-39(%rbx,%rdx), %esi
	movd	%esi, %xmm1
	punpcklbw	%xmm0, %xmm1
	movzbl	-42(%rbx,%rdx), %esi
	movd	%esi, %xmm0
	movzbl	-45(%rbx,%rdx), %esi
	movd	%esi, %xmm15
	punpcklbw	%xmm0, %xmm15
	punpcklwd	%xmm1, %xmm15
	punpckldq	%xmm14, %xmm15
	punpcklqdq	%xmm13, %xmm15
	pminub	%xmm12, %xmm2
	pmaxub	%xmm12, %xmm4
	pminub	%xmm15, %xmm3
	pmaxub	%xmm15, %xmm5
	addq	$96, %rdx
	cmpq	%rdx, %rax
	jne	.LBB0_7
	pminub	%xmm11, %xmm10
	pshufd	$238, %xmm10, %xmm0
	pminub	%xmm10, %xmm0
	pshufd	$85, %xmm0, %xmm1
	pminub	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	psrld	$16, %xmm0
	pminub	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrlw	$8, %xmm1
	pminub	%xmm0, %xmm1
	movd	%xmm1, %eax
	pmaxub	%xmm9, %xmm8
	pshufd	$238, %xmm8, %xmm0
	pmaxub	%xmm8, %xmm0
	pshufd	$85, %xmm0, %xmm1
	pmaxub	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	psrld	$16, %xmm0
	pmaxub	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrlw	$8, %xmm1
	pmaxub	%xmm0, %xmm1
	movd	%xmm1, %ebx
	pminub	%xmm7, %xmm6
	pshufd	$238, %xmm6, %xmm0
	pminub	%xmm6, %xmm0
	pshufd	$85, %xmm0, %xmm1
	pminub	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	psrld	$16, %xmm0
	pminub	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrlw	$8, %xmm1
	pminub	%xmm0, %xmm1
	movd	%xmm1, %esi
	pmaxub	%xmm5, %xmm4
	pshufd	$238, %xmm4, %xmm0
	pmaxub	%xmm4, %xmm0
	pshufd	$85, %xmm0, %xmm1
	pmaxub	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	psrld	$16, %xmm0
	pmaxub	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrlw	$8, %xmm1
	pmaxub	%xmm0, %xmm1
	movd	%xmm1, %r14d
	pminub	%xmm3, %xmm2
	pshufd	$238, %xmm2, %xmm0
	pminub	%xmm2, %xmm0
	pshufd	$85, %xmm0, %xmm1
	pminub	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	psrld	$16, %xmm0
	pminub	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrlw	$8, %xmm1
	pminub	%xmm0, %xmm1
	movd	%xmm1, %ebp
	movdqa	-16(%rsp), %xmm1
	pmaxub	-32(%rsp), %xmm1
	pshufd	$238, %xmm1, %xmm0
	pmaxub	%xmm1, %xmm0
	pshufd	$85, %xmm0, %xmm1
	pmaxub	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	psrld	$16, %xmm0
	pmaxub	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrlw	$8, %xmm1
	pmaxub	%xmm0, %xmm1
	movd	%xmm1, %r15d
	cmpq	%r9, %r11
	jne	.LBB0_10
	movl	%r15d, %r10d
	movl	%r14d, %r12d
	movl	%ebx, %r11d
	jmp	.LBB0_16
.LBB0_10:
	movq	%r11, %rdx
	testb	$24, %dl
	je	.LBB0_14
.LBB0_11:
	movq	%r9, %r11
	addq	$24, %r10
	movq	%r10, %r9
	andq	%rdx, %r9
	movzbl	%al, %eax
	movd	%eax, %xmm0
	punpcklbw	%xmm0, %xmm0
	pshuflw	$0, %xmm0, %xmm5
	movzbl	%bl, %eax
	movd	%eax, %xmm0
	punpcklbw	%xmm0, %xmm0
	pshuflw	$0, %xmm0, %xmm4
	movzbl	%sil, %eax
	movd	%eax, %xmm0
	punpcklbw	%xmm0, %xmm0
	pshuflw	$0, %xmm0, %xmm3
	movzbl	%r14b, %eax
	movd	%eax, %xmm0
	punpcklbw	%xmm0, %xmm0
	pshuflw	$0, %xmm0, %xmm2
	movzbl	%bpl, %eax
	movd	%eax, %xmm0
	punpcklbw	%xmm0, %xmm0
	pshuflw	$0, %xmm0, %xmm1
	movzbl	%r15b, %eax
	movd	%eax, %xmm0
	punpcklbw	%xmm0, %xmm0
	pshuflw	$0, %xmm0, %xmm0
	leaq	(%r11,%r11,2), %rax
	addq	%rdi, %rax
	addq	$23, %rax
	subq	%r9, %r11
	.p2align	4
.LBB0_12:
	movzbl	-23(%rax), %esi
	movzbl	-20(%rax), %r10d
	movzbl	-17(%rax), %ebx
	movzbl	-11(%rax), %ebp
	movzbl	-8(%rax), %r14d
	shll	$8, %r14d
	orl	%ebp, %r14d
	shll	$8, %r10d
	orl	%esi, %r10d
	shll	$16, %ebx
	orl	%r10d, %ebx
	movzbl	-14(%rax), %esi
	shll	$24, %esi
	orl	%ebx, %esi
	movd	%esi, %xmm6
	pinsrw	$2, %r14d, %xmm6
	movzbl	-5(%rax), %esi
	movzbl	-2(%rax), %r10d
	shll	$8, %r10d
	orl	%esi, %r10d
	pinsrw	$3, %r10d, %xmm6
	pminub	%xmm6, %xmm5
	pmaxub	%xmm6, %xmm4
	movzbl	-22(%rax), %esi
	movzbl	-19(%rax), %r10d
	movzbl	-16(%rax), %ebx
	movzbl	-10(%rax), %ebp
	movzbl	-4(%rax), %r14d
	movzbl	-7(%rax), %r15d
	shll	$8, %r15d
	orl	%ebp, %r15d
	shll	$8, %r10d
	orl	%esi, %r10d
	shll	$16, %ebx
	orl	%r10d, %ebx
	movzbl	-13(%rax), %esi
	shll	$24, %esi
	orl	%ebx, %esi
	movd	%esi, %xmm6
	pinsrw	$2, %r15d, %xmm6
	movzbl	-1(%rax), %esi
	shll	$8, %esi
	orl	%r14d, %esi
	pinsrw	$3, %esi, %xmm6
	pminub	%xmm6, %xmm3
	pmaxub	%xmm6, %xmm0
	movzbl	-21(%rax), %esi
	movzbl	-18(%rax), %r10d
	movzbl	-15(%rax), %ebx
	movzbl	-9(%rax), %ebp
	movzbl	-3(%rax), %r14d
	movzbl	-6(%rax), %r15d
	shll	$8, %r15d
	orl	%ebp, %r15d
	shll	$8, %r10d
	orl	%esi, %r10d
	shll	$16, %ebx
	orl	%r10d, %ebx
	movzbl	-12(%rax), %esi
	shll	$24, %esi
	orl	%ebx, %esi
	movd	%esi, %xmm6
	pinsrw	$2, %r15d, %xmm6
	movzbl	(%rax), %esi
	shll	$8, %esi
	orl	%r14d, %esi
	pinsrw	$3, %esi, %xmm6
	pminub	%xmm6, %xmm1
	pmaxub	%xmm6, %xmm2
	addq	$24, %rax
	addq	$8, %r11
	jne	.LBB0_12
	pshufd	$85, %xmm5, %xmm6
	pminub	%xmm5, %xmm6
	movdqa	%xmm6, %xmm5
	psrld	$16, %xmm5
	pminub	%xmm6, %xmm5
	movdqa	%xmm5, %xmm6
	psrlw	$8, %xmm6
	pminub	%xmm5, %xmm6
	movd	%xmm6, %eax
	pshufd	$85, %xmm4, %xmm5
	pmaxub	%xmm4, %xmm5
	movdqa	%xmm5, %xmm4
	psrld	$16, %xmm4
	pmaxub	%xmm5, %xmm4
	movdqa	%xmm4, %xmm5
	psrlw	$8, %xmm5
	pmaxub	%xmm4, %xmm5
	movd	%xmm5, %ebx
	pshufd	$85, %xmm3, %xmm4
	pminub	%xmm3, %xmm4
	movdqa	%xmm4, %xmm3
	psrld	$16, %xmm3
	pminub	%xmm4, %xmm3
	movdqa	%xmm3, %xmm4
	psrlw	$8, %xmm4
	pminub	%xmm3, %xmm4
	movd	%xmm4, %esi
	pshufd	$85, %xmm2, %xmm3
	pmaxub	%xmm2, %xmm3
	movdqa	%xmm3, %xmm2
	psrld	$16, %xmm2
	pmaxub	%xmm3, %xmm2
	movdqa	%xmm2, %xmm3
	psrlw	$8, %xmm3
	pmaxub	%xmm2, %xmm3
	movd	%xmm3, %r14d
	pshufd	$85, %xmm1, %xmm2
	pminub	%xmm1, %xmm2
	movdqa	%xmm2, %xmm1
	psrld	$16, %xmm1
	pminub	%xmm2, %xmm1
	movdqa	%xmm1, %xmm2
	psrlw	$8, %xmm2
	pminub	%xmm1, %xmm2
	movd	%xmm2, %ebp
	pshufd	$85, %xmm0, %xmm1
	pmaxub	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	psrld	$16, %xmm0
	pmaxub	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrlw	$8, %xmm1
	pmaxub	%xmm0, %xmm1
	movd	%xmm1, %r15d
	movl	%r15d, %r10d
	movl	%r14d, %r12d
	movl	%ebx, %r11d
	cmpq	%r9, %rdx
	je	.LBB0_16
.LBB0_14:
	subq	%r9, %rdx
	leaq	(%r9,%r9,2), %r9
	addq	%r9, %rdi
	addq	$2, %rdi
	.p2align	4
.LBB0_15:
	movzbl	-2(%rdi), %r11d
	movzbl	%al, %eax
	cmpb	%r11b, %al
	cmovael	%r11d, %eax
	movzbl	%bl, %r9d
	cmpb	%r11b, %r9b
	cmoval	%r9d, %r11d
	movzbl	-1(%rdi), %r10d
	movzbl	%sil, %esi
	cmpb	%r10b, %sil
	cmovael	%r10d, %esi
	movzbl	%r15b, %r9d
	cmpb	%r10b, %r9b
	cmoval	%r9d, %r10d
	movzbl	(%rdi), %r12d
	movzbl	%bpl, %ebp
	cmpb	%r12b, %bpl
	cmovael	%r12d, %ebp
	movzbl	%r14b, %r9d
	cmpb	%r12b, %r9b
	cmoval	%r9d, %r12d
	addq	$3, %rdi
	movl	%r11d, %ebx
	movl	%r12d, %r14d
	movl	%r10d, %r15d
	decq	%rdx
	jne	.LBB0_15
.LBB0_16:
	movb	%al, (%rcx)
	movb	%r11b, (%r8)
	movb	%sil, 1(%rcx)
	movb	%r10b, 1(%r8)
	movb	%bpl, 2(%rcx)
	movb	%r12b, 2(%r8)
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_normalize_any, .Lfunc_end0-ouro_normalize_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
