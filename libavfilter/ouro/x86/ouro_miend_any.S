/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_0:
	.quad	0x406fe00000000000
	.text
	.globl	ouro_miend_any
	.p2align	4
	.type	ouro_miend_any,@function
ouro_miend_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$24, %rsp
	movq	%r8, 16(%rsp)
	testq	%rsi, %rsi
	je	.LBB0_6
	movq	%rdx, %r14
	movq	%rsi, %r15
	movq	%rdi, %r12
	movq	112(%rsp), %r13
	movq	96(%rsp), %rax
	movl	(%rax), %eax
	movl	$1024, %ebx
	movl	%eax, 12(%rsp)
	subl	%eax, %ebx
	xorl	%ebp, %ebp
	jmp	.LBB0_2
	.p2align	4
.LBB0_4:
	movl	(%r12,%rbp,4), %ecx
.LBB0_5:
	movzwl	%ax, %eax
	xorps	%xmm0, %xmm0
	cvtsi2sd	%eax, %xmm0
	shll	$9, %eax
	addl	%ecx, %eax
	shrl	$10, %eax
	andl	$2097151, %eax
	xorps	%xmm1, %xmm1
	cvtsi2sd	%eax, %xmm1
	divsd	%xmm0, %xmm1
	xorps	%xmm0, %xmm0
	cvtsd2ss	%xmm1, %xmm0
	cvtss2sd	%xmm0, %xmm0
	minsd	.LCPI0_0(%rip), %xmm0
	xorpd	%xmm1, %xmm1
	maxsd	%xmm1, %xmm0
	callq	floor@PLT
	cvttsd2si	%xmm0, %eax
	movb	%al, (%r13,%rbp)
	incq	%rbp
	cmpq	%rbp, %r15
	je	.LBB0_6
.LBB0_2:
	movzwl	(%r14,%rbp,2), %ecx
	cmpw	$1, %cx
	movl	%ecx, %eax
	adcl	$0, %eax
	testw	%cx, %cx
	jne	.LBB0_4
	movq	16(%rsp), %rcx
	movzbl	(%rcx,%rbp), %edx
	imull	%ebx, %edx
	movq	80(%rsp), %rcx
	movzbl	(%rcx,%rbp), %ecx
	imull	12(%rsp), %ecx
	addl	%edx, %ecx
	jmp	.LBB0_5
.LBB0_6:
	addq	$24, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_miend_any, .Lfunc_end0-ouro_miend_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
