/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.short	48
	.short	48
	.short	48
	.short	48
	.short	48
	.short	48
	.short	48
	.short	48
.LCPI0_1:
	.short	7
	.short	7
	.short	7
	.short	7
	.short	7
	.short	7
	.short	7
	.short	7
.LCPI0_2:
	.short	6
	.short	6
	.short	6
	.short	6
	.short	6
	.short	6
	.short	6
	.short	6
.LCPI0_3:
	.zero	16,1
.LCPI0_4:
	.short	48
	.short	48
	.short	48
	.short	48
	.zero	2
	.zero	2
	.zero	2
	.zero	2
.LCPI0_5:
	.short	7
	.short	7
	.short	7
	.short	7
	.zero	2
	.zero	2
	.zero	2
	.zero	2
.LCPI0_6:
	.long	1
	.long	1
	.long	1
	.long	1
	.text
	.globl	ouro_hqflag_any
	.p2align	4
	.type	ouro_hqflag_any,@function
ouro_hqflag_any:
	movslq	4(%r8), %rax
	testq	%rax, %rax
	jle	.LBB0_15
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	56(%rsp), %rcx
	movslq	(%r8), %rsi
	leaq	(%rsi,%rsi), %r8
	cmpl	$4, %eax
	jae	.LBB0_3
	xorl	%r9d, %r9d
	jmp	.LBB0_12
.LBB0_3:
	cmpl	$16, %eax
	jae	.LBB0_5
	xorl	%r9d, %r9d
	jmp	.LBB0_9
.LBB0_5:
	movl	%eax, %r9d
	andl	$2147483632, %r9d
	leaq	(%rdx,%r8), %r10
	leaq	(%rdi,%r8), %r11
	leaq	(%rdx,%rsi), %rbx
	leaq	(%rdi,%rsi), %r14
	xorl	%r15d, %r15d
	pxor	%xmm0, %xmm0
	movdqa	.LCPI0_0(%rip), %xmm1
	movdqa	.LCPI0_1(%rip), %xmm2
	movdqa	.LCPI0_2(%rip), %xmm3
	movdqa	.LCPI0_3(%rip), %xmm4
	.p2align	4
.LBB0_6:
	movdqu	(%rdi,%r15), %xmm5
	movdqu	(%rdx,%r15), %xmm7
	movdqa	%xmm5, %xmm6
	pmaxub	%xmm7, %xmm6
	movdqa	%xmm6, %xmm8
	punpckhbw	%xmm0, %xmm8
	punpcklbw	%xmm0, %xmm6
	pminub	%xmm7, %xmm5
	movdqa	%xmm5, %xmm7
	punpckhbw	%xmm0, %xmm7
	psubw	%xmm7, %xmm8
	punpcklbw	%xmm0, %xmm5
	psubw	%xmm5, %xmm6
	pcmpgtw	%xmm1, %xmm8
	pcmpgtw	%xmm1, %xmm6
	movdqu	(%r14,%r15), %xmm9
	movdqu	(%rbx,%r15), %xmm10
	movdqa	%xmm9, %xmm7
	pmaxub	%xmm10, %xmm7
	movdqa	%xmm7, %xmm5
	punpckhbw	%xmm0, %xmm5
	punpcklbw	%xmm0, %xmm7
	pminub	%xmm10, %xmm9
	movdqa	%xmm9, %xmm10
	punpckhbw	%xmm0, %xmm10
	psubw	%xmm10, %xmm5
	punpcklbw	%xmm0, %xmm9
	psubw	%xmm9, %xmm7
	pcmpgtw	%xmm2, %xmm5
	por	%xmm8, %xmm5
	pcmpgtw	%xmm2, %xmm7
	por	%xmm6, %xmm7
	movdqu	(%r11,%r15), %xmm6
	movdqu	(%r10,%r15), %xmm8
	movdqa	%xmm6, %xmm9
	pmaxub	%xmm8, %xmm9
	movdqa	%xmm9, %xmm10
	punpcklbw	%xmm0, %xmm10
	punpckhbw	%xmm0, %xmm9
	pminub	%xmm8, %xmm6
	movdqa	%xmm6, %xmm8
	punpcklbw	%xmm0, %xmm8
	psubw	%xmm8, %xmm10
	punpckhbw	%xmm0, %xmm6
	psubw	%xmm6, %xmm9
	pcmpgtw	%xmm3, %xmm10
	por	%xmm7, %xmm10
	pcmpgtw	%xmm3, %xmm9
	por	%xmm5, %xmm9
	packsswb	%xmm9, %xmm10
	pand	%xmm4, %xmm10
	movdqu	%xmm10, (%rcx,%r15)
	addq	$16, %r15
	cmpq	%r15, %r9
	jne	.LBB0_6
	cmpq	%rax, %r9
	je	.LBB0_14
	testb	$12, %al
	je	.LBB0_12
.LBB0_9:
	movl	%eax, %r10d
	andl	$2147483644, %r10d
	leaq	(%rdx,%r8), %r11
	leaq	(%rdi,%r8), %rbx
	leaq	(%rdx,%rsi), %r14
	leaq	(%rdi,%rsi), %r15
	pxor	%xmm0, %xmm0
	movdqa	.LCPI0_4(%rip), %xmm1
	movdqa	.LCPI0_5(%rip), %xmm2
	movdqa	.LCPI0_2(%rip), %xmm3
	movdqa	.LCPI0_6(%rip), %xmm4
	movq	%rdi, %r12
	movq	%rdx, %r13
	movq	%rcx, %rbp
	movq	%r10, -8(%rsp)
	.p2align	4
.LBB0_10:
	movd	(%r12,%r9), %xmm5
	movd	(%r13,%r9), %xmm6
	movdqa	%xmm5, %xmm7
	pmaxub	%xmm6, %xmm7
	punpcklbw	%xmm0, %xmm7
	pminub	%xmm6, %xmm5
	punpcklbw	%xmm0, %xmm5
	psubw	%xmm5, %xmm7
	pcmpgtw	%xmm1, %xmm7
	movd	(%r15,%r9), %xmm6
	movd	(%r14,%r9), %xmm8
	movdqa	%xmm6, %xmm5
	pmaxub	%xmm8, %xmm5
	punpcklbw	%xmm0, %xmm5
	pminub	%xmm8, %xmm6
	punpcklbw	%xmm0, %xmm6
	psubw	%xmm6, %xmm5
	pcmpgtw	%xmm2, %xmm5
	por	%xmm7, %xmm5
	punpcklwd	%xmm5, %xmm5
	movd	(%rbx,%r9), %xmm6
	movd	(%r11,%r9), %xmm7
	movdqa	%xmm6, %xmm8
	pmaxub	%xmm7, %xmm8
	punpcklbw	%xmm0, %xmm8
	pminub	%xmm7, %xmm6
	punpcklbw	%xmm0, %xmm6
	punpcklwd	%xmm6, %xmm6
	punpcklwd	%xmm8, %xmm8
	psubw	%xmm6, %xmm8
	pcmpgtw	%xmm3, %xmm8
	por	%xmm5, %xmm8
	pand	%xmm4, %xmm8
	packuswb	%xmm8, %xmm8
	packuswb	%xmm8, %xmm8
	movd	%xmm8, (%rbp,%r9)
	addq	$-4, %r10
	addq	$4, %rbp
	addq	$4, %r11
	addq	$4, %rbx
	addq	$4, %r14
	addq	$4, %r15
	addq	$4, %r13
	addq	$4, %r12
	cmpq	%r10, %r9
	jne	.LBB0_10
	movq	-8(%rsp), %r10
	movq	%r10, %r9
	cmpq	%rax, %r10
	je	.LBB0_14
.LBB0_12:
	leaq	(%rdx,%r8), %r10
	addq	%rdi, %r8
	leaq	(%rdx,%rsi), %r11
	addq	%rdi, %rsi
	.p2align	4
.LBB0_13:
	movzbl	(%rdi,%r9), %ebx
	movzbl	(%rdx,%r9), %ebp
	cmpb	%bpl, %bl
	movl	%ebp, %r14d
	cmoval	%ebx, %r14d
	cmovbl	%ebx, %ebp
	movzbl	%r14b, %ebx
	movzbl	%bpl, %ebp
	subl	%ebp, %ebx
	cmpw	$49, %bx
	setge	%bl
	movzbl	(%rsi,%r9), %ebp
	movzbl	(%r11,%r9), %r14d
	cmpb	%r14b, %bpl
	movl	%r14d, %r15d
	cmoval	%ebp, %r15d
	movzbl	%r15b, %r15d
	cmovbl	%ebp, %r14d
	movzbl	%r14b, %ebp
	subl	%ebp, %r15d
	cmpw	$8, %r15w
	setge	%bpl
	orb	%bl, %bpl
	movzbl	(%r8,%r9), %ebx
	movzbl	(%r10,%r9), %r14d
	cmpb	%r14b, %bl
	movl	%r14d, %r15d
	cmoval	%ebx, %r15d
	cmovbl	%ebx, %r14d
	movzbl	%r15b, %ebx
	movzbl	%r14b, %r14d
	subl	%r14d, %ebx
	cmpw	$7, %bx
	setge	%bl
	orb	%bpl, %bl
	movb	%bl, (%rcx,%r9)
	decq	%rax
	incq	%rcx
	incq	%r10
	incq	%r8
	incq	%r11
	incq	%rsi
	incq	%rdx
	incq	%rdi
	cmpq	%rax, %r9
	jne	.LBB0_13
.LBB0_14:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_15:
	retq
.Lfunc_end0:
	.size	ouro_hqflag_any, .Lfunc_end0-ouro_hqflag_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
