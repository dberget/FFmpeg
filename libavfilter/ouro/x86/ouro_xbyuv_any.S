/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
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
	.byte	0
.LCPI0_1:
	.short	299
	.short	0
	.short	299
	.short	0
	.short	299
	.short	0
	.short	299
	.short	0
.LCPI0_2:
	.short	255
	.short	255
	.short	255
	.short	0
	.short	255
	.short	255
	.short	255
	.short	0
.LCPI0_3:
	.short	587
	.short	114
	.short	587
	.short	114
	.short	587
	.short	114
	.short	587
	.short	114
.LCPI0_4:
	.long	67109
	.long	67109
	.long	67109
	.long	67109
.LCPI0_5:
	.short	169
	.short	500
	.short	169
	.short	500
	.short	169
	.short	500
	.short	169
	.short	500
.LCPI0_6:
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
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_7:
	.short	500
	.short	81
	.short	500
	.short	81
	.short	500
	.short	81
	.short	500
	.short	81
	.text
	.globl	ouro_xbyuv_any
	.p2align	4
	.type	ouro_xbyuv_any,@function
ouro_xbyuv_any:
	cmpq	$32, %rsi
	jb	.LBB0_11
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	72(%rsp), %rax
	movq	56(%rsp), %rcx
	shrq	$5, %rsi
	movslq	(%rcx), %rcx
	leaq	(%rax,%rcx), %r9
	leaq	(%rcx,%rcx), %r10
	movq	%r10, -16(%rsp)
	movq	%rcx, -8(%rsp)
	leaq	(%rax,%rcx,2), %r11
	xorl	%ebx, %ebx
	pcmpeqd	%xmm0, %xmm0
	movdqa	.LCPI0_0(%rip), %xmm1
	movdqa	.LCPI0_1(%rip), %xmm2
	movdqa	.LCPI0_2(%rip), %xmm3
	movdqa	.LCPI0_3(%rip), %xmm4
	movdqa	.LCPI0_4(%rip), %xmm5
	movdqa	.LCPI0_5(%rip), %xmm6
	movdqa	.LCPI0_6(%rip), %xmm7
	movdqa	.LCPI0_7(%rip), %xmm8
	movq	%rdi, %r14
	movq	%rax, %r15
	jmp	.LBB0_2
	.p2align	4
.LBB0_12:
	movq	%rbx, %rcx
	shlq	$5, %rcx
	movups	(%r8,%rcx), %xmm9
	movups	16(%r8,%rcx), %xmm10
	movups	%xmm10, 16(%rax,%rcx)
	movups	%xmm9, (%rax,%rcx)
	movq	-8(%rsp), %r10
	addq	%rcx, %r10
	movups	(%r8,%r10), %xmm9
	movups	16(%r8,%r10), %xmm10
	movups	%xmm10, 16(%rax,%r10)
	movups	%xmm9, (%rax,%r10)
	addq	-16(%rsp), %rcx
	movdqu	(%r8,%rcx), %xmm9
	movdqu	16(%r8,%rcx), %xmm10
	movdqu	%xmm10, 16(%rax,%rcx)
	movdqu	%xmm9, (%rax,%rcx)
.LBB0_9:
	incq	%rbx
	addq	$32, %r15
	subq	$-128, %r14
	addq	$32, %r9
	addq	$32, %r11
	cmpq	%rsi, %rbx
	je	.LBB0_10
.LBB0_2:
	movq	%rbx, %r12
	shlq	$7, %r12
	movdqu	(%rdi,%r12), %xmm10
	movdqu	16(%rdi,%r12), %xmm11
	movdqu	32(%rdi,%r12), %xmm12
	movdqu	48(%rdi,%r12), %xmm13
	movdqu	(%rdx,%r12), %xmm9
	pcmpeqd	%xmm10, %xmm9
	movdqu	16(%rdx,%r12), %xmm10
	pcmpeqd	%xmm11, %xmm10
	packssdw	%xmm10, %xmm9
	movdqu	32(%rdx,%r12), %xmm10
	pcmpeqd	%xmm12, %xmm10
	movdqu	48(%rdx,%r12), %xmm11
	pcmpeqd	%xmm13, %xmm11
	packssdw	%xmm11, %xmm10
	packsswb	%xmm10, %xmm9
	movdqu	64(%rdi,%r12), %xmm10
	movdqu	80(%rdi,%r12), %xmm11
	movdqu	64(%rdx,%r12), %xmm12
	pcmpeqd	%xmm10, %xmm12
	movdqu	80(%rdx,%r12), %xmm10
	pcmpeqd	%xmm11, %xmm10
	packssdw	%xmm10, %xmm12
	pxor	%xmm0, %xmm12
	movdqu	96(%rdi,%r12), %xmm10
	movdqu	96(%rdx,%r12), %xmm11
	pcmpeqd	%xmm10, %xmm11
	packssdw	%xmm11, %xmm11
	pmovmskb	%xmm9, %ebp
	xorl	$65535, %ebp
	pxor	%xmm0, %xmm11
	packsswb	%xmm11, %xmm12
	psllw	$7, %xmm12
	pmovmskb	%xmm12, %r13d
	shll	$16, %r13d
	orl	%ebp, %r13d
	movl	%r13d, %ebp
	andl	$268435455, %ebp
	shrl	%r13d
	andl	$89478485, %r13d
	subl	%r13d, %ebp
	movl	%ebp, %r13d
	andl	$858993459, %r13d
	shrl	$2, %ebp
	andl	$858993459, %ebp
	addl	%r13d, %ebp
	movl	%ebp, %r13d
	shrl	$4, %r13d
	addl	%ebp, %r13d
	andl	$252645135, %r13d
	imull	$16843009, %r13d, %ebp
	shrl	$24, %ebp
	movdqu	112(%rdi,%r12), %xmm9
	movdqu	112(%rdx,%r12), %xmm10
	pcmpeqd	%xmm9, %xmm10
	movmskps	%xmm10, %r12d
	xorl	$15, %r12d
	movl	%r12d, %r13d
	shrb	$3, %r13b
	movl	%r12d, %r10d
	andb	$4, %r10b
	shrb	$2, %r10b
	movl	%r12d, %ecx
	andb	$2, %cl
	shrb	%cl
	addb	%r10b, %cl
	andb	$1, %r12b
	addb	%cl, %r12b
	addb	%bpl, %r12b
	orb	%r13b, %r12b
	je	.LBB0_12
	xorl	%r12d, %r12d
	.p2align	4
.LBB0_4:
	movdqu	(%r14,%r12,4), %xmm9
	movdqa	%xmm9, %xmm10
	psrld	$16, %xmm10
	pand	%xmm1, %xmm10
	pmaddwd	%xmm2, %xmm10
	pshuflw	$232, %xmm9, %xmm11
	psrld	$8, %xmm9
	pshufhw	$232, %xmm11, %xmm11
	pand	%xmm3, %xmm11
	pshufd	$232, %xmm11, %xmm11
	pshuflw	$232, %xmm9, %xmm9
	pshufhw	$232, %xmm9, %xmm9
	pand	%xmm3, %xmm9
	pshufd	$232, %xmm9, %xmm9
	punpcklwd	%xmm11, %xmm9
	pmaddwd	%xmm4, %xmm9
	paddd	%xmm10, %xmm9
	psrld	$3, %xmm9
	pshufd	$245, %xmm9, %xmm10
	pmuludq	%xmm5, %xmm9
	pshufd	$232, %xmm9, %xmm9
	pmuludq	%xmm5, %xmm10
	pshufd	$232, %xmm10, %xmm10
	punpckldq	%xmm10, %xmm9
	psrld	$23, %xmm9
	packuswb	%xmm9, %xmm9
	packuswb	%xmm9, %xmm9
	movd	%xmm9, (%r15,%r12)
	addq	$4, %r12
	cmpq	$32, %r12
	jne	.LBB0_4
	xorl	%r12d, %r12d
	.p2align	4
.LBB0_6:
	movdqu	(%r14,%r12,4), %xmm9
	movdqa	%xmm9, %xmm10
	psrld	$16, %xmm10
	pshuflw	$232, %xmm9, %xmm11
	psrld	$8, %xmm9
	pshufhw	$232, %xmm11, %xmm11
	pand	%xmm3, %xmm11
	pshufd	$232, %xmm11, %xmm11
	pshuflw	$232, %xmm9, %xmm9
	pshufhw	$232, %xmm9, %xmm9
	pand	%xmm3, %xmm9
	pshufd	$232, %xmm9, %xmm12
	pshuflw	$232, %xmm10, %xmm9
	pshufhw	$232, %xmm9, %xmm9
	pand	%xmm3, %xmm9
	pshufd	$232, %xmm9, %xmm9
	punpcklwd	%xmm12, %xmm9
	movdqa	%xmm12, %xmm10
	punpcklwd	%xmm11, %xmm10
	pmaddwd	%xmm6, %xmm10
	pmaddwd	%xmm6, %xmm9
	movdqa	%xmm10, %xmm11
	psubd	%xmm9, %xmm11
	movdqa	%xmm11, %xmm12
	psrad	$31, %xmm12
	pxor	%xmm12, %xmm11
	psubd	%xmm12, %xmm11
	psrld	$3, %xmm11
	pshufd	$245, %xmm11, %xmm12
	pmuludq	%xmm5, %xmm11
	pshufd	$232, %xmm11, %xmm11
	pmuludq	%xmm5, %xmm12
	pshufd	$232, %xmm12, %xmm12
	punpckldq	%xmm12, %xmm11
	psrld	$23, %xmm11
	pand	%xmm1, %xmm11
	packuswb	%xmm11, %xmm11
	packuswb	%xmm11, %xmm11
	pcmpgtd	%xmm10, %xmm9
	packssdw	%xmm9, %xmm9
	packsswb	%xmm9, %xmm9
	pxor	%xmm10, %xmm10
	psubb	%xmm11, %xmm10
	pand	%xmm9, %xmm10
	pandn	%xmm11, %xmm9
	por	%xmm10, %xmm9
	pxor	%xmm7, %xmm9
	movd	%xmm9, (%r9,%r12)
	addq	$4, %r12
	cmpq	$32, %r12
	jne	.LBB0_6
	xorl	%r12d, %r12d
	.p2align	4
.LBB0_8:
	movdqu	(%r14,%r12,4), %xmm9
	movdqa	%xmm9, %xmm10
	psrld	$16, %xmm10
	pshuflw	$232, %xmm9, %xmm11
	psrld	$8, %xmm9
	pshuflw	$232, %xmm10, %xmm10
	pshufhw	$232, %xmm10, %xmm10
	pand	%xmm3, %xmm10
	pshufd	$232, %xmm10, %xmm10
	pshuflw	$232, %xmm9, %xmm9
	pshufhw	$232, %xmm9, %xmm9
	pand	%xmm3, %xmm9
	pshufd	$232, %xmm9, %xmm9
	punpcklwd	%xmm9, %xmm10
	pmaddwd	%xmm8, %xmm10
	pshufhw	$232, %xmm11, %xmm11
	pand	%xmm3, %xmm11
	pshufd	$232, %xmm11, %xmm11
	punpcklwd	%xmm11, %xmm9
	pmaddwd	%xmm8, %xmm9
	movdqa	%xmm10, %xmm11
	psubd	%xmm9, %xmm11
	movdqa	%xmm11, %xmm12
	psrad	$31, %xmm12
	pxor	%xmm12, %xmm11
	psubd	%xmm12, %xmm11
	psrld	$3, %xmm11
	pshufd	$245, %xmm11, %xmm12
	pmuludq	%xmm5, %xmm11
	pshufd	$232, %xmm11, %xmm11
	pmuludq	%xmm5, %xmm12
	pshufd	$232, %xmm12, %xmm12
	punpckldq	%xmm12, %xmm11
	psrld	$23, %xmm11
	pand	%xmm1, %xmm11
	packuswb	%xmm11, %xmm11
	packuswb	%xmm11, %xmm11
	pcmpgtd	%xmm10, %xmm9
	packssdw	%xmm9, %xmm9
	packsswb	%xmm9, %xmm9
	pxor	%xmm10, %xmm10
	psubb	%xmm11, %xmm10
	pand	%xmm9, %xmm10
	pandn	%xmm11, %xmm9
	por	%xmm10, %xmm9
	pxor	%xmm7, %xmm9
	movd	%xmm9, (%r11,%r12)
	addq	$4, %r12
	cmpq	$32, %r12
	jne	.LBB0_8
	jmp	.LBB0_9
.LBB0_10:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_11:
	retq
.Lfunc_end0:
	.size	ouro_xbyuv_any, .Lfunc_end0-ouro_xbyuv_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
