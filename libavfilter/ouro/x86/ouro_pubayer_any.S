/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.zero	16,128
.LCPI0_1:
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
	.text
	.globl	ouro_pubayer_any
	.p2align	4
	.type	ouro_pubayer_any,@function
ouro_pubayer_any:
	testq	%rsi, %rsi
	je	.LBB0_15
	xorl	%eax, %eax
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %r9
	cmpq	$16, %rsi
	jae	.LBB0_5
	xorl	%ecx, %ecx
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %rcx
	andq	%r9, %rcx
	xorl	%r10d, %r10d
	pxor	%xmm0, %xmm0
	movdqa	.LCPI0_0(%rip), %xmm1
	.p2align	4
.LBB0_6:
	movdqu	(%rdi,%r10), %xmm2
	movdqa	%xmm2, %xmm3
	punpcklbw	%xmm0, %xmm3
	punpckhbw	%xmm0, %xmm2
	movdqu	(%rdx,%r10), %xmm4
	punpcklbw	%xmm4, %xmm5
	psraw	$8, %xmm5
	paddw	%xmm3, %xmm5
	punpckhbw	%xmm4, %xmm3
	psraw	$8, %xmm3
	paddw	%xmm2, %xmm3
	packuswb	%xmm3, %xmm5
	pxor	%xmm1, %xmm5
	movdqu	%xmm5, (%r8,%r10)
	addq	$16, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_6
	cmpq	%rcx, %rsi
	je	.LBB0_15
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%rcx, %r10
	addq	$12, %r9
	movq	%r9, %rcx
	andq	%rsi, %rcx
	pxor	%xmm0, %xmm0
	movdqa	.LCPI0_1(%rip), %xmm1
	.p2align	4
.LBB0_10:
	movd	(%rdi,%r10), %xmm2
	punpcklbw	%xmm0, %xmm2
	movd	(%rdx,%r10), %xmm3
	punpcklbw	%xmm3, %xmm3
	psraw	$8, %xmm3
	paddw	%xmm2, %xmm3
	packuswb	%xmm3, %xmm3
	pxor	%xmm1, %xmm3
	movd	%xmm3, (%r8,%r10)
	addq	$4, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_10
.LBB0_11:
	cmpq	%rcx, %rsi
	je	.LBB0_15
.LBB0_12:
	movzbl	(%rdi,%rcx), %r10d
	movsbl	(%rdx,%rcx), %r9d
	addl	%r10d, %r9d
	testw	%r9w, %r9w
	cmovlel	%eax, %r9d
	movswl	%r9w, %r10d
	cmpl	$255, %r10d
	jl	.LBB0_14
	movl	$255, %r9d
.LBB0_14:
	addb	$-128, %r9b
	movb	%r9b, (%r8,%rcx)
	incq	%rcx
	jmp	.LBB0_11
.LBB0_15:
	retq
.Lfunc_end0:
	.size	ouro_pubayer_any, .Lfunc_end0-ouro_pubayer_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
