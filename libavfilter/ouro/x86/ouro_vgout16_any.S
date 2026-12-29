/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.long	0x3f000000
	.long	0x3f000000
	.long	0x3f000000
	.long	0x3f000000
.LCPI0_1:
	.quad	0x40efffe000000000
	.quad	0x40efffe000000000
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_2:
	.long	0x3f000000
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_3:
	.quad	0x40efffe000000000
	.text
	.globl	ouro_vgout16_any
	.p2align	4
	.type	ouro_vgout16_any,@function
ouro_vgout16_any:
	testq	%rsi, %rsi
	je	.LBB0_8
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$88, %rsp
	movq	%r8, %rbx
	movq	%rsi, %r14
	movq	%rdi, %r15
	movss	(%rdx), %xmm0
	cmpq	$4, %rsi
	movaps	%xmm0, 32(%rsp)
	jae	.LBB0_3
	xorl	%r12d, %r12d
	movaps	%xmm0, %xmm1
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710652, %r12
	andq	%r14, %r12
	shufps	$0, %xmm0, %xmm0
	movaps	%xmm0, 64(%rsp)
	leaq	(%r14,%r14), %rax
	movabsq	$562949953421304, %r13
	andq	%rax, %r13
	xorl	%ebp, %ebp
	.p2align	4
.LBB0_4:
	movups	(%r15,%rbp,2), %xmm0
	addps	.LCPI0_0(%rip), %xmm0
	minps	64(%rsp), %xmm0
	cvtps2pd	%xmm0, %xmm1
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm3
	movapd	.LCPI0_1(%rip), %xmm2
	minpd	%xmm2, %xmm1
	minpd	%xmm2, %xmm3
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm3, %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	andpd	%xmm1, %xmm2
	movapd	%xmm2, 48(%rsp)
	andpd	%xmm3, %xmm0
	movapd	%xmm0, (%rsp)
	callq	floor@PLT
	movapd	%xmm0, 16(%rsp)
	pshufd	$238, (%rsp), %xmm0
	callq	floor@PLT
	movdqa	16(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 16(%rsp)
	movaps	48(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, (%rsp)
	pshufd	$238, 48(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	16(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	pshuflw	$232, %xmm0, %xmm0
	pshufhw	$232, %xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	movq	%xmm0, (%rbx,%rbp)
	addq	$8, %rbp
	cmpq	%rbp, %r13
	jne	.LBB0_4
	cmpq	%r12, %r14
	movaps	32(%rsp), %xmm1
	je	.LBB0_7
	.p2align	4
.LBB0_6:
	movss	(%r15,%r12,4), %xmm0
	addss	.LCPI0_2(%rip), %xmm0
	minss	%xmm1, %xmm0
	cvtss2sd	%xmm0, %xmm0
	minsd	.LCPI0_3(%rip), %xmm0
	xorps	%xmm1, %xmm1
	maxsd	%xmm1, %xmm0
	callq	floor@PLT
	movaps	32(%rsp), %xmm1
	cvttsd2si	%xmm0, %eax
	movw	%ax, (%rbx,%r12,2)
	incq	%r12
	cmpq	%r12, %r14
	jne	.LBB0_6
.LBB0_7:
	addq	$88, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_8:
	retq
.Lfunc_end0:
	.size	ouro_vgout16_any, .Lfunc_end0-ouro_vgout16_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
