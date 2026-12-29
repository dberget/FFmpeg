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
	.long	7758912
	.long	7758912
	.long	7758912
	.long	7758912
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
	.zero	16,4
.LCPI0_11:
	.long	8355711
	.long	8355711
	.long	8355711
	.long	8355711
.LCPI0_12:
	.long	7
	.long	7
	.long	7
	.long	7
.LCPI0_13:
	.long	2105344
	.long	2105344
	.long	2105344
	.long	2105344
.LCPI0_14:
	.zero	16,16
.LCPI0_15:
	.zero	16,20
	.text
	.globl	ouro_xbmix2_any
	.p2align	4
	.type	ouro_xbmix2_any,@function
ouro_xbmix2_any:
	cmpq	$32, %rsi
	jb	.LBB0_7
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	88(%rsp), %rax
	movq	72(%rsp), %rcx
	movq	56(%rsp), %r9
	shrq	$5, %rsi
	xorl	%r10d, %r10d
	movdqa	.LCPI0_0(%rip), %xmm0
	movdqa	.LCPI0_2(%rip), %xmm12
	movd	.LCPI0_4(%rip), %xmm5
	movdqa	.LCPI0_5(%rip), %xmm6
	movdqa	.LCPI0_6(%rip), %xmm7
	movdqa	.LCPI0_7(%rip), %xmm8
	pxor	%xmm10, %xmm10
	movdqa	.LCPI0_8(%rip), %xmm13
	movq	%r9, %r11
	xorl	%ebx, %ebx
	jmp	.LBB0_2
	.p2align	4
.LBB0_5:
	incq	%rbx
	subq	$-128, %r10
	subq	$-128, %r8
	subq	$-128, %rdx
	subq	$-128, %rdi
	addq	$64, %r11
	cmpq	%rsi, %rbx
	je	.LBB0_6
.LBB0_2:
	movq	%rbx, %r14
	shlq	$6, %r14
	movdqu	(%r9,%r14), %xmm1
	movdqu	16(%r9,%r14), %xmm3
	movdqu	32(%r9,%r14), %xmm2
	pand	%xmm0, %xmm3
	pand	%xmm0, %xmm1
	packuswb	%xmm3, %xmm1
	pand	.LCPI0_1(%rip), %xmm1
	pand	%xmm0, %xmm2
	packuswb	%xmm2, %xmm2
	pand	%xmm12, %xmm2
	movq	48(%r9,%r14), %xmm3
	pand	%xmm0, %xmm3
	packuswb	%xmm3, %xmm3
	pand	.LCPI0_3(%rip), %xmm3
	movzbl	56(%r9,%r14), %r15d
	andb	$7, %r15b
	movzbl	58(%r9,%r14), %r12d
	andb	$7, %r12b
	movzbl	60(%r9,%r14), %ebp
	andb	$7, %bpl
	addb	%r12b, %bpl
	addb	%r15b, %bpl
	paddb	%xmm1, %xmm2
	pshufd	$238, %xmm1, %xmm4
	movsd	%xmm2, %xmm1
	paddb	%xmm3, %xmm2
	movss	%xmm2, %xmm1
	paddb	%xmm4, %xmm1
	pshufd	$85, %xmm1, %xmm2
	paddb	%xmm1, %xmm2
	movdqa	%xmm2, %xmm1
	psrld	$16, %xmm1
	paddb	%xmm2, %xmm1
	movdqa	%xmm1, %xmm2
	psrlw	$8, %xmm2
	paddb	%xmm1, %xmm2
	movd	%xmm2, %r15d
	addb	%bpl, %r15b
	movzbl	62(%r9,%r14), %ebp
	andb	$7, %bpl
	orb	%r15b, %bpl
	je	.LBB0_5
	xorl	%r14d, %r14d
	.p2align	4
.LBB0_4:
	movq	(%r11,%r14), %xmm1
	movdqa	%xmm1, %xmm3
	pand	%xmm0, %xmm3
	packuswb	%xmm3, %xmm3
	psllw	$2, %xmm3
	pand	%xmm5, %xmm3
	punpcklwd	%xmm1, %xmm1
	pxor	%xmm6, %xmm1
	pcmpgtw	%xmm7, %xmm1
	movmskps	%xmm1, %ebp
	testb	$1, %bpl
	movq	%rax, %r15
	cmovneq	%rcx, %r15
	testb	$2, %bpl
	movq	%rax, %r12
	cmovneq	%rcx, %r12
	testb	$4, %bpl
	movq	%rax, %r13
	cmovneq	%rcx, %r13
	testb	$8, %bpl
	movq	%rax, %rbp
	cmovneq	%rcx, %rbp
	addq	%r10, %r15
	addq	%r10, %r12
	addq	%r10, %r13
	addq	%r10, %rbp
	movd	12(%rbp,%r14,2), %xmm1
	movd	8(%r13,%r14,2), %xmm2
	punpckldq	%xmm1, %xmm2
	movd	4(%r12,%r14,2), %xmm1
	movd	(%r15,%r14,2), %xmm5
	punpckldq	%xmm1, %xmm5
	punpcklqdq	%xmm2, %xmm5
	movdqa	%xmm5, %xmm14
	pand	%xmm0, %xmm14
	movdqa	%xmm5, %xmm4
	pand	%xmm8, %xmm4
	movdqu	(%rdi,%r14,2), %xmm9
	movdqa	%xmm3, %xmm2
	punpcklbw	%xmm10, %xmm2
	punpcklwd	%xmm10, %xmm2
	pshuflw	$254, %xmm2, %xmm1
	movdqa	%xmm1, -24(%rsp)
	movdqa	%xmm13, %xmm11
	psrld	%xmm1, %xmm11
	pshuflw	$84, %xmm2, %xmm6
	movdqa	%xmm6, -40(%rsp)
	movdqa	%xmm13, %xmm1
	psrld	%xmm6, %xmm1
	punpcklqdq	%xmm11, %xmm1
	pshufd	$238, %xmm2, %xmm2
	pshuflw	$254, %xmm2, %xmm11
	movdqa	%xmm13, %xmm15
	psrld	%xmm11, %xmm15
	pshuflw	$84, %xmm2, %xmm6
	movdqa	%xmm6, -56(%rsp)
	movdqa	%xmm13, %xmm2
	psrld	%xmm6, %xmm2
	punpckhqdq	%xmm15, %xmm2
	shufps	$204, %xmm2, %xmm1
	movaps	%xmm1, %xmm2
	psrld	$1, %xmm5
	movdqa	.LCPI0_11(%rip), %xmm6
	pand	%xmm6, %xmm5
	movdqa	%xmm9, %xmm15
	psrld	$1, %xmm15
	pand	%xmm6, %xmm15
	paddd	%xmm5, %xmm15
	movdqa	%xmm12, %xmm6
	movdqa	%xmm9, %xmm12
	pand	%xmm0, %xmm12
	movdqa	%xmm8, %xmm10
	movdqa	%xmm14, %xmm8
	psubd	%xmm12, %xmm8
	andps	.LCPI0_12(%rip), %xmm1
	movaps	%xmm1, %xmm5
	pmuludq	%xmm8, %xmm5
	pshufd	$232, %xmm5, %xmm5
	pshufd	$245, %xmm1, %xmm7
	pshufd	$245, %xmm8, %xmm8
	pmuludq	%xmm7, %xmm8
	pshufd	$232, %xmm8, %xmm8
	punpckldq	%xmm8, %xmm5
	movdqa	%xmm9, %xmm8
	pand	%xmm10, %xmm8
	psrld	$3, %xmm5
	paddd	%xmm12, %xmm5
	movdqa	%xmm4, %xmm12
	psubd	%xmm8, %xmm12
	pmuludq	%xmm12, %xmm1
	pshufd	$245, %xmm12, %xmm12
	pmuludq	%xmm7, %xmm12
	pshufd	$232, %xmm1, %xmm7
	pshufd	$232, %xmm12, %xmm1
	movdqa	%xmm6, %xmm12
	punpckldq	%xmm1, %xmm7
	psrld	$3, %xmm7
	paddd	%xmm8, %xmm7
	andps	.LCPI0_9(%rip), %xmm2
	packuswb	%xmm2, %xmm2
	packuswb	%xmm2, %xmm2
	punpcklbw	%xmm2, %xmm2
	pand	%xmm6, %xmm2
	punpcklwd	%xmm2, %xmm2
	pand	%xmm0, %xmm5
	pand	%xmm10, %xmm7
	por	%xmm5, %xmm7
	movdqa	%xmm2, %xmm1
	pxor	%xmm5, %xmm5
	pcmpeqb	%xmm5, %xmm2
	pand	%xmm2, %xmm9
	pandn	%xmm7, %xmm2
	por	%xmm9, %xmm2
	movdqa	.LCPI0_14(%rip), %xmm9
	movdqa	.LCPI0_13(%rip), %xmm8
	movdqa	.LCPI0_10(%rip), %xmm5
	pcmpeqb	%xmm5, %xmm1
	pand	%xmm1, %xmm15
	pandn	%xmm2, %xmm1
	movdqa	%xmm8, %xmm5
	psrld	-24(%rsp), %xmm5
	por	%xmm15, %xmm1
	movdqa	%xmm8, %xmm6
	psrld	-40(%rsp), %xmm6
	movdqa	%xmm8, %xmm7
	psrld	%xmm11, %xmm7
	movdqu	(%rdx,%r14,2), %xmm2
	punpcklqdq	%xmm5, %xmm6
	movdqa	%xmm8, %xmm5
	psrld	-56(%rsp), %xmm5
	punpckhqdq	%xmm7, %xmm5
	shufps	$204, %xmm5, %xmm6
	movdqa	%xmm2, %xmm5
	pand	%xmm10, %xmm5
	movdqa	%xmm2, %xmm7
	pand	%xmm0, %xmm7
	movdqa	%xmm14, %xmm8
	psubd	%xmm7, %xmm8
	psrld	$2, %xmm8
	paddd	%xmm7, %xmm8
	movdqa	%xmm4, %xmm7
	psubd	%xmm5, %xmm7
	psrld	$2, %xmm7
	paddd	%xmm5, %xmm7
	pand	%xmm0, %xmm8
	pand	%xmm10, %xmm7
	por	%xmm8, %xmm7
	movdqa	%xmm10, %xmm8
	pxor	%xmm10, %xmm10
	pslld	$30, %xmm6
	psrad	$31, %xmm6
	pand	%xmm6, %xmm7
	pandn	%xmm2, %xmm6
	por	%xmm7, %xmm6
	movdqa	.LCPI0_6(%rip), %xmm7
	movdqu	(%r8,%r14,2), %xmm2
	movdqa	%xmm2, %xmm5
	pand	%xmm0, %xmm5
	psubd	%xmm5, %xmm14
	psrld	$2, %xmm14
	paddd	%xmm5, %xmm14
	movdqa	%xmm2, %xmm5
	pand	%xmm8, %xmm5
	psubd	%xmm5, %xmm4
	psrld	$2, %xmm4
	paddd	%xmm5, %xmm4
	punpcklbw	%xmm3, %xmm3
	punpcklwd	%xmm3, %xmm3
	pand	%xmm0, %xmm14
	pand	%xmm8, %xmm4
	por	%xmm14, %xmm4
	movdqa	%xmm3, %xmm5
	pcmpeqb	%xmm9, %xmm5
	movdqa	.LCPI0_15(%rip), %xmm9
	pand	%xmm5, %xmm4
	pandn	%xmm2, %xmm5
	por	%xmm4, %xmm5
	movdqu	%xmm1, (%rdi,%r14,2)
	movdqu	%xmm6, (%rdx,%r14,2)
	pcmpeqb	%xmm9, %xmm3
	pand	%xmm3, %xmm6
	pandn	%xmm5, %xmm3
	movd	.LCPI0_4(%rip), %xmm5
	por	%xmm6, %xmm3
	movdqa	.LCPI0_5(%rip), %xmm6
	movdqu	%xmm3, (%r8,%r14,2)
	addq	$8, %r14
	cmpq	$64, %r14
	jne	.LBB0_4
	jmp	.LBB0_5
.LBB0_6:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_7:
	retq
.Lfunc_end0:
	.size	ouro_xbmix2_any, .Lfunc_end0-ouro_xbmix2_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
