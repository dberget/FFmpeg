/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.quad	0x40dfffc000000000
	.quad	0x40dfffc000000000
.LCPI0_1:
	.long	0x3fc00000
	.long	0x3fc00000
	.long	0x3fc00000
	.long	0x3fc00000
.LCPI0_2:
	.quad	0x3ff0000000000000
	.quad	0x3ff0000000000000
.LCPI0_3:
	.short	65535
	.short	0
	.short	65535
	.short	0
	.short	65535
	.short	0
	.short	65535
	.short	0
.LCPI0_4:
	.byte	2
	.byte	0
	.byte	2
	.byte	0
	.byte	2
	.byte	0
	.byte	2
	.byte	0
	.zero	1
	.byte	0
	.zero	1
	.byte	0
	.zero	1
	.byte	0
	.zero	1
	.byte	0
.LCPI0_5:
	.long	0x3fc00000
	.long	0x3fc00000
	.zero	4
	.zero	4
.LCPI0_6:
	.short	65535
	.short	0
	.short	65535
	.short	0
	.short	0
	.short	0
	.short	0
	.short	0
.LCPI0_7:
	.byte	2
	.byte	0
	.byte	2
	.byte	0
	.byte	2
	.byte	0
	.byte	2
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.text
	.globl	ouro_affind_any
	.p2align	4
	.type	ouro_affind_any,@function
ouro_affind_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$344, %rsp
	movq	%rdi, 120(%rsp)
	testq	%rsi, %rsi
	je	.LBB0_15
	movq	%rdx, %rbx
	movq	%rsi, %r14
	movq	400(%rsp), %rax
	movups	(%r8), %xmm1
	movsd	16(%r8), %xmm2
	movq	(%rax), %xmm0
	movl	8(%rax), %eax
	cmpq	$4, %rsi
	movdqa	%xmm0, 304(%rsp)
	movl	%eax, 76(%rsp)
	jae	.LBB0_3
	xorl	%r12d, %r12d
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710652, %r12
	andq	%r14, %r12
	movaps	%xmm1, %xmm3
	shufps	$0, %xmm1, %xmm3
	movaps	%xmm3, 288(%rsp)
	movaps	%xmm1, %xmm3
	shufps	$85, %xmm1, %xmm3
	movaps	%xmm3, 272(%rsp)
	movaps	%xmm1, %xmm3
	shufps	$170, %xmm1, %xmm3
	movaps	%xmm3, 256(%rsp)
	movaps	%xmm1, 128(%rsp)
	shufps	$255, %xmm1, %xmm1
	movaps	%xmm1, 240(%rsp)
	movaps	%xmm2, %xmm1
	shufps	$0, %xmm2, %xmm1
	movaps	%xmm1, 224(%rsp)
	movaps	%xmm2, 144(%rsp)
	shufps	$85, %xmm2, %xmm2
	movaps	%xmm2, 208(%rsp)
	pshufd	$0, %xmm0, %xmm1
	movdqa	%xmm1, 192(%rsp)
	pshufd	$85, %xmm0, %xmm0
	movdqa	%xmm0, 176(%rsp)
	movd	%eax, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movdqa	%xmm0, 160(%rsp)
	leaq	(,%r14,4), %rax
	movabsq	$1125899906842608, %r13
	andq	%rax, %r13
	xorl	%ebp, %ebp
	movq	120(%rsp), %r15
	.p2align	4
.LBB0_4:
	movups	(%rbx,%rbp), %xmm3
	movaps	288(%rsp), %xmm1
	mulps	%xmm3, %xmm1
	addps	272(%rsp), %xmm1
	addps	256(%rsp), %xmm1
	movaps	%xmm1, 80(%rsp)
	movaps	%xmm1, %xmm0
	unpckhpd	%xmm1, %xmm0
	cvtps2pd	%xmm0, %xmm4
	cvtps2pd	%xmm1, %xmm1
	mulps	240(%rsp), %xmm3
	addps	224(%rsp), %xmm3
	addps	208(%rsp), %xmm3
	movaps	%xmm3, 96(%rsp)
	movaps	%xmm3, %xmm2
	unpckhpd	%xmm3, %xmm2
	cvtps2pd	%xmm2, %xmm2
	movaps	%xmm2, 16(%rsp)
	cvtps2pd	%xmm3, %xmm2
	movaps	%xmm2, 320(%rsp)
	movapd	.LCPI0_0(%rip), %xmm2
	minpd	%xmm2, %xmm1
	minpd	%xmm2, %xmm4
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm4, %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	andpd	%xmm1, %xmm2
	movapd	%xmm2, 32(%rsp)
	andpd	%xmm4, %xmm0
	movapd	%xmm0, 48(%rsp)
	callq	floor@PLT
	movapd	%xmm0, (%rsp)
	pshufd	$238, 48(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, (%rsp)
	movaps	32(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 48(%rsp)
	pshufd	$238, 32(%rsp), %xmm0
	callq	floor@PLT
	movdqa	48(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm1
	cvttpd2dq	(%rsp), %xmm0
	unpcklpd	%xmm0, %xmm1
	movapd	%xmm1, 48(%rsp)
	movapd	320(%rsp), %xmm1
	movapd	.LCPI0_0(%rip), %xmm2
	minpd	%xmm2, %xmm1
	movapd	16(%rsp), %xmm0
	minpd	%xmm2, %xmm0
	xorps	%xmm3, %xmm3
	cmpltpd	%xmm0, %xmm3
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	andpd	%xmm1, %xmm2
	movapd	%xmm2, 32(%rsp)
	andpd	%xmm0, %xmm3
	movapd	%xmm3, 16(%rsp)
	movapd	%xmm3, %xmm0
	callq	floor@PLT
	movapd	%xmm0, (%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, (%rsp)
	movaps	32(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 16(%rsp)
	pshufd	$238, 32(%rsp), %xmm0
	callq	floor@PLT
	movdqa	16(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm2
	cvttpd2dq	(%rsp), %xmm0
	movaps	.LCPI0_1(%rip), %xmm1
	movaps	80(%rsp), %xmm3
	addps	%xmm1, %xmm3
	cvtps2pd	%xmm3, %xmm1
	unpcklpd	%xmm0, %xmm2
	movapd	%xmm2, 80(%rsp)
	movhlps	%xmm3, %xmm3
	cvtps2pd	%xmm3, %xmm3
	movapd	.LCPI0_2(%rip), %xmm2
	minpd	%xmm2, %xmm1
	minpd	%xmm2, %xmm3
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm3, %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	andpd	%xmm1, %xmm2
	movapd	%xmm2, 32(%rsp)
	andpd	%xmm3, %xmm0
	movapd	%xmm0, 16(%rsp)
	callq	floor@PLT
	movapd	%xmm0, (%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, (%rsp)
	movaps	32(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 16(%rsp)
	pshufd	$238, 32(%rsp), %xmm0
	callq	floor@PLT
	movdqa	16(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm3
	cvttpd2dq	(%rsp), %xmm0
	movaps	96(%rsp), %xmm2
	addps	.LCPI0_1(%rip), %xmm2
	cvtps2pd	%xmm2, %xmm1
	unpcklpd	%xmm0, %xmm3
	movapd	%xmm3, 96(%rsp)
	movhlps	%xmm2, %xmm2
	cvtps2pd	%xmm2, %xmm3
	movapd	.LCPI0_2(%rip), %xmm2
	minpd	%xmm2, %xmm1
	minpd	%xmm2, %xmm3
	xorpd	%xmm0, %xmm0
	cmpltpd	%xmm3, %xmm0
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	andpd	%xmm1, %xmm2
	movapd	%xmm2, 32(%rsp)
	andpd	%xmm3, %xmm0
	movapd	%xmm0, 16(%rsp)
	callq	floor@PLT
	movapd	%xmm0, (%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, (%rsp)
	movaps	32(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 16(%rsp)
	pshufd	$238, 32(%rsp), %xmm0
	callq	floor@PLT
	movdqa	16(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	movdqa	.LCPI0_3(%rip), %xmm2
	movdqa	48(%rsp), %xmm4
	pand	%xmm2, %xmm4
	movdqa	192(%rsp), %xmm1
	pcmpgtd	%xmm4, %xmm1
	movdqa	80(%rsp), %xmm3
	pand	%xmm2, %xmm3
	movdqa	176(%rsp), %xmm2
	pcmpgtd	%xmm3, %xmm2
	movdqa	%xmm3, %xmm5
	pand	%xmm1, %xmm2
	pshuflw	$232, %xmm0, %xmm0
	pshufhw	$232, %xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm0
	pshuflw	$216, %xmm0, %xmm0
	punpcklbw	%xmm0, %xmm0
	pshuflw	$232, 96(%rsp), %xmm1
	pshufhw	$232, %xmm1, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pshuflw	$216, %xmm1, %xmm1
	punpcklbw	%xmm1, %xmm1
	paddb	%xmm0, %xmm1
	pshufd	$216, %xmm1, %xmm0
	pshuflw	$160, %xmm0, %xmm0
	pshufhw	$160, %xmm0, %xmm0
	movq	.LCPI0_7(%rip), %xmm3
	pshuflw	$0, %xmm3, %xmm1
	pshufd	$196, %xmm3, %xmm3
	pshufhw	$0, %xmm3, %xmm3
	packuswb	%xmm1, %xmm3
	pshufd	$164, %xmm3, %xmm1
	pcmpeqb	%xmm0, %xmm1
	pand	%xmm2, %xmm1
	pshufd	$245, %xmm5, %xmm0
	movdqa	160(%rsp), %xmm3
	pmuludq	%xmm3, %xmm5
	pshufd	$232, %xmm5, %xmm2
	pshufd	$245, %xmm3, %xmm3
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm0
	punpckldq	%xmm0, %xmm2
	paddd	%xmm4, %xmm2
	pand	%xmm1, %xmm2
	pcmpeqd	%xmm0, %xmm0
	pxor	%xmm0, %xmm1
	por	%xmm2, %xmm1
	movdqu	%xmm1, (%r15,%rbp)
	addq	$16, %rbp
	cmpq	%rbp, %r13
	jne	.LBB0_4
	cmpq	%r12, %r14
	movaps	128(%rsp), %xmm1
	movaps	144(%rsp), %xmm2
	jne	.LBB0_6
.LBB0_15:
	addq	$344, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.LBB0_6:
	movaps	%xmm1, %xmm0
	shufps	$227, %xmm1, %xmm0
	movaps	%xmm0, 96(%rsp)
	movaps	%xmm1, %xmm0
	shufps	$1, %xmm2, %xmm0
	shufps	$226, %xmm2, %xmm0
	movaps	%xmm0, 80(%rsp)
	shufps	$214, %xmm2, %xmm1
	shufps	$226, %xmm2, %xmm1
	movaps	%xmm1, 128(%rsp)
	jmp	.LBB0_7
	.p2align	4
.LBB0_13:
	xorl	%ebx, %ebx
.LBB0_14:
	movapd	(%rsp), %xmm0
	callq	floor@PLT
	cvttsd2si	%xmm0, %eax
	testb	$1, %r13b
	cmovnel	%eax, %r14d
	movapd	48(%rsp), %xmm0
	unpcklpd	32(%rsp), %xmm0
	cvttpd2dq	%xmm0, %xmm0
	pextrw	$0, %xmm0, %eax
	pand	.LCPI0_6(%rip), %xmm0
	pshufd	$5, %xmm0, %xmm1
	pshufd	$80, 304(%rsp), %xmm2
	pcmpgtd	%xmm1, %xmm2
	addb	%bl, %r14b
	imull	76(%rsp), %eax
	pshufd	$85, %xmm0, %xmm0
	movd	%xmm0, %ecx
	addl	%eax, %ecx
	cmpb	$2, %r14b
	movl	$-1, %edx
	cmovnel	%edx, %ecx
	movmskpd	%xmm2, %eax
	cmpl	$3, %eax
	cmovnel	%edx, %ecx
	movq	120(%rsp), %rax
	movl	%ecx, (%rax,%r12,4)
	incq	%r12
	movq	%rbp, %r14
	cmpq	%r12, %rbp
	movq	%r15, %rbx
	movaps	128(%rsp), %xmm1
	je	.LBB0_15
.LBB0_7:
	movss	(%rbx,%r12,4), %xmm0
	shufps	$0, %xmm0, %xmm0
	mulps	96(%rsp), %xmm0
	addps	80(%rsp), %xmm0
	addps	%xmm1, %xmm0
	movaps	%xmm0, %xmm1
	addps	.LCPI0_5(%rip), %xmm1
	movlhps	%xmm0, %xmm1
	cvtps2pd	%xmm1, %xmm1
	cvtps2pd	%xmm0, %xmm2
	minpd	.LCPI0_2(%rip), %xmm1
	minpd	.LCPI0_0(%rip), %xmm2
	xorps	%xmm0, %xmm0
	movapd	%xmm1, (%rsp)
	cmpltpd	%xmm1, %xmm0
	xorpd	%xmm1, %xmm1
	cmpltpd	%xmm2, %xmm1
	shufps	$136, %xmm1, %xmm0
	movmskps	%xmm0, %r13d
	movapd	%xmm2, 48(%rsp)
	movapd	%xmm2, %xmm0
	unpckhpd	%xmm2, %xmm0
	callq	floor@PLT
	testb	$8, %r13b
	jne	.LBB0_9
	xorpd	%xmm0, %xmm0
.LBB0_9:
	movapd	%xmm0, 32(%rsp)
	movq	%r14, %rbp
	movaps	48(%rsp), %xmm0
	callq	floor@PLT
	testb	$4, %r13b
	jne	.LBB0_11
	xorps	%xmm0, %xmm0
.LBB0_11:
	movaps	%xmm0, 48(%rsp)
	movq	%rbx, %r15
	movapd	(%rsp), %xmm0
	unpckhpd	%xmm0, %xmm0
	callq	floor@PLT
	xorl	%r14d, %r14d
	testb	$2, %r13b
	je	.LBB0_13
	cvttsd2si	%xmm0, %ebx
	jmp	.LBB0_14
.Lfunc_end0:
	.size	ouro_affind_any, .Lfunc_end0-ouro_affind_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
