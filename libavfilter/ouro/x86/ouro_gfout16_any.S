/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.long	0x7fffffff
	.long	0x7fffffff
	.long	0x7fffffff
	.long	0x7fffffff
.LCPI0_1:
	.quad	0x41d0000000000000
	.quad	0x41d0000000000000
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_2:
	.quad	0x41d0000000000000
	.text
	.globl	ouro_gfout16_any
	.p2align	4
	.type	ouro_gfout16_any,@function
ouro_gfout16_any:
	testq	%rsi, %rsi
	je	.LBB0_8
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$120, %rsp
	movq	%r8, %rbx
	movq	%rdx, %r14
	movq	%rsi, %r15
	movq	%rdi, %r12
	movq	192(%rsp), %r13
	movq	176(%rsp), %rax
	movss	(%rax), %xmm0
	cmpq	$4, %rsi
	movaps	%xmm0, 48(%rsp)
	jae	.LBB0_3
	xorl	%ebp, %ebp
	movaps	%xmm0, %xmm2
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710652, %rbp
	andq	%r15, %rbp
	shufps	$0, %xmm0, %xmm0
	movaps	%xmm0, 80(%rsp)
	leaq	(%r15,%r15), %rax
	movabsq	$562949953421304, %rcx
	andq	%rax, %rcx
	movq	%rcx, 40(%rsp)
	xorl	%r13d, %r13d
	.p2align	4
.LBB0_4:
	cvtps2pd	(%r12,%r13,2), %xmm0
	cvtps2pd	8(%r12,%r13,2), %xmm1
	movq	(%rbx,%r13), %xmm2
	pxor	%xmm3, %xmm3
	punpcklwd	%xmm3, %xmm2
	cvtdq2pd	%xmm2, %xmm3
	mulpd	%xmm0, %xmm3
	pshufd	$238, %xmm2, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	mulpd	%xmm1, %xmm0
	movups	(%r14,%r13,2), %xmm1
	cvtpd2ps	%xmm3, %xmm2
	mulps	80(%rsp), %xmm1
	cvtpd2ps	%xmm0, %xmm0
	unpcklpd	%xmm0, %xmm2
	addps	%xmm1, %xmm2
	movaps	%xmm2, 96(%rsp)
	movaps	%xmm2, %xmm0
	andps	.LCPI0_0(%rip), %xmm0
	pshufd	$238, %xmm0, %xmm1
	cvtps2pd	%xmm1, %xmm1
	cvtps2pd	%xmm0, %xmm3
	movapd	.LCPI0_1(%rip), %xmm2
	minpd	%xmm2, %xmm3
	minpd	%xmm2, %xmm1
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm1, %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm3, %xmm2
	andpd	%xmm3, %xmm2
	movapd	%xmm2, 64(%rsp)
	andpd	%xmm1, %xmm0
	movapd	%xmm0, 16(%rsp)
	callq	floor@PLT
	movapd	%xmm0, (%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, (%rsp)
	movaps	64(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 16(%rsp)
	pshufd	$238, 64(%rsp), %xmm0
	callq	floor@PLT
	movdqa	16(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	pshuflw	$232, %xmm0, %xmm0
	pshufhw	$232, %xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	xorpd	%xmm1, %xmm1
	psubw	%xmm0, %xmm1
	xorpd	%xmm2, %xmm2
	pcmpgtd	96(%rsp), %xmm2
	packssdw	%xmm2, %xmm2
	pand	%xmm2, %xmm1
	pandn	%xmm0, %xmm2
	por	%xmm1, %xmm2
	movq	192(%rsp), %rax
	movq	%xmm2, (%rax,%r13)
	addq	$8, %r13
	cmpq	%r13, 40(%rsp)
	jne	.LBB0_4
	cmpq	%rbp, %r15
	movq	192(%rsp), %r13
	movaps	48(%rsp), %xmm2
	je	.LBB0_7
	.p2align	4
.LBB0_6:
	movss	(%r12,%rbp,4), %xmm0
	cvtss2sd	%xmm0, %xmm0
	movzwl	(%rbx,%rbp,2), %eax
	xorps	%xmm1, %xmm1
	cvtsi2sd	%eax, %xmm1
	mulsd	%xmm0, %xmm1
	movss	(%r14,%rbp,4), %xmm0
	cvtsd2ss	%xmm1, %xmm1
	mulss	%xmm2, %xmm0
	addss	%xmm0, %xmm1
	movaps	%xmm1, (%rsp)
	movaps	%xmm1, %xmm0
	andps	.LCPI0_0(%rip), %xmm0
	cvtss2sd	%xmm0, %xmm0
	minsd	.LCPI0_2(%rip), %xmm0
	xorps	%xmm1, %xmm1
	maxsd	%xmm1, %xmm0
	callq	floor@PLT
	movaps	48(%rsp), %xmm2
	cvttsd2si	%xmm0, %eax
	movl	%eax, %ecx
	negl	%ecx
	movdqa	(%rsp), %xmm0
	movd	%xmm0, %edx
	testl	%edx, %edx
	cmovnsl	%eax, %ecx
	movw	%cx, (%r13,%rbp,2)
	incq	%rbp
	cmpq	%rbp, %r15
	jne	.LBB0_6
.LBB0_7:
	addq	$120, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_8:
	retq
.Lfunc_end0:
	.size	ouro_gfout16_any, .Lfunc_end0-ouro_gfout16_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
