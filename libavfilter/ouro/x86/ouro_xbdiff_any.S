/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.short	1024
	.short	1024
	.short	1024
	.short	1024
	.zero	2
	.zero	2
	.zero	2
	.zero	2
	.text
	.globl	ouro_xbdiff_any
	.p2align	4
	.type	ouro_xbdiff_any,@function
ouro_xbdiff_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	72(%rsp), %rcx
	movslq	4(%rcx), %rax
	testq	%rax, %rax
	jle	.LBB0_8
	movq	88(%rsp), %r10
	movq	56(%rsp), %r11
	movslq	(%rcx), %rcx
	leaq	(%rcx,%rcx), %r14
	cmpl	$4, %eax
	jae	.LBB0_3
	xorl	%r9d, %r9d
	movq	%r14, %rbx
	jmp	.LBB0_6
.LBB0_3:
	movl	%eax, %r9d
	andl	$2147483644, %r9d
	leaq	(%rdx,%r14), %rbx
	movq	%r14, %rsi
	addq	%rdi, %r14
	leaq	(%rdx,%rcx), %r15
	leaq	(%rdi,%rcx), %r12
	xorl	%r13d, %r13d
	pxor	%xmm0, %xmm0
	movdqa	.LCPI0_0(%rip), %xmm1
	.p2align	4
.LBB0_4:
	movd	(%rdi,%r13), %xmm3
	movd	(%rdx,%r13), %xmm2
	movdqa	%xmm3, %xmm4
	pmaxub	%xmm2, %xmm4
	punpcklbw	%xmm0, %xmm4
	pminub	%xmm2, %xmm3
	punpcklbw	%xmm0, %xmm3
	movd	(%r12,%r13), %xmm5
	movd	(%r15,%r13), %xmm6
	movdqa	%xmm5, %xmm2
	pmaxub	%xmm6, %xmm2
	punpcklbw	%xmm0, %xmm2
	paddw	%xmm4, %xmm2
	pminub	%xmm6, %xmm5
	punpcklbw	%xmm0, %xmm5
	paddw	%xmm3, %xmm5
	movd	(%r14,%r13), %xmm3
	movd	(%rbx,%r13), %xmm4
	movdqa	%xmm3, %xmm6
	pmaxub	%xmm4, %xmm6
	punpcklbw	%xmm0, %xmm6
	pminub	%xmm4, %xmm3
	punpcklbw	%xmm0, %xmm3
	paddw	%xmm5, %xmm3
	psubw	%xmm3, %xmm2
	paddw	%xmm6, %xmm2
	movdqu	(%r8,%r13,4), %xmm3
	movdqu	(%r11,%r13,4), %xmm4
	pcmpeqd	%xmm3, %xmm4
	packssdw	%xmm4, %xmm4
	pandn	%xmm1, %xmm4
	paddw	%xmm2, %xmm4
	movq	%xmm4, (%r10,%r13,2)
	addq	$4, %r13
	cmpq	%r13, %r9
	jne	.LBB0_4
	cmpq	%rax, %r9
	movq	%rsi, %rbx
	je	.LBB0_8
.LBB0_6:
	subq	%r9, %rax
	leaq	(%r10,%r9,2), %rsi
	movq	%rsi, -8(%rsp)
	leaq	(%r11,%r9,4), %rsi
	movq	%rsi, -16(%rsp)
	leaq	(%r8,%r9,4), %rsi
	movq	%rsi, -24(%rsp)
	addq	%r9, %rbx
	leaq	(%rdx,%rbx), %rsi
	movq	%rsi, -32(%rsp)
	addq	%rdi, %rbx
	addq	%r9, %rcx
	leaq	(%rdx,%rcx), %rsi
	movq	%rsi, -40(%rsp)
	addq	%rdi, %rcx
	addq	%r9, %rdx
	addq	%r9, %rdi
	xorl	%r9d, %r9d
	movq	-16(%rsp), %r14
	.p2align	4
.LBB0_7:
	movzbl	(%rdi,%r9), %r12d
	movzbl	(%rdx,%r9), %r15d
	cmpb	%r15b, %r12b
	movl	%r15d, %ebp
	cmoval	%r12d, %ebp
	cmovbl	%r12d, %r15d
	movzbl	(%rcx,%r9), %esi
	movq	-40(%rsp), %r8
	movzbl	(%r8,%r9), %r13d
	cmpb	%r13b, %sil
	movl	%r13d, %r12d
	cmoval	%esi, %r12d
	cmovbl	%esi, %r13d
	movzbl	(%rbx,%r9), %esi
	movq	%rax, %r11
	movq	-32(%rsp), %rax
	movzbl	(%rax,%r9), %eax
	cmpb	%al, %sil
	movq	%rcx, %r8
	movl	%eax, %ecx
	cmoval	%esi, %ecx
	cmovbl	%esi, %eax
	movq	-24(%rsp), %rsi
	movl	(%rsi,%r9,4), %esi
	xorl	%r10d, %r10d
	cmpl	(%r14,%r9,4), %esi
	movzbl	%cl, %ecx
	setne	%r10b
	shll	$10, %r10d
	addl	%ecx, %r10d
	movzbl	%r15b, %ecx
	movzbl	%r13b, %esi
	addl	%ecx, %esi
	movzbl	%al, %eax
	addl	%eax, %esi
	movzbl	%bpl, %eax
	movzbl	%r12b, %ecx
	addl	%eax, %ecx
	movq	%r11, %rax
	subl	%esi, %ecx
	addl	%r10d, %ecx
	movq	-8(%rsp), %rsi
	movw	%cx, (%rsi,%r9,2)
	movq	%r8, %rcx
	incq	%r9
	cmpq	%r9, %r11
	jne	.LBB0_7
.LBB0_8:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_xbdiff_any, .Lfunc_end0-ouro_xbdiff_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
