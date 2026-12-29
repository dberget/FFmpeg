/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
.LCPI0_1:
	.short	4092
	.short	4092
	.short	4092
	.short	4092
	.short	4092
	.short	4092
	.short	4092
	.short	4092
	.text
	.globl	ouro_xbcell_any
	.p2align	4
	.type	ouro_xbcell_any,@function
ouro_xbcell_any:
	cmpq	$3, %rsi
	jb	.LBB0_10
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	120(%rsp), %r10
	movq	104(%rsp), %r9
	movq	88(%rsp), %rcx
	movq	72(%rsp), %rax
	movq	56(%rsp), %r11
	movzwl	2(%rdi), %r14d
	movzwl	2(%r11), %r15d
	leaq	-2(%rsi), %r12
	cmpq	$8, %r12
	jae	.LBB0_3
	xorl	%ebx, %ebx
	jmp	.LBB0_7
.LBB0_3:
	movq	%r12, %rbx
	andq	$-8, %rbx
	movd	%r15d, %xmm3
	pslldq	$14, %xmm3
	movd	%r14d, %xmm0
	pslldq	$14, %xmm0
	xorl	%r14d, %r14d
	movdqa	.LCPI0_0(%rip), %xmm1
	movdqa	.LCPI0_1(%rip), %xmm2
	.p2align	4
.LBB0_4:
	movdqa	%xmm0, %xmm6
	movdqa	%xmm3, %xmm4
	movdqu	(%rdi,%r14,2), %xmm3
	movdqu	4(%rdi,%r14,2), %xmm0
	pand	%xmm1, %xmm3
	movdqa	%xmm0, %xmm5
	pslldq	$2, %xmm5
	psrldq	$14, %xmm6
	por	%xmm5, %xmm6
	psllw	$2, %xmm6
	pand	%xmm2, %xmm6
	movdqa	%xmm0, %xmm5
	pand	%xmm1, %xmm5
	paddw	%xmm3, %xmm5
	movdqu	2(%rdx,%r14,2), %xmm3
	pand	%xmm1, %xmm3
	paddw	%xmm5, %xmm3
	movdqu	2(%r8,%r14,2), %xmm5
	pand	%xmm1, %xmm5
	paddw	%xmm3, %xmm5
	paddw	%xmm6, %xmm5
	movdqu	(%r11,%r14,2), %xmm6
	movdqu	4(%r11,%r14,2), %xmm3
	pand	%xmm1, %xmm6
	movdqa	%xmm3, %xmm7
	pslldq	$2, %xmm7
	psrldq	$14, %xmm4
	por	%xmm7, %xmm4
	psllw	$2, %xmm4
	pand	%xmm2, %xmm4
	movdqa	%xmm3, %xmm7
	pand	%xmm1, %xmm7
	paddw	%xmm6, %xmm7
	movdqu	2(%rax,%r14,2), %xmm6
	pand	%xmm1, %xmm6
	paddw	%xmm7, %xmm6
	movdqu	2(%rcx,%r14,2), %xmm7
	pand	%xmm1, %xmm7
	paddw	%xmm6, %xmm7
	paddw	%xmm4, %xmm7
	movdqa	%xmm5, %xmm4
	psubw	%xmm7, %xmm4
	movdqu	%xmm4, (%r9,%r14,2)
	psubw	%xmm5, %xmm7
	movdqu	%xmm7, (%r10,%r14,2)
	addq	$8, %r14
	cmpq	%r14, %rbx
	jne	.LBB0_4
	cmpq	%rbx, %r12
	je	.LBB0_9
	pextrw	$7, %xmm3, %r15d
	pextrw	$7, %xmm0, %r14d
.LBB0_7:
	subq	%rbx, %rsi
	addq	$-2, %rsi
	leaq	(%r10,%rbx,2), %r10
	movq	%r10, -8(%rsp)
	leaq	(%r9,%rbx,2), %r9
	leaq	(%r11,%rbx,2), %r11
	addq	$4, %r11
	leaq	4(%rdi,%rbx,2), %rdi
	leaq	2(%rcx,%rbx,2), %rcx
	leaq	(%rax,%rbx,2), %rax
	addq	$2, %rax
	leaq	(%r8,%rbx,2), %r8
	addq	$2, %r8
	leaq	(%rdx,%rbx,2), %rdx
	addq	$2, %rdx
	xorl	%ebx, %ebx
	.p2align	4
.LBB0_8:
	andl	$1023, %r14d
	movzwl	-4(%rdi,%rbx,2), %r12d
	andl	$1023, %r12d
	leal	(%r12,%r14,4), %ebp
	movzwl	(%rdi,%rbx,2), %r14d
	movl	%r14d, %r12d
	andl	$1023, %r12d
	movzwl	(%rdx,%rbx,2), %r13d
	andl	$1023, %r13d
	addl	%r12d, %r13d
	addl	%ebp, %r13d
	movzwl	(%r8,%rbx,2), %ebp
	andl	$1023, %ebp
	addl	%r13d, %ebp
	andl	$1023, %r15d
	movzwl	-4(%r11,%rbx,2), %r12d
	andl	$1023, %r12d
	leal	(%r12,%r15,4), %r12d
	movzwl	(%r11,%rbx,2), %r15d
	movl	%r15d, %r13d
	andl	$1023, %r13d
	movzwl	(%rax,%rbx,2), %r10d
	andl	$1023, %r10d
	addl	%r13d, %r10d
	addl	%r12d, %r10d
	movzwl	(%rcx,%rbx,2), %r12d
	andl	$1023, %r12d
	addl	%r10d, %r12d
	movl	%ebp, %r10d
	subl	%r12d, %r10d
	movw	%r10w, (%r9,%rbx,2)
	subl	%ebp, %r12d
	movq	-8(%rsp), %r10
	movw	%r12w, (%r10,%rbx,2)
	incq	%rbx
	cmpq	%rbx, %rsi
	jne	.LBB0_8
.LBB0_9:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_10:
	retq
.Lfunc_end0:
	.size	ouro_xbcell_any, .Lfunc_end0-ouro_xbcell_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
