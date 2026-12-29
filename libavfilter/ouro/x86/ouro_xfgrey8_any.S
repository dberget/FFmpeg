/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.text
	.globl	ouro_xfgrey8_any
	.p2align	4
	.type	ouro_xfgrey8_any,@function
ouro_xfgrey8_any:
	testq	%rsi, %rsi
	je	.LBB0_13
	movq	8(%rsp), %rax
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%ecx, %ecx
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710640, %r9
	cmpq	$16, %rsi
	jae	.LBB0_6
	xorl	%ecx, %ecx
.LBB0_10:
	movq	%rcx, %r10
	addq	$8, %r9
	movq	%r9, %rcx
	andq	%rsi, %rcx
	pxor	%xmm0, %xmm0
	movdqa	.LCPI0_0(%rip), %xmm1
	.p2align	4
.LBB0_11:
	movq	(%rdi,%r10), %xmm2
	punpcklbw	%xmm0, %xmm2
	movq	(%rdx,%r10), %xmm3
	punpcklbw	%xmm0, %xmm3
	paddw	%xmm2, %xmm3
	movq	(%r8,%r10), %xmm2
	punpcklbw	%xmm0, %xmm2
	paddw	%xmm3, %xmm2
	pmulhuw	%xmm1, %xmm2
	packuswb	%xmm2, %xmm2
	movq	%xmm2, (%rax,%r10)
	addq	$8, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_6:
	movq	%rsi, %rcx
	andq	%r9, %rcx
	xorl	%r10d, %r10d
	pxor	%xmm0, %xmm0
	movdqa	.LCPI0_0(%rip), %xmm1
	.p2align	4
.LBB0_7:
	movdqu	(%rdi,%r10), %xmm2
	movdqa	%xmm2, %xmm3
	punpcklbw	%xmm0, %xmm3
	punpckhbw	%xmm0, %xmm2
	movdqu	(%rdx,%r10), %xmm4
	movdqa	%xmm4, %xmm5
	punpcklbw	%xmm0, %xmm5
	paddw	%xmm3, %xmm5
	punpckhbw	%xmm0, %xmm4
	paddw	%xmm2, %xmm4
	movdqu	(%r8,%r10), %xmm2
	movdqa	%xmm2, %xmm3
	punpckhbw	%xmm0, %xmm3
	paddw	%xmm4, %xmm3
	punpcklbw	%xmm0, %xmm2
	paddw	%xmm5, %xmm2
	pmulhuw	%xmm1, %xmm3
	pmulhuw	%xmm1, %xmm2
	packuswb	%xmm3, %xmm2
	movdqu	%xmm2, (%rax,%r10)
	addq	$16, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_7
	cmpq	%rcx, %rsi
	je	.LBB0_13
	testb	$8, %sil
	jne	.LBB0_10
.LBB0_3:
	movzbl	(%rdi,%rcx), %r9d
	movzbl	(%rdx,%rcx), %r10d
	addl	%r9d, %r10d
	movzbl	(%r8,%rcx), %r9d
	addl	%r10d, %r9d
	imull	$21846, %r9d, %r9d
	shrl	$16, %r9d
	movb	%r9b, (%rax,%rcx)
	incq	%rcx
.LBB0_12:
	cmpq	%rcx, %rsi
	jne	.LBB0_3
.LBB0_13:
	retq
.Lfunc_end0:
	.size	ouro_xfgrey8_any, .Lfunc_end0-ouro_xfgrey8_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
