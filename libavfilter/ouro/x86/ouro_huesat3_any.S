/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	0
.LCPI0_1:
	.long	32896
	.long	32896
	.long	32896
	.long	32896
.LCPI0_2:
	.byte	255
	.byte	0
	.byte	0
	.byte	255
	.byte	255
	.byte	0
	.byte	0
	.byte	255
	.byte	255
	.byte	0
	.byte	0
	.byte	255
	.byte	255
	.byte	0
	.byte	0
	.byte	255
.LCPI0_3:
	.short	65535
	.short	0
	.short	65535
	.short	0
	.short	65535
	.short	0
	.short	65535
	.short	0
.LCPI0_4:
	.long	4294967295
	.long	4294967295
	.long	4294967295
	.long	0
	.text
	.globl	ouro_huesat3_any
	.p2align	4
	.type	ouro_huesat3_any,@function
ouro_huesat3_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$904, %rsp
	movl	(%rdx), %r13d
	cmpl	$-1999999, %r13d
	movl	$-2000000, %ebp
	cmovll	%ebp, %r13d
	cmpl	$2000000, %r13d
	movl	$2000000, %eax
	cmovgel	%eax, %r13d
	movl	4(%rdx), %r11d
	cmpl	$-1999999, %r11d
	cmovll	%ebp, %r11d
	cmpl	$2000000, %r11d
	cmovgel	%eax, %r11d
	movl	8(%rdx), %ecx
	cmpl	$-1999999, %ecx
	cmovll	%ebp, %ecx
	cmpl	$2000000, %ecx
	cmovgel	%eax, %ecx
	movl	%ecx, 20(%rsp)
	movl	12(%rdx), %ecx
	cmpl	$-1999999, %ecx
	cmovll	%ebp, %ecx
	cmpl	$2000000, %ecx
	cmovgel	%eax, %ecx
	movl	%ecx, 16(%rsp)
	movl	16(%rdx), %ecx
	cmpl	$-1999999, %ecx
	cmovll	%ebp, %ecx
	cmpl	$2000000, %ecx
	cmovgel	%eax, %ecx
	movl	%ecx, 36(%rsp)
	movl	20(%rdx), %ecx
	cmpl	$-1999999, %ecx
	cmovll	%ebp, %ecx
	cmpl	$2000000, %ecx
	cmovgel	%eax, %ecx
	movl	%ecx, 32(%rsp)
	movl	24(%rdx), %ecx
	cmpl	$-1999999, %ecx
	cmovll	%ebp, %ecx
	movq	%r9, 312(%rsp)
	cmpl	$2000000, %ecx
	cmovgel	%eax, %ecx
	movl	%ecx, 44(%rsp)
	movl	28(%rdx), %ecx
	cmpl	$-1999999, %ecx
	cmovll	%ebp, %ecx
	movq	%r8, 104(%rsp)
	cmpl	$2000000, %ecx
	cmovgel	%eax, %ecx
	movl	%ecx, 40(%rsp)
	movl	32(%rdx), %ecx
	cmpl	$-1999999, %ecx
	cmovgel	%ecx, %ebp
	cmpl	$2000000, %ebp
	cmovgel	%eax, %ebp
	movabsq	$-6148914691236517205, %rcx
	movq	%rsi, %rax
	mulq	%rcx
	movq	%rdx, 72(%rsp)
	movq	960(%rsp), %r9
	movq	%rsi, (%rsp)
	cmpq	$16, %rsi
	jae	.LBB0_27
	xorl	%r14d, %r14d
.LBB0_2:
	leaq	(%r14,%r14,2), %rax
	addq	$3, %rax
	cmpq	(%rsp), %rax
	jg	.LBB0_5
	leaq	(%r9,%r14,4), %rcx
	addq	$2, %rcx
	.p2align	4
.LBB0_4:
	movzbl	-3(%rdi,%rax), %edx
	movb	%dl, -2(%rcx)
	movzbl	-2(%rdi,%rax), %edx
	movb	%dl, -1(%rcx)
	movzbl	-1(%rdi,%rax), %edx
	movb	%dl, (%rcx)
	addq	$3, %rax
	addq	$4, %rcx
	cmpq	(%rsp), %rax
	jle	.LBB0_4
.LBB0_5:
	movq	976(%rsp), %rdi
	cmpq	$3, (%rsp)
	movl	36(%rsp), %eax
	movl	32(%rsp), %r12d
	jb	.LBB0_22
	shrq	72(%rsp)
	cmpq	$26, (%rsp)
	ja	.LBB0_35
	xorl	%r15d, %r15d
	movl	20(%rsp), %ebx
	movl	16(%rsp), %r14d
	jmp	.LBB0_8
.LBB0_27:
	movq	968(%rsp), %rbx
	xorl	%eax, %eax
	movq	%rbx, %r15
	subq	$15, %r15
	cmovbq	%rax, %r15
	movq	(%rsp), %rcx
	leaq	-15(%rcx), %r12
	pxor	%xmm2, %xmm2
	movdqa	.LCPI0_0(%rip), %xmm3
	xorl	%r14d, %r14d
	.p2align	4
.LBB0_28:
	cmpq	%r12, %rax
	jae	.LBB0_30
	movdqu	(%rdi,%rax), %xmm0
.LBB0_31:
	leaq	(,%r14,4), %rax
	movdqa	%xmm0, %xmm1
	punpckhbw	%xmm2, %xmm1
	punpcklbw	%xmm2, %xmm0
	shufps	$228, %xmm0, %xmm1
	shufps	$67, %xmm1, %xmm1
	pshufhw	$249, %xmm1, %xmm1
	pshufd	$100, %xmm0, %xmm0
	pshufhw	$211, %xmm0, %xmm0
	packuswb	%xmm1, %xmm0
	pand	%xmm3, %xmm0
	cmpq	%r15, %rax
	jae	.LBB0_33
	movdqu	%xmm0, (%r9,%rax)
.LBB0_34:
	addq	$4, %r14
	leaq	(%r14,%r14,2), %rax
	leaq	(%r14,%r14,2), %rcx
	addq	$16, %rcx
	cmpq	(%rsp), %rcx
	jle	.LBB0_28
	jmp	.LBB0_2
.LBB0_30:
	movq	%rdi, 48(%rsp)
	movq	48(%rsp), %rdi
	movq	(%rsp), %rsi
	movq	%rax, %rdx
	movl	%r11d, 12(%rsp)
	callq	ouro.sixteen.i8
	movdqa	.LCPI0_0(%rip), %xmm3
	pxor	%xmm2, %xmm2
	movq	960(%rsp), %r9
	movl	12(%rsp), %r11d
	movq	48(%rsp), %rdi
	jmp	.LBB0_31
.LBB0_33:
	movl	%ebp, 24(%rsp)
	movl	%r13d, 28(%rsp)
	movq	%rdi, %r13
	movq	%r9, %rdi
	movq	%rbx, %rsi
	movq	%rax, %rdx
	movl	%r11d, %ebp
	callq	ouro.lay.sixteen.i8
	movdqa	.LCPI0_0(%rip), %xmm3
	pxor	%xmm2, %xmm2
	movq	960(%rsp), %r9
	movl	%ebp, %r11d
	movq	%r13, %rdi
	movl	28(%rsp), %r13d
	movl	24(%rsp), %ebp
	jmp	.LBB0_34
.LBB0_35:
	movd	%r13d, %xmm0
	movd	%r11d, %xmm1
	movd	20(%rsp), %xmm2
	movd	16(%rsp), %xmm3
	movd	%eax, %xmm4
	movd	%r12d, %xmm5
	movd	44(%rsp), %xmm6
	movd	40(%rsp), %xmm7
	movd	%ebp, %xmm8
	cmpq	$51, (%rsp)
	movl	%r11d, 12(%rsp)
	jae	.LBB0_37
	xorl	%r15d, %r15d
	jmp	.LBB0_40
.LBB0_37:
	movl	%ebp, 24(%rsp)
	movl	%r13d, 28(%rsp)
	movq	72(%rsp), %r15
	movl	%r15d, %ecx
	andl	$15, %ecx
	movl	$16, %edx
	cmovneq	%rcx, %rdx
	movq	%rdx, 552(%rsp)
	subq	%rdx, %r15
	movdqa	%xmm0, 704(%rsp)
	pshufd	$0, %xmm0, %xmm0
	movdqa	%xmm0, 848(%rsp)
	movdqa	%xmm1, 688(%rsp)
	pshufd	$0, %xmm1, %xmm0
	movdqa	%xmm0, 832(%rsp)
	movdqa	%xmm2, 672(%rsp)
	pshufd	$0, %xmm2, %xmm0
	movdqa	%xmm0, 816(%rsp)
	movdqa	%xmm3, 656(%rsp)
	pshufd	$0, %xmm3, %xmm0
	movdqa	%xmm0, 800(%rsp)
	movdqa	%xmm4, 640(%rsp)
	pshufd	$0, %xmm4, %xmm0
	movdqa	%xmm0, 784(%rsp)
	movdqa	%xmm5, 624(%rsp)
	pshufd	$0, %xmm5, %xmm0
	movdqa	%xmm0, 768(%rsp)
	movdqa	%xmm6, 608(%rsp)
	pshufd	$0, %xmm6, %xmm0
	movdqa	%xmm0, 752(%rsp)
	movdqa	%xmm7, 592(%rsp)
	pshufd	$0, %xmm7, %xmm0
	movdqa	%xmm0, 736(%rsp)
	movdqa	%xmm8, 576(%rsp)
	pshufd	$0, %xmm8, %xmm0
	movdqa	%xmm0, 720(%rsp)
	leaq	62(%r9), %r13
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_38:
	movzbl	-10(%r13,%r10,4), %esi
	movzbl	-2(%r13,%r10,4), %ecx
	movd	%ecx, %xmm0
	movzbl	-6(%r13,%r10,4), %edx
	movd	%edx, %xmm1
	punpcklbw	%xmm0, %xmm1
	movd	%esi, %xmm0
	movzbl	-14(%r13,%r10,4), %r11d
	movd	%r11d, %xmm2
	punpcklbw	%xmm0, %xmm2
	punpcklwd	%xmm1, %xmm2
	movzbl	-18(%r13,%r10,4), %ebp
	movd	%ebp, %xmm0
	movzbl	-22(%r13,%r10,4), %r8d
	movd	%r8d, %xmm3
	punpcklbw	%xmm0, %xmm3
	movzbl	-26(%r13,%r10,4), %r9d
	movd	%r9d, %xmm0
	movzbl	-30(%r13,%r10,4), %r14d
	movd	%r14d, %xmm1
	punpcklbw	%xmm0, %xmm1
	punpcklwd	%xmm3, %xmm1
	punpckldq	%xmm2, %xmm1
	movzbl	-34(%r13,%r10,4), %eax
	movl	%eax, 80(%rsp)
	movd	%eax, %xmm0
	movzbl	-38(%r13,%r10,4), %eax
	movl	%eax, 192(%rsp)
	movd	%eax, %xmm2
	punpcklbw	%xmm0, %xmm2
	movzbl	-42(%r13,%r10,4), %r12d
	movd	%r12d, %xmm0
	movzbl	-46(%r13,%r10,4), %eax
	movl	%eax, 176(%rsp)
	movd	%eax, %xmm3
	punpcklbw	%xmm0, %xmm3
	punpcklwd	%xmm2, %xmm3
	movzbl	-50(%r13,%r10,4), %ebx
	movd	%ebx, %xmm0
	movzbl	-54(%r13,%r10,4), %ebx
	movd	%ebx, %xmm2
	punpcklbw	%xmm0, %xmm2
	movzbl	-58(%r13,%r10,4), %ebx
	movd	%ebx, %xmm0
	movzbl	-62(%r13,%r10,4), %ebx
	movd	%ebx, %xmm4
	punpcklbw	%xmm0, %xmm4
	punpcklwd	%xmm2, %xmm4
	punpckldq	%xmm3, %xmm4
	movdqa	%xmm4, 48(%rsp)
	movdqa	%xmm4, %xmm0
	punpcklqdq	%xmm1, %xmm0
	movzbl	-9(%r13,%r10,4), %eax
	movzbl	-1(%r13,%r10,4), %edi
	movl	%edi, 128(%rsp)
	movd	%edi, %xmm5
	movzbl	-49(%r13,%r10,4), %ebx
	movd	%ebx, %xmm1
	movzbl	-53(%r13,%r10,4), %ebx
	movd	%ebx, %xmm2
	movzbl	-57(%r13,%r10,4), %ebx
	movd	%ebx, %xmm3
	movzbl	-61(%r13,%r10,4), %ebx
	movd	%ebx, %xmm14
	movzbl	-48(%r13,%r10,4), %ebx
	movd	%ebx, %xmm4
	movzbl	-52(%r13,%r10,4), %ebx
	movd	%ebx, %xmm6
	movzbl	-56(%r13,%r10,4), %ebx
	movd	%ebx, %xmm7
	movzbl	-60(%r13,%r10,4), %ebx
	movd	%ebx, %xmm13
	movzbl	-5(%r13,%r10,4), %ebx
	movd	%ebx, %xmm8
	punpcklbw	%xmm5, %xmm8
	movd	%eax, %xmm5
	movl	%eax, %edi
	shll	$8, %esi
	orl	%r11d, %esi
	movzbl	-13(%r13,%r10,4), %eax
	movl	%eax, 160(%rsp)
	movd	%eax, %xmm9
	punpcklbw	%xmm5, %xmm9
	punpcklwd	%xmm8, %xmm9
	shll	$8, %r9d
	orl	%r14d, %r9d
	movzbl	-17(%r13,%r10,4), %r11d
	movd	%r11d, %xmm5
	shll	$16, %r8d
	orl	%r9d, %r8d
	movzbl	-21(%r13,%r10,4), %r9d
	movd	%r9d, %xmm10
	punpcklbw	%xmm5, %xmm10
	shll	$24, %ebp
	orl	%r8d, %ebp
	movzbl	-25(%r13,%r10,4), %r8d
	movd	%r8d, %xmm11
	movd	%ebp, %xmm12
	pinsrw	$2, %esi, %xmm12
	movl	%ecx, %ebp
	shll	$8, %ebp
	orl	%edx, %ebp
	pinsrw	$3, %ebp, %xmm12
	movzbl	-29(%r13,%r10,4), %eax
	movl	%eax, 144(%rsp)
	movd	%eax, %xmm8
	punpcklbw	%xmm11, %xmm8
	punpcklwd	%xmm10, %xmm8
	punpckldq	%xmm9, %xmm8
	shll	$16, %edx
	orl	%esi, %edx
	movzbl	-33(%r13,%r10,4), %esi
	movd	%esi, %xmm9
	shll	$24, %ecx
	orl	%edx, %ecx
	movzbl	-37(%r13,%r10,4), %edx
	movd	%edx, %xmm10
	punpcklbw	%xmm9, %xmm10
	movd	%ecx, %xmm5
	movzbl	-41(%r13,%r10,4), %ecx
	movd	%ecx, %xmm9
	movzbl	-45(%r13,%r10,4), %eax
	movl	%eax, 112(%rsp)
	movd	%eax, %xmm11
	punpcklbw	%xmm9, %xmm11
	punpcklwd	%xmm10, %xmm11
	punpcklbw	%xmm1, %xmm2
	movdqa	%xmm14, %xmm1
	punpcklbw	%xmm3, %xmm1
	punpcklwd	%xmm2, %xmm1
	punpckldq	%xmm11, %xmm1
	movdqa	%xmm1, %xmm14
	movdqa	%xmm1, %xmm10
	punpcklqdq	%xmm8, %xmm14
	movzbl	(%r13,%r10,4), %eax
	movl	%eax, 400(%rsp)
	movd	%eax, %xmm1
	movzbl	-4(%r13,%r10,4), %eax
	movl	%eax, 384(%rsp)
	movd	%eax, %xmm2
	punpcklbw	%xmm1, %xmm2
	movzbl	-8(%r13,%r10,4), %eax
	movl	%eax, 448(%rsp)
	movd	%eax, %xmm1
	movzbl	-12(%r13,%r10,4), %eax
	movl	%eax, 320(%rsp)
	movd	%eax, %xmm3
	punpcklbw	%xmm1, %xmm3
	punpcklwd	%xmm2, %xmm3
	movzbl	-16(%r13,%r10,4), %eax
	movl	%eax, 432(%rsp)
	movd	%eax, %xmm1
	movzbl	-20(%r13,%r10,4), %r14d
	movd	%r14d, %xmm2
	punpcklbw	%xmm1, %xmm2
	movzbl	-24(%r13,%r10,4), %ebp
	movd	%ebp, %xmm1
	movzbl	-28(%r13,%r10,4), %eax
	movl	%eax, 528(%rsp)
	movd	%eax, %xmm8
	punpcklbw	%xmm1, %xmm8
	punpcklwd	%xmm2, %xmm8
	punpckldq	%xmm3, %xmm8
	movzbl	-32(%r13,%r10,4), %eax
	movl	%eax, 416(%rsp)
	movd	%eax, %xmm1
	movzbl	-36(%r13,%r10,4), %eax
	movl	%eax, 368(%rsp)
	movd	%eax, %xmm2
	punpcklbw	%xmm1, %xmm2
	movzbl	-40(%r13,%r10,4), %eax
	movl	%eax, 352(%rsp)
	movd	%eax, %xmm1
	movzbl	-44(%r13,%r10,4), %eax
	movl	%eax, 336(%rsp)
	movd	%eax, %xmm3
	punpcklbw	%xmm1, %xmm3
	punpcklwd	%xmm2, %xmm3
	punpcklbw	%xmm4, %xmm6
	movdqa	%xmm13, %xmm2
	punpcklbw	%xmm7, %xmm2
	punpcklwd	%xmm6, %xmm2
	punpckldq	%xmm3, %xmm2
	movdqa	%xmm2, %xmm1
	movdqa	%xmm2, %xmm11
	punpcklqdq	%xmm8, %xmm1
	movdqa	%xmm14, %xmm2
	pminub	%xmm1, %xmm2
	pminub	%xmm0, %xmm2
	movdqa	%xmm14, %xmm3
	pmaxub	%xmm1, %xmm3
	pmaxub	%xmm0, %xmm3
	movdqa	%xmm0, %xmm4
	pminub	%xmm14, %xmm4
	pmaxub	%xmm0, %xmm14
	pminub	%xmm1, %xmm14
	pmaxub	%xmm4, %xmm14
	movdqa	%xmm3, %xmm0
	pxor	%xmm4, %xmm4
	punpcklbw	%xmm4, %xmm0
	punpckhbw	%xmm4, %xmm3
	movdqa	%xmm14, %xmm15
	punpcklbw	%xmm4, %xmm15
	punpckhbw	%xmm4, %xmm14
	psubw	%xmm14, %xmm3
	psubw	%xmm15, %xmm0
	movdqa	%xmm2, %xmm1
	punpcklbw	%xmm4, %xmm1
	punpckhbw	%xmm4, %xmm2
	psubw	%xmm2, %xmm14
	pmaxsw	%xmm3, %xmm14
	psubw	%xmm1, %xmm15
	pmaxsw	%xmm0, %xmm15
	movdqa	48(%rsp), %xmm0
	punpcklbw	%xmm4, %xmm0
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm0, %xmm2
	punpcklwd	%xmm4, %xmm2
	movdqa	%xmm2, 256(%rsp)
	punpcklbw	%xmm4, %xmm12
	movdqa	%xmm12, %xmm6
	punpcklwd	%xmm4, %xmm6
	movdqa	%xmm6, 224(%rsp)
	punpcklbw	%xmm4, %xmm5
	punpcklwd	%xmm4, %xmm5
	movdqa	%xmm5, 208(%rsp)
	pxor	%xmm7, %xmm7
	movdqa	848(%rsp), %xmm4
	movdqa	%xmm4, %xmm0
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm1
	pshufd	$245, %xmm4, %xmm3
	pshufd	$245, %xmm2, %xmm8
	movdqa	%xmm8, 288(%rsp)
	movdqa	%xmm3, %xmm0
	pmuludq	%xmm8, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm1
	movdqa	%xmm4, %xmm0
	pmuludq	%xmm6, %xmm0
	pshufd	$232, %xmm0, %xmm2
	pshufd	$245, %xmm6, %xmm8
	movdqa	%xmm8, 272(%rsp)
	movdqa	%xmm3, %xmm0
	pmuludq	%xmm8, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	movdqa	%xmm4, %xmm0
	pmuludq	%xmm5, %xmm0
	pshufd	$232, %xmm0, %xmm9
	pshufd	$245, %xmm5, %xmm6
	movdqa	%xmm6, 240(%rsp)
	movdqa	%xmm3, %xmm0
	pmuludq	%xmm6, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm9
	shll	$8, %r12d
	addl	176(%rsp), %r12d
	movl	%r12d, %eax
	movl	192(%rsp), %r12d
	shll	$16, %r12d
	orl	%eax, %r12d
	movl	%r12d, %eax
	movl	80(%rsp), %r12d
	shll	$24, %r12d
	orl	%eax, %r12d
	movd	%r12d, %xmm5
	punpcklbw	%xmm7, %xmm5
	punpcklwd	%xmm7, %xmm5
	movdqa	%xmm5, 80(%rsp)
	movdqa	%xmm4, %xmm0
	pmuludq	%xmm5, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm5, %xmm4
	movdqa	%xmm4, 192(%rsp)
	pmuludq	%xmm4, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm0
	punpcklbw	%xmm7, %xmm10
	movdqa	%xmm10, 864(%rsp)
	movdqa	%xmm10, %xmm3
	punpcklwd	%xmm7, %xmm3
	movdqa	%xmm3, %xmm5
	movdqa	832(%rsp), %xmm4
	movdqa	%xmm4, %xmm3
	movdqa	%xmm5, 512(%rsp)
	pmuludq	%xmm5, %xmm3
	pshufd	$232, %xmm3, %xmm13
	pshufd	$245, %xmm4, %xmm6
	pshufd	$245, %xmm5, %xmm8
	movdqa	%xmm8, 176(%rsp)
	movdqa	%xmm6, %xmm3
	pmuludq	%xmm8, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm13
	paddd	%xmm1, %xmm13
	shll	$8, %edi
	addl	160(%rsp), %edi
	shll	$8, %r8d
	addl	144(%rsp), %r8d
	shll	$16, %r9d
	orl	%r8d, %r9d
	shll	$24, %r11d
	orl	%r9d, %r11d
	movd	%r11d, %xmm10
	pinsrw	$2, %edi, %xmm10
	movl	128(%rsp), %r9d
	movl	%r9d, %r8d
	shll	$8, %r8d
	orl	%ebx, %r8d
	pinsrw	$3, %r8d, %xmm10
	punpcklbw	%xmm7, %xmm10
	movdqa	%xmm10, %xmm3
	punpcklwd	%xmm7, %xmm3
	movdqa	%xmm3, 144(%rsp)
	movdqa	%xmm4, %xmm1
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm8
	pshufd	$245, %xmm3, %xmm5
	movdqa	%xmm5, 160(%rsp)
	movdqa	%xmm6, %xmm1
	pmuludq	%xmm5, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm8
	paddd	%xmm2, %xmm8
	shll	$16, %ebx
	orl	%edi, %ebx
	movl	%r9d, %r8d
	shll	$24, %r8d
	orl	%ebx, %r8d
	movd	%r8d, %xmm2
	punpcklbw	%xmm7, %xmm2
	punpcklwd	%xmm7, %xmm2
	movdqa	%xmm2, 496(%rsp)
	movdqa	%xmm4, %xmm1
	pmuludq	%xmm2, %xmm1
	pshufd	$232, %xmm1, %xmm5
	pshufd	$245, %xmm2, %xmm1
	movdqa	%xmm1, 128(%rsp)
	movdqa	%xmm6, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm5
	paddd	%xmm9, %xmm5
	shll	$8, %ecx
	addl	112(%rsp), %ecx
	shll	$16, %edx
	orl	%ecx, %edx
	shll	$24, %esi
	orl	%edx, %esi
	movd	%esi, %xmm1
	punpcklbw	%xmm7, %xmm1
	punpcklwd	%xmm7, %xmm1
	movdqa	%xmm1, 112(%rsp)
	movdqa	%xmm4, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm9
	pshufd	$245, %xmm1, %xmm1
	movdqa	%xmm1, 480(%rsp)
	pmuludq	%xmm1, %xmm6
	pshufd	$232, %xmm6, %xmm2
	punpckldq	%xmm2, %xmm9
	paddd	%xmm0, %xmm9
	punpcklbw	%xmm7, %xmm11
	movdqa	%xmm11, 880(%rsp)
	punpcklwd	%xmm7, %xmm11
	movdqa	816(%rsp), %xmm1
	movdqa	%xmm1, %xmm0
	movdqa	%xmm11, 560(%rsp)
	pmuludq	%xmm11, %xmm0
	pshufd	$232, %xmm0, %xmm4
	pshufd	$245, %xmm1, %xmm3
	pshufd	$245, %xmm11, %xmm2
	movdqa	%xmm2, 464(%rsp)
	movdqa	%xmm3, %xmm0
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm4
	movl	448(%rsp), %esi
	shll	$8, %esi
	addl	320(%rsp), %esi
	shll	$8, %ebp
	addl	528(%rsp), %ebp
	shll	$16, %r14d
	orl	%ebp, %r14d
	movl	432(%rsp), %eax
	shll	$24, %eax
	orl	%r14d, %eax
	movd	%eax, %xmm0
	pinsrw	$2, %esi, %xmm0
	movl	400(%rsp), %edx
	movl	%edx, %ecx
	shll	$8, %ecx
	movl	384(%rsp), %eax
	orl	%eax, %ecx
	pinsrw	$3, %ecx, %xmm0
	paddd	%xmm13, %xmm4
	punpcklbw	%xmm7, %xmm0
	movdqa	%xmm0, 528(%rsp)
	movdqa	%xmm0, %xmm2
	punpcklwd	%xmm7, %xmm2
	movdqa	%xmm2, 432(%rsp)
	movdqa	%xmm1, %xmm0
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm2, %xmm6
	movdqa	%xmm6, 448(%rsp)
	movdqa	%xmm3, %xmm2
	pmuludq	%xmm6, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm0
	paddd	%xmm8, %xmm0
	movl	352(%rsp), %ecx
	shll	$8, %ecx
	addl	336(%rsp), %ecx
	movl	%ecx, %edi
	movl	368(%rsp), %ecx
	shll	$16, %ecx
	orl	%edi, %ecx
	movl	%ecx, %edi
	movl	416(%rsp), %ecx
	shll	$24, %ecx
	orl	%edi, %ecx
	movd	%ecx, %xmm13
	punpcklbw	%xmm7, %xmm13
	punpcklwd	%xmm7, %xmm13
	movdqa	%xmm1, %xmm2
	pmuludq	%xmm13, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm13, %xmm7
	movdqa	%xmm7, 416(%rsp)
	movdqa	%xmm3, %xmm6
	pmuludq	%xmm7, %xmm6
	pshufd	$232, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm2
	paddd	%xmm9, %xmm2
	shll	$16, %eax
	orl	%esi, %eax
	movl	%eax, %ecx
	movl	%edx, %eax
	shll	$24, %eax
	orl	%ecx, %eax
	movd	%eax, %xmm11
	pxor	%xmm6, %xmm6
	punpcklbw	%xmm6, %xmm11
	punpcklwd	%xmm6, %xmm11
	pmuludq	%xmm11, %xmm1
	pshufd	$232, %xmm1, %xmm6
	pshufd	$245, %xmm11, %xmm1
	movdqa	%xmm1, 400(%rsp)
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm6
	paddd	%xmm5, %xmm6
	psrad	$16, %xmm4
	psrad	$16, %xmm2
	packssdw	%xmm2, %xmm4
	psrad	$16, %xmm0
	psrad	$16, %xmm6
	packssdw	%xmm6, %xmm0
	punpcklwd	%xmm15, %xmm1
	psrad	$16, %xmm1
	movdqa	%xmm1, %xmm2
	pslld	$8, %xmm2
	paddd	%xmm1, %xmm2
	movdqa	%xmm2, %xmm5
	punpckhwd	%xmm15, %xmm1
	psrad	$16, %xmm1
	movdqa	%xmm1, %xmm15
	pslld	$8, %xmm15
	paddd	%xmm1, %xmm15
	punpcklwd	%xmm14, %xmm1
	psrad	$16, %xmm1
	movdqa	%xmm1, %xmm9
	pslld	$8, %xmm9
	paddd	%xmm1, %xmm9
	punpckhwd	%xmm14, %xmm1
	psrad	$16, %xmm1
	movdqa	%xmm1, %xmm8
	pslld	$8, %xmm8
	paddd	%xmm1, %xmm8
	psubw	%xmm12, %xmm0
	punpckhwd	%xmm0, %xmm1
	psrad	$16, %xmm1
	movdqa	%xmm8, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm1, %xmm1
	pshufd	$245, %xmm8, %xmm3
	movdqa	%xmm3, 384(%rsp)
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm2
	punpcklwd	%xmm0, %xmm1
	psrad	$16, %xmm1
	movdqa	%xmm9, %xmm0
	pmuludq	%xmm1, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm1, %xmm1
	pshufd	$245, %xmm9, %xmm3
	movdqa	%xmm3, 368(%rsp)
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm0
	movdqa	48(%rsp), %xmm6
	psubw	%xmm6, %xmm4
	punpckhwd	%xmm4, %xmm3
	psrad	$16, %xmm3
	movdqa	%xmm15, %xmm1
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pshufd	$245, %xmm3, %xmm3
	pshufd	$245, %xmm15, %xmm7
	movdqa	%xmm7, 352(%rsp)
	pmuludq	%xmm7, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm1
	punpcklwd	%xmm4, %xmm3
	psrad	$16, %xmm3
	movdqa	%xmm5, 320(%rsp)
	movdqa	%xmm5, %xmm4
	pmuludq	%xmm3, %xmm4
	pshufd	$232, %xmm4, %xmm14
	pshufd	$245, %xmm3, %xmm3
	pshufd	$245, %xmm5, %xmm4
	movdqa	%xmm4, 336(%rsp)
	pmuludq	%xmm4, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm14
	movdqa	.LCPI0_1(%rip), %xmm3
	paddd	%xmm3, %xmm0
	paddd	%xmm3, %xmm2
	psrad	$16, %xmm2
	psrad	$16, %xmm0
	packssdw	%xmm2, %xmm0
	paddd	%xmm3, %xmm14
	paddd	%xmm3, %xmm1
	psrad	$16, %xmm1
	psrad	$16, %xmm14
	packssdw	%xmm1, %xmm14
	paddw	%xmm6, %xmm14
	paddw	%xmm12, %xmm0
	packuswb	%xmm0, %xmm14
	movdqa	800(%rsp), %xmm3
	movdqa	%xmm3, %xmm0
	pmuludq	256(%rsp), %xmm0
	pshufd	$232, %xmm0, %xmm4
	pshufd	$245, %xmm3, %xmm0
	movdqa	%xmm0, %xmm1
	pmuludq	288(%rsp), %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm4
	movdqa	%xmm3, %xmm1
	pmuludq	224(%rsp), %xmm1
	pshufd	$232, %xmm1, %xmm2
	movdqa	%xmm0, %xmm1
	pmuludq	272(%rsp), %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm2
	movdqa	%xmm3, %xmm1
	pmuludq	208(%rsp), %xmm1
	pshufd	$232, %xmm1, %xmm12
	movdqa	%xmm0, %xmm1
	pmuludq	240(%rsp), %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm12
	movdqa	%xmm3, %xmm1
	pmuludq	80(%rsp), %xmm1
	pshufd	$232, %xmm1, %xmm3
	pmuludq	192(%rsp), %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm3
	movdqa	784(%rsp), %xmm1
	movdqa	%xmm1, %xmm0
	pmuludq	512(%rsp), %xmm0
	pshufd	$232, %xmm0, %xmm6
	pshufd	$245, %xmm1, %xmm0
	movdqa	%xmm0, %xmm5
	pmuludq	176(%rsp), %xmm5
	pshufd	$232, %xmm5, %xmm5
	punpckldq	%xmm5, %xmm6
	paddd	%xmm4, %xmm6
	movdqa	%xmm1, %xmm4
	pmuludq	144(%rsp), %xmm4
	pshufd	$232, %xmm4, %xmm5
	movdqa	%xmm0, %xmm4
	pmuludq	160(%rsp), %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm5
	paddd	%xmm2, %xmm5
	movdqa	%xmm1, %xmm2
	pmuludq	496(%rsp), %xmm2
	pshufd	$232, %xmm2, %xmm7
	movdqa	%xmm0, %xmm4
	pmuludq	128(%rsp), %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm7
	paddd	%xmm12, %xmm7
	pmuludq	112(%rsp), %xmm1
	pshufd	$232, %xmm1, %xmm2
	pmuludq	480(%rsp), %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	paddd	%xmm3, %xmm2
	movdqa	768(%rsp), %xmm4
	movdqa	%xmm4, %xmm0
	pmuludq	560(%rsp), %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm4, %xmm3
	movdqa	%xmm3, %xmm12
	pmuludq	464(%rsp), %xmm12
	pshufd	$232, %xmm12, %xmm12
	punpckldq	%xmm12, %xmm0
	paddd	%xmm6, %xmm0
	movdqa	%xmm4, %xmm1
	pmuludq	432(%rsp), %xmm1
	pshufd	$232, %xmm1, %xmm1
	movdqa	%xmm3, %xmm12
	pmuludq	448(%rsp), %xmm12
	pshufd	$232, %xmm12, %xmm12
	punpckldq	%xmm12, %xmm1
	paddd	%xmm5, %xmm1
	movdqa	%xmm4, %xmm5
	pmuludq	%xmm13, %xmm5
	pshufd	$232, %xmm5, %xmm5
	movdqa	%xmm3, %xmm12
	pmuludq	416(%rsp), %xmm12
	pshufd	$232, %xmm12, %xmm12
	punpckldq	%xmm12, %xmm5
	paddd	%xmm2, %xmm5
	pmuludq	%xmm11, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pmuludq	400(%rsp), %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm4
	paddd	%xmm7, %xmm4
	psrad	$16, %xmm0
	psrad	$16, %xmm5
	packssdw	%xmm5, %xmm0
	psrad	$16, %xmm1
	psrad	$16, %xmm4
	packssdw	%xmm4, %xmm1
	psubw	%xmm10, %xmm1
	punpckhwd	%xmm1, %xmm3
	psrad	$16, %xmm3
	movdqa	%xmm8, %xmm2
	pmuludq	%xmm3, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm3, %xmm3
	pmuludq	384(%rsp), %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	punpcklwd	%xmm1, %xmm3
	psrad	$16, %xmm3
	movdqa	%xmm9, %xmm1
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pshufd	$245, %xmm3, %xmm3
	pmuludq	368(%rsp), %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm1
	movdqa	864(%rsp), %xmm6
	psubw	%xmm6, %xmm0
	punpckhwd	%xmm0, %xmm3
	psrad	$16, %xmm3
	movdqa	%xmm15, %xmm4
	pmuludq	%xmm3, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pshufd	$245, %xmm3, %xmm3
	pmuludq	352(%rsp), %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm4
	punpcklwd	%xmm0, %xmm0
	psrad	$16, %xmm0
	movdqa	320(%rsp), %xmm3
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm5
	pshufd	$245, %xmm0, %xmm0
	pmuludq	336(%rsp), %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm5
	movdqa	.LCPI0_1(%rip), %xmm0
	paddd	%xmm0, %xmm1
	paddd	%xmm0, %xmm2
	psrad	$16, %xmm2
	psrad	$16, %xmm1
	packssdw	%xmm2, %xmm1
	paddd	%xmm0, %xmm5
	paddd	%xmm0, %xmm4
	psrad	$16, %xmm4
	psrad	$16, %xmm5
	packssdw	%xmm4, %xmm5
	paddw	%xmm6, %xmm5
	paddw	%xmm10, %xmm1
	packuswb	%xmm1, %xmm5
	movdqa	752(%rsp), %xmm3
	movdqa	256(%rsp), %xmm0
	pmuludq	%xmm3, %xmm0
	pshufd	$232, %xmm0, %xmm2
	pshufd	$245, %xmm3, %xmm0
	movdqa	288(%rsp), %xmm1
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm2
	movdqa	224(%rsp), %xmm1
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm12
	movdqa	272(%rsp), %xmm1
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm12
	movdqa	208(%rsp), %xmm1
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm4
	movdqa	240(%rsp), %xmm1
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm4
	pmuludq	192(%rsp), %xmm0
	movdqa	80(%rsp), %xmm1
	pmuludq	%xmm3, %xmm1
	pshufd	$232, %xmm1, %xmm10
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm10
	movdqa	736(%rsp), %xmm6
	movdqa	512(%rsp), %xmm0
	pmuludq	%xmm6, %xmm0
	pshufd	$232, %xmm0, %xmm1
	pshufd	$245, %xmm6, %xmm0
	movdqa	176(%rsp), %xmm3
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm1
	paddd	%xmm2, %xmm1
	movdqa	144(%rsp), %xmm2
	pmuludq	%xmm6, %xmm2
	pshufd	$232, %xmm2, %xmm2
	movdqa	160(%rsp), %xmm3
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	paddd	%xmm12, %xmm2
	movdqa	496(%rsp), %xmm3
	pmuludq	%xmm6, %xmm3
	pshufd	$232, %xmm3, %xmm7
	movdqa	128(%rsp), %xmm3
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm7
	paddd	%xmm4, %xmm7
	pmuludq	480(%rsp), %xmm0
	movdqa	112(%rsp), %xmm3
	pmuludq	%xmm6, %xmm3
	pshufd	$232, %xmm3, %xmm4
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm4
	paddd	%xmm10, %xmm4
	movdqa	720(%rsp), %xmm6
	movdqa	560(%rsp), %xmm0
	pmuludq	%xmm6, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm6, %xmm10
	movdqa	464(%rsp), %xmm3
	pmuludq	%xmm10, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm0
	paddd	%xmm1, %xmm0
	movdqa	432(%rsp), %xmm1
	pmuludq	%xmm6, %xmm1
	pshufd	$232, %xmm1, %xmm1
	movdqa	448(%rsp), %xmm3
	pmuludq	%xmm10, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm1
	paddd	%xmm2, %xmm1
	pmuludq	%xmm6, %xmm13
	pshufd	$232, %xmm13, %xmm2
	movdqa	416(%rsp), %xmm3
	pmuludq	%xmm10, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	paddd	%xmm4, %xmm2
	pmuludq	400(%rsp), %xmm10
	pmuludq	%xmm6, %xmm11
	pshufd	$232, %xmm11, %xmm3
	pshufd	$232, %xmm10, %xmm4
	punpckldq	%xmm4, %xmm3
	paddd	%xmm7, %xmm3
	psrad	$16, %xmm0
	psrad	$16, %xmm2
	packssdw	%xmm2, %xmm0
	psrad	$16, %xmm1
	psrad	$16, %xmm3
	packssdw	%xmm3, %xmm1
	movdqa	528(%rsp), %xmm7
	psubw	%xmm7, %xmm1
	punpckhwd	%xmm1, %xmm2
	psrad	$16, %xmm2
	pmuludq	%xmm2, %xmm8
	pshufd	$245, %xmm2, %xmm3
	pmuludq	384(%rsp), %xmm3
	pshufd	$232, %xmm8, %xmm2
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm2
	punpcklwd	%xmm1, %xmm1
	psrad	$16, %xmm1
	pmuludq	%xmm1, %xmm9
	pshufd	$245, %xmm1, %xmm3
	pmuludq	368(%rsp), %xmm3
	movdqa	880(%rsp), %xmm6
	psubw	%xmm6, %xmm0
	pshufd	$232, %xmm9, %xmm1
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm1
	punpckhwd	%xmm0, %xmm3
	psrad	$16, %xmm3
	pmuludq	%xmm3, %xmm15
	pshufd	$245, %xmm3, %xmm4
	pmuludq	352(%rsp), %xmm4
	pshufd	$232, %xmm15, %xmm3
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	punpcklwd	%xmm0, %xmm0
	psrad	$16, %xmm0
	movdqa	320(%rsp), %xmm8
	pmuludq	%xmm0, %xmm8
	pshufd	$245, %xmm0, %xmm4
	pmuludq	336(%rsp), %xmm4
	pshufd	$232, %xmm8, %xmm0
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm0
	movdqa	.LCPI0_1(%rip), %xmm4
	paddd	%xmm4, %xmm1
	paddd	%xmm4, %xmm2
	psrad	$16, %xmm2
	psrad	$16, %xmm1
	packssdw	%xmm2, %xmm1
	paddd	%xmm4, %xmm0
	paddd	%xmm4, %xmm3
	psrad	$16, %xmm3
	psrad	$16, %xmm0
	packssdw	%xmm3, %xmm0
	paddw	%xmm6, %xmm0
	paddw	%xmm7, %xmm1
	packuswb	%xmm1, %xmm0
	movdqa	%xmm0, %xmm3
	punpcklbw	%xmm5, %xmm3
	movdqa	%xmm3, %xmm1
	punpcklwd	%xmm3, %xmm1
	movdqa	.LCPI0_2(%rip), %xmm6
	movdqa	%xmm6, %xmm4
	pandn	%xmm1, %xmm4
	movdqa	%xmm14, %xmm1
	pxor	%xmm7, %xmm7
	punpcklbw	%xmm7, %xmm1
	movdqa	%xmm1, %xmm2
	punpcklwd	%xmm7, %xmm2
	pand	%xmm6, %xmm2
	por	%xmm4, %xmm2
	punpckhwd	%xmm3, %xmm3
	movdqa	%xmm6, %xmm4
	pandn	%xmm3, %xmm4
	punpckhwd	%xmm7, %xmm1
	pand	%xmm6, %xmm1
	por	%xmm4, %xmm1
	punpckhbw	%xmm5, %xmm0
	movdqa	%xmm0, %xmm3
	punpcklwd	%xmm0, %xmm3
	movdqa	%xmm6, %xmm4
	pandn	%xmm3, %xmm4
	punpckhbw	%xmm7, %xmm14
	movdqa	%xmm14, %xmm3
	punpcklwd	%xmm7, %xmm3
	pand	%xmm6, %xmm3
	por	%xmm4, %xmm3
	punpckhwd	%xmm0, %xmm0
	movdqa	%xmm6, %xmm4
	pandn	%xmm0, %xmm4
	punpckhwd	%xmm7, %xmm14
	pand	%xmm6, %xmm14
	por	%xmm4, %xmm14
	movq	976(%rsp), %rcx
	movdqu	%xmm14, 48(%rcx,%r10,4)
	movdqu	%xmm3, 32(%rcx,%r10,4)
	movdqu	%xmm1, 16(%rcx,%r10,4)
	movdqu	%xmm2, (%rcx,%r10,4)
	addq	$16, %r10
	cmpq	%r10, %r15
	jne	.LBB0_38
	cmpl	$9, 552(%rsp)
	movl	28(%rsp), %r13d
	movl	24(%rsp), %ebp
	movl	12(%rsp), %r11d
	movl	20(%rsp), %ebx
	movl	16(%rsp), %r14d
	movl	36(%rsp), %eax
	movl	32(%rsp), %r12d
	movq	960(%rsp), %r9
	movdqa	704(%rsp), %xmm0
	movdqa	688(%rsp), %xmm1
	movdqa	672(%rsp), %xmm2
	movdqa	656(%rsp), %xmm3
	movdqa	640(%rsp), %xmm4
	movdqa	624(%rsp), %xmm5
	movdqa	608(%rsp), %xmm6
	movdqa	592(%rsp), %xmm7
	movdqa	576(%rsp), %xmm8
	jb	.LBB0_8
.LBB0_40:
	movl	%ebp, %r12d
	movq	%r15, %rcx
	movq	72(%rsp), %r15
	movl	%r15d, %edx
	andl	$7, %edx
	movl	$8, %esi
	cmovneq	%rdx, %rsi
	subq	%rsi, %r15
	pshufd	$0, %xmm0, %xmm0
	movdqa	%xmm0, 176(%rsp)
	pshufd	$0, %xmm1, %xmm0
	movdqa	%xmm0, 512(%rsp)
	pshufd	$0, %xmm2, %xmm0
	movdqa	%xmm0, 160(%rsp)
	pshufd	$0, %xmm3, %xmm0
	movdqa	%xmm0, 144(%rsp)
	pshufd	$0, %xmm4, %xmm0
	movdqa	%xmm0, 128(%rsp)
	pshufd	$0, %xmm5, %xmm0
	movdqa	%xmm0, 496(%rsp)
	pshufd	$0, %xmm6, %xmm0
	movdqa	%xmm0, 112(%rsp)
	pshufd	$0, %xmm7, %xmm0
	movdqa	%xmm0, 480(%rsp)
	pshufd	$0, %xmm8, %xmm0
	movdqa	%xmm0, 464(%rsp)
	.p2align	4
.LBB0_41:
	movzbl	(%r9,%rcx,4), %edx
	movzbl	4(%r9,%rcx,4), %esi
	movzbl	8(%r9,%rcx,4), %edi
	movzbl	16(%r9,%rcx,4), %r8d
	movq	960(%rsp), %r9
	movzbl	20(%r9,%rcx,4), %r9d
	shll	$8, %r9d
	orl	%r8d, %r9d
	shll	$8, %esi
	orl	%edx, %esi
	shll	$16, %edi
	orl	%esi, %edi
	movq	960(%rsp), %rdx
	movzbl	12(%rdx,%rcx,4), %edx
	shll	$24, %edx
	orl	%edi, %edx
	movd	%edx, %xmm15
	pinsrw	$2, %r9d, %xmm15
	movq	960(%rsp), %rdx
	movzbl	24(%rdx,%rcx,4), %ebx
	movzbl	28(%rdx,%rcx,4), %ebp
	movl	%ebp, %edx
	shll	$8, %edx
	orl	%ebx, %edx
	pinsrw	$3, %edx, %xmm15
	movq	960(%rsp), %rdx
	movzbl	1(%rdx,%rcx,4), %edx
	movq	960(%rsp), %rsi
	movzbl	5(%rsi,%rcx,4), %esi
	movq	960(%rsp), %rdi
	movzbl	9(%rdi,%rcx,4), %edi
	movq	960(%rsp), %r8
	movzbl	17(%r8,%rcx,4), %r10d
	movzbl	21(%r8,%rcx,4), %r8d
	shll	$8, %r8d
	orl	%r10d, %r8d
	shll	$8, %esi
	orl	%edx, %esi
	shll	$16, %edi
	orl	%esi, %edi
	movq	960(%rsp), %rdx
	movzbl	13(%rdx,%rcx,4), %edx
	shll	$24, %edx
	orl	%edi, %edx
	movd	%edx, %xmm13
	pinsrw	$2, %r8d, %xmm13
	movq	960(%rsp), %rdx
	movzbl	25(%rdx,%rcx,4), %r10d
	movzbl	29(%rdx,%rcx,4), %r11d
	movl	%r11d, %edx
	shll	$8, %edx
	orl	%r10d, %edx
	pinsrw	$3, %edx, %xmm13
	movq	960(%rsp), %rdx
	movzbl	2(%rdx,%rcx,4), %esi
	movzbl	6(%rdx,%rcx,4), %edi
	movzbl	18(%rdx,%rcx,4), %r14d
	movzbl	22(%rdx,%rcx,4), %edx
	shll	$8, %edx
	orl	%r14d, %edx
	movq	960(%rsp), %r14
	movzbl	10(%r14,%rcx,4), %r14d
	shll	$8, %edi
	orl	%esi, %edi
	shll	$16, %r14d
	orl	%edi, %r14d
	movq	960(%rsp), %rsi
	movzbl	14(%rsi,%rcx,4), %esi
	shll	$24, %esi
	orl	%r14d, %esi
	movd	%esi, %xmm12
	pinsrw	$2, %edx, %xmm12
	movq	960(%rsp), %rsi
	movzbl	26(%rsi,%rcx,4), %esi
	movq	960(%rsp), %rdi
	movzbl	30(%rdi,%rcx,4), %edi
	movl	%edi, %r14d
	shll	$8, %r14d
	orl	%esi, %r14d
	pinsrw	$3, %r14d, %xmm12
	shll	$16, %ebx
	orl	%r9d, %ebx
	movq	960(%rsp), %r9
	shll	$24, %ebp
	orl	%ebx, %ebp
	movd	%ebp, %xmm14
	shll	$16, %r10d
	orl	%r8d, %r10d
	shll	$24, %r11d
	orl	%r10d, %r11d
	movq	976(%rsp), %r8
	movd	%r11d, %xmm11
	movdqa	%xmm13, %xmm0
	pminub	%xmm12, %xmm0
	pminub	%xmm15, %xmm0
	movdqa	%xmm13, %xmm1
	pmaxub	%xmm12, %xmm1
	pmaxub	%xmm15, %xmm1
	movdqa	%xmm15, %xmm4
	pminub	%xmm13, %xmm4
	movdqa	%xmm15, %xmm2
	pmaxub	%xmm13, %xmm2
	pminub	%xmm12, %xmm2
	pmaxub	%xmm4, %xmm2
	pxor	%xmm3, %xmm3
	punpcklbw	%xmm3, %xmm1
	punpcklbw	%xmm3, %xmm2
	psubw	%xmm2, %xmm1
	punpcklbw	%xmm3, %xmm0
	psubw	%xmm0, %xmm2
	pmaxsw	%xmm1, %xmm2
	punpcklbw	%xmm3, %xmm15
	movdqa	%xmm15, %xmm8
	punpcklwd	%xmm3, %xmm8
	punpcklbw	%xmm3, %xmm14
	punpcklwd	%xmm3, %xmm14
	movdqa	176(%rsp), %xmm3
	movdqa	%xmm3, %xmm0
	pmuludq	%xmm8, %xmm0
	pshufd	$232, %xmm0, %xmm1
	pshufd	$245, %xmm3, %xmm4
	pshufd	$245, %xmm8, %xmm5
	movdqa	%xmm5, 288(%rsp)
	movdqa	%xmm4, %xmm0
	pmuludq	%xmm5, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm1
	movdqa	%xmm3, %xmm0
	pmuludq	%xmm14, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm14, %xmm3
	movdqa	%xmm3, 48(%rsp)
	pmuludq	%xmm3, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm0
	pxor	%xmm3, %xmm3
	punpcklbw	%xmm3, %xmm13
	movdqa	%xmm13, %xmm10
	punpcklwd	%xmm3, %xmm10
	punpcklbw	%xmm3, %xmm11
	punpcklwd	%xmm3, %xmm11
	movdqa	512(%rsp), %xmm3
	movdqa	%xmm3, %xmm4
	pmuludq	%xmm10, %xmm4
	pshufd	$232, %xmm4, %xmm5
	pshufd	$245, %xmm3, %xmm4
	pshufd	$245, %xmm10, %xmm6
	movdqa	%xmm6, 272(%rsp)
	movdqa	%xmm4, %xmm9
	pmuludq	%xmm6, %xmm9
	pshufd	$232, %xmm9, %xmm9
	punpckldq	%xmm9, %xmm5
	paddd	%xmm1, %xmm5
	movdqa	%xmm3, %xmm1
	pmuludq	%xmm11, %xmm1
	pshufd	$232, %xmm1, %xmm6
	pshufd	$245, %xmm11, %xmm1
	movdqa	%xmm1, 256(%rsp)
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm6
	paddd	%xmm0, %xmm6
	pxor	%xmm0, %xmm0
	punpcklbw	%xmm0, %xmm12
	movdqa	%xmm12, 192(%rsp)
	punpcklwd	%xmm0, %xmm12
	movdqa	160(%rsp), %xmm3
	movdqa	%xmm3, %xmm0
	pmuludq	%xmm12, %xmm0
	pshufd	$232, %xmm0, %xmm4
	pshufd	$245, %xmm3, %xmm1
	pshufd	$245, %xmm12, %xmm0
	movdqa	%xmm0, 240(%rsp)
	movdqa	%xmm1, %xmm9
	pmuludq	%xmm0, %xmm9
	pshufd	$232, %xmm9, %xmm9
	punpckldq	%xmm9, %xmm4
	paddd	%xmm5, %xmm4
	shll	$16, %esi
	orl	%edx, %esi
	shll	$24, %edi
	orl	%esi, %edi
	movd	%edi, %xmm7
	pxor	%xmm0, %xmm0
	punpcklbw	%xmm0, %xmm7
	punpcklwd	%xmm0, %xmm7
	pmuludq	%xmm7, %xmm3
	pshufd	$232, %xmm3, %xmm9
	pshufd	$245, %xmm7, %xmm0
	movdqa	%xmm0, 224(%rsp)
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm9
	paddd	%xmm6, %xmm9
	psrad	$16, %xmm4
	psrad	$16, %xmm9
	packssdw	%xmm9, %xmm4
	punpcklwd	%xmm2, %xmm3
	psrad	$16, %xmm3
	movdqa	%xmm3, %xmm5
	pslld	$8, %xmm5
	paddd	%xmm3, %xmm5
	punpckhwd	%xmm2, %xmm2
	psrad	$16, %xmm2
	movdqa	%xmm2, %xmm9
	pslld	$8, %xmm9
	paddd	%xmm2, %xmm9
	psubw	%xmm15, %xmm4
	punpckhwd	%xmm4, %xmm2
	psrad	$16, %xmm2
	movdqa	%xmm9, %xmm3
	pmuludq	%xmm2, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm2, %xmm0
	pshufd	$245, %xmm9, %xmm1
	movdqa	%xmm1, 208(%rsp)
	pmuludq	%xmm1, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm3
	punpcklwd	%xmm4, %xmm4
	psrad	$16, %xmm4
	movdqa	%xmm5, %xmm0
	pmuludq	%xmm4, %xmm0
	pshufd	$232, %xmm0, %xmm2
	pshufd	$245, %xmm4, %xmm4
	pshufd	$245, %xmm5, %xmm0
	movdqa	%xmm0, 80(%rsp)
	pmuludq	%xmm0, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	movdqa	.LCPI0_1(%rip), %xmm0
	paddd	%xmm0, %xmm2
	paddd	%xmm0, %xmm3
	psrad	$16, %xmm3
	psrad	$16, %xmm2
	packssdw	%xmm3, %xmm2
	paddw	%xmm15, %xmm2
	movdqa	144(%rsp), %xmm0
	movdqa	%xmm0, %xmm3
	pmuludq	%xmm8, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm0, %xmm4
	movdqa	%xmm4, %xmm15
	pmuludq	288(%rsp), %xmm15
	pshufd	$232, %xmm15, %xmm15
	punpckldq	%xmm15, %xmm3
	movdqa	%xmm0, %xmm15
	pmuludq	%xmm14, %xmm15
	pshufd	$232, %xmm15, %xmm15
	pmuludq	48(%rsp), %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm15
	movdqa	128(%rsp), %xmm6
	movdqa	%xmm6, %xmm4
	pmuludq	%xmm10, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pshufd	$245, %xmm6, %xmm1
	movdqa	%xmm1, %xmm0
	pmuludq	272(%rsp), %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm4
	paddd	%xmm3, %xmm4
	movdqa	%xmm6, %xmm0
	pmuludq	%xmm11, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	256(%rsp), %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm0
	paddd	%xmm15, %xmm0
	movdqa	496(%rsp), %xmm6
	movdqa	%xmm6, %xmm1
	pmuludq	%xmm12, %xmm1
	pshufd	$232, %xmm1, %xmm15
	pshufd	$245, %xmm6, %xmm1
	movdqa	%xmm1, %xmm3
	pmuludq	240(%rsp), %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm15
	paddd	%xmm4, %xmm15
	movdqa	%xmm6, %xmm3
	pmuludq	%xmm7, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pmuludq	224(%rsp), %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm3
	paddd	%xmm0, %xmm3
	psrad	$16, %xmm15
	psrad	$16, %xmm3
	packssdw	%xmm3, %xmm15
	psubw	%xmm13, %xmm15
	punpckhwd	%xmm15, %xmm0
	psrad	$16, %xmm0
	movdqa	%xmm9, %xmm1
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pshufd	$245, %xmm0, %xmm0
	pmuludq	208(%rsp), %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm1
	punpcklwd	%xmm15, %xmm0
	psrad	$16, %xmm0
	movdqa	%xmm5, %xmm3
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm0, %xmm0
	pmuludq	80(%rsp), %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm3
	movdqa	.LCPI0_1(%rip), %xmm15
	paddd	%xmm15, %xmm3
	paddd	%xmm15, %xmm1
	psrad	$16, %xmm1
	psrad	$16, %xmm3
	packssdw	%xmm1, %xmm3
	paddw	%xmm13, %xmm3
	packuswb	%xmm3, %xmm2
	movdqa	112(%rsp), %xmm4
	pmuludq	%xmm4, %xmm8
	pshufd	$232, %xmm8, %xmm0
	pshufd	$245, %xmm4, %xmm1
	movdqa	288(%rsp), %xmm3
	pmuludq	%xmm1, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm0
	pmuludq	48(%rsp), %xmm1
	pmuludq	%xmm4, %xmm14
	pshufd	$232, %xmm14, %xmm3
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm3
	movdqa	480(%rsp), %xmm8
	pmuludq	%xmm8, %xmm10
	pshufd	$232, %xmm10, %xmm1
	pshufd	$245, %xmm8, %xmm4
	movdqa	272(%rsp), %xmm6
	pmuludq	%xmm4, %xmm6
	pshufd	$232, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm1
	paddd	%xmm0, %xmm1
	pmuludq	256(%rsp), %xmm4
	pmuludq	%xmm8, %xmm11
	pshufd	$232, %xmm11, %xmm0
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm0
	paddd	%xmm3, %xmm0
	movdqa	464(%rsp), %xmm8
	pmuludq	%xmm8, %xmm12
	pshufd	$232, %xmm12, %xmm6
	pshufd	$245, %xmm8, %xmm3
	movdqa	240(%rsp), %xmm4
	pmuludq	%xmm3, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm6
	paddd	%xmm1, %xmm6
	pmuludq	224(%rsp), %xmm3
	pmuludq	%xmm8, %xmm7
	pshufd	$232, %xmm7, %xmm1
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm1
	paddd	%xmm0, %xmm1
	psrad	$16, %xmm6
	psrad	$16, %xmm1
	packssdw	%xmm1, %xmm6
	movdqa	192(%rsp), %xmm4
	psubw	%xmm4, %xmm6
	punpckhwd	%xmm6, %xmm0
	psrad	$16, %xmm0
	pmuludq	%xmm0, %xmm9
	pshufd	$245, %xmm0, %xmm0
	pmuludq	208(%rsp), %xmm0
	pshufd	$232, %xmm9, %xmm3
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm3
	punpcklwd	%xmm6, %xmm0
	psrad	$16, %xmm0
	pmuludq	%xmm0, %xmm5
	pshufd	$232, %xmm5, %xmm1
	pshufd	$245, %xmm0, %xmm0
	pmuludq	80(%rsp), %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm1
	paddd	%xmm15, %xmm1
	paddd	%xmm15, %xmm3
	psrad	$16, %xmm3
	psrad	$16, %xmm1
	packssdw	%xmm3, %xmm1
	paddw	%xmm4, %xmm1
	packuswb	%xmm1, %xmm1
	movdqa	%xmm2, %xmm0
	pxor	%xmm5, %xmm5
	punpckhbw	%xmm5, %xmm0
	punpcklbw	%xmm5, %xmm2
	movdqa	%xmm2, %xmm3
	punpcklwd	%xmm0, %xmm3
	pshufd	$246, %xmm3, %xmm4
	pshufd	$212, %xmm3, %xmm3
	packuswb	%xmm4, %xmm3
	punpcklbw	%xmm5, %xmm1
	movdqa	%xmm1, %xmm4
	punpcklwd	%xmm5, %xmm4
	pxor	%xmm7, %xmm7
	pshufd	$250, %xmm4, %xmm5
	pshufd	$80, %xmm4, %xmm4
	packuswb	%xmm5, %xmm4
	movdqa	.LCPI0_3(%rip), %xmm6
	movdqa	%xmm6, %xmm5
	pandn	%xmm4, %xmm5
	pand	%xmm6, %xmm3
	por	%xmm3, %xmm5
	punpckhwd	%xmm0, %xmm2
	pshufd	$246, %xmm2, %xmm0
	pshufd	$212, %xmm2, %xmm2
	packuswb	%xmm0, %xmm2
	punpckhwd	%xmm7, %xmm1
	pshufd	$250, %xmm1, %xmm0
	pshufd	$80, %xmm1, %xmm1
	packuswb	%xmm0, %xmm1
	movdqa	%xmm6, %xmm0
	pandn	%xmm1, %xmm0
	pand	%xmm6, %xmm2
	por	%xmm2, %xmm0
	movdqu	%xmm0, 16(%r8,%rcx,4)
	movdqu	%xmm5, (%r8,%rcx,4)
	addq	$8, %rcx
	cmpq	%rcx, %r15
	jne	.LBB0_41
	movl	%r12d, %ebp
	movl	12(%rsp), %r11d
	movl	20(%rsp), %ebx
	movl	16(%rsp), %r14d
	movl	36(%rsp), %eax
	movl	32(%rsp), %r12d
	jmp	.LBB0_8
	.p2align	4
.LBB0_20:
	movb	%r10b, 2(%rdi,%r15,4)
	movb	$0, 3(%rdi,%r15,4)
	incq	%r15
	cmpq	%r15, 72(%rsp)
	je	.LBB0_21
.LBB0_8:
	movzbl	1(%r9,%r15,4), %edx
	movzbl	2(%r9,%r15,4), %ecx
	cmpb	%cl, %dl
	movl	%ecx, %edi
	cmovbw	%dx, %di
	movl	%ecx, %r8d
	cmovaw	%dx, %r8w
	movzbl	(%r9,%r15,4), %esi
	cmpb	%dil, %sil
	cmovbl	%esi, %edi
	cmpb	%r8b, %sil
	cmoval	%esi, %r8d
	cmpb	%dl, %sil
	movl	%edx, %r9d
	cmovbw	%si, %r9w
	movl	%edx, %r10d
	cmovaw	%si, %r10w
	cmpb	%cl, %r10b
	cmovael	%ecx, %r10d
	cmpb	%r10b, %r9b
	cmovbel	%r10d, %r9d
	movzwl	%r8w, %r8d
	movzwl	%r9w, %r9d
	subl	%r9d, %r8d
	movzwl	%di, %edi
	subl	%edi, %r9d
	cmpw	%r9w, %r8w
	cmovgl	%r8d, %r9d
	movl	%r13d, %edi
	imull	%esi, %edi
	movl	%r11d, %r8d
	imull	%edx, %r8d
	addl	%edi, %r8d
	movl	%ebx, %edi
	imull	%ecx, %edi
	addl	%r8d, %edi
	shrl	$16, %edi
	subl	%esi, %edi
	movswl	%di, %r8d
	movswl	%r9w, %r9d
	movl	%r9d, %r10d
	shll	$8, %r10d
	addl	%r9d, %r10d
	imull	%r10d, %r8d
	addl	$32896, %r8d
	shrl	$16, %r8d
	addl	%esi, %r8d
	testw	%r8w, %r8w
	jg	.LBB0_10
	xorl	%r8d, %r8d
.LBB0_10:
	movswl	%r8w, %r9d
	cmpl	$255, %r9d
	movq	976(%rsp), %rdi
	jl	.LBB0_12
	movl	$255, %r8d
.LBB0_12:
	movb	%r8b, (%rdi,%r15,4)
	movl	%r14d, %r8d
	imull	%esi, %r8d
	movl	%eax, %r9d
	imull	%edx, %r9d
	addl	%r8d, %r9d
	movl	%r12d, %r8d
	imull	%ecx, %r8d
	addl	%r9d, %r8d
	shrl	$16, %r8d
	subl	%edx, %r8d
	movswl	%r8w, %r8d
	imull	%r10d, %r8d
	addl	$32896, %r8d
	shrl	$16, %r8d
	addl	%edx, %r8d
	testw	%r8w, %r8w
	jg	.LBB0_14
	xorl	%r8d, %r8d
.LBB0_14:
	movswl	%r8w, %r9d
	cmpl	$255, %r9d
	jl	.LBB0_16
	movl	$255, %r8d
.LBB0_16:
	movb	%r8b, 1(%rdi,%r15,4)
	imull	44(%rsp), %esi
	imull	40(%rsp), %edx
	addl	%esi, %edx
	movl	%ebp, %esi
	imull	%ecx, %esi
	addl	%edx, %esi
	shrl	$16, %esi
	subl	%ecx, %esi
	movswl	%si, %edx
	imull	%edx, %r10d
	addl	$32896, %r10d
	shrl	$16, %r10d
	addl	%ecx, %r10d
	testw	%r10w, %r10w
	movq	960(%rsp), %r9
	jg	.LBB0_18
	xorl	%r10d, %r10d
.LBB0_18:
	movswl	%r10w, %ecx
	cmpl	$255, %ecx
	jl	.LBB0_20
	movl	$255, %r10d
	jmp	.LBB0_20
.LBB0_21:
	cmpq	$16, (%rsp)
	jae	.LBB0_43
.LBB0_22:
	xorl	%r14d, %r14d
.LBB0_23:
	leaq	(%r14,%r14,2), %rax
	addq	$3, %rax
	cmpq	(%rsp), %rax
	jg	.LBB0_26
	leaq	(%rdi,%r14,4), %rcx
	addq	$2, %rcx
	movq	104(%rsp), %rsi
	.p2align	4
.LBB0_25:
	movzbl	-2(%rcx), %edx
	movb	%dl, -3(%rsi,%rax)
	movzbl	-1(%rcx), %edx
	movb	%dl, -2(%rsi,%rax)
	movzbl	(%rcx), %edx
	movb	%dl, -1(%rsi,%rax)
	addq	$3, %rax
	addq	$4, %rcx
	cmpq	(%rsp), %rax
	jle	.LBB0_25
.LBB0_26:
	addq	$904, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.LBB0_43:
	xorl	%ebx, %ebx
	movq	984(%rsp), %r13
	movq	%r13, %r15
	subq	$15, %r15
	cmovbq	%rbx, %r15
	movq	312(%rsp), %r12
	subq	$15, %r12
	cmovbq	%rbx, %r12
	pxor	%xmm3, %xmm3
	movdqa	.LCPI0_4(%rip), %xmm4
	xorl	%r14d, %r14d
	.p2align	4
.LBB0_44:
	leaq	(,%r14,4), %rdx
	cmpq	%r15, %rdx
	jae	.LBB0_46
	movdqu	(%rdi,%rdx), %xmm0
.LBB0_47:
	movdqa	%xmm0, %xmm1
	punpckhbw	%xmm3, %xmm1
	punpcklbw	%xmm3, %xmm0
	pshufd	$108, %xmm0, %xmm0
	pshufhw	$36, %xmm0, %xmm0
	pshufd	$108, %xmm0, %xmm2
	pshufhw	$233, %xmm2, %xmm2
	movsd	%xmm1, %xmm2
	shufps	$44, %xmm2, %xmm0
	pshufd	$39, %xmm1, %xmm1
	pshuflw	$232, %xmm1, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pshuflw	$57, %xmm1, %xmm1
	packuswb	%xmm1, %xmm0
	pand	%xmm4, %xmm0
	cmpq	%r12, %rbx
	jae	.LBB0_49
	movq	104(%rsp), %rax
	movdqu	%xmm0, (%rax,%rbx)
.LBB0_50:
	addq	$4, %r14
	leaq	(%r14,%r14,2), %rbx
	leaq	(%r14,%r14,2), %rax
	addq	$16, %rax
	cmpq	(%rsp), %rax
	jle	.LBB0_44
	jmp	.LBB0_23
.LBB0_46:
	movq	%r13, %rsi
	callq	ouro.sixteen.i8
	movdqa	.LCPI0_4(%rip), %xmm4
	pxor	%xmm3, %xmm3
	movq	976(%rsp), %rdi
	jmp	.LBB0_47
.LBB0_49:
	movq	104(%rsp), %rdi
	movq	312(%rsp), %rsi
	movq	%rbx, %rdx
	callq	ouro.lay.sixteen.i8
	movdqa	.LCPI0_4(%rip), %xmm4
	pxor	%xmm3, %xmm3
	movq	976(%rsp), %rdi
	jmp	.LBB0_50
.Lfunc_end0:
	.size	ouro_huesat3_any, .Lfunc_end0-ouro_huesat3_any
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI1_0:
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_1:
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_2:
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_3:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_4:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_5:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_6:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_7:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_8:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_9:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_10:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI1_11:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
.LCPI1_12:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
.LCPI1_13:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
.LCPI1_14:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.section	.text.unlikely.,"ax",@progbits
	.p2align	4
	.type	ouro.sixteen.i8,@function
ouro.sixteen.i8:
	pxor	%xmm0, %xmm0
	cmpq	%rsi, %rdx
	jae	.LBB1_2
	movzbl	(%rdi,%rdx), %eax
	movd	%eax, %xmm0
.LBB1_2:
	leaq	1(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_4
	movdqa	.LCPI1_0(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	psllw	$8, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_4:
	leaq	2(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_6
	movdqa	.LCPI1_1(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pslld	$16, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_6:
	leaq	3(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_8
	movdqa	.LCPI1_2(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pslld	$24, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_8:
	leaq	4(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_10
	movdqa	.LCPI1_3(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pshufd	$80, %xmm2, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_10:
	leaq	5(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_12
	movdqa	.LCPI1_4(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	psllq	$40, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_12:
	leaq	6(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_14
	movdqa	.LCPI1_5(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	psllq	$48, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_14:
	leaq	7(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_16
	movdqa	.LCPI1_6(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	psllq	$56, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_16:
	leaq	8(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_18
	movdqa	.LCPI1_7(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pshufd	$68, %xmm2, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_18:
	leaq	9(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_20
	movdqa	.LCPI1_8(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pslldq	$9, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_20:
	leaq	10(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_22
	movdqa	.LCPI1_9(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pslldq	$10, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_22:
	leaq	11(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_24
	movdqa	.LCPI1_10(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pslldq	$11, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_24:
	leaq	12(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_26
	movdqa	.LCPI1_11(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pshufd	$0, %xmm2, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_26:
	leaq	13(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_28
	movdqa	.LCPI1_12(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pslldq	$13, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_28:
	leaq	14(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_30
	movdqa	.LCPI1_13(%rip), %xmm1
	pand	%xmm1, %xmm0
	movzbl	(%rdi,%rax), %eax
	movd	%eax, %xmm2
	pslldq	$14, %xmm2
	pandn	%xmm2, %xmm1
	por	%xmm1, %xmm0
.LBB1_30:
	addq	$15, %rdx
	cmpq	%rsi, %rdx
	jae	.LBB1_32
	movzbl	(%rdi,%rdx), %eax
	movd	%eax, %xmm1
	pslldq	$15, %xmm1
	pand	.LCPI1_14(%rip), %xmm0
	por	%xmm1, %xmm0
.LBB1_32:
	retq
.Lfunc_end1:
	.size	ouro.sixteen.i8, .Lfunc_end1-ouro.sixteen.i8
	.p2align	4
	.type	ouro.lay.sixteen.i8,@function
ouro.lay.sixteen.i8:
	movd	%xmm0, %eax
	cmpq	%rsi, %rdx
	jae	.LBB2_2
	movb	%al, (%rdi,%rdx)
.LBB2_2:
	leaq	1(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_4
	movb	%ah, (%rdi,%rcx)
.LBB2_4:
	leaq	2(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_6
	movl	%eax, %r8d
	shrl	$16, %r8d
	movb	%r8b, (%rdi,%rcx)
.LBB2_6:
	leaq	3(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_8
	shrl	$24, %eax
	movb	%al, (%rdi,%rcx)
.LBB2_8:
	leaq	4(%rdx), %rcx
	pextrw	$2, %xmm0, %eax
	cmpq	%rsi, %rcx
	jae	.LBB2_10
	movb	%al, (%rdi,%rcx)
.LBB2_10:
	leaq	5(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_12
	movb	%ah, (%rdi,%rcx)
.LBB2_12:
	leaq	6(%rdx), %rcx
	pextrw	$3, %xmm0, %eax
	cmpq	%rsi, %rcx
	jae	.LBB2_14
	movb	%al, (%rdi,%rcx)
.LBB2_14:
	leaq	7(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_16
	movb	%ah, (%rdi,%rcx)
.LBB2_16:
	leaq	8(%rdx), %rcx
	pextrw	$4, %xmm0, %eax
	cmpq	%rsi, %rcx
	jae	.LBB2_18
	movb	%al, (%rdi,%rcx)
.LBB2_18:
	leaq	9(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_20
	movb	%ah, (%rdi,%rcx)
.LBB2_20:
	leaq	10(%rdx), %rcx
	pextrw	$5, %xmm0, %eax
	cmpq	%rsi, %rcx
	jae	.LBB2_22
	movb	%al, (%rdi,%rcx)
.LBB2_22:
	leaq	11(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_24
	movb	%ah, (%rdi,%rcx)
.LBB2_24:
	leaq	12(%rdx), %rcx
	pextrw	$6, %xmm0, %eax
	cmpq	%rsi, %rcx
	jae	.LBB2_26
	movb	%al, (%rdi,%rcx)
.LBB2_26:
	leaq	13(%rdx), %rcx
	cmpq	%rsi, %rcx
	jae	.LBB2_28
	movb	%ah, (%rdi,%rcx)
.LBB2_28:
	leaq	14(%rdx), %rcx
	pextrw	$7, %xmm0, %eax
	cmpq	%rsi, %rcx
	jae	.LBB2_30
	movb	%al, (%rdi,%rcx)
.LBB2_30:
	addq	$15, %rdx
	cmpq	%rsi, %rdx
	jae	.LBB2_32
	movb	%ah, (%rdi,%rdx)
.LBB2_32:
	retq
.Lfunc_end2:
	.size	ouro.lay.sixteen.i8, .Lfunc_end2-ouro.lay.sixteen.i8
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
