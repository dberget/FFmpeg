/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.long	4290772992
	.long	4290772992
	.zero	4
	.zero	4
.LCPI0_1:
	.long	4194303
	.long	4194303
	.zero	4
	.zero	4
.LCPI0_2:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_3:
	.long	1081344
	.long	1081344
	.long	1081344
	.long	1081344
.LCPI0_4:
	.short	65520
	.short	65520
	.short	65520
	.short	65520
	.short	65520
	.short	65520
	.short	65520
	.short	65520
.LCPI0_5:
	.long	8421376
	.long	8421376
	.long	8421376
	.long	8421376
.LCPI0_6:
	.byte	128
	.byte	128
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_7:
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.text
	.globl	ouro_colormatrix420_any
	.p2align	4
	.type	ouro_colormatrix420_any,@function
ouro_colormatrix420_any:
	testq	%rsi, %rsi
	je	.LBB0_24
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	152(%rsp), %rax
	movq	136(%rsp), %r9
	movq	120(%rsp), %r10
	movq	72(%rsp), %rcx
	movq	(%rcx), %xmm1
	movdqa	.LCPI0_0(%rip), %xmm0
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm0, %xmm2
	por	%xmm1, %xmm2
	movdqa	.LCPI0_1(%rip), %xmm1
	movdqa	%xmm1, %xmm8
	pcmpgtd	%xmm2, %xmm8
	pand	%xmm8, %xmm2
	pandn	%xmm1, %xmm8
	por	%xmm2, %xmm8
	movq	8(%rcx), %xmm2
	movdqa	%xmm2, %xmm3
	pcmpgtd	%xmm0, %xmm3
	pand	%xmm3, %xmm2
	pandn	%xmm0, %xmm3
	por	%xmm2, %xmm3
	movdqa	%xmm1, %xmm9
	pcmpgtd	%xmm3, %xmm9
	pand	%xmm9, %xmm3
	pandn	%xmm1, %xmm9
	por	%xmm3, %xmm9
	movq	16(%rcx), %xmm2
	movdqa	%xmm2, %xmm3
	pcmpgtd	%xmm0, %xmm3
	pand	%xmm3, %xmm2
	pandn	%xmm0, %xmm3
	por	%xmm2, %xmm3
	movdqa	%xmm1, %xmm10
	pcmpgtd	%xmm3, %xmm10
	pand	%xmm10, %xmm3
	pandn	%xmm1, %xmm10
	por	%xmm3, %xmm10
	movabsq	$281474976710648, %rcx
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%r11d, %r11d
	jmp	.LBB0_6
.LBB0_3:
	movq	%rsi, %r11
	andq	%rcx, %r11
	pshufd	$0, %xmm8, %xmm0
	movdqa	%xmm0, -104(%rsp)
	movdqa	%xmm8, -56(%rsp)
	pshufd	$85, %xmm8, %xmm0
	movdqa	%xmm0, -24(%rsp)
	pshufd	$0, %xmm9, %xmm5
	movdqa	%xmm9, -72(%rsp)
	pshufd	$85, %xmm9, %xmm6
	pshufd	$0, %xmm10, %xmm0
	movdqa	%xmm0, -40(%rsp)
	movdqa	%xmm10, -88(%rsp)
	pshufd	$85, %xmm10, %xmm8
	xorl	%ebx, %ebx
	.p2align	4
.LBB0_4:
	movq	(%rdi,%rbx), %xmm0
	movdqa	.LCPI0_2(%rip), %xmm2
	pxor	%xmm2, %xmm0
	punpcklbw	%xmm0, %xmm0
	movq	(%rdx,%rbx), %xmm1
	pxor	%xmm2, %xmm1
	punpcklbw	%xmm1, %xmm10
	punpckhwd	%xmm0, %xmm13
	psrad	$24, %xmm13
	punpcklwd	%xmm0, %xmm15
	psrad	$24, %xmm15
	movdqa	-104(%rsp), %xmm3
	movdqa	%xmm3, %xmm0
	pmuludq	%xmm15, %xmm0
	pshufd	$232, %xmm0, %xmm1
	pshufd	$245, %xmm3, %xmm0
	pshufd	$245, %xmm15, %xmm11
	movdqa	%xmm0, %xmm2
	pmuludq	%xmm11, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm1
	movdqa	%xmm3, %xmm2
	pmuludq	%xmm13, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm13, %xmm9
	pmuludq	%xmm9, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	punpckhwd	%xmm10, %xmm14
	psrad	$24, %xmm14
	punpcklwd	%xmm10, %xmm10
	psrad	$24, %xmm10
	movdqa	-24(%rsp), %xmm7
	movdqa	%xmm7, %xmm0
	pmuludq	%xmm10, %xmm0
	pshufd	$232, %xmm0, %xmm12
	pshufd	$245, %xmm7, %xmm4
	pshufd	$245, %xmm10, %xmm0
	movdqa	%xmm4, %xmm3
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm12
	paddd	%xmm1, %xmm12
	movdqa	%xmm7, %xmm1
	pmuludq	%xmm14, %xmm1
	pshufd	$232, %xmm1, %xmm3
	pshufd	$245, %xmm14, %xmm1
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	paddd	%xmm2, %xmm3
	movdqa	.LCPI0_3(%rip), %xmm2
	paddd	%xmm2, %xmm12
	paddd	%xmm2, %xmm3
	psrad	$16, %xmm3
	psrad	$16, %xmm12
	packssdw	%xmm3, %xmm12
	paddw	.LCPI0_4(%rip), %xmm12
	movdqu	%xmm12, (%rax,%rbx,2)
	movdqa	%xmm5, %xmm2
	pmuludq	%xmm15, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm5, %xmm3
	movdqa	%xmm3, %xmm4
	pmuludq	%xmm11, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	movdqa	%xmm5, %xmm4
	pmuludq	%xmm13, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pmuludq	%xmm9, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm4
	movdqa	%xmm6, %xmm3
	pmuludq	%xmm10, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm6, %xmm7
	movdqa	%xmm7, %xmm12
	pmuludq	%xmm0, %xmm12
	pshufd	$232, %xmm12, %xmm12
	punpckldq	%xmm12, %xmm3
	paddd	%xmm2, %xmm3
	movdqa	%xmm6, %xmm2
	pmuludq	%xmm14, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm7
	pshufd	$232, %xmm7, %xmm7
	punpckldq	%xmm7, %xmm2
	paddd	%xmm4, %xmm2
	movdqa	.LCPI0_5(%rip), %xmm12
	paddd	%xmm12, %xmm3
	paddd	%xmm12, %xmm2
	psrad	$16, %xmm2
	psrad	$16, %xmm3
	packssdw	%xmm2, %xmm3
	packuswb	%xmm3, %xmm3
	movq	%xmm3, (%r10,%rbx)
	movdqa	-40(%rsp), %xmm7
	pmuludq	%xmm7, %xmm15
	pshufd	$232, %xmm15, %xmm3
	pshufd	$245, %xmm7, %xmm2
	pmuludq	%xmm2, %xmm11
	pshufd	$232, %xmm11, %xmm4
	punpckldq	%xmm4, %xmm3
	pmuludq	%xmm9, %xmm2
	pmuludq	%xmm7, %xmm13
	pshufd	$232, %xmm13, %xmm4
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm4
	pmuludq	%xmm8, %xmm10
	pshufd	$232, %xmm10, %xmm2
	pshufd	$245, %xmm8, %xmm7
	pmuludq	%xmm7, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm2
	paddd	%xmm3, %xmm2
	pmuludq	%xmm1, %xmm7
	pmuludq	%xmm8, %xmm14
	pshufd	$232, %xmm14, %xmm0
	pshufd	$232, %xmm7, %xmm1
	punpckldq	%xmm1, %xmm0
	paddd	%xmm4, %xmm0
	paddd	%xmm12, %xmm2
	paddd	%xmm12, %xmm0
	psrad	$16, %xmm0
	psrad	$16, %xmm2
	packssdw	%xmm0, %xmm2
	packuswb	%xmm2, %xmm2
	movq	%xmm2, (%r9,%rbx)
	addq	$8, %rbx
	cmpq	%rbx, %r11
	jne	.LBB0_4
	cmpq	%r11, %rsi
	movdqa	-56(%rsp), %xmm8
	movdqa	-72(%rsp), %xmm9
	movdqa	-88(%rsp), %xmm10
	jne	.LBB0_6
.LBB0_16:
	movq	104(%rsp), %rdi
	movq	88(%rsp), %r10
	movq	56(%rsp), %r9
	xorl	%edx, %edx
	cmpq	$8, %rsi
	jae	.LBB0_18
	xorl	%ecx, %ecx
	jmp	.LBB0_21
.LBB0_6:
	movdqa	.LCPI0_6(%rip), %xmm0
	pshufd	$245, %xmm8, %xmm1
	pshufd	$245, %xmm9, %xmm3
	pshufd	$245, %xmm10, %xmm4
	jmp	.LBB0_7
	.p2align	4
.LBB0_15:
	movb	%bl, (%r9,%r11)
	incq	%r11
	cmpq	%r11, %rsi
	je	.LBB0_16
.LBB0_7:
	movzbl	(%rdi,%r11), %ebx
	movzbl	(%rdx,%r11), %ebp
	shll	$8, %ebp
	orl	%ebx, %ebp
	movd	%ebp, %xmm2
	pxor	%xmm0, %xmm2
	punpcklbw	%xmm2, %xmm2
	punpcklwd	%xmm2, %xmm5
	psrad	$24, %xmm5
	pshufd	$245, %xmm5, %xmm6
	movdqa	%xmm1, %xmm2
	pmuludq	%xmm6, %xmm2
	movdqa	%xmm8, %xmm7
	pmuludq	%xmm5, %xmm7
	movd	%xmm7, %ebx
	movd	%xmm2, %r14d
	addl	%r14d, %ebx
	addl	$1081344, %ebx
	shrl	$16, %ebx
	addl	$-16, %ebx
	movw	%bx, (%rax,%r11,2)
	movdqa	%xmm3, %xmm2
	pmuludq	%xmm6, %xmm2
	movdqa	%xmm9, %xmm7
	pmuludq	%xmm5, %xmm7
	movd	%xmm7, %ebx
	movd	%xmm2, %r14d
	addl	%r14d, %ebx
	addl	$8421376, %ebx
	shrl	$16, %ebx
	testw	%bx, %bx
	jg	.LBB0_9
	xorl	%ebx, %ebx
.LBB0_9:
	movswl	%bx, %ebp
	cmpl	$255, %ebp
	jl	.LBB0_11
	movl	$255, %ebx
.LBB0_11:
	movb	%bl, (%r10,%r11)
	pmuludq	%xmm4, %xmm6
	pmuludq	%xmm10, %xmm5
	movd	%xmm5, %ebx
	movd	%xmm6, %r14d
	addl	%r14d, %ebx
	addl	$8421376, %ebx
	shrl	$16, %ebx
	testw	%bx, %bx
	jle	.LBB0_12
	movswl	%bx, %ebp
	cmpl	$255, %ebp
	jl	.LBB0_15
	jmp	.LBB0_14
	.p2align	4
.LBB0_12:
	xorl	%ebx, %ebx
	movswl	%bx, %ebp
	cmpl	$255, %ebp
	jl	.LBB0_15
.LBB0_14:
	movl	$255, %ebx
	jmp	.LBB0_15
.LBB0_18:
	andq	%rsi, %rcx
	movq	%rcx, -104(%rsp)
	leaq	(%rsi,%rsi), %rbx
	movabsq	$562949953421296, %r11
	andq	%rbx, %r11
	xorl	%ebx, %ebx
	pxor	%xmm0, %xmm0
	movdqa	.LCPI0_7(%rip), %xmm1
	.p2align	4
.LBB0_19:
	movdqu	(%rax,%rbx), %xmm3
	movzbl	(%r8,%rbx), %r14d
	movzbl	2(%r8,%rbx), %r15d
	movzbl	4(%r8,%rbx), %r12d
	movzbl	8(%r8,%rbx), %r13d
	movzbl	10(%r8,%rbx), %ecx
	movzbl	12(%r8,%rbx), %ebp
	shll	$8, %r15d
	orl	%r14d, %r15d
	shll	$16, %r12d
	orl	%r15d, %r12d
	movzbl	6(%r8,%rbx), %r14d
	shll	$24, %r14d
	orl	%r12d, %r14d
	movd	%r14d, %xmm5
	punpcklbw	%xmm0, %xmm5
	punpcklwd	%xmm0, %xmm5
	shll	$8, %ecx
	orl	%r13d, %ecx
	shll	$16, %ebp
	orl	%ecx, %ebp
	movzbl	14(%r8,%rbx), %ecx
	shll	$24, %ecx
	orl	%ebp, %ecx
	movd	%ecx, %xmm6
	punpcklbw	%xmm0, %xmm6
	punpcklwd	%xmm0, %xmm6
	punpcklwd	%xmm3, %xmm2
	psrad	$16, %xmm2
	punpckhwd	%xmm3, %xmm3
	psrad	$16, %xmm3
	paddd	%xmm3, %xmm6
	paddd	%xmm2, %xmm5
	movdqa	%xmm5, %xmm4
	pcmpgtd	%xmm0, %xmm4
	pand	%xmm5, %xmm4
	movdqa	%xmm6, %xmm5
	pcmpgtd	%xmm0, %xmm5
	pand	%xmm6, %xmm5
	pslld	$16, %xmm5
	psrad	$16, %xmm5
	pslld	$16, %xmm4
	psrad	$16, %xmm4
	packssdw	%xmm5, %xmm4
	movdqa	%xmm4, %xmm5
	psubusw	%xmm1, %xmm5
	psubw	%xmm5, %xmm4
	movzbl	1(%r8,%rbx), %ecx
	movzbl	3(%r8,%rbx), %r14d
	movzbl	5(%r8,%rbx), %r15d
	movzbl	9(%r8,%rbx), %r12d
	movzbl	11(%r8,%rbx), %r13d
	movzbl	13(%r8,%rbx), %ebp
	shll	$8, %r14d
	orl	%ecx, %r14d
	shll	$16, %r15d
	orl	%r14d, %r15d
	movzbl	7(%r8,%rbx), %ecx
	shll	$24, %ecx
	orl	%r15d, %ecx
	movd	%ecx, %xmm5
	punpcklbw	%xmm0, %xmm5
	punpcklwd	%xmm0, %xmm5
	shll	$8, %r13d
	orl	%r12d, %r13d
	shll	$16, %ebp
	orl	%r13d, %ebp
	movzbl	15(%r8,%rbx), %ecx
	shll	$24, %ecx
	orl	%ebp, %ecx
	movd	%ecx, %xmm6
	punpcklbw	%xmm0, %xmm6
	punpcklwd	%xmm0, %xmm6
	paddd	%xmm3, %xmm6
	paddd	%xmm2, %xmm5
	movdqa	%xmm5, %xmm7
	pcmpgtd	%xmm0, %xmm7
	pand	%xmm5, %xmm7
	movdqa	%xmm6, %xmm5
	pcmpgtd	%xmm0, %xmm5
	pand	%xmm6, %xmm5
	pslld	$16, %xmm5
	psrad	$16, %xmm5
	pslld	$16, %xmm7
	psrad	$16, %xmm7
	packssdw	%xmm5, %xmm7
	movdqa	%xmm7, %xmm5
	psubusw	%xmm1, %xmm5
	psubw	%xmm5, %xmm7
	movdqa	%xmm4, %xmm5
	punpckhwd	%xmm7, %xmm5
	punpcklwd	%xmm7, %xmm4
	packuswb	%xmm5, %xmm4
	movdqu	%xmm4, (%r10,%rbx)
	movzbl	(%r9,%rbx), %ecx
	movzbl	2(%r9,%rbx), %r14d
	movzbl	4(%r9,%rbx), %r15d
	movzbl	8(%r9,%rbx), %r12d
	movzbl	10(%r9,%rbx), %r13d
	movzbl	12(%r9,%rbx), %ebp
	shll	$8, %r14d
	orl	%ecx, %r14d
	shll	$16, %r15d
	orl	%r14d, %r15d
	movzbl	6(%r9,%rbx), %ecx
	shll	$24, %ecx
	orl	%r15d, %ecx
	movd	%ecx, %xmm5
	punpcklbw	%xmm0, %xmm5
	punpcklwd	%xmm0, %xmm5
	shll	$8, %r13d
	orl	%r12d, %r13d
	shll	$16, %ebp
	orl	%r13d, %ebp
	movzbl	14(%r9,%rbx), %ecx
	shll	$24, %ecx
	orl	%ebp, %ecx
	movd	%ecx, %xmm6
	punpcklbw	%xmm0, %xmm6
	punpcklwd	%xmm0, %xmm6
	paddd	%xmm3, %xmm6
	paddd	%xmm2, %xmm5
	movdqa	%xmm5, %xmm4
	pcmpgtd	%xmm0, %xmm4
	pand	%xmm5, %xmm4
	movdqa	%xmm6, %xmm5
	pcmpgtd	%xmm0, %xmm5
	pand	%xmm6, %xmm5
	pslld	$16, %xmm5
	psrad	$16, %xmm5
	pslld	$16, %xmm4
	psrad	$16, %xmm4
	packssdw	%xmm5, %xmm4
	movdqa	%xmm4, %xmm5
	psubusw	%xmm1, %xmm5
	psubw	%xmm5, %xmm4
	movzbl	1(%r9,%rbx), %ecx
	movzbl	3(%r9,%rbx), %r14d
	movzbl	5(%r9,%rbx), %r15d
	movzbl	9(%r9,%rbx), %r12d
	movzbl	11(%r9,%rbx), %r13d
	movzbl	13(%r9,%rbx), %ebp
	shll	$8, %r14d
	orl	%ecx, %r14d
	shll	$16, %r15d
	orl	%r14d, %r15d
	movzbl	7(%r9,%rbx), %ecx
	shll	$24, %ecx
	orl	%r15d, %ecx
	movd	%ecx, %xmm5
	punpcklbw	%xmm0, %xmm5
	punpcklwd	%xmm0, %xmm5
	shll	$8, %r13d
	orl	%r12d, %r13d
	shll	$16, %ebp
	orl	%r13d, %ebp
	movzbl	15(%r9,%rbx), %ecx
	shll	$24, %ecx
	orl	%ebp, %ecx
	movd	%ecx, %xmm6
	punpcklbw	%xmm0, %xmm6
	punpcklwd	%xmm0, %xmm6
	paddd	%xmm3, %xmm6
	paddd	%xmm2, %xmm5
	movdqa	%xmm5, %xmm2
	pcmpgtd	%xmm0, %xmm2
	pand	%xmm5, %xmm2
	movdqa	%xmm6, %xmm3
	pcmpgtd	%xmm0, %xmm3
	pand	%xmm6, %xmm3
	pslld	$16, %xmm3
	psrad	$16, %xmm3
	pslld	$16, %xmm2
	psrad	$16, %xmm2
	packssdw	%xmm3, %xmm2
	movdqa	%xmm2, %xmm3
	psubusw	%xmm1, %xmm3
	psubw	%xmm3, %xmm2
	movdqa	%xmm4, %xmm3
	punpckhwd	%xmm2, %xmm3
	punpcklwd	%xmm2, %xmm4
	packuswb	%xmm3, %xmm4
	movdqu	%xmm4, (%rdi,%rbx)
	addq	$16, %rbx
	cmpq	%rbx, %r11
	jne	.LBB0_19
	movq	-104(%rsp), %rcx
	cmpq	%rcx, %rsi
	je	.LBB0_23
.LBB0_21:
	subq	%rcx, %rsi
	leaq	(%rax,%rcx,2), %rax
	leaq	(%r10,%rcx,2), %r10
	incq	%r10
	leaq	1(%r8,%rcx,2), %r8
	leaq	(%rdi,%rcx,2), %rdi
	incq	%rdi
	leaq	(%r9,%rcx,2), %rcx
	incq	%rcx
	movl	$255, %r9d
	xorl	%r11d, %r11d
	.p2align	4
.LBB0_22:
	movswl	(%rax,%r11,2), %ebx
	movzbl	-1(%r8,%r11,2), %ebp
	addl	%ebx, %ebp
	testl	%ebp, %ebp
	cmovlel	%edx, %ebp
	cmpl	$255, %ebp
	cmovael	%r9d, %ebp
	movb	%bpl, -1(%r10,%r11,2)
	movzbl	(%r8,%r11,2), %ebp
	addl	%ebx, %ebp
	testl	%ebp, %ebp
	cmovlel	%edx, %ebp
	cmpl	$255, %ebp
	cmovael	%r9d, %ebp
	movzbl	-1(%rcx,%r11,2), %r14d
	addl	%ebx, %r14d
	testl	%r14d, %r14d
	cmovlel	%edx, %r14d
	cmpl	$255, %r14d
	cmovael	%r9d, %r14d
	movzbl	(%rcx,%r11,2), %r15d
	addl	%ebx, %r15d
	testl	%r15d, %r15d
	cmovlel	%edx, %r15d
	movb	%bpl, (%r10,%r11,2)
	cmpl	$255, %r15d
	cmovael	%r9d, %r15d
	movb	%r14b, -1(%rdi,%r11,2)
	movb	%r15b, (%rdi,%r11,2)
	incq	%r11
	cmpq	%r11, %rsi
	jne	.LBB0_22
.LBB0_23:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_24:
	retq
.Lfunc_end0:
	.size	ouro_colormatrix420_any, .Lfunc_end0-ouro_colormatrix420_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
