/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.long	1431655766
	.long	1431655766
	.long	1431655766
	.long	1431655766
	.text
	.globl	ouro_xfgrey16_any
	.p2align	4
	.type	ouro_xfgrey16_any,@function
ouro_xfgrey16_any:
	testq	%rsi, %rsi
	je	.LBB0_7
	movq	8(%rsp), %rax
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%ecx, %ecx
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710648, %rcx
	andq	%rsi, %rcx
	leaq	(%rsi,%rsi), %r10
	movabsq	$562949953421296, %r9
	andq	%r10, %r9
	xorl	%r10d, %r10d
	pxor	%xmm0, %xmm0
	movdqa	.LCPI0_0(%rip), %xmm1
	.p2align	4
.LBB0_5:
	movdqu	(%rdi,%r10), %xmm2
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm0, %xmm3
	punpcklwd	%xmm0, %xmm2
	movdqu	(%rdx,%r10), %xmm4
	movdqa	%xmm4, %xmm5
	punpckhwd	%xmm0, %xmm5
	paddd	%xmm3, %xmm5
	punpcklwd	%xmm0, %xmm4
	paddd	%xmm2, %xmm4
	movdqu	(%r8,%r10), %xmm2
	movdqa	%xmm2, %xmm3
	punpcklwd	%xmm0, %xmm3
	paddd	%xmm4, %xmm3
	punpckhwd	%xmm0, %xmm2
	paddd	%xmm5, %xmm2
	pshufd	$245, %xmm3, %xmm4
	pmuludq	%xmm1, %xmm3
	pshufd	$237, %xmm3, %xmm3
	pmuludq	%xmm1, %xmm4
	pshufd	$237, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	pshufd	$245, %xmm2, %xmm4
	pmuludq	%xmm1, %xmm2
	pshufd	$237, %xmm2, %xmm2
	pmuludq	%xmm1, %xmm4
	pshufd	$237, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	pslld	$16, %xmm2
	psrad	$16, %xmm2
	pslld	$16, %xmm3
	psrad	$16, %xmm3
	packssdw	%xmm2, %xmm3
	movdqu	%xmm3, (%rax,%r10)
	addq	$16, %r10
	cmpq	%r10, %r9
	jne	.LBB0_5
	jmp	.LBB0_6
.LBB0_3:
	movzwl	(%rdi,%rcx,2), %r9d
	movzwl	(%rdx,%rcx,2), %r10d
	addl	%r9d, %r10d
	movzwl	(%r8,%rcx,2), %r9d
	addl	%r10d, %r9d
	imulq	$1431655766, %r9, %r9
	shrq	$32, %r9
	movw	%r9w, (%rax,%rcx,2)
	incq	%rcx
.LBB0_6:
	cmpq	%rcx, %rsi
	jne	.LBB0_3
.LBB0_7:
	retq
.Lfunc_end0:
	.size	ouro_xfgrey16_any, .Lfunc_end0-ouro_xfgrey16_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
