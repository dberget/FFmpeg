/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.long	32896
	.long	32896
	.long	32896
	.long	32896
.LCPI0_1:
	.short	65535
	.short	0
	.short	65535
	.short	0
	.short	65535
	.short	0
	.short	65535
	.short	0
	.text
	.globl	ouro_huesat4_any
	.p2align	4
	.type	ouro_huesat4_any,@function
ouro_huesat4_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$776, %rsp
	movl	(%rdx), %ecx
	cmpl	$-1999999, %ecx
	movl	$-2000000, %r12d
	cmovll	%r12d, %ecx
	cmpl	$2000000, %ecx
	movl	$2000000, %eax
	cmovgel	%eax, %ecx
	movl	%ecx, -84(%rsp)
	movl	4(%rdx), %r13d
	cmpl	$-1999999, %r13d
	cmovll	%r12d, %r13d
	cmpl	$2000000, %r13d
	cmovgel	%eax, %r13d
	movl	8(%rdx), %r11d
	cmpl	$-1999999, %r11d
	cmovll	%r12d, %r11d
	cmpl	$2000000, %r11d
	cmovgel	%eax, %r11d
	movl	12(%rdx), %ebx
	cmpl	$-1999999, %ebx
	cmovll	%r12d, %ebx
	cmpl	$2000000, %ebx
	cmovgel	%eax, %ebx
	movl	16(%rdx), %ebp
	cmpl	$-1999999, %ebp
	cmovll	%r12d, %ebp
	cmpl	$2000000, %ebp
	cmovgel	%eax, %ebp
	movl	20(%rdx), %r14d
	cmpl	$-1999999, %r14d
	cmovll	%r12d, %r14d
	cmpl	$2000000, %r14d
	cmovgel	%eax, %r14d
	movl	24(%rdx), %ecx
	cmpl	$-1999999, %ecx
	cmovll	%r12d, %ecx
	cmpl	$2000000, %ecx
	cmovgel	%eax, %ecx
	movl	%ecx, -88(%rsp)
	movl	28(%rdx), %ecx
	cmpl	$-1999999, %ecx
	cmovll	%r12d, %ecx
	cmpl	$2000000, %ecx
	cmovgel	%eax, %ecx
	movl	%ecx, -92(%rsp)
	movl	32(%rdx), %ecx
	cmpl	$-1999999, %ecx
	cmovgel	%ecx, %r12d
	cmpl	$2000000, %r12d
	cmovgel	%eax, %r12d
	cmpq	$4, %rsi
	jae	.LBB0_1
.LBB0_25:
	addq	$776, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.LBB0_1:
	movq	%rsi, %rax
	shrq	$2, %rax
	movq	%rax, -120(%rsp)
	cmpq	$32, %rsi
	movq	%r8, -64(%rsp)
	jae	.LBB0_3
	xorl	%r9d, %r9d
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$70368744177648, %rcx
	movl	-84(%rsp), %eax
	movd	%eax, %xmm0
	movd	%r13d, %xmm1
	movd	%r11d, %xmm2
	movd	%ebx, %xmm3
	movd	%ebp, %xmm4
	movd	%r14d, %xmm5
	movd	-88(%rsp), %xmm6
	movd	-92(%rsp), %xmm7
	movd	%r12d, %xmm8
	cmpq	$64, %rsi
	movl	%r11d, -96(%rsp)
	movl	%ebx, -100(%rsp)
	movl	%ebp, -104(%rsp)
	movl	%r14d, -108(%rsp)
	jae	.LBB0_5
	xorl	%r9d, %r9d
.LBB0_9:
	movq	%r9, %rsi
	addq	$8, %rcx
	movq	%rcx, %r9
	andq	-120(%rsp), %r9
	pshufd	$0, %xmm0, %xmm0
	movdqa	%xmm0, 368(%rsp)
	pshufd	$0, %xmm1, %xmm0
	movdqa	%xmm0, 32(%rsp)
	pshufd	$0, %xmm2, %xmm0
	movdqa	%xmm0, 16(%rsp)
	pshufd	$0, %xmm3, %xmm0
	movdqa	%xmm0, (%rsp)
	pshufd	$0, %xmm4, %xmm0
	movdqa	%xmm0, -16(%rsp)
	pshufd	$0, %xmm5, %xmm0
	movdqa	%xmm0, -32(%rsp)
	pshufd	$0, %xmm6, %xmm0
	movdqa	%xmm0, 352(%rsp)
	pshufd	$0, %xmm7, %xmm0
	movdqa	%xmm0, 336(%rsp)
	pshufd	$0, %xmm8, %xmm0
	movdqa	%xmm0, -48(%rsp)
	.p2align	4
.LBB0_10:
	movzbl	(%rdi,%rsi,4), %eax
	movzbl	4(%rdi,%rsi,4), %ecx
	movzbl	8(%rdi,%rsi,4), %edx
	movzbl	16(%rdi,%rsi,4), %r8d
	movzbl	20(%rdi,%rsi,4), %r11d
	movzbl	24(%rdi,%rsi,4), %r10d
	shll	$8, %r11d
	orl	%r8d, %r11d
	shll	$8, %ecx
	orl	%eax, %ecx
	shll	$16, %edx
	orl	%ecx, %edx
	movzbl	12(%rdi,%rsi,4), %eax
	shll	$24, %eax
	orl	%edx, %eax
	movd	%eax, %xmm10
	pinsrw	$2, %r11d, %xmm10
	movzbl	28(%rdi,%rsi,4), %ebp
	movl	%ebp, %eax
	shll	$8, %eax
	orl	%r10d, %eax
	pinsrw	$3, %eax, %xmm10
	movzbl	1(%rdi,%rsi,4), %eax
	movzbl	5(%rdi,%rsi,4), %ecx
	movzbl	9(%rdi,%rsi,4), %edx
	movzbl	17(%rdi,%rsi,4), %ebx
	movq	%r9, %r15
	movzbl	21(%rdi,%rsi,4), %r9d
	movzbl	25(%rdi,%rsi,4), %r8d
	shll	$8, %r9d
	orl	%ebx, %r9d
	shll	$8, %ecx
	orl	%eax, %ecx
	shll	$16, %edx
	orl	%ecx, %edx
	movzbl	13(%rdi,%rsi,4), %eax
	shll	$24, %eax
	orl	%edx, %eax
	movd	%eax, %xmm13
	pinsrw	$2, %r9d, %xmm13
	movzbl	29(%rdi,%rsi,4), %ebx
	movl	%ebx, %eax
	shll	$8, %eax
	orl	%r8d, %eax
	pinsrw	$3, %eax, %xmm13
	movzbl	2(%rdi,%rsi,4), %ecx
	movzbl	6(%rdi,%rsi,4), %edx
	movzbl	18(%rdi,%rsi,4), %r14d
	movzbl	22(%rdi,%rsi,4), %eax
	shll	$8, %eax
	orl	%r14d, %eax
	movzbl	10(%rdi,%rsi,4), %r14d
	shll	$8, %edx
	orl	%ecx, %edx
	movzbl	26(%rdi,%rsi,4), %ecx
	shll	$16, %r14d
	orl	%edx, %r14d
	movzbl	14(%rdi,%rsi,4), %edx
	shll	$24, %edx
	orl	%r14d, %edx
	movd	%edx, %xmm12
	pinsrw	$2, %eax, %xmm12
	movzbl	30(%rdi,%rsi,4), %edx
	movl	%edx, %r14d
	shll	$8, %r14d
	orl	%ecx, %r14d
	pinsrw	$3, %r14d, %xmm12
	shll	$16, %r10d
	orl	%r11d, %r10d
	shll	$24, %ebp
	orl	%r10d, %ebp
	movq	-64(%rsp), %r10
	movd	%ebp, %xmm5
	shll	$16, %r8d
	orl	%r9d, %r8d
	movq	%r15, %r9
	shll	$24, %ebx
	orl	%r8d, %ebx
	movd	%ebx, %xmm14
	movdqa	%xmm13, %xmm1
	pminub	%xmm12, %xmm1
	pminub	%xmm10, %xmm1
	movdqa	%xmm13, %xmm2
	pmaxub	%xmm12, %xmm2
	pmaxub	%xmm10, %xmm2
	movdqa	%xmm10, %xmm4
	pminub	%xmm13, %xmm4
	movdqa	%xmm10, %xmm15
	pmaxub	%xmm13, %xmm15
	pminub	%xmm12, %xmm15
	pmaxub	%xmm4, %xmm15
	pxor	%xmm0, %xmm0
	punpcklbw	%xmm0, %xmm2
	punpcklbw	%xmm0, %xmm15
	psubw	%xmm15, %xmm2
	punpcklbw	%xmm0, %xmm1
	psubw	%xmm1, %xmm15
	pmaxsw	%xmm2, %xmm15
	punpcklbw	%xmm0, %xmm10
	movdqa	%xmm10, %xmm2
	punpcklwd	%xmm0, %xmm2
	movdqa	%xmm2, 96(%rsp)
	punpcklbw	%xmm0, %xmm5
	punpcklwd	%xmm0, %xmm5
	movdqa	%xmm5, 144(%rsp)
	movdqa	368(%rsp), %xmm0
	movdqa	%xmm0, %xmm1
	pmuludq	%xmm2, %xmm1
	pshufd	$232, %xmm1, %xmm8
	pshufd	$245, %xmm0, %xmm1
	pshufd	$245, %xmm2, %xmm6
	movdqa	%xmm6, 112(%rsp)
	movdqa	%xmm1, %xmm4
	pmuludq	%xmm6, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm8
	movdqa	%xmm0, %xmm4
	pmuludq	%xmm5, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pshufd	$245, %xmm5, %xmm0
	movdqa	%xmm0, 64(%rsp)
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm4
	pxor	%xmm0, %xmm0
	punpcklbw	%xmm0, %xmm13
	movdqa	%xmm13, %xmm7
	punpcklwd	%xmm0, %xmm7
	punpcklbw	%xmm0, %xmm14
	punpcklwd	%xmm0, %xmm14
	pxor	%xmm2, %xmm2
	movdqa	32(%rsp), %xmm0
	movdqa	%xmm0, %xmm1
	pmuludq	%xmm7, %xmm1
	pshufd	$232, %xmm1, %xmm5
	pshufd	$245, %xmm0, %xmm9
	pshufd	$245, %xmm7, %xmm1
	movdqa	%xmm1, 208(%rsp)
	movdqa	%xmm9, %xmm11
	pmuludq	%xmm1, %xmm11
	pshufd	$232, %xmm11, %xmm11
	punpckldq	%xmm11, %xmm5
	paddd	%xmm8, %xmm5
	movdqa	%xmm0, %xmm8
	pmuludq	%xmm14, %xmm8
	pshufd	$232, %xmm8, %xmm8
	pshufd	$245, %xmm14, %xmm0
	movdqa	%xmm0, 192(%rsp)
	pmuludq	%xmm0, %xmm9
	pshufd	$232, %xmm9, %xmm9
	punpckldq	%xmm9, %xmm8
	paddd	%xmm4, %xmm8
	punpcklbw	%xmm2, %xmm12
	movdqa	%xmm12, 80(%rsp)
	punpcklwd	%xmm2, %xmm12
	movdqa	16(%rsp), %xmm1
	movdqa	%xmm1, %xmm4
	pmuludq	%xmm12, %xmm4
	pshufd	$232, %xmm4, %xmm11
	pshufd	$245, %xmm1, %xmm0
	pshufd	$245, %xmm12, %xmm2
	movdqa	%xmm2, 176(%rsp)
	movdqa	%xmm0, %xmm9
	pmuludq	%xmm2, %xmm9
	pshufd	$232, %xmm9, %xmm9
	punpckldq	%xmm9, %xmm11
	paddd	%xmm5, %xmm11
	shll	$16, %ecx
	orl	%eax, %ecx
	shll	$24, %edx
	orl	%ecx, %edx
	movd	%edx, %xmm6
	pxor	%xmm2, %xmm2
	punpcklbw	%xmm2, %xmm6
	punpcklwd	%xmm2, %xmm6
	movdqa	%xmm1, %xmm9
	pmuludq	%xmm6, %xmm9
	pshufd	$232, %xmm9, %xmm9
	pshufd	$245, %xmm6, %xmm1
	movdqa	%xmm1, 160(%rsp)
	pmuludq	%xmm1, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm9
	paddd	%xmm8, %xmm9
	psrad	$16, %xmm11
	psrad	$16, %xmm9
	packssdw	%xmm9, %xmm11
	punpcklwd	%xmm15, %xmm0
	psrad	$16, %xmm0
	movdqa	%xmm0, %xmm9
	pslld	$8, %xmm9
	paddd	%xmm0, %xmm9
	punpckhwd	%xmm15, %xmm8
	psrad	$16, %xmm8
	movdqa	%xmm8, %xmm5
	pslld	$8, %xmm5
	paddd	%xmm8, %xmm5
	psubw	%xmm10, %xmm11
	punpckhwd	%xmm11, %xmm8
	psrad	$16, %xmm8
	movdqa	%xmm5, %xmm15
	pmuludq	%xmm8, %xmm15
	pshufd	$232, %xmm15, %xmm15
	pshufd	$245, %xmm8, %xmm0
	pshufd	$245, %xmm5, %xmm4
	pmuludq	%xmm4, %xmm0
	movdqa	%xmm4, 48(%rsp)
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm15
	punpcklwd	%xmm11, %xmm0
	psrad	$16, %xmm0
	movdqa	%xmm9, %xmm11
	pmuludq	%xmm0, %xmm11
	pshufd	$232, %xmm11, %xmm11
	pshufd	$245, %xmm0, %xmm0
	pshufd	$245, %xmm9, %xmm1
	movdqa	%xmm1, 128(%rsp)
	pmuludq	%xmm1, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm11
	movdqa	.LCPI0_0(%rip), %xmm0
	paddd	%xmm0, %xmm11
	paddd	%xmm0, %xmm15
	psrad	$16, %xmm15
	psrad	$16, %xmm11
	packssdw	%xmm15, %xmm11
	paddw	%xmm10, %xmm11
	movdqa	(%rsp), %xmm1
	movdqa	%xmm1, %xmm0
	pmuludq	96(%rsp), %xmm0
	pshufd	$232, %xmm0, %xmm3
	pshufd	$245, %xmm1, %xmm10
	movdqa	%xmm10, %xmm15
	pmuludq	112(%rsp), %xmm15
	pshufd	$232, %xmm15, %xmm15
	punpckldq	%xmm15, %xmm3
	movdqa	%xmm1, %xmm15
	pmuludq	144(%rsp), %xmm15
	pshufd	$232, %xmm15, %xmm15
	movdqa	64(%rsp), %xmm8
	pmuludq	%xmm8, %xmm10
	pshufd	$232, %xmm10, %xmm10
	punpckldq	%xmm10, %xmm15
	movdqa	-16(%rsp), %xmm2
	movdqa	%xmm2, %xmm10
	pmuludq	%xmm7, %xmm10
	pshufd	$232, %xmm10, %xmm10
	pshufd	$245, %xmm2, %xmm1
	movdqa	%xmm1, %xmm0
	pmuludq	208(%rsp), %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm10
	paddd	%xmm3, %xmm10
	pmuludq	%xmm14, %xmm2
	pshufd	$232, %xmm2, %xmm0
	pmuludq	192(%rsp), %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm0
	paddd	%xmm15, %xmm0
	movdqa	-32(%rsp), %xmm3
	movdqa	%xmm3, %xmm1
	pmuludq	%xmm12, %xmm1
	pshufd	$232, %xmm1, %xmm15
	pshufd	$245, %xmm3, %xmm1
	movdqa	%xmm1, %xmm2
	pmuludq	176(%rsp), %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm15
	paddd	%xmm10, %xmm15
	movdqa	%xmm3, %xmm2
	pmuludq	%xmm6, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	160(%rsp), %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm2
	paddd	%xmm0, %xmm2
	psrad	$16, %xmm15
	psrad	$16, %xmm2
	packssdw	%xmm2, %xmm15
	psubw	%xmm13, %xmm15
	punpckhwd	%xmm15, %xmm0
	psrad	$16, %xmm0
	movdqa	%xmm5, %xmm1
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pshufd	$245, %xmm0, %xmm0
	pmuludq	%xmm4, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm1
	punpcklwd	%xmm15, %xmm0
	psrad	$16, %xmm0
	movdqa	%xmm9, %xmm2
	pmuludq	%xmm0, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm0, %xmm0
	pmuludq	128(%rsp), %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	movdqa	.LCPI0_0(%rip), %xmm15
	paddd	%xmm15, %xmm2
	paddd	%xmm15, %xmm1
	psrad	$16, %xmm1
	psrad	$16, %xmm2
	packssdw	%xmm1, %xmm2
	paddw	%xmm13, %xmm2
	packuswb	%xmm2, %xmm11
	movdqa	352(%rsp), %xmm3
	movdqa	96(%rsp), %xmm0
	pmuludq	%xmm3, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm3, %xmm1
	movdqa	112(%rsp), %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm0
	pmuludq	%xmm8, %xmm1
	movdqa	144(%rsp), %xmm2
	pmuludq	%xmm3, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm2
	movdqa	336(%rsp), %xmm3
	pmuludq	%xmm3, %xmm7
	pshufd	$232, %xmm7, %xmm7
	pshufd	$245, %xmm3, %xmm1
	movdqa	208(%rsp), %xmm4
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm10
	punpckldq	%xmm10, %xmm7
	paddd	%xmm0, %xmm7
	pmuludq	192(%rsp), %xmm1
	pmuludq	%xmm3, %xmm14
	pshufd	$232, %xmm14, %xmm0
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm0
	paddd	%xmm2, %xmm0
	movdqa	-48(%rsp), %xmm3
	pmuludq	%xmm3, %xmm12
	pshufd	$232, %xmm12, %xmm1
	pshufd	$245, %xmm3, %xmm2
	movdqa	176(%rsp), %xmm4
	pmuludq	%xmm2, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm1
	paddd	%xmm7, %xmm1
	pmuludq	160(%rsp), %xmm2
	pmuludq	%xmm3, %xmm6
	pshufd	$232, %xmm6, %xmm4
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm4
	paddd	%xmm0, %xmm4
	psrad	$16, %xmm1
	psrad	$16, %xmm4
	packssdw	%xmm4, %xmm1
	movdqa	80(%rsp), %xmm3
	psubw	%xmm3, %xmm1
	punpckhwd	%xmm1, %xmm0
	psrad	$16, %xmm0
	pmuludq	%xmm0, %xmm5
	pshufd	$245, %xmm0, %xmm0
	pmuludq	48(%rsp), %xmm0
	punpcklwd	%xmm1, %xmm1
	psrad	$16, %xmm1
	pshufd	$232, %xmm5, %xmm2
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	pmuludq	%xmm1, %xmm9
	pshufd	$232, %xmm9, %xmm0
	pshufd	$245, %xmm1, %xmm1
	pmuludq	128(%rsp), %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm0
	paddd	%xmm15, %xmm0
	paddd	%xmm15, %xmm2
	psrad	$16, %xmm2
	psrad	$16, %xmm0
	packssdw	%xmm2, %xmm0
	paddw	%xmm3, %xmm0
	packuswb	%xmm0, %xmm0
	movdqa	%xmm0, -80(%rsp)
	movzbl	-79(%rsp), %eax
	movd	%eax, %xmm1
	punpcklbw	%xmm1, %xmm0
	movzbl	-77(%rsp), %eax
	movd	%eax, %xmm1
	movzbl	-78(%rsp), %eax
	movd	%eax, %xmm2
	punpcklbw	%xmm1, %xmm2
	punpcklwd	%xmm2, %xmm0
	movzbl	-73(%rsp), %eax
	movd	%eax, %xmm1
	movzbl	-74(%rsp), %eax
	movd	%eax, %xmm2
	punpcklbw	%xmm1, %xmm2
	movzbl	-75(%rsp), %eax
	movd	%eax, %xmm1
	movd	-76(%rsp), %xmm3
	punpcklbw	%xmm1, %xmm3
	punpcklwd	%xmm2, %xmm3
	punpckldq	%xmm3, %xmm0
	movzbl	31(%rdi,%rsi,4), %eax
	movd	%eax, %xmm1
	movzbl	27(%rdi,%rsi,4), %eax
	movd	%eax, %xmm2
	punpcklbw	%xmm1, %xmm2
	movzbl	23(%rdi,%rsi,4), %eax
	movd	%eax, %xmm1
	movzbl	19(%rdi,%rsi,4), %eax
	movd	%eax, %xmm3
	punpcklbw	%xmm1, %xmm3
	punpcklwd	%xmm2, %xmm3
	movzbl	15(%rdi,%rsi,4), %eax
	movd	%eax, %xmm2
	movzbl	11(%rdi,%rsi,4), %eax
	movd	%eax, %xmm4
	movzbl	7(%rdi,%rsi,4), %eax
	movd	%eax, %xmm5
	movzbl	3(%rdi,%rsi,4), %eax
	movd	%eax, %xmm1
	punpcklbw	%xmm2, %xmm4
	punpcklbw	%xmm5, %xmm1
	punpcklwd	%xmm4, %xmm1
	punpckldq	%xmm3, %xmm1
	movdqa	%xmm11, %xmm2
	pxor	%xmm3, %xmm3
	punpckhbw	%xmm3, %xmm2
	punpcklbw	%xmm3, %xmm11
	pxor	%xmm5, %xmm5
	movdqa	%xmm11, %xmm3
	punpcklwd	%xmm2, %xmm3
	pshufd	$246, %xmm3, %xmm4
	pshufd	$212, %xmm3, %xmm3
	packuswb	%xmm4, %xmm3
	punpcklbw	%xmm5, %xmm0
	punpcklbw	%xmm5, %xmm1
	movdqa	%xmm0, %xmm4
	punpcklwd	%xmm1, %xmm4
	pshufd	$250, %xmm4, %xmm5
	pshufd	$80, %xmm4, %xmm4
	packuswb	%xmm5, %xmm4
	movdqa	.LCPI0_1(%rip), %xmm6
	movdqa	%xmm6, %xmm5
	pandn	%xmm4, %xmm5
	pand	%xmm6, %xmm3
	por	%xmm3, %xmm5
	punpckhwd	%xmm2, %xmm11
	pshufd	$246, %xmm11, %xmm2
	pshufd	$212, %xmm11, %xmm3
	packuswb	%xmm2, %xmm3
	punpckhwd	%xmm1, %xmm0
	pshufd	$250, %xmm0, %xmm1
	pshufd	$80, %xmm0, %xmm0
	packuswb	%xmm1, %xmm0
	movdqa	%xmm6, %xmm1
	pandn	%xmm0, %xmm1
	pand	%xmm6, %xmm3
	por	%xmm3, %xmm1
	movdqu	%xmm1, 16(%r10,%rsi,4)
	movdqu	%xmm5, (%r10,%rsi,4)
	addq	$8, %rsi
	cmpq	%rsi, %r15
	jne	.LBB0_10
	cmpq	%r9, -120(%rsp)
	movl	-96(%rsp), %r11d
	movl	-100(%rsp), %ebx
	movl	-104(%rsp), %ebp
	movl	-108(%rsp), %r14d
	jne	.LBB0_12
	jmp	.LBB0_25
.LBB0_5:
	movl	%r13d, -56(%rsp)
	movl	%r12d, -52(%rsp)
	movq	-120(%rsp), %rax
	andq	%rcx, %rax
	movq	%rax, 400(%rsp)
	movdqa	%xmm0, 576(%rsp)
	pshufd	$0, %xmm0, %xmm0
	movdqa	%xmm0, 720(%rsp)
	movdqa	%xmm1, 560(%rsp)
	pshufd	$0, %xmm1, %xmm0
	movdqa	%xmm0, 704(%rsp)
	movdqa	%xmm2, 544(%rsp)
	pshufd	$0, %xmm2, %xmm0
	movdqa	%xmm0, 688(%rsp)
	movdqa	%xmm3, 528(%rsp)
	pshufd	$0, %xmm3, %xmm0
	movdqa	%xmm0, 672(%rsp)
	movdqa	%xmm4, 512(%rsp)
	pshufd	$0, %xmm4, %xmm0
	movdqa	%xmm0, 656(%rsp)
	movdqa	%xmm5, 496(%rsp)
	pshufd	$0, %xmm5, %xmm0
	movdqa	%xmm0, 640(%rsp)
	movdqa	%xmm6, 480(%rsp)
	pshufd	$0, %xmm6, %xmm0
	movdqa	%xmm0, 624(%rsp)
	movdqa	%xmm7, 464(%rsp)
	pshufd	$0, %xmm7, %xmm0
	movdqa	%xmm0, 608(%rsp)
	movdqa	%xmm8, 448(%rsp)
	pshufd	$0, %xmm8, %xmm0
	movdqa	%xmm0, 592(%rsp)
	movq	%rdi, 384(%rsp)
	leaq	63(%rdi), %r13
	movabsq	$281474976710592, %rax
	movq	%rsi, 392(%rsp)
	andq	%rsi, %rax
	movq	%rax, 408(%rsp)
	xorl	%esi, %esi
	.p2align	4
.LBB0_6:
	movzbl	-11(%r13,%rsi), %r8d
	movzbl	-3(%r13,%rsi), %r11d
	movd	%r11d, %xmm0
	movzbl	-7(%r13,%rsi), %edx
	movd	%edx, %xmm1
	punpcklbw	%xmm0, %xmm1
	movd	%r8d, %xmm0
	movzbl	-15(%r13,%rsi), %r10d
	movd	%r10d, %xmm2
	punpcklbw	%xmm0, %xmm2
	punpcklwd	%xmm1, %xmm2
	movzbl	-19(%r13,%rsi), %eax
	movd	%eax, %xmm0
	movzbl	-23(%r13,%rsi), %ecx
	movd	%ecx, %xmm3
	punpcklbw	%xmm0, %xmm3
	movzbl	-27(%r13,%rsi), %ebx
	movd	%ebx, %xmm0
	movzbl	-31(%r13,%rsi), %ebp
	movd	%ebp, %xmm1
	punpcklbw	%xmm0, %xmm1
	punpcklwd	%xmm3, %xmm1
	punpckldq	%xmm2, %xmm1
	movzbl	-35(%r13,%rsi), %edi
	movl	%edi, 80(%rsp)
	movd	%edi, %xmm0
	movzbl	-39(%r13,%rsi), %edi
	movl	%edi, 64(%rsp)
	movd	%edi, %xmm2
	punpcklbw	%xmm0, %xmm2
	movzbl	-43(%r13,%rsi), %r12d
	movd	%r12d, %xmm0
	movzbl	-47(%r13,%rsi), %edi
	movl	%edi, 48(%rsp)
	movd	%edi, %xmm3
	punpcklbw	%xmm0, %xmm3
	punpcklwd	%xmm2, %xmm3
	movzbl	-51(%r13,%rsi), %r9d
	movd	%r9d, %xmm0
	movzbl	-55(%r13,%rsi), %r9d
	movd	%r9d, %xmm2
	punpcklbw	%xmm0, %xmm2
	movzbl	-59(%r13,%rsi), %r9d
	movd	%r9d, %xmm0
	movzbl	-63(%r13,%rsi), %r9d
	movd	%r9d, %xmm4
	punpcklbw	%xmm0, %xmm4
	punpcklwd	%xmm2, %xmm4
	punpckldq	%xmm3, %xmm4
	movdqa	%xmm4, 96(%rsp)
	movdqa	%xmm4, %xmm0
	punpcklqdq	%xmm1, %xmm0
	movzbl	-10(%r13,%rsi), %edi
	movl	%edi, 32(%rsp)
	movzbl	-2(%r13,%rsi), %r9d
	movl	%r9d, (%rsp)
	movd	%r9d, %xmm7
	movzbl	-50(%r13,%rsi), %r9d
	movd	%r9d, %xmm14
	movzbl	-54(%r13,%rsi), %r9d
	movd	%r9d, %xmm2
	movzbl	-58(%r13,%rsi), %r9d
	movd	%r9d, %xmm3
	movzbl	-62(%r13,%rsi), %r9d
	movd	%r9d, %xmm1
	movzbl	-49(%r13,%rsi), %r9d
	movd	%r9d, %xmm13
	movzbl	-53(%r13,%rsi), %r9d
	movd	%r9d, %xmm5
	movzbl	-57(%r13,%rsi), %r9d
	movd	%r9d, %xmm4
	movzbl	-61(%r13,%rsi), %r9d
	movd	%r9d, %xmm12
	movzbl	-6(%r13,%rsi), %r9d
	movd	%r9d, %xmm8
	punpcklbw	%xmm7, %xmm8
	movd	%edi, %xmm7
	shll	$8, %r8d
	orl	%r10d, %r8d
	movzbl	-14(%r13,%rsi), %edi
	movl	%edi, 16(%rsp)
	movd	%edi, %xmm9
	punpcklbw	%xmm7, %xmm9
	punpcklwd	%xmm8, %xmm9
	shll	$8, %ebx
	orl	%ebp, %ebx
	movzbl	-18(%r13,%rsi), %r10d
	movd	%r10d, %xmm7
	shll	$16, %ecx
	orl	%ebx, %ecx
	movzbl	-22(%r13,%rsi), %r14d
	movd	%r14d, %xmm10
	punpcklbw	%xmm7, %xmm10
	shll	$24, %eax
	orl	%ecx, %eax
	movzbl	-26(%r13,%rsi), %ecx
	movd	%ecx, %xmm11
	movd	%eax, %xmm15
	pinsrw	$2, %r8d, %xmm15
	movl	%r11d, %eax
	shll	$8, %eax
	orl	%edx, %eax
	pinsrw	$3, %eax, %xmm15
	movzbl	-30(%r13,%rsi), %eax
	movl	%eax, -32(%rsp)
	movd	%eax, %xmm8
	punpcklbw	%xmm11, %xmm8
	punpcklwd	%xmm10, %xmm8
	punpckldq	%xmm9, %xmm8
	shll	$16, %edx
	orl	%r8d, %edx
	movzbl	-34(%r13,%rsi), %r15d
	movd	%r15d, %xmm9
	shll	$24, %r11d
	orl	%edx, %r11d
	movzbl	-38(%r13,%rsi), %edi
	movd	%edi, %xmm10
	punpcklbw	%xmm9, %xmm10
	movd	%r11d, %xmm6
	movzbl	-42(%r13,%rsi), %edx
	movd	%edx, %xmm9
	movzbl	-46(%r13,%rsi), %eax
	movl	%eax, -16(%rsp)
	movd	%eax, %xmm11
	punpcklbw	%xmm9, %xmm11
	punpcklwd	%xmm10, %xmm11
	punpcklbw	%xmm14, %xmm2
	punpcklbw	%xmm3, %xmm1
	punpcklwd	%xmm2, %xmm1
	punpckldq	%xmm11, %xmm1
	movdqa	%xmm1, %xmm9
	movdqa	%xmm1, %xmm10
	punpcklqdq	%xmm8, %xmm9
	movzbl	-1(%r13,%rsi), %ebx
	movd	%ebx, %xmm1
	movzbl	-5(%r13,%rsi), %eax
	movl	%eax, 272(%rsp)
	movd	%eax, %xmm2
	punpcklbw	%xmm1, %xmm2
	movzbl	-9(%r13,%rsi), %ebp
	movd	%ebp, %xmm1
	movzbl	-13(%r13,%rsi), %eax
	movl	%eax, 320(%rsp)
	movd	%eax, %xmm3
	punpcklbw	%xmm1, %xmm3
	punpcklwd	%xmm2, %xmm3
	movzbl	-17(%r13,%rsi), %eax
	movl	%eax, -48(%rsp)
	movd	%eax, %xmm1
	movzbl	-21(%r13,%rsi), %r11d
	movd	%r11d, %xmm2
	punpcklbw	%xmm1, %xmm2
	movzbl	-25(%r13,%rsi), %r8d
	movd	%r8d, %xmm1
	movzbl	-29(%r13,%rsi), %eax
	movl	%eax, 224(%rsp)
	movd	%eax, %xmm8
	punpcklbw	%xmm1, %xmm8
	punpcklwd	%xmm2, %xmm8
	punpckldq	%xmm3, %xmm8
	movzbl	-33(%r13,%rsi), %eax
	movl	%eax, 304(%rsp)
	movd	%eax, %xmm1
	movzbl	-37(%r13,%rsi), %eax
	movl	%eax, 288(%rsp)
	movd	%eax, %xmm2
	punpcklbw	%xmm1, %xmm2
	movzbl	-41(%r13,%rsi), %eax
	movl	%eax, 256(%rsp)
	movd	%eax, %xmm1
	movzbl	-45(%r13,%rsi), %eax
	movl	%eax, 240(%rsp)
	movd	%eax, %xmm3
	punpcklbw	%xmm1, %xmm3
	punpcklwd	%xmm2, %xmm3
	punpcklbw	%xmm13, %xmm5
	movdqa	%xmm12, %xmm1
	punpcklbw	%xmm4, %xmm1
	punpcklwd	%xmm5, %xmm1
	punpckldq	%xmm3, %xmm1
	movdqa	%xmm1, 112(%rsp)
	punpcklqdq	%xmm8, %xmm1
	movdqa	%xmm9, %xmm2
	pminub	%xmm1, %xmm2
	pminub	%xmm0, %xmm2
	movdqa	%xmm9, %xmm3
	pmaxub	%xmm1, %xmm3
	pmaxub	%xmm0, %xmm3
	movdqa	%xmm0, %xmm4
	pminub	%xmm9, %xmm4
	pmaxub	%xmm0, %xmm9
	pminub	%xmm1, %xmm9
	pmaxub	%xmm4, %xmm9
	movdqa	%xmm3, %xmm0
	pxor	%xmm5, %xmm5
	punpcklbw	%xmm5, %xmm0
	punpckhbw	%xmm5, %xmm3
	movdqa	%xmm9, %xmm7
	punpcklbw	%xmm5, %xmm7
	punpckhbw	%xmm5, %xmm9
	psubw	%xmm9, %xmm3
	psubw	%xmm7, %xmm0
	movdqa	%xmm2, %xmm1
	punpcklbw	%xmm5, %xmm1
	punpckhbw	%xmm5, %xmm2
	psubw	%xmm2, %xmm9
	pmaxsw	%xmm3, %xmm9
	psubw	%xmm1, %xmm7
	pmaxsw	%xmm0, %xmm7
	movdqa	96(%rsp), %xmm0
	punpcklbw	%xmm5, %xmm0
	movdqa	%xmm0, 96(%rsp)
	movdqa	%xmm0, %xmm2
	punpcklwd	%xmm5, %xmm2
	movdqa	%xmm2, 176(%rsp)
	punpcklbw	%xmm5, %xmm15
	movdqa	%xmm15, %xmm1
	punpcklwd	%xmm5, %xmm1
	movdqa	%xmm1, 160(%rsp)
	punpcklbw	%xmm5, %xmm6
	punpcklwd	%xmm5, %xmm6
	movdqa	%xmm6, %xmm8
	movdqa	%xmm6, 128(%rsp)
	movdqa	720(%rsp), %xmm6
	movdqa	%xmm6, %xmm0
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm4
	pshufd	$245, %xmm6, %xmm3
	pshufd	$245, %xmm2, %xmm11
	movdqa	%xmm11, 208(%rsp)
	movdqa	%xmm3, %xmm0
	pmuludq	%xmm11, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm4
	movdqa	%xmm6, %xmm0
	pmuludq	%xmm1, %xmm0
	pshufd	$232, %xmm0, %xmm2
	pshufd	$245, %xmm1, %xmm11
	movdqa	%xmm11, 192(%rsp)
	movdqa	%xmm3, %xmm0
	pmuludq	%xmm11, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	movdqa	%xmm6, %xmm0
	pmuludq	%xmm8, %xmm0
	pshufd	$232, %xmm0, %xmm1
	pshufd	$245, %xmm8, %xmm11
	movdqa	%xmm11, 144(%rsp)
	movdqa	%xmm3, %xmm0
	pmuludq	%xmm11, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm1
	shll	$8, %r12d
	addl	48(%rsp), %r12d
	movl	%r12d, %eax
	movl	64(%rsp), %r12d
	shll	$16, %r12d
	orl	%eax, %r12d
	movl	%r12d, %eax
	movl	80(%rsp), %r12d
	shll	$24, %r12d
	orl	%eax, %r12d
	movd	%r12d, %xmm8
	punpcklbw	%xmm5, %xmm8
	punpcklwd	%xmm5, %xmm8
	movdqa	%xmm8, 80(%rsp)
	movdqa	%xmm6, %xmm0
	pmuludq	%xmm8, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm8, %xmm6
	movdqa	%xmm6, 64(%rsp)
	pmuludq	%xmm6, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm0
	punpcklbw	%xmm5, %xmm10
	movdqa	%xmm10, 752(%rsp)
	movdqa	%xmm10, %xmm3
	punpcklwd	%xmm5, %xmm3
	movdqa	%xmm3, %xmm8
	movdqa	704(%rsp), %xmm6
	movdqa	%xmm6, %xmm3
	movdqa	%xmm8, %xmm10
	movdqa	%xmm8, 368(%rsp)
	pmuludq	%xmm8, %xmm3
	pshufd	$232, %xmm3, %xmm13
	pshufd	$245, %xmm6, %xmm8
	pshufd	$245, %xmm10, %xmm11
	movdqa	%xmm11, 48(%rsp)
	movdqa	%xmm8, %xmm3
	pmuludq	%xmm11, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm13
	movl	32(%rsp), %r12d
	shll	$8, %r12d
	addl	16(%rsp), %r12d
	shll	$8, %ecx
	addl	-32(%rsp), %ecx
	shll	$16, %r14d
	orl	%ecx, %r14d
	shll	$24, %r10d
	orl	%r14d, %r10d
	movd	%r10d, %xmm14
	movq	-64(%rsp), %r10
	pinsrw	$2, %r12d, %xmm14
	paddd	%xmm4, %xmm13
	movl	(%rsp), %r14d
	movl	%r14d, %ecx
	shll	$8, %ecx
	orl	%r9d, %ecx
	pinsrw	$3, %ecx, %xmm14
	punpcklbw	%xmm5, %xmm14
	movdqa	%xmm14, %xmm4
	punpcklwd	%xmm5, %xmm4
	movdqa	%xmm4, 16(%rsp)
	movdqa	%xmm6, %xmm3
	pmuludq	%xmm4, %xmm3
	pshufd	$232, %xmm3, %xmm12
	pshufd	$245, %xmm4, %xmm10
	movdqa	%xmm10, 32(%rsp)
	movdqa	%xmm8, %xmm3
	pmuludq	%xmm10, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm12
	paddd	%xmm2, %xmm12
	shll	$16, %r9d
	orl	%r12d, %r9d
	movl	%r14d, %ecx
	shll	$24, %ecx
	orl	%r9d, %ecx
	movd	%ecx, %xmm10
	punpcklbw	%xmm5, %xmm10
	punpcklwd	%xmm5, %xmm10
	movdqa	%xmm6, %xmm2
	pmuludq	%xmm10, %xmm2
	pshufd	$232, %xmm2, %xmm11
	pshufd	$245, %xmm10, %xmm3
	movdqa	%xmm3, (%rsp)
	movdqa	%xmm8, %xmm2
	pmuludq	%xmm3, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm11
	paddd	%xmm1, %xmm11
	shll	$8, %edx
	addl	-16(%rsp), %edx
	shll	$16, %edi
	orl	%edx, %edi
	shll	$24, %r15d
	orl	%edi, %r15d
	movd	%r15d, %xmm2
	punpcklbw	%xmm5, %xmm2
	punpcklwd	%xmm5, %xmm2
	movdqa	%xmm2, -16(%rsp)
	movdqa	%xmm6, %xmm1
	pmuludq	%xmm2, %xmm1
	pshufd	$232, %xmm1, %xmm6
	pshufd	$245, %xmm2, %xmm1
	movdqa	%xmm1, -32(%rsp)
	pmuludq	%xmm1, %xmm8
	pshufd	$232, %xmm8, %xmm1
	punpckldq	%xmm1, %xmm6
	paddd	%xmm0, %xmm6
	movdqa	112(%rsp), %xmm0
	punpcklbw	%xmm5, %xmm0
	movdqa	%xmm0, 112(%rsp)
	punpcklwd	%xmm5, %xmm0
	movdqa	%xmm0, %xmm1
	movdqa	688(%rsp), %xmm8
	movdqa	%xmm8, %xmm0
	movdqa	%xmm1, 336(%rsp)
	pmuludq	%xmm1, %xmm0
	pshufd	$232, %xmm0, %xmm4
	pshufd	$245, %xmm8, %xmm3
	pshufd	$245, %xmm1, %xmm2
	movdqa	%xmm2, 352(%rsp)
	movdqa	%xmm3, %xmm0
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm4
	paddd	%xmm13, %xmm4
	shll	$8, %ebp
	addl	320(%rsp), %ebp
	shll	$8, %r8d
	addl	224(%rsp), %r8d
	shll	$16, %r11d
	orl	%r8d, %r11d
	movl	-48(%rsp), %eax
	shll	$24, %eax
	orl	%r11d, %eax
	movd	%eax, %xmm0
	pinsrw	$2, %ebp, %xmm0
	movl	%ebx, %eax
	shll	$8, %eax
	movl	272(%rsp), %ecx
	orl	%ecx, %eax
	pinsrw	$3, %eax, %xmm0
	punpcklbw	%xmm5, %xmm0
	movdqa	%xmm0, 736(%rsp)
	movdqa	%xmm0, %xmm1
	punpcklwd	%xmm5, %xmm1
	movdqa	%xmm1, 320(%rsp)
	movdqa	%xmm8, %xmm0
	pmuludq	%xmm1, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm1, %xmm2
	movdqa	%xmm2, -48(%rsp)
	movdqa	%xmm3, %xmm1
	pmuludq	%xmm2, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm0
	paddd	%xmm12, %xmm0
	movl	256(%rsp), %eax
	shll	$8, %eax
	addl	240(%rsp), %eax
	movl	%eax, %edx
	movl	288(%rsp), %eax
	shll	$16, %eax
	orl	%edx, %eax
	movl	%eax, %edx
	movl	304(%rsp), %eax
	shll	$24, %eax
	orl	%edx, %eax
	movd	%eax, %xmm2
	punpcklbw	%xmm5, %xmm2
	punpcklwd	%xmm5, %xmm2
	movdqa	%xmm2, 288(%rsp)
	movdqa	%xmm8, %xmm1
	pmuludq	%xmm2, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pshufd	$245, %xmm2, %xmm12
	movdqa	%xmm12, 304(%rsp)
	movdqa	%xmm3, %xmm2
	pmuludq	%xmm12, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm1
	paddd	%xmm6, %xmm1
	movl	%ecx, %eax
	shll	$16, %eax
	orl	%ebp, %eax
	shll	$24, %ebx
	orl	%eax, %ebx
	movd	%ebx, %xmm13
	punpcklbw	%xmm5, %xmm13
	punpcklwd	%xmm5, %xmm13
	movdqa	%xmm8, %xmm2
	pmuludq	%xmm13, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm13, %xmm5
	movdqa	%xmm5, 272(%rsp)
	pmuludq	%xmm5, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	paddd	%xmm11, %xmm2
	psrad	$16, %xmm4
	psrad	$16, %xmm1
	packssdw	%xmm1, %xmm4
	psrad	$16, %xmm0
	psrad	$16, %xmm2
	packssdw	%xmm2, %xmm0
	punpcklwd	%xmm7, %xmm1
	psrad	$16, %xmm1
	movdqa	%xmm1, %xmm2
	pslld	$8, %xmm2
	paddd	%xmm1, %xmm2
	movdqa	%xmm2, %xmm5
	punpckhwd	%xmm7, %xmm1
	psrad	$16, %xmm1
	movdqa	%xmm1, %xmm12
	pslld	$8, %xmm12
	paddd	%xmm1, %xmm12
	punpcklwd	%xmm9, %xmm1
	psrad	$16, %xmm1
	movdqa	%xmm1, %xmm11
	pslld	$8, %xmm11
	paddd	%xmm1, %xmm11
	punpckhwd	%xmm9, %xmm1
	psrad	$16, %xmm1
	movdqa	%xmm1, %xmm8
	pslld	$8, %xmm8
	paddd	%xmm1, %xmm8
	psubw	%xmm15, %xmm0
	punpckhwd	%xmm0, %xmm1
	psrad	$16, %xmm1
	movdqa	%xmm8, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm1, %xmm1
	pshufd	$245, %xmm8, %xmm3
	movdqa	%xmm3, 256(%rsp)
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm2
	punpcklwd	%xmm0, %xmm1
	psrad	$16, %xmm1
	movdqa	%xmm11, %xmm0
	pmuludq	%xmm1, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm1, %xmm1
	pshufd	$245, %xmm11, %xmm3
	movdqa	%xmm3, 240(%rsp)
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqa	96(%rsp), %xmm6
	psubw	%xmm6, %xmm4
	punpckhwd	%xmm4, %xmm3
	psrad	$16, %xmm3
	movdqa	%xmm12, %xmm1
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pshufd	$245, %xmm3, %xmm3
	pshufd	$245, %xmm12, %xmm7
	movdqa	%xmm7, 224(%rsp)
	pmuludq	%xmm7, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm1
	punpcklwd	%xmm4, %xmm3
	psrad	$16, %xmm3
	movdqa	%xmm5, 416(%rsp)
	movdqa	%xmm5, %xmm4
	pmuludq	%xmm3, %xmm4
	pshufd	$232, %xmm4, %xmm9
	pshufd	$245, %xmm3, %xmm3
	pshufd	$245, %xmm5, %xmm4
	movdqa	%xmm4, 432(%rsp)
	pmuludq	%xmm4, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm9
	movdqa	.LCPI0_0(%rip), %xmm3
	paddd	%xmm3, %xmm0
	paddd	%xmm3, %xmm2
	psrad	$16, %xmm2
	psrad	$16, %xmm0
	packssdw	%xmm2, %xmm0
	paddd	%xmm3, %xmm9
	paddd	%xmm3, %xmm1
	psrad	$16, %xmm1
	psrad	$16, %xmm9
	packssdw	%xmm1, %xmm9
	paddw	%xmm6, %xmm9
	paddw	%xmm15, %xmm0
	packuswb	%xmm0, %xmm9
	movdqa	672(%rsp), %xmm3
	movdqa	%xmm3, %xmm0
	pmuludq	176(%rsp), %xmm0
	pshufd	$232, %xmm0, %xmm4
	pshufd	$245, %xmm3, %xmm0
	movdqa	%xmm0, %xmm1
	pmuludq	208(%rsp), %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm4
	movdqa	%xmm3, %xmm1
	pmuludq	160(%rsp), %xmm1
	pshufd	$232, %xmm1, %xmm2
	movdqa	%xmm0, %xmm1
	pmuludq	192(%rsp), %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm2
	movdqa	%xmm3, %xmm1
	pmuludq	128(%rsp), %xmm1
	pshufd	$232, %xmm1, %xmm15
	movdqa	%xmm0, %xmm1
	pmuludq	144(%rsp), %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm15
	movdqa	%xmm3, %xmm1
	pmuludq	80(%rsp), %xmm1
	pshufd	$232, %xmm1, %xmm3
	pmuludq	64(%rsp), %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm3
	movdqa	656(%rsp), %xmm1
	movdqa	%xmm1, %xmm0
	pmuludq	368(%rsp), %xmm0
	pshufd	$232, %xmm0, %xmm5
	pshufd	$245, %xmm1, %xmm0
	movdqa	%xmm0, %xmm7
	pmuludq	48(%rsp), %xmm7
	pshufd	$232, %xmm7, %xmm7
	punpckldq	%xmm7, %xmm5
	paddd	%xmm4, %xmm5
	movdqa	%xmm1, %xmm4
	pmuludq	16(%rsp), %xmm4
	pshufd	$232, %xmm4, %xmm7
	movdqa	%xmm0, %xmm4
	pmuludq	32(%rsp), %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm7
	paddd	%xmm2, %xmm7
	movdqa	%xmm1, %xmm2
	pmuludq	%xmm10, %xmm2
	pshufd	$232, %xmm2, %xmm6
	movdqa	%xmm0, %xmm4
	pmuludq	(%rsp), %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm6
	paddd	%xmm15, %xmm6
	pmuludq	-16(%rsp), %xmm1
	pshufd	$232, %xmm1, %xmm2
	pmuludq	-32(%rsp), %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	paddd	%xmm3, %xmm2
	movdqa	640(%rsp), %xmm4
	movdqa	%xmm4, %xmm0
	pmuludq	336(%rsp), %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm4, %xmm3
	movdqa	%xmm3, %xmm15
	pmuludq	352(%rsp), %xmm15
	pshufd	$232, %xmm15, %xmm15
	punpckldq	%xmm15, %xmm0
	paddd	%xmm5, %xmm0
	movdqa	%xmm4, %xmm1
	pmuludq	320(%rsp), %xmm1
	pshufd	$232, %xmm1, %xmm1
	movdqa	%xmm3, %xmm15
	pmuludq	-48(%rsp), %xmm15
	pshufd	$232, %xmm15, %xmm15
	punpckldq	%xmm15, %xmm1
	paddd	%xmm7, %xmm1
	movdqa	%xmm4, %xmm7
	pmuludq	288(%rsp), %xmm7
	pshufd	$232, %xmm7, %xmm7
	movdqa	%xmm3, %xmm15
	pmuludq	304(%rsp), %xmm15
	pshufd	$232, %xmm15, %xmm15
	punpckldq	%xmm15, %xmm7
	paddd	%xmm2, %xmm7
	pmuludq	%xmm13, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pmuludq	272(%rsp), %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm4
	paddd	%xmm6, %xmm4
	psrad	$16, %xmm0
	psrad	$16, %xmm7
	packssdw	%xmm7, %xmm0
	psrad	$16, %xmm1
	psrad	$16, %xmm4
	packssdw	%xmm4, %xmm1
	psubw	%xmm14, %xmm1
	punpckhwd	%xmm1, %xmm3
	psrad	$16, %xmm3
	movdqa	%xmm8, %xmm2
	pmuludq	%xmm3, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm3, %xmm3
	pmuludq	256(%rsp), %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	punpcklwd	%xmm1, %xmm3
	psrad	$16, %xmm3
	movdqa	%xmm11, %xmm1
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pshufd	$245, %xmm3, %xmm3
	pmuludq	240(%rsp), %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm1
	movdqa	752(%rsp), %xmm5
	psubw	%xmm5, %xmm0
	punpckhwd	%xmm0, %xmm3
	psrad	$16, %xmm3
	movdqa	%xmm12, %xmm4
	pmuludq	%xmm3, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pshufd	$245, %xmm3, %xmm3
	pmuludq	224(%rsp), %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm4
	punpcklwd	%xmm0, %xmm0
	psrad	$16, %xmm0
	movdqa	416(%rsp), %xmm3
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm7
	pshufd	$245, %xmm0, %xmm0
	pmuludq	432(%rsp), %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm7
	movdqa	.LCPI0_0(%rip), %xmm0
	paddd	%xmm0, %xmm1
	paddd	%xmm0, %xmm2
	psrad	$16, %xmm2
	psrad	$16, %xmm1
	packssdw	%xmm2, %xmm1
	paddd	%xmm0, %xmm7
	paddd	%xmm0, %xmm4
	psrad	$16, %xmm4
	psrad	$16, %xmm7
	packssdw	%xmm4, %xmm7
	paddw	%xmm5, %xmm7
	paddw	%xmm14, %xmm1
	packuswb	%xmm1, %xmm7
	movdqa	624(%rsp), %xmm3
	movdqa	176(%rsp), %xmm0
	pmuludq	%xmm3, %xmm0
	pshufd	$232, %xmm0, %xmm2
	pshufd	$245, %xmm3, %xmm0
	movdqa	208(%rsp), %xmm1
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm2
	movdqa	160(%rsp), %xmm1
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm15
	movdqa	192(%rsp), %xmm1
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm15
	movdqa	128(%rsp), %xmm1
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm4
	movdqa	144(%rsp), %xmm1
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm4
	pmuludq	64(%rsp), %xmm0
	movdqa	80(%rsp), %xmm1
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm14
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm14
	movdqa	608(%rsp), %xmm5
	movdqa	368(%rsp), %xmm0
	pmuludq	%xmm5, %xmm0
	pshufd	$232, %xmm0, %xmm1
	pshufd	$245, %xmm5, %xmm0
	movdqa	48(%rsp), %xmm3
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm1
	paddd	%xmm2, %xmm1
	movdqa	16(%rsp), %xmm2
	pmuludq	%xmm5, %xmm2
	pshufd	$232, %xmm2, %xmm2
	movdqa	32(%rsp), %xmm3
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	paddd	%xmm15, %xmm2
	pmuludq	%xmm5, %xmm10
	pshufd	$232, %xmm10, %xmm10
	movdqa	(%rsp), %xmm3
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm10
	paddd	%xmm4, %xmm10
	pmuludq	-32(%rsp), %xmm0
	movdqa	-16(%rsp), %xmm3
	pmuludq	%xmm5, %xmm3
	pshufd	$232, %xmm3, %xmm4
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm4
	paddd	%xmm14, %xmm4
	movdqa	592(%rsp), %xmm5
	movdqa	336(%rsp), %xmm0
	pmuludq	%xmm5, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm5, %xmm14
	movdqa	352(%rsp), %xmm3
	pmuludq	%xmm14, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm0
	paddd	%xmm1, %xmm0
	movdqa	320(%rsp), %xmm1
	pmuludq	%xmm5, %xmm1
	pshufd	$232, %xmm1, %xmm1
	movdqa	-48(%rsp), %xmm3
	pmuludq	%xmm14, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm1
	paddd	%xmm2, %xmm1
	movdqa	288(%rsp), %xmm2
	pmuludq	%xmm5, %xmm2
	pshufd	$232, %xmm2, %xmm2
	movdqa	304(%rsp), %xmm3
	pmuludq	%xmm14, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	paddd	%xmm4, %xmm2
	pmuludq	272(%rsp), %xmm14
	pmuludq	%xmm5, %xmm13
	pshufd	$232, %xmm13, %xmm3
	pshufd	$232, %xmm14, %xmm4
	punpckldq	%xmm4, %xmm3
	paddd	%xmm10, %xmm3
	psrad	$16, %xmm0
	psrad	$16, %xmm2
	packssdw	%xmm2, %xmm0
	psrad	$16, %xmm1
	psrad	$16, %xmm3
	packssdw	%xmm3, %xmm1
	movdqa	736(%rsp), %xmm6
	psubw	%xmm6, %xmm1
	punpckhwd	%xmm1, %xmm2
	psrad	$16, %xmm2
	pmuludq	%xmm2, %xmm8
	pshufd	$245, %xmm2, %xmm3
	pmuludq	256(%rsp), %xmm3
	pshufd	$232, %xmm8, %xmm2
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	punpcklwd	%xmm1, %xmm1
	psrad	$16, %xmm1
	pmuludq	%xmm1, %xmm11
	pshufd	$245, %xmm1, %xmm3
	pmuludq	240(%rsp), %xmm3
	movdqa	112(%rsp), %xmm5
	psubw	%xmm5, %xmm0
	pshufd	$232, %xmm11, %xmm1
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm1
	punpckhwd	%xmm0, %xmm3
	psrad	$16, %xmm3
	pmuludq	%xmm3, %xmm12
	pshufd	$245, %xmm3, %xmm4
	pmuludq	224(%rsp), %xmm4
	pshufd	$232, %xmm12, %xmm3
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	punpcklwd	%xmm0, %xmm0
	psrad	$16, %xmm0
	movdqa	416(%rsp), %xmm8
	pmuludq	%xmm0, %xmm8
	pshufd	$245, %xmm0, %xmm4
	pmuludq	432(%rsp), %xmm4
	pshufd	$232, %xmm8, %xmm0
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm0
	movdqa	.LCPI0_0(%rip), %xmm4
	paddd	%xmm4, %xmm0
	paddd	%xmm4, %xmm3
	paddd	%xmm4, %xmm1
	paddd	%xmm4, %xmm2
	psrad	$16, %xmm2
	psrad	$16, %xmm1
	packssdw	%xmm2, %xmm1
	psrad	$16, %xmm3
	psrad	$16, %xmm0
	packssdw	%xmm3, %xmm0
	paddw	%xmm5, %xmm0
	paddw	%xmm6, %xmm1
	packuswb	%xmm1, %xmm0
	movzbl	(%r13,%rsi), %eax
	movd	%eax, %xmm1
	movzbl	-4(%r13,%rsi), %eax
	movd	%eax, %xmm2
	punpcklbw	%xmm1, %xmm2
	movzbl	-8(%r13,%rsi), %eax
	movd	%eax, %xmm1
	movzbl	-12(%r13,%rsi), %eax
	movd	%eax, %xmm3
	punpcklbw	%xmm1, %xmm3
	punpcklwd	%xmm2, %xmm3
	movzbl	-16(%r13,%rsi), %eax
	movd	%eax, %xmm1
	movzbl	-20(%r13,%rsi), %eax
	movd	%eax, %xmm2
	punpcklbw	%xmm1, %xmm2
	movzbl	-24(%r13,%rsi), %eax
	movd	%eax, %xmm4
	movzbl	-28(%r13,%rsi), %eax
	movd	%eax, %xmm1
	punpcklbw	%xmm4, %xmm1
	punpcklwd	%xmm2, %xmm1
	punpckldq	%xmm3, %xmm1
	movzbl	-32(%r13,%rsi), %eax
	movd	%eax, %xmm2
	movzbl	-36(%r13,%rsi), %eax
	movd	%eax, %xmm3
	punpcklbw	%xmm2, %xmm3
	movzbl	-40(%r13,%rsi), %eax
	movd	%eax, %xmm2
	movzbl	-44(%r13,%rsi), %eax
	movd	%eax, %xmm4
	punpcklbw	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm4
	movzbl	-48(%r13,%rsi), %eax
	movd	%eax, %xmm2
	movzbl	-52(%r13,%rsi), %eax
	movd	%eax, %xmm3
	punpcklbw	%xmm2, %xmm3
	movzbl	-56(%r13,%rsi), %eax
	movd	%eax, %xmm2
	movzbl	-60(%r13,%rsi), %eax
	movd	%eax, %xmm5
	punpcklbw	%xmm2, %xmm5
	punpcklwd	%xmm3, %xmm5
	punpckldq	%xmm4, %xmm5
	movdqa	%xmm9, %xmm2
	punpcklbw	%xmm7, %xmm2
	movdqa	%xmm0, %xmm3
	punpcklbw	%xmm5, %xmm3
	movdqa	%xmm2, %xmm4
	punpcklwd	%xmm3, %xmm4
	punpckhwd	%xmm3, %xmm2
	punpckhbw	%xmm7, %xmm9
	pshufd	$68, %xmm1, %xmm1
	punpckhbw	%xmm1, %xmm0
	movdqa	%xmm9, %xmm1
	punpcklwd	%xmm0, %xmm1
	punpckhwd	%xmm0, %xmm9
	movdqu	%xmm9, 48(%r10,%rsi)
	movdqu	%xmm1, 32(%r10,%rsi)
	movdqu	%xmm2, 16(%r10,%rsi)
	movdqu	%xmm4, (%r10,%rsi)
	addq	$64, %rsi
	cmpq	%rsi, 408(%rsp)
	jne	.LBB0_6
	movq	400(%rsp), %r9
	cmpq	%r9, -120(%rsp)
	movl	-52(%rsp), %r12d
	movl	-56(%rsp), %r13d
	movl	-96(%rsp), %r11d
	movl	-100(%rsp), %ebx
	movl	-104(%rsp), %ebp
	movl	-108(%rsp), %r14d
	movq	392(%rsp), %rax
	movabsq	$70368744177648, %rcx
	movdqa	576(%rsp), %xmm0
	movdqa	560(%rsp), %xmm1
	movdqa	544(%rsp), %xmm2
	movdqa	528(%rsp), %xmm3
	movdqa	512(%rsp), %xmm4
	movdqa	496(%rsp), %xmm5
	movdqa	480(%rsp), %xmm6
	movdqa	464(%rsp), %xmm7
	movdqa	448(%rsp), %xmm8
	movq	384(%rsp), %rdi
	je	.LBB0_25
	testb	$32, %al
	je	.LBB0_12
	jmp	.LBB0_9
	.p2align	4
.LBB0_24:
	movb	%sil, 2(%r10,%r9,4)
	movzbl	3(%rdi,%r9,4), %eax
	movb	%al, 3(%r10,%r9,4)
	incq	%r9
	cmpq	%r9, -120(%rsp)
	je	.LBB0_25
.LBB0_12:
	movzbl	1(%rdi,%r9,4), %ecx
	movzbl	2(%rdi,%r9,4), %eax
	cmpb	%al, %cl
	movl	%eax, %esi
	cmovbw	%cx, %si
	movl	%eax, %r8d
	cmovaw	%cx, %r8w
	movq	%r9, %r15
	movzbl	(%rdi,%r9,4), %edx
	cmpb	%sil, %dl
	cmovbl	%edx, %esi
	cmpb	%r8b, %dl
	cmoval	%edx, %r8d
	cmpb	%cl, %dl
	movl	%ecx, %r9d
	cmovbw	%dx, %r9w
	movl	%ecx, %r10d
	cmovaw	%dx, %r10w
	cmpb	%al, %r10b
	cmovael	%eax, %r10d
	cmpb	%r10b, %r9b
	cmovbel	%r10d, %r9d
	movzwl	%r8w, %r8d
	movzwl	%r9w, %r9d
	subl	%r9d, %r8d
	movzwl	%si, %esi
	subl	%esi, %r9d
	cmpw	%r9w, %r8w
	cmovgl	%r8d, %r9d
	movl	-84(%rsp), %esi
	imull	%edx, %esi
	movl	%r13d, %r8d
	imull	%ecx, %r8d
	addl	%esi, %r8d
	movl	%r11d, %esi
	imull	%eax, %esi
	addl	%r8d, %esi
	shrl	$16, %esi
	subl	%edx, %esi
	movswl	%si, %r8d
	movswl	%r9w, %r9d
	movl	%r9d, %esi
	shll	$8, %esi
	addl	%r9d, %esi
	imull	%esi, %r8d
	addl	$32896, %r8d
	shrl	$16, %r8d
	addl	%edx, %r8d
	testw	%r8w, %r8w
	jg	.LBB0_14
	xorl	%r8d, %r8d
.LBB0_14:
	movswl	%r8w, %r9d
	cmpl	$255, %r9d
	movq	-64(%rsp), %r10
	jl	.LBB0_16
	movl	$255, %r8d
.LBB0_16:
	movb	%r8b, (%r10,%r15,4)
	movl	%ebx, %r8d
	imull	%edx, %r8d
	movl	%ebp, %r9d
	imull	%ecx, %r9d
	addl	%r8d, %r9d
	movl	%r14d, %r8d
	imull	%eax, %r8d
	addl	%r9d, %r8d
	shrl	$16, %r8d
	subl	%ecx, %r8d
	movswl	%r8w, %r8d
	imull	%esi, %r8d
	addl	$32896, %r8d
	shrl	$16, %r8d
	addl	%ecx, %r8d
	testw	%r8w, %r8w
	jg	.LBB0_18
	xorl	%r8d, %r8d
.LBB0_18:
	movswl	%r8w, %r9d
	cmpl	$255, %r9d
	jl	.LBB0_20
	movl	$255, %r8d
.LBB0_20:
	movq	%r15, %r9
	movb	%r8b, 1(%r10,%r15,4)
	imull	-88(%rsp), %edx
	imull	-92(%rsp), %ecx
	addl	%edx, %ecx
	movl	%r12d, %edx
	imull	%eax, %edx
	addl	%ecx, %edx
	shrl	$16, %edx
	subl	%eax, %edx
	movswl	%dx, %ecx
	imull	%ecx, %esi
	addl	$32896, %esi
	shrl	$16, %esi
	addl	%eax, %esi
	testw	%si, %si
	jg	.LBB0_22
	xorl	%esi, %esi
.LBB0_22:
	movswl	%si, %eax
	cmpl	$255, %eax
	jl	.LBB0_24
	movl	$255, %esi
	jmp	.LBB0_24
.Lfunc_end0:
	.size	ouro_huesat4_any, .Lfunc_end0-ouro_huesat4_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
