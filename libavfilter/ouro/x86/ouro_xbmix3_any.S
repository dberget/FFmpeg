/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.byte	255
	.byte	0
	.byte	255
	.byte	0
	.byte	255
	.byte	0
	.byte	255
	.byte	0
	.byte	255
	.byte	0
	.byte	255
	.byte	0
	.byte	255
	.byte	0
	.byte	255
	.byte	0
.LCPI0_1:
	.zero	16,7
.LCPI0_2:
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_3:
	.byte	7
	.byte	7
	.byte	7
	.byte	7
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
.LCPI0_4:
	.byte	28
	.byte	28
	.byte	28
	.byte	28
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
.LCPI0_5:
	.short	32768
	.short	32768
	.short	32768
	.short	32768
	.short	32768
	.short	32768
	.short	32768
	.short	32768
.LCPI0_6:
	.short	32775
	.short	32775
	.short	32775
	.short	32775
	.short	32775
	.short	32775
	.short	32775
	.short	32775
.LCPI0_7:
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
.LCPI0_8:
	.long	8947520
	.long	8947520
	.long	8947520
	.long	8947520
.LCPI0_9:
	.short	255
	.short	0
	.short	255
	.short	0
	.short	255
	.short	0
	.short	255
	.short	0
.LCPI0_10:
	.byte	15
	.byte	15
	.byte	15
	.byte	15
	.byte	15
	.byte	15
	.byte	15
	.byte	15
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_11:
	.zero	16,8
.LCPI0_12:
	.zero	16,4
.LCPI0_13:
	.long	8355711
	.long	8355711
	.long	8355711
	.long	8355711
.LCPI0_14:
	.long	15
	.long	15
	.long	15
	.long	15
.LCPI0_15:
	.long	6447360
	.long	6447360
	.long	6447360
	.long	6447360
.LCPI0_16:
	.long	7
	.long	7
	.long	7
	.long	7
.LCPI0_17:
	.long	2105344
	.long	2105344
	.long	2105344
	.long	2105344
.LCPI0_18:
	.long	401664
	.long	401664
	.long	401664
	.long	401664
.LCPI0_19:
	.zero	16,16
.LCPI0_20:
	.zero	16,20
	.text
	.globl	ouro_xbmix3_any
	.p2align	4
	.type	ouro_xbmix3_any,@function
ouro_xbmix3_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rsi, -48(%rsp)
	cmpq	$32, %rsi
	jae	.LBB0_1
.LBB0_6:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.LBB0_1:
	movq	120(%rsp), %rsi
	movq	104(%rsp), %rcx
	movq	88(%rsp), %r14
	movq	72(%rsp), %r10
	movq	56(%rsp), %r11
	shrq	$5, -48(%rsp)
	xorl	%ebx, %ebx
	movdqa	.LCPI0_0(%rip), %xmm7
	movd	.LCPI0_4(%rip), %xmm4
	movdqa	.LCPI0_5(%rip), %xmm5
	movdqa	.LCPI0_6(%rip), %xmm6
	pxor	%xmm10, %xmm10
	movdqa	.LCPI0_8(%rip), %xmm8
	movaps	.LCPI0_9(%rip), %xmm13
	xorl	%r15d, %r15d
	jmp	.LBB0_2
	.p2align	4
.LBB0_5:
	incq	%r15
	subq	$-128, %rbx
	subq	$-128, %r10
	subq	$-128, %r11
	subq	$-128, %r8
	subq	$-128, %rdx
	subq	$-128, %rdi
	addq	$64, %r14
	cmpq	-48(%rsp), %r15
	je	.LBB0_6
.LBB0_2:
	movq	%r15, %r12
	shlq	$6, %r12
	movq	88(%rsp), %rax
	movdqu	(%rax,%r12), %xmm0
	movdqu	16(%rax,%r12), %xmm2
	movdqu	32(%rax,%r12), %xmm1
	pand	%xmm7, %xmm2
	pand	%xmm7, %xmm0
	packuswb	%xmm2, %xmm0
	pand	.LCPI0_1(%rip), %xmm0
	pand	%xmm7, %xmm1
	packuswb	%xmm1, %xmm1
	pand	.LCPI0_2(%rip), %xmm1
	movq	48(%rax,%r12), %xmm2
	pand	%xmm7, %xmm2
	packuswb	%xmm2, %xmm2
	pand	.LCPI0_3(%rip), %xmm2
	movzbl	56(%rax,%r12), %r13d
	andb	$7, %r13b
	movzbl	58(%rax,%r12), %r9d
	andb	$7, %r9b
	movzbl	60(%rax,%r12), %ebp
	andb	$7, %bpl
	addb	%r9b, %bpl
	addb	%r13b, %bpl
	paddb	%xmm0, %xmm1
	pshufd	$238, %xmm0, %xmm3
	movsd	%xmm1, %xmm0
	paddb	%xmm2, %xmm1
	movss	%xmm1, %xmm0
	paddb	%xmm3, %xmm0
	pshufd	$85, %xmm0, %xmm1
	paddb	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	psrld	$16, %xmm0
	paddb	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	psrlw	$8, %xmm1
	paddb	%xmm0, %xmm1
	movd	%xmm1, %r9d
	addb	%bpl, %r9b
	movzbl	62(%rax,%r12), %ebp
	andb	$7, %bpl
	orb	%r9b, %bpl
	je	.LBB0_5
	xorl	%r12d, %r12d
	.p2align	4
.LBB0_4:
	movq	(%r14,%r12), %xmm0
	movdqa	%xmm0, %xmm11
	pand	%xmm7, %xmm11
	packuswb	%xmm11, %xmm11
	psllw	$2, %xmm11
	pand	%xmm4, %xmm11
	punpcklwd	%xmm0, %xmm0
	pxor	%xmm5, %xmm0
	pcmpgtw	%xmm6, %xmm0
	movmskps	%xmm0, %r9d
	testb	$1, %r9b
	movq	%rsi, %r13
	cmovneq	%rcx, %r13
	testb	$2, %r9b
	movq	%rsi, %rbp
	cmovneq	%rcx, %rbp
	testb	$4, %r9b
	movq	%rsi, %rax
	cmovneq	%rcx, %rax
	testb	$8, %r9b
	movq	%rsi, %r9
	cmovneq	%rcx, %r9
	addq	%rbx, %r13
	addq	%rbx, %rbp
	addq	%rbx, %rax
	addq	%rbx, %r9
	movd	12(%r9,%r12,2), %xmm0
	movd	8(%rax,%r12,2), %xmm1
	punpckldq	%xmm0, %xmm1
	movd	4(%rbp,%r12,2), %xmm0
	movd	(%r13,%r12,2), %xmm5
	punpckldq	%xmm0, %xmm5
	punpcklqdq	%xmm1, %xmm5
	movdqa	%xmm5, %xmm0
	movdqa	%xmm5, %xmm12
	pand	%xmm7, %xmm12
	movdqu	(%rdi,%r12,2), %xmm7
	movdqa	%xmm11, %xmm2
	punpcklbw	%xmm10, %xmm2
	punpcklwd	%xmm10, %xmm2
	pshuflw	$254, %xmm2, %xmm10
	movdqa	%xmm8, %xmm3
	psrld	%xmm10, %xmm3
	pshuflw	$84, %xmm2, %xmm1
	movdqa	%xmm1, -24(%rsp)
	movdqa	%xmm8, %xmm9
	psrld	%xmm1, %xmm9
	punpcklqdq	%xmm3, %xmm9
	pshufd	$238, %xmm2, %xmm2
	pshuflw	$254, %xmm2, %xmm1
	movdqa	%xmm1, -40(%rsp)
	movdqa	%xmm8, %xmm3
	psrld	%xmm1, %xmm3
	pshuflw	$84, %xmm2, %xmm1
	movdqa	%xmm8, %xmm2
	psrld	%xmm1, %xmm2
	punpckhqdq	%xmm3, %xmm2
	shufps	$204, %xmm2, %xmm9
	movaps	%xmm9, %xmm6
	andps	%xmm13, %xmm6
	packuswb	%xmm6, %xmm6
	packuswb	%xmm6, %xmm6
	punpcklbw	%xmm6, %xmm6
	pand	.LCPI0_10(%rip), %xmm6
	punpcklwd	%xmm6, %xmm6
	movdqa	%xmm6, %xmm4
	pcmpeqb	.LCPI0_11(%rip), %xmm4
	psrld	$1, %xmm0
	movdqa	.LCPI0_13(%rip), %xmm2
	pand	%xmm2, %xmm0
	movdqa	%xmm7, %xmm3
	psrld	$1, %xmm3
	pand	%xmm2, %xmm3
	paddd	%xmm0, %xmm3
	movdqa	%xmm7, %xmm2
	pand	.LCPI0_0(%rip), %xmm2
	movdqa	%xmm12, %xmm13
	psubd	%xmm2, %xmm13
	andps	.LCPI0_14(%rip), %xmm9
	movaps	%xmm9, %xmm0
	pmuludq	%xmm13, %xmm0
	pshufd	$232, %xmm0, %xmm8
	pshufd	$245, %xmm9, %xmm0
	pshufd	$245, %xmm13, %xmm13
	pmuludq	%xmm0, %xmm13
	pshufd	$232, %xmm13, %xmm13
	punpckldq	%xmm13, %xmm8
	movdqa	%xmm6, %xmm13
	pcmpeqb	.LCPI0_12(%rip), %xmm13
	por	%xmm13, %xmm4
	pand	%xmm13, %xmm3
	pandn	%xmm5, %xmm13
	pand	.LCPI0_7(%rip), %xmm5
	psrld	$3, %xmm8
	paddd	%xmm2, %xmm8
	movdqa	%xmm7, %xmm2
	pand	.LCPI0_7(%rip), %xmm2
	movdqa	%xmm5, %xmm14
	psubd	%xmm2, %xmm14
	pmuludq	%xmm14, %xmm9
	pshufd	$245, %xmm14, %xmm14
	pmuludq	%xmm0, %xmm14
	pxor	%xmm0, %xmm0
	pcmpeqb	%xmm0, %xmm6
	por	%xmm6, %xmm4
	pshufd	$232, %xmm9, %xmm0
	pshufd	$232, %xmm14, %xmm9
	pcmpeqd	%xmm14, %xmm14
	punpckldq	%xmm9, %xmm0
	movdqa	%xmm4, %xmm15
	pxor	%xmm14, %xmm15
	movdqa	.LCPI0_15(%rip), %xmm14
	pand	.LCPI0_0(%rip), %xmm8
	psrld	$3, %xmm0
	paddd	%xmm2, %xmm0
	pand	.LCPI0_7(%rip), %xmm0
	por	%xmm8, %xmm0
	por	%xmm4, %xmm15
	por	%xmm3, %xmm13
	pand	%xmm4, %xmm13
	pandn	%xmm0, %xmm4
	por	%xmm13, %xmm4
	pand	%xmm6, %xmm7
	pandn	%xmm4, %xmm6
	por	%xmm7, %xmm6
	movdqu	(%rdx,%r12,2), %xmm2
	movdqa	%xmm14, %xmm0
	movdqa	%xmm10, %xmm9
	psrld	%xmm10, %xmm0
	movdqa	%xmm14, %xmm4
	movdqa	-24(%rsp), %xmm10
	psrld	%xmm10, %xmm4
	punpcklqdq	%xmm0, %xmm4
	movdqa	%xmm14, %xmm0
	psrld	-40(%rsp), %xmm0
	movdqa	%xmm14, %xmm3
	movaps	.LCPI0_16(%rip), %xmm14
	psrld	%xmm1, %xmm3
	punpckhqdq	%xmm0, %xmm3
	shufps	$204, %xmm3, %xmm4
	andps	%xmm14, %xmm4
	movaps	%xmm4, %xmm3
	movdqa	%xmm2, %xmm7
	pand	.LCPI0_0(%rip), %xmm7
	movdqa	%xmm12, %xmm0
	psubd	%xmm7, %xmm0
	pshufd	$245, %xmm0, %xmm8
	pmuludq	%xmm4, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm4, %xmm13
	pmuludq	%xmm13, %xmm8
	pshufd	$232, %xmm8, %xmm8
	punpckldq	%xmm8, %xmm0
	movdqa	%xmm2, %xmm8
	pand	.LCPI0_7(%rip), %xmm8
	psrld	$3, %xmm0
	paddd	%xmm7, %xmm0
	movdqa	%xmm5, %xmm7
	psubd	%xmm8, %xmm7
	pmuludq	%xmm7, %xmm4
	pshufd	$245, %xmm7, %xmm7
	pmuludq	%xmm13, %xmm7
	pxor	%xmm13, %xmm13
	pcmpgtd	%xmm13, %xmm3
	pand	%xmm15, %xmm3
	pslld	$31, %xmm3
	psrad	$31, %xmm3
	pand	.LCPI0_0(%rip), %xmm0
	pshufd	$232, %xmm4, %xmm4
	pshufd	$232, %xmm7, %xmm7
	punpckldq	%xmm7, %xmm4
	psrld	$3, %xmm4
	paddd	%xmm8, %xmm4
	pand	.LCPI0_7(%rip), %xmm4
	por	%xmm0, %xmm4
	pand	%xmm3, %xmm4
	pandn	%xmm2, %xmm3
	por	%xmm4, %xmm3
	movdqa	.LCPI0_17(%rip), %xmm7
	movdqa	%xmm7, %xmm0
	movdqa	%xmm9, %xmm13
	psrld	%xmm9, %xmm0
	movdqu	(%r8,%r12,2), %xmm2
	movdqa	%xmm7, %xmm4
	psrld	%xmm10, %xmm4
	punpcklqdq	%xmm0, %xmm4
	movdqa	%xmm7, %xmm0
	movdqa	-40(%rsp), %xmm9
	psrld	%xmm9, %xmm0
	psrld	%xmm1, %xmm7
	movdqa	%xmm1, %xmm14
	punpckhqdq	%xmm0, %xmm7
	shufps	$204, %xmm7, %xmm4
	movdqa	%xmm2, %xmm0
	pand	.LCPI0_7(%rip), %xmm0
	movdqa	%xmm2, %xmm7
	pand	.LCPI0_0(%rip), %xmm7
	movdqa	%xmm12, %xmm8
	psubd	%xmm7, %xmm8
	psrld	$2, %xmm8
	paddd	%xmm7, %xmm8
	movdqa	%xmm5, %xmm7
	psubd	%xmm0, %xmm7
	psrld	$2, %xmm7
	paddd	%xmm0, %xmm7
	pslld	$30, %xmm4
	psrld	$31, %xmm4
	pand	%xmm15, %xmm4
	pslld	$31, %xmm4
	psrad	$31, %xmm4
	pand	.LCPI0_0(%rip), %xmm8
	pand	.LCPI0_7(%rip), %xmm7
	por	%xmm8, %xmm7
	pand	%xmm4, %xmm7
	pandn	%xmm2, %xmm4
	por	%xmm7, %xmm4
	movdqu	(%r11,%r12,2), %xmm2
	movdqa	.LCPI0_18(%rip), %xmm7
	movdqa	%xmm7, %xmm0
	psrld	%xmm13, %xmm0
	movdqa	%xmm7, %xmm8
	psrld	%xmm10, %xmm8
	punpcklqdq	%xmm0, %xmm8
	movdqa	%xmm7, %xmm0
	psrld	%xmm9, %xmm0
	movdqa	%xmm7, %xmm1
	psrld	%xmm14, %xmm1
	punpckhqdq	%xmm0, %xmm1
	shufps	$204, %xmm1, %xmm8
	andps	.LCPI0_16(%rip), %xmm8
	movdqa	.LCPI0_19(%rip), %xmm14
	movaps	%xmm8, %xmm1
	movdqa	%xmm2, %xmm7
	pand	.LCPI0_0(%rip), %xmm7
	movdqa	%xmm12, %xmm0
	psubd	%xmm7, %xmm0
	pshufd	$245, %xmm0, %xmm10
	pmuludq	%xmm8, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshufd	$245, %xmm8, %xmm13
	pmuludq	%xmm13, %xmm10
	pshufd	$232, %xmm10, %xmm10
	punpckldq	%xmm10, %xmm0
	movdqa	%xmm2, %xmm10
	pand	.LCPI0_7(%rip), %xmm10
	psrld	$3, %xmm0
	paddd	%xmm7, %xmm0
	movdqa	%xmm5, %xmm7
	psubd	%xmm10, %xmm7
	pmuludq	%xmm7, %xmm8
	pshufd	$245, %xmm7, %xmm7
	pmuludq	%xmm13, %xmm7
	movaps	.LCPI0_9(%rip), %xmm13
	pshufd	$232, %xmm8, %xmm8
	pshufd	$232, %xmm7, %xmm7
	punpckldq	%xmm7, %xmm8
	psrld	$3, %xmm8
	paddd	%xmm10, %xmm8
	pxor	%xmm10, %xmm10
	pand	.LCPI0_0(%rip), %xmm0
	pand	.LCPI0_7(%rip), %xmm8
	por	%xmm0, %xmm8
	pcmpgtd	%xmm10, %xmm1
	pand	%xmm15, %xmm1
	pslld	$31, %xmm1
	psrad	$31, %xmm1
	pand	%xmm1, %xmm8
	pandn	%xmm2, %xmm1
	por	%xmm8, %xmm1
	movdqa	.LCPI0_8(%rip), %xmm8
	movdqu	(%r10,%r12,2), %xmm0
	punpcklbw	%xmm11, %xmm11
	punpcklwd	%xmm11, %xmm11
	movdqa	%xmm11, %xmm2
	pcmpeqb	%xmm14, %xmm2
	pand	%xmm15, %xmm2
	movdqa	.LCPI0_20(%rip), %xmm9
	movdqa	%xmm0, %xmm7
	pand	.LCPI0_0(%rip), %xmm7
	psubd	%xmm7, %xmm12
	psrld	$2, %xmm12
	paddd	%xmm7, %xmm12
	movdqa	%xmm0, %xmm7
	pand	.LCPI0_7(%rip), %xmm7
	psubd	%xmm7, %xmm5
	psrld	$2, %xmm5
	paddd	%xmm7, %xmm5
	movdqa	.LCPI0_7(%rip), %xmm14
	movdqa	.LCPI0_0(%rip), %xmm7
	pand	%xmm7, %xmm12
	pand	%xmm14, %xmm5
	por	%xmm12, %xmm5
	pslld	$31, %xmm2
	psrad	$31, %xmm2
	pand	%xmm2, %xmm5
	pandn	%xmm0, %xmm2
	por	%xmm5, %xmm2
	movdqa	.LCPI0_5(%rip), %xmm5
	movdqu	%xmm6, (%rdi,%r12,2)
	movdqa	.LCPI0_6(%rip), %xmm6
	pcmpeqb	%xmm9, %xmm11
	movdqa	%xmm11, %xmm0
	pandn	%xmm1, %xmm0
	movdqu	%xmm3, (%rdx,%r12,2)
	pand	%xmm11, %xmm3
	por	%xmm0, %xmm3
	movdqu	%xmm3, (%r11,%r12,2)
	movdqu	%xmm4, (%r8,%r12,2)
	pand	%xmm11, %xmm4
	pandn	%xmm2, %xmm11
	por	%xmm4, %xmm11
	movd	.LCPI0_4(%rip), %xmm4
	movdqu	%xmm11, (%r10,%r12,2)
	addq	$8, %r12
	cmpq	$64, %r12
	jne	.LBB0_4
	jmp	.LBB0_5
.Lfunc_end0:
	.size	ouro_xbmix3_any, .Lfunc_end0-ouro_xbmix3_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
