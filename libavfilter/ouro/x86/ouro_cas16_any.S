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
	.long	0x40800000
	.long	0x40800000
	.long	0x40800000
	.long	0x40800000
.LCPI0_2:
	.long	0x3f800000
	.long	0x3f800000
	.long	0x3f800000
	.long	0x3f800000
.LCPI0_3:
	.quad	0x40efffe000000000
	.quad	0x40efffe000000000
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_4:
	.long	0x40800000
.LCPI0_5:
	.long	0x3f800000
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_6:
	.quad	0x40efffe000000000
	.text
	.globl	ouro_cas16_any
	.p2align	4
	.type	ouro_cas16_any,@function
ouro_cas16_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$296, %rsp
	movq	%r8, 32(%rsp)
	movq	%rdx, %rbp
	movq	368(%rsp), %rax
	movl	4(%rax), %ecx
	xorl	%edx, %edx
	testl	%ecx, %ecx
	cmovgl	%ecx, %edx
	cmpl	$65535, %edx
	movl	$65535, %ecx
	cmovll	%edx, %ecx
	cmpq	$3, %rsi
	jb	.LBB0_9
	movq	%rsi, %r14
	movq	%rdi, %r15
	movq	384(%rsp), %rbx
	movq	352(%rsp), %rdx
	movss	(%rdx), %xmm1
	movl	(%rax), %esi
	cvtsi2sd	%ecx, %xmm2
	movzwl	(%rdi), %edx
	movzwl	2(%rdi), %r9d
	movzwl	(%rbp), %eax
	movzwl	2(%rbp), %r11d
	movq	32(%rsp), %rdi
	movzwl	(%rdi), %ecx
	movzwl	2(%rdi), %r13d
	addq	$-2, %r14
	cmpq	$8, %r14
	movaps	%xmm1, 224(%rsp)
	movl	%esi, 44(%rsp)
	movapd	%xmm2, 208(%rsp)
	jae	.LBB0_3
	xorl	%r12d, %r12d
	jmp	.LBB0_7
.LBB0_3:
	movq	%r14, %r12
	andq	$-8, %r12
	movd	%esi, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movdqa	%xmm0, 192(%rsp)
	shufps	$0, %xmm1, %xmm1
	movaps	%xmm1, 176(%rsp)
	unpcklpd	%xmm2, %xmm2
	movapd	%xmm2, 160(%rsp)
	movd	%r13d, %xmm2
	pslldq	$14, %xmm2
	movd	%ecx, %xmm5
	pslldq	$14, %xmm5
	movd	%r11d, %xmm4
	pslldq	$14, %xmm4
	movd	%eax, %xmm1
	pslldq	$14, %xmm1
	movd	%r9d, %xmm3
	pslldq	$14, %xmm3
	movd	%edx, %xmm6
	pslldq	$14, %xmm6
	xorl	%r13d, %r13d
	.p2align	4
.LBB0_4:
	movdqa	%xmm3, %xmm8
	movdqa	%xmm4, %xmm7
	movdqa	%xmm2, %xmm9
	movdqu	4(%r15,%r13,2), %xmm0
	psrldq	$14, %xmm8
	movdqa	%xmm0, %xmm3
	movdqa	%xmm0, %xmm12
	psrldq	$14, %xmm6
	movdqu	4(%rbp,%r13,2), %xmm14
	movdqa	%xmm14, %xmm0
	pslldq	$2, %xmm3
	pslldq	$2, %xmm0
	psrldq	$14, %xmm7
	por	%xmm0, %xmm7
	por	%xmm3, %xmm8
	movdqa	%xmm7, %xmm4
	movdqa	%xmm7, %xmm10
	movdqa	%xmm7, 144(%rsp)
	pslldq	$2, %xmm4
	psrldq	$14, %xmm1
	movdqa	%xmm8, %xmm7
	movdqa	%xmm8, %xmm11
	movdqa	%xmm8, 128(%rsp)
	por	%xmm4, %xmm1
	movq	32(%rsp), %rax
	movdqu	4(%rax,%r13,2), %xmm8
	movdqa	%xmm8, %xmm2
	movdqa	%xmm8, %xmm15
	pslldq	$2, %xmm7
	pslldq	$2, %xmm2
	psrldq	$14, %xmm9
	por	%xmm2, %xmm9
	por	%xmm7, %xmm6
	movdqa	%xmm9, %xmm8
	movdqa	%xmm9, %xmm13
	movdqa	%xmm9, 112(%rsp)
	psrldq	$14, %xmm5
	movdqa	%xmm1, %xmm9
	psubusw	%xmm10, %xmm9
	movdqa	%xmm1, %xmm7
	psubw	%xmm9, %xmm7
	movdqa	%xmm7, %xmm9
	pslldq	$2, %xmm8
	psubusw	%xmm14, %xmm9
	psubw	%xmm9, %xmm7
	movdqa	%xmm7, %xmm9
	por	%xmm8, %xmm5
	psubusw	%xmm11, %xmm9
	psubw	%xmm9, %xmm7
	movdqa	%xmm7, %xmm8
	psubusw	%xmm13, %xmm8
	movdqa	%xmm10, %xmm9
	psubusw	%xmm1, %xmm9
	paddw	%xmm1, %xmm9
	psubw	%xmm8, %xmm7
	movdqa	%xmm14, %xmm8
	psubusw	%xmm9, %xmm8
	paddw	%xmm9, %xmm8
	movdqa	%xmm11, %xmm9
	psubusw	%xmm8, %xmm9
	paddw	%xmm8, %xmm9
	movdqa	%xmm13, %xmm8
	psubusw	%xmm9, %xmm8
	paddw	%xmm9, %xmm8
	movdqa	%xmm7, %xmm10
	psubusw	%xmm6, %xmm10
	movdqa	%xmm7, %xmm9
	movdqa	%xmm7, %xmm11
	psubw	%xmm10, %xmm7
	movdqa	%xmm7, %xmm10
	movdqa	%xmm12, 272(%rsp)
	psubusw	%xmm12, %xmm10
	psubw	%xmm10, %xmm7
	movdqa	%xmm7, %xmm10
	psubusw	%xmm5, %xmm10
	psubw	%xmm10, %xmm7
	psubusw	%xmm8, %xmm6
	paddw	%xmm8, %xmm6
	psubusw	%xmm6, %xmm12
	paddw	%xmm6, %xmm12
	movdqa	%xmm7, %xmm6
	movdqa	%xmm15, 256(%rsp)
	psubusw	%xmm15, %xmm6
	psubw	%xmm6, %xmm7
	pxor	%xmm13, %xmm13
	punpcklwd	%xmm13, %xmm11
	movdqa	%xmm7, %xmm10
	punpcklwd	%xmm13, %xmm7
	paddd	%xmm11, %xmm7
	psubusw	%xmm12, %xmm5
	paddw	%xmm12, %xmm5
	movdqa	%xmm15, %xmm6
	psubusw	%xmm5, %xmm6
	paddw	%xmm5, %xmm6
	punpckhwd	%xmm13, %xmm9
	punpckhwd	%xmm13, %xmm10
	paddd	%xmm9, %xmm10
	movdqa	%xmm8, %xmm9
	punpcklwd	%xmm13, %xmm9
	movdqa	%xmm6, %xmm5
	punpcklwd	%xmm13, %xmm5
	paddd	%xmm9, %xmm5
	punpckhwd	%xmm13, %xmm8
	punpckhwd	%xmm13, %xmm6
	paddd	%xmm8, %xmm6
	paddd	%xmm5, %xmm7
	movdqa	192(%rsp), %xmm8
	movdqa	%xmm8, %xmm9
	paddd	%xmm6, %xmm10
	pcmpgtd	%xmm7, %xmm9
	pand	%xmm9, %xmm7
	pandn	%xmm8, %xmm9
	por	%xmm7, %xmm9
	movdqa	%xmm8, %xmm7
	pcmpgtd	%xmm10, %xmm7
	pand	%xmm7, %xmm10
	pandn	%xmm8, %xmm7
	por	%xmm10, %xmm7
	movdqa	%xmm6, %xmm8
	pcmpgtd	%xmm7, %xmm8
	movdqa	%xmm6, %xmm10
	pand	%xmm8, %xmm10
	pandn	%xmm7, %xmm8
	movdqa	%xmm5, %xmm7
	pcmpgtd	%xmm9, %xmm7
	movdqa	%xmm5, %xmm11
	pand	%xmm7, %xmm11
	pandn	%xmm9, %xmm7
	por	%xmm10, %xmm8
	por	%xmm11, %xmm7
	movdqa	%xmm5, %xmm9
	pcmpeqd	%xmm13, %xmm9
	psubd	%xmm5, %xmm7
	psubd	%xmm9, %xmm5
	movdqa	%xmm6, %xmm9
	pcmpeqd	%xmm13, %xmm9
	psubd	%xmm6, %xmm8
	psubd	%xmm9, %xmm6
	cvtdq2pd	%xmm8, %xmm9
	pshufd	$238, %xmm8, %xmm8
	cvtdq2pd	%xmm8, %xmm8
	cvtdq2pd	%xmm6, %xmm10
	divpd	%xmm10, %xmm9
	pshufd	$238, %xmm6, %xmm6
	cvtdq2pd	%xmm6, %xmm6
	divpd	%xmm6, %xmm8
	cvtdq2pd	%xmm7, %xmm6
	pshufd	$238, %xmm7, %xmm7
	cvtdq2pd	%xmm7, %xmm7
	cvtdq2pd	%xmm5, %xmm10
	divpd	%xmm10, %xmm6
	pshufd	$238, %xmm5, %xmm5
	cvtdq2pd	%xmm5, %xmm5
	cvtpd2ps	%xmm9, %xmm9
	cvtpd2ps	%xmm8, %xmm8
	divpd	%xmm5, %xmm7
	cvtpd2ps	%xmm6, %xmm6
	unpcklpd	%xmm8, %xmm9
	cvtpd2ps	%xmm7, %xmm5
	unpcklpd	%xmm5, %xmm6
	movapd	.LCPI0_0(%rip), %xmm5
	andpd	%xmm5, %xmm6
	andpd	%xmm5, %xmm9
	sqrtps	%xmm9, %xmm5
	sqrtps	%xmm6, %xmm6
	movaps	176(%rsp), %xmm7
	divps	%xmm7, %xmm6
	divps	%xmm7, %xmm5
	punpckhwd	%xmm13, %xmm3
	movdqa	128(%rsp), %xmm7
	punpcklwd	%xmm13, %xmm7
	punpckhwd	%xmm13, %xmm4
	movdqa	%xmm14, 240(%rsp)
	movdqa	%xmm14, %xmm8
	punpcklwd	%xmm13, %xmm8
	paddd	%xmm7, %xmm8
	movdqa	%xmm14, %xmm7
	punpckhwd	%xmm13, %xmm7
	cvtps2pd	%xmm6, %xmm9
	paddd	%xmm3, %xmm7
	punpckhwd	%xmm13, %xmm2
	cvtps2pd	%xmm5, %xmm3
	paddd	%xmm7, %xmm2
	paddd	%xmm4, %xmm2
	movdqa	112(%rsp), %xmm4
	movaps	%xmm5, %xmm7
	punpcklwd	%xmm13, %xmm4
	paddd	%xmm8, %xmm4
	movaps	%xmm6, %xmm8
	unpckhpd	%xmm5, %xmm7
	unpckhpd	%xmm6, %xmm8
	punpcklwd	%xmm13, %xmm1
	cvtps2pd	%xmm8, %xmm8
	paddd	%xmm1, %xmm4
	cvtdq2pd	%xmm4, %xmm1
	mulpd	%xmm9, %xmm1
	cvtdq2pd	%xmm2, %xmm9
	cvtps2pd	%xmm7, %xmm7
	pshufd	$238, %xmm2, %xmm2
	cvtdq2pd	%xmm2, %xmm2
	mulpd	%xmm3, %xmm9
	pshufd	$238, %xmm4, %xmm3
	cvtdq2pd	%xmm3, %xmm3
	mulpd	%xmm7, %xmm2
	mulpd	%xmm8, %xmm3
	movdqa	144(%rsp), %xmm4
	punpckhwd	%xmm13, %xmm0
	punpcklwd	%xmm13, %xmm4
	cvtdq2pd	%xmm0, %xmm7
	cvtpd2ps	%xmm9, %xmm8
	cvtpd2ps	%xmm1, %xmm1
	cvtpd2ps	%xmm2, %xmm2
	cvtpd2ps	%xmm3, %xmm3
	cvtdq2pd	%xmm4, %xmm9
	unpcklpd	%xmm3, %xmm1
	cvtps2pd	%xmm1, %xmm1
	addpd	%xmm9, %xmm1
	unpcklpd	%xmm2, %xmm8
	cvtps2pd	%xmm8, %xmm8
	addpd	%xmm7, %xmm8
	pshufd	$238, %xmm4, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	cvtps2pd	%xmm3, %xmm3
	addpd	%xmm4, %xmm3
	pshufd	$238, %xmm0, %xmm0
	cvtdq2pd	%xmm0, %xmm0
	cvtps2pd	%xmm2, %xmm2
	cvtpd2ps	%xmm3, %xmm3
	cvtpd2ps	%xmm1, %xmm1
	addpd	%xmm0, %xmm2
	unpcklpd	%xmm3, %xmm1
	cvtpd2ps	%xmm8, %xmm0
	cvtpd2ps	%xmm2, %xmm2
	movaps	.LCPI0_1(%rip), %xmm3
	mulps	%xmm3, %xmm5
	unpcklpd	%xmm2, %xmm0
	mulps	%xmm3, %xmm6
	movaps	.LCPI0_2(%rip), %xmm2
	addps	%xmm2, %xmm6
	addps	%xmm2, %xmm5
	divps	%xmm6, %xmm1
	divps	%xmm5, %xmm0
	cvtps2pd	%xmm1, %xmm3
	movhlps	%xmm1, %xmm1
	cvtps2pd	%xmm1, %xmm2
	cvtps2pd	%xmm0, %xmm1
	movhlps	%xmm0, %xmm0
	cvtps2pd	%xmm0, %xmm5
	movapd	160(%rsp), %xmm4
	minpd	%xmm4, %xmm1
	minpd	%xmm4, %xmm2
	minpd	%xmm4, %xmm3
	minpd	%xmm4, %xmm5
	movapd	.LCPI0_3(%rip), %xmm4
	minpd	%xmm4, %xmm3
	minpd	%xmm4, %xmm2
	minpd	%xmm4, %xmm1
	minpd	%xmm4, %xmm5
	xorpd	%xmm4, %xmm4
	cmpltpd	%xmm3, %xmm4
	andpd	%xmm3, %xmm4
	movapd	%xmm4, 96(%rsp)
	xorpd	%xmm3, %xmm3
	cmpltpd	%xmm2, %xmm3
	andpd	%xmm2, %xmm3
	movapd	%xmm3, 64(%rsp)
	xorpd	%xmm2, %xmm2
	cmpltpd	%xmm1, %xmm2
	andpd	%xmm1, %xmm2
	movapd	%xmm2, (%rsp)
	xorps	%xmm0, %xmm0
	cmpltpd	%xmm5, %xmm0
	andpd	%xmm5, %xmm0
	movapd	%xmm0, 16(%rsp)
	callq	floor@PLT
	movapd	%xmm0, 48(%rsp)
	pshufd	$238, 16(%rsp), %xmm0
	callq	floor@PLT
	movdqa	48(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 48(%rsp)
	movaps	(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 16(%rsp)
	pshufd	$238, (%rsp), %xmm0
	callq	floor@PLT
	movdqa	16(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, 16(%rsp)
	movaps	64(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, (%rsp)
	pshufd	$238, 64(%rsp), %xmm0
	callq	floor@PLT
	movdqa	(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	movdqa	%xmm1, (%rsp)
	movaps	96(%rsp), %xmm0
	callq	floor@PLT
	movaps	%xmm0, 64(%rsp)
	pshufd	$238, 96(%rsp), %xmm0
	callq	floor@PLT
	movdqa	240(%rsp), %xmm4
	movdqa	272(%rsp), %xmm3
	movdqa	64(%rsp), %xmm1
	punpcklqdq	%xmm0, %xmm1
	cvttpd2dq	%xmm1, %xmm0
	cvttpd2dq	(%rsp), %xmm1
	unpcklpd	%xmm1, %xmm0
	cvttpd2dq	16(%rsp), %xmm1
	cvttpd2dq	48(%rsp), %xmm2
	unpcklpd	%xmm2, %xmm1
	movdqa	256(%rsp), %xmm2
	pslld	$16, %xmm1
	psrad	$16, %xmm1
	pslld	$16, %xmm0
	psrad	$16, %xmm0
	packssdw	%xmm1, %xmm0
	movdqu	%xmm0, (%rbx,%r13,2)
	addq	$8, %r13
	movdqa	112(%rsp), %xmm5
	movdqa	144(%rsp), %xmm1
	movdqa	128(%rsp), %xmm6
	cmpq	%r13, %r12
	jne	.LBB0_4
	cmpq	%r12, %r14
	je	.LBB0_9
	pextrw	$7, %xmm2, %r13d
	pextrw	$6, %xmm2, %ecx
	pextrw	$7, %xmm4, %r11d
	pextrw	$6, %xmm4, %eax
	pextrw	$7, %xmm3, %r9d
	pextrw	$6, %xmm3, %edx
.LBB0_7:
	movq	%rbp, 88(%rsp)
	movq	%r14, 80(%rsp)
	.p2align	4
.LBB0_8:
	cmpw	%r11w, %ax
	movl	%r11d, %edi
	cmovbl	%eax, %edi
	movl	%r11d, %esi
	movl	%r11d, 16(%rsp)
	cmoval	%eax, %esi
	movzwl	4(%rbp,%r12,2), %ebx
	cmpw	%bx, %di
	cmovael	%ebx, %edi
	cmpw	%r9w, %di
	cmovael	%r9d, %edi
	movl	%r13d, %r14d
	cmpw	%r13w, %di
	cmovael	%r14d, %edi
	cmpw	%bx, %si
	cmovbel	%ebx, %esi
	movl	%ebx, (%rsp)
	cmpw	%r9w, %si
	cmovbel	%r9d, %esi
	movl	%r9d, %r10d
	movl	%r9d, 48(%rsp)
	cmpw	%r13w, %si
	cmovbel	%r14d, %esi
	movzwl	%di, %r8d
	cmpw	%dx, %r8w
	cmovael	%edx, %edi
	movzwl	4(%r15,%r12,2), %ebp
	cmpw	%bp, %di
	cmovael	%ebp, %edi
	cmpw	%cx, %di
	cmovael	%ecx, %edi
	movq	32(%rsp), %r9
	movzwl	4(%r9,%r12,2), %r13d
	cmpw	%r13w, %di
	cmovael	%r13d, %edi
	movzwl	%di, %edi
	addl	%r8d, %edi
	movzwl	%si, %r8d
	cmpw	%dx, %r8w
	cmovbel	%edx, %esi
	cmpw	%bp, %si
	cmovbel	%ebp, %esi
	cmpw	%cx, %si
	cmovbel	%ecx, %esi
	cmpw	%r13w, %si
	cmovbel	%r13d, %esi
	movzwl	%si, %ecx
	leal	(%rcx,%r8), %edx
	addl	%edx, %edi
	movl	44(%rsp), %esi
	cmpl	%esi, %edi
	cmovgel	%esi, %edi
	cmpl	%edi, %edx
	cmovgl	%edx, %edi
	subl	%edx, %edi
	cmpl	$1, %edx
	cvtsi2sd	%edi, %xmm0
	adcl	%r8d, %ecx
	cvtsi2sd	%ecx, %xmm1
	movzwl	%r10w, %ecx
	movzwl	%ax, %eax
	addl	%ecx, %eax
	movzwl	%r14w, %ecx
	addl	%eax, %ecx
	divsd	%xmm1, %xmm0
	cvtsd2ss	%xmm0, %xmm0
	andps	.LCPI0_0(%rip), %xmm0
	sqrtss	%xmm0, %xmm0
	divss	224(%rsp), %xmm0
	addl	%ebx, %ecx
	xorps	%xmm1, %xmm1
	cvtsi2sd	%ecx, %xmm1
	cvtss2sd	%xmm0, %xmm2
	mulsd	%xmm2, %xmm1
	movzwl	%r11w, %eax
	xorps	%xmm2, %xmm2
	cvtsi2sd	%eax, %xmm2
	cvtsd2ss	%xmm1, %xmm1
	cvtss2sd	%xmm1, %xmm1
	addsd	%xmm2, %xmm1
	mulss	.LCPI0_4(%rip), %xmm0
	cvtsd2ss	%xmm1, %xmm1
	addss	.LCPI0_5(%rip), %xmm0
	divss	%xmm0, %xmm1
	xorps	%xmm0, %xmm0
	cvtss2sd	%xmm1, %xmm0
	minsd	208(%rsp), %xmm0
	minsd	.LCPI0_6(%rip), %xmm0
	xorps	%xmm1, %xmm1
	maxsd	%xmm1, %xmm0
	leaq	1(%r12), %rbx
	callq	floor@PLT
	movl	(%rsp), %r11d
	movl	%ebp, %r9d
	cvttsd2si	%xmm0, %eax
	movq	384(%rsp), %rcx
	movw	%ax, (%rcx,%r12,2)
	movl	%r14d, %ecx
	movq	80(%rsp), %r14
	movl	16(%rsp), %eax
	movl	48(%rsp), %edx
	movq	88(%rsp), %rbp
	movq	%rbx, %r12
	cmpq	%rbx, %r14
	jne	.LBB0_8
.LBB0_9:
	addq	$296, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_cas16_any, .Lfunc_end0-ouro_cas16_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
