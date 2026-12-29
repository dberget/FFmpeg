/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.quad	2147483648
	.quad	2147483648
	.text
	.globl	ouro_keycut_any
	.p2align	4
	.type	ouro_keycut_any,@function
ouro_keycut_any:
	testq	%rsi, %rsi
	je	.LBB0_14
	pushq	%rbp
	pushq	%rbx
	movq	40(%rsp), %rax
	movq	24(%rsp), %r9
	movl	(%r9), %ecx
	movq	4(%r9), %xmm11
	movslq	12(%r9), %r9
	cmpq	$4, %rsi
	jae	.LBB0_4
	xorl	%r10d, %r10d
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710640, %r11
	movq	%r9, %xmm0
	movd	%ecx, %xmm4
	pshufd	$0, %xmm11, %xmm1
	pshufd	$85, %xmm11, %xmm2
	cmpq	$16, %rsi
	jae	.LBB0_6
	xorl	%r10d, %r10d
	jmp	.LBB0_10
.LBB0_6:
	movdqa	%xmm11, -24(%rsp)
	movq	%rsi, %r10
	andq	%r11, %r10
	movdqa	%xmm0, -40(%rsp)
	pshufd	$68, %xmm0, %xmm5
	movdqa	%xmm4, -56(%rsp)
	pshufd	$0, %xmm4, %xmm6
	xorl	%ebx, %ebx
	pxor	%xmm7, %xmm7
	movdqa	.LCPI0_0(%rip), %xmm8
	pxor	%xmm8, %xmm5
	.p2align	4
.LBB0_7:
	movdqu	(%rdi,%rbx), %xmm12
	movdqa	%xmm12, %xmm15
	punpckhbw	%xmm7, %xmm15
	movdqa	%xmm15, %xmm3
	punpckhwd	%xmm7, %xmm3
	punpcklwd	%xmm7, %xmm15
	punpcklbw	%xmm7, %xmm12
	movdqa	%xmm12, %xmm14
	punpckhwd	%xmm7, %xmm14
	punpcklwd	%xmm7, %xmm12
	psubd	%xmm6, %xmm12
	psubd	%xmm6, %xmm14
	psubd	%xmm6, %xmm15
	psubd	%xmm6, %xmm3
	movdqu	(%rdx,%rbx), %xmm0
	movdqa	%xmm0, %xmm11
	punpckhbw	%xmm7, %xmm11
	movdqa	%xmm11, %xmm13
	punpckhwd	%xmm7, %xmm13
	punpcklwd	%xmm7, %xmm11
	punpcklbw	%xmm7, %xmm0
	psubd	%xmm1, %xmm13
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm9
	pmuludq	%xmm4, %xmm4
	pshufd	$232, %xmm4, %xmm3
	punpckldq	%xmm3, %xmm9
	pshufd	$245, %xmm15, %xmm3
	pmuludq	%xmm15, %xmm15
	pshufd	$232, %xmm15, %xmm4
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm4
	pshufd	$245, %xmm14, %xmm3
	pmuludq	%xmm14, %xmm14
	pshufd	$232, %xmm14, %xmm14
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm14
	pshufd	$245, %xmm12, %xmm15
	pmuludq	%xmm12, %xmm12
	pshufd	$232, %xmm12, %xmm3
	pmuludq	%xmm15, %xmm15
	pshufd	$232, %xmm15, %xmm12
	punpckldq	%xmm12, %xmm3
	pshufd	$245, %xmm13, %xmm15
	pmuludq	%xmm13, %xmm13
	pshufd	$232, %xmm13, %xmm12
	pmuludq	%xmm15, %xmm15
	pshufd	$232, %xmm15, %xmm13
	punpckldq	%xmm13, %xmm12
	movdqa	%xmm0, %xmm10
	punpckhwd	%xmm7, %xmm10
	punpcklwd	%xmm7, %xmm0
	psubd	%xmm1, %xmm0
	psubd	%xmm1, %xmm10
	psubd	%xmm1, %xmm11
	paddd	%xmm9, %xmm12
	pshufd	$245, %xmm11, %xmm9
	pmuludq	%xmm11, %xmm11
	pshufd	$232, %xmm11, %xmm13
	pmuludq	%xmm9, %xmm9
	pshufd	$232, %xmm9, %xmm9
	punpckldq	%xmm9, %xmm13
	movdqu	(%r8,%rbx), %xmm15
	paddd	%xmm4, %xmm13
	pshufd	$245, %xmm10, %xmm9
	pmuludq	%xmm10, %xmm10
	pshufd	$232, %xmm10, %xmm4
	pmuludq	%xmm9, %xmm9
	pshufd	$232, %xmm9, %xmm9
	punpckldq	%xmm9, %xmm4
	movdqa	%xmm15, %xmm9
	punpcklbw	%xmm7, %xmm9
	paddd	%xmm14, %xmm4
	pshufd	$245, %xmm0, %xmm10
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm10, %xmm10
	pshufd	$232, %xmm10, %xmm10
	punpckldq	%xmm10, %xmm0
	movdqa	%xmm9, %xmm10
	punpcklwd	%xmm7, %xmm10
	psubd	%xmm2, %xmm10
	paddd	%xmm3, %xmm0
	pshufd	$245, %xmm10, %xmm3
	pmuludq	%xmm10, %xmm10
	pshufd	$232, %xmm10, %xmm10
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm10
	punpckhwd	%xmm7, %xmm9
	punpckhbw	%xmm7, %xmm15
	psubd	%xmm2, %xmm9
	paddd	%xmm0, %xmm10
	pshufd	$245, %xmm9, %xmm0
	pmuludq	%xmm9, %xmm9
	pshufd	$232, %xmm9, %xmm11
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm11
	movdqa	%xmm15, %xmm0
	punpcklwd	%xmm7, %xmm0
	punpckhwd	%xmm7, %xmm15
	psubd	%xmm2, %xmm15
	psubd	%xmm2, %xmm0
	paddd	%xmm4, %xmm11
	pshufd	$245, %xmm0, %xmm3
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm14
	pmuludq	%xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm0
	punpckldq	%xmm0, %xmm14
	paddd	%xmm13, %xmm14
	pshufd	$245, %xmm15, %xmm0
	pmuludq	%xmm15, %xmm15
	pshufd	$232, %xmm15, %xmm3
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm3
	paddd	%xmm12, %xmm3
	movdqa	%xmm3, %xmm0
	punpckldq	%xmm7, %xmm0
	punpckhdq	%xmm7, %xmm3
	pxor	%xmm8, %xmm3
	movdqa	%xmm5, %xmm4
	pcmpgtd	%xmm3, %xmm4
	pshufd	$160, %xmm4, %xmm9
	pcmpeqd	%xmm5, %xmm3
	pshufd	$245, %xmm3, %xmm3
	pand	%xmm9, %xmm3
	pshufd	$245, %xmm4, %xmm4
	por	%xmm3, %xmm4
	pxor	%xmm8, %xmm0
	movdqa	%xmm5, %xmm3
	pcmpgtd	%xmm0, %xmm3
	pshufd	$160, %xmm3, %xmm9
	pcmpeqd	%xmm5, %xmm0
	pshufd	$245, %xmm0, %xmm0
	pand	%xmm9, %xmm0
	movdqa	%xmm14, %xmm9
	punpckldq	%xmm7, %xmm9
	punpckhdq	%xmm7, %xmm14
	pshufd	$245, %xmm3, %xmm3
	por	%xmm0, %xmm3
	packssdw	%xmm4, %xmm3
	pxor	%xmm8, %xmm14
	movdqa	%xmm5, %xmm0
	pcmpgtd	%xmm14, %xmm0
	pshufd	$160, %xmm0, %xmm4
	pcmpeqd	%xmm5, %xmm14
	pshufd	$245, %xmm14, %xmm12
	pand	%xmm4, %xmm12
	pshufd	$245, %xmm0, %xmm0
	por	%xmm12, %xmm0
	pxor	%xmm8, %xmm9
	movdqa	%xmm5, %xmm4
	pcmpgtd	%xmm9, %xmm4
	pshufd	$160, %xmm4, %xmm12
	pcmpeqd	%xmm5, %xmm9
	pshufd	$245, %xmm9, %xmm9
	pand	%xmm12, %xmm9
	pshufd	$245, %xmm4, %xmm12
	por	%xmm9, %xmm12
	movdqa	%xmm11, %xmm4
	punpckldq	%xmm7, %xmm4
	punpckhdq	%xmm7, %xmm11
	pcmpeqd	%xmm13, %xmm13
	pxor	%xmm13, %xmm3
	packssdw	%xmm0, %xmm12
	pxor	%xmm13, %xmm12
	packssdw	%xmm3, %xmm12
	pxor	%xmm8, %xmm11
	movdqa	%xmm5, %xmm0
	pcmpgtd	%xmm11, %xmm0
	pshufd	$160, %xmm0, %xmm3
	pcmpeqd	%xmm5, %xmm11
	pshufd	$245, %xmm11, %xmm9
	pand	%xmm3, %xmm9
	pshufd	$245, %xmm0, %xmm0
	por	%xmm9, %xmm0
	pxor	%xmm8, %xmm4
	movdqa	%xmm5, %xmm3
	pcmpgtd	%xmm4, %xmm3
	pshufd	$160, %xmm3, %xmm9
	pcmpeqd	%xmm5, %xmm4
	pshufd	$245, %xmm4, %xmm4
	pand	%xmm9, %xmm4
	movdqa	%xmm10, %xmm9
	punpckldq	%xmm7, %xmm9
	punpckhdq	%xmm7, %xmm10
	pshufd	$245, %xmm3, %xmm3
	por	%xmm4, %xmm3
	packssdw	%xmm0, %xmm3
	pxor	%xmm8, %xmm10
	movdqa	%xmm5, %xmm0
	pcmpgtd	%xmm10, %xmm0
	pshufd	$160, %xmm0, %xmm4
	pcmpeqd	%xmm5, %xmm10
	pshufd	$245, %xmm10, %xmm10
	pand	%xmm4, %xmm10
	pshufd	$245, %xmm0, %xmm0
	por	%xmm10, %xmm0
	pxor	%xmm8, %xmm9
	movdqa	%xmm5, %xmm4
	pcmpgtd	%xmm9, %xmm4
	pshufd	$160, %xmm4, %xmm10
	pcmpeqd	%xmm5, %xmm9
	pshufd	$245, %xmm9, %xmm9
	pand	%xmm10, %xmm9
	pshufd	$245, %xmm4, %xmm4
	por	%xmm9, %xmm4
	packssdw	%xmm0, %xmm4
	pxor	%xmm13, %xmm3
	pxor	%xmm13, %xmm4
	packssdw	%xmm3, %xmm4
	packsswb	%xmm12, %xmm4
	movdqu	%xmm4, (%rax,%rbx)
	addq	$16, %rbx
	cmpq	%rbx, %r10
	jne	.LBB0_7
	cmpq	%r10, %rsi
	movdqa	-24(%rsp), %xmm11
	movdqa	-40(%rsp), %xmm0
	movdqa	-56(%rsp), %xmm4
	je	.LBB0_13
	testb	$12, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%r10, %rbx
	addq	$12, %r11
	movq	%r11, %r10
	andq	%rsi, %r10
	pshufd	$68, %xmm0, %xmm3
	pshufd	$0, %xmm4, %xmm4
	pxor	%xmm5, %xmm5
	movdqa	.LCPI0_0(%rip), %xmm6
	pxor	%xmm6, %xmm3
	pcmpeqd	%xmm7, %xmm7
	.p2align	4
.LBB0_11:
	movd	(%rdi,%rbx), %xmm0
	punpcklbw	%xmm5, %xmm0
	punpcklwd	%xmm5, %xmm0
	psubd	%xmm4, %xmm0
	movd	(%rdx,%rbx), %xmm8
	punpcklbw	%xmm5, %xmm8
	punpcklwd	%xmm5, %xmm8
	psubd	%xmm1, %xmm8
	movd	(%r8,%rbx), %xmm9
	punpcklbw	%xmm5, %xmm9
	punpcklwd	%xmm5, %xmm9
	psubd	%xmm2, %xmm9
	pshufd	$245, %xmm0, %xmm10
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pmuludq	%xmm10, %xmm10
	pshufd	$232, %xmm10, %xmm10
	punpckldq	%xmm10, %xmm0
	pshufd	$245, %xmm8, %xmm10
	pmuludq	%xmm8, %xmm8
	pshufd	$232, %xmm8, %xmm8
	pmuludq	%xmm10, %xmm10
	pshufd	$232, %xmm10, %xmm10
	punpckldq	%xmm10, %xmm8
	paddd	%xmm0, %xmm8
	pshufd	$245, %xmm9, %xmm0
	pmuludq	%xmm9, %xmm9
	pshufd	$232, %xmm9, %xmm9
	pmuludq	%xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm9
	paddd	%xmm8, %xmm9
	movdqa	%xmm9, %xmm0
	punpckldq	%xmm5, %xmm0
	punpckhdq	%xmm5, %xmm9
	pxor	%xmm6, %xmm9
	movdqa	%xmm3, %xmm8
	pcmpgtd	%xmm9, %xmm8
	pshufd	$160, %xmm8, %xmm10
	pcmpeqd	%xmm3, %xmm9
	pshufd	$245, %xmm9, %xmm9
	pand	%xmm10, %xmm9
	pshufd	$245, %xmm8, %xmm8
	por	%xmm9, %xmm8
	pxor	%xmm6, %xmm0
	movdqa	%xmm3, %xmm9
	pcmpgtd	%xmm0, %xmm9
	pshufd	$160, %xmm9, %xmm10
	pcmpeqd	%xmm3, %xmm0
	pshufd	$245, %xmm0, %xmm0
	pand	%xmm10, %xmm0
	pshufd	$245, %xmm9, %xmm9
	por	%xmm0, %xmm9
	packssdw	%xmm8, %xmm9
	pxor	%xmm7, %xmm9
	packssdw	%xmm9, %xmm9
	packsswb	%xmm9, %xmm9
	movd	%xmm9, (%rax,%rbx)
	addq	$4, %rbx
	cmpq	%rbx, %r10
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzbl	(%rdi,%r10), %r11d
	subl	%ecx, %r11d
	movzbl	(%rdx,%r10), %ebx
	movzbl	(%r8,%r10), %ebp
	imull	%r11d, %r11d
	movd	%ebx, %xmm0
	pinsrw	$2, %ebp, %xmm0
	psubd	%xmm11, %xmm0
	pshufd	$245, %xmm0, %xmm1
	pmuludq	%xmm1, %xmm1
	pmuludq	%xmm0, %xmm0
	movd	%xmm0, %ebx
	addl	%r11d, %ebx
	movd	%xmm1, %r11d
	addl	%ebx, %r11d
	cmpq	%r9, %r11
	setge	%r11b
	negb	%r11b
	movb	%r11b, (%rax,%r10)
	incq	%r10
.LBB0_12:
	cmpq	%r10, %rsi
	jne	.LBB0_3
.LBB0_13:
	popq	%rbx
	popq	%rbp
.LBB0_14:
	retq
.Lfunc_end0:
	.size	ouro_keycut_any, .Lfunc_end0-ouro_keycut_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
