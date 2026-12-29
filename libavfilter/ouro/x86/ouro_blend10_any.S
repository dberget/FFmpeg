/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.long	512
	.long	512
	.long	512
	.long	512
.LCPI0_1:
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
	.text
	.globl	ouro_blend10_any
	.p2align	4
	.type	ouro_blend10_any,@function
ouro_blend10_any:
	movl	(%r8), %ecx
	xorl	%eax, %eax
	testl	%ecx, %ecx
	cmovgl	%ecx, %eax
	cmpl	$1024, %eax
	movl	$1024, %ecx
	cmovgel	%ecx, %eax
	testq	%rsi, %rsi
	je	.LBB0_13
	movq	8(%rsp), %r8
	subl	%eax, %ecx
	cmpq	$4, %rsi
	jae	.LBB0_4
	xorl	%r9d, %r9d
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710640, %r10
	movd	%eax, %xmm0
	movd	%ecx, %xmm1
	cmpq	$16, %rsi
	jae	.LBB0_6
	xorl	%r9d, %r9d
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %r9
	andq	%r10, %r9
	pshufd	$0, %xmm0, %xmm2
	pshufd	$0, %xmm1, %xmm3
	xorl	%r11d, %r11d
	pxor	%xmm4, %xmm4
	pshufd	$245, %xmm2, %xmm5
	movdqa	.LCPI0_0(%rip), %xmm6
	movdqa	.LCPI0_1(%rip), %xmm7
	.p2align	4
.LBB0_7:
	movdqu	(%rdx,%r11), %xmm11
	movdqa	%xmm11, %xmm10
	punpcklbw	%xmm4, %xmm10
	movdqa	%xmm10, %xmm9
	punpcklwd	%xmm4, %xmm9
	punpckhwd	%xmm4, %xmm10
	punpckhbw	%xmm4, %xmm11
	movdqa	%xmm11, %xmm12
	punpcklwd	%xmm4, %xmm12
	punpckhwd	%xmm4, %xmm11
	movdqa	%xmm2, %xmm8
	pmuludq	%xmm11, %xmm8
	pshufd	$232, %xmm8, %xmm8
	pshufd	$245, %xmm11, %xmm11
	pmuludq	%xmm5, %xmm11
	pshufd	$232, %xmm11, %xmm11
	punpckldq	%xmm11, %xmm8
	movdqa	%xmm2, %xmm11
	pmuludq	%xmm12, %xmm11
	pshufd	$232, %xmm11, %xmm11
	pshufd	$245, %xmm12, %xmm12
	pmuludq	%xmm5, %xmm12
	pshufd	$232, %xmm12, %xmm12
	punpckldq	%xmm12, %xmm11
	movdqa	%xmm2, %xmm12
	pmuludq	%xmm10, %xmm12
	pshufd	$232, %xmm12, %xmm14
	pshufd	$245, %xmm10, %xmm10
	pmuludq	%xmm5, %xmm10
	pshufd	$232, %xmm10, %xmm10
	punpckldq	%xmm10, %xmm14
	movdqa	%xmm2, %xmm10
	pmuludq	%xmm9, %xmm10
	pshufd	$232, %xmm10, %xmm15
	pshufd	$245, %xmm9, %xmm9
	pmuludq	%xmm5, %xmm9
	pshufd	$232, %xmm9, %xmm9
	punpckldq	%xmm9, %xmm15
	movdqu	(%rdi,%r11), %xmm12
	movdqa	%xmm12, %xmm10
	punpcklbw	%xmm4, %xmm10
	movdqa	%xmm10, %xmm9
	punpcklwd	%xmm4, %xmm9
	punpckhwd	%xmm4, %xmm10
	punpckhbw	%xmm4, %xmm12
	movdqa	%xmm12, %xmm13
	punpcklwd	%xmm4, %xmm13
	punpckhwd	%xmm4, %xmm12
	pmaddwd	%xmm3, %xmm12
	pmaddwd	%xmm3, %xmm13
	pmaddwd	%xmm3, %xmm10
	pmaddwd	%xmm3, %xmm9
	paddd	%xmm6, %xmm12
	paddd	%xmm8, %xmm12
	paddd	%xmm6, %xmm13
	paddd	%xmm11, %xmm13
	paddd	%xmm6, %xmm10
	paddd	%xmm14, %xmm10
	paddd	%xmm6, %xmm9
	paddd	%xmm15, %xmm9
	psrld	$10, %xmm9
	psrld	$10, %xmm10
	psrld	$10, %xmm13
	psrld	$10, %xmm12
	pand	%xmm7, %xmm12
	pand	%xmm7, %xmm13
	packuswb	%xmm12, %xmm13
	pand	%xmm7, %xmm10
	pand	%xmm7, %xmm9
	packuswb	%xmm10, %xmm9
	packuswb	%xmm13, %xmm9
	movdqu	%xmm9, (%r8,%r11)
	addq	$16, %r11
	cmpq	%r11, %r9
	jne	.LBB0_7
	cmpq	%r9, %rsi
	je	.LBB0_13
	testb	$12, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%r9, %r11
	addq	$12, %r10
	movq	%r10, %r9
	andq	%rsi, %r9
	pshufd	$0, %xmm0, %xmm0
	pshufd	$0, %xmm1, %xmm1
	pxor	%xmm2, %xmm2
	pshufd	$245, %xmm0, %xmm3
	movdqa	.LCPI0_0(%rip), %xmm4
	movdqa	.LCPI0_1(%rip), %xmm5
	.p2align	4
.LBB0_11:
	movd	(%rdx,%r11), %xmm6
	punpcklbw	%xmm2, %xmm6
	punpcklwd	%xmm2, %xmm6
	movdqa	%xmm0, %xmm7
	pmuludq	%xmm6, %xmm7
	pshufd	$232, %xmm7, %xmm7
	pshufd	$245, %xmm6, %xmm6
	pmuludq	%xmm3, %xmm6
	pshufd	$232, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm7
	movd	(%rdi,%r11), %xmm6
	punpcklbw	%xmm2, %xmm6
	punpcklwd	%xmm2, %xmm6
	pmaddwd	%xmm1, %xmm6
	paddd	%xmm7, %xmm6
	paddd	%xmm4, %xmm6
	psrld	$10, %xmm6
	pand	%xmm5, %xmm6
	packuswb	%xmm6, %xmm6
	packuswb	%xmm6, %xmm6
	movd	%xmm6, (%r8,%r11)
	addq	$4, %r11
	cmpq	%r11, %r9
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzbl	(%rdx,%r9), %r10d
	imull	%eax, %r10d
	movzbl	(%rdi,%r9), %r11d
	imull	%ecx, %r11d
	addl	%r11d, %r10d
	addl	$512, %r10d
	shrl	$10, %r10d
	movb	%r10b, (%r8,%r9)
	incq	%r9
.LBB0_12:
	cmpq	%r9, %rsi
	jne	.LBB0_3
.LBB0_13:
	retq
.Lfunc_end0:
	.size	ouro_blend10_any, .Lfunc_end0-ouro_blend10_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
