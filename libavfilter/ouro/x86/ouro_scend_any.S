/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.long	255
	.long	255
	.long	255
	.long	255
	.text
	.globl	ouro_scend_any
	.p2align	4
	.type	ouro_scend_any,@function
ouro_scend_any:
	testq	%rsi, %rsi
	je	.LBB0_10
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%eax, %eax
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %rax
	andq	%rsi, %rax
	xorl	%ecx, %ecx
	pxor	%xmm0, %xmm0
	movdqa	.LCPI0_0(%rip), %xmm1
	.p2align	4
.LBB0_4:
	movq	(%rdi,%rcx), %xmm2
	punpcklbw	%xmm0, %xmm2
	movdqa	%xmm2, %xmm3
	punpckhwd	%xmm0, %xmm3
	punpcklwd	%xmm0, %xmm2
	movdqu	(%rdx,%rcx,2), %xmm4
	punpckhwd	%xmm4, %xmm5
	psrad	$16, %xmm5
	paddd	%xmm3, %xmm5
	punpcklwd	%xmm4, %xmm3
	psrad	$16, %xmm3
	paddd	%xmm2, %xmm3
	movdqa	%xmm1, %xmm2
	pcmpgtd	%xmm5, %xmm2
	pand	%xmm2, %xmm5
	pandn	%xmm1, %xmm2
	por	%xmm5, %xmm2
	movdqa	%xmm1, %xmm4
	pcmpgtd	%xmm3, %xmm4
	pand	%xmm4, %xmm3
	pandn	%xmm1, %xmm4
	por	%xmm3, %xmm4
	packssdw	%xmm2, %xmm4
	pmaxsw	%xmm0, %xmm4
	packuswb	%xmm4, %xmm4
	movq	%xmm4, (%rdi,%rcx)
	addq	$8, %rcx
	cmpq	%rcx, %rax
	jne	.LBB0_4
	cmpq	%rax, %rsi
	jne	.LBB0_6
.LBB0_10:
	retq
.LBB0_6:
	movl	$255, %ecx
	jmp	.LBB0_7
	.p2align	4
.LBB0_9:
	movb	%r8b, (%rdi,%rax)
	incq	%rax
	cmpq	%rax, %rsi
	je	.LBB0_10
.LBB0_7:
	movzbl	(%rdi,%rax), %r9d
	movswl	(%rdx,%rax,2), %r8d
	addl	%r9d, %r8d
	cmpl	$255, %r8d
	cmovgel	%ecx, %r8d
	testw	%r8w, %r8w
	jg	.LBB0_9
	xorl	%r8d, %r8d
	jmp	.LBB0_9
.Lfunc_end0:
	.size	ouro_scend_any, .Lfunc_end0-ouro_scend_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
