/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_0:
	.quad	0x43dfffffffffffff
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_1:
	.quad	0x7fffffffffffffff
	.quad	0x7fffffffffffffff
	.text
	.globl	ouro_chhard8_any
	.p2align	4
	.type	ouro_chhard8_any,@function
ouro_chhard8_any:
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	subq	$112, %rsp
	movq	%rdx, %rbx
	movq	%rsi, %r14
	movq	%rdi, %r15
	movups	(%r8), %xmm0
	movaps	%xmm0, 32(%rsp)
	movsd	16(%r8), %xmm0
	movaps	%xmm0, 16(%rsp)
	movsd	24(%r8), %xmm0
	movaps	%xmm0, (%rsp)
	movsd	32(%r8), %xmm0
	callq	floor@PLT
	movapd	(%rsp), %xmm15
	movapd	16(%rsp), %xmm14
	movapd	32(%rsp), %xmm13
	cvttsd2si	%xmm0, %rax
	ucomisd	.LCPI0_0(%rip), %xmm0
	movabsq	$9223372036854775807, %rcx
	cmovbeq	%rax, %rcx
	xorl	%eax, %eax
	ucomisd	%xmm0, %xmm0
	cmovnpq	%rcx, %rax
	testq	%r14, %r14
	je	.LBB0_14
	movzbl	%al, %eax
	cmpq	$4, %r14
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %rdx
	movapd	%xmm13, %xmm0
	unpcklpd	%xmm13, %xmm0
	movapd	%xmm13, %xmm1
	unpckhpd	%xmm13, %xmm1
	cmpq	$16, %r14
	jae	.LBB0_5
	xorl	%ecx, %ecx
	jmp	.LBB0_9
.LBB0_5:
	movq	%r14, %rcx
	andq	%rdx, %rcx
	unpcklpd	%xmm14, %xmm14
	movapd	%xmm14, 64(%rsp)
	movapd	%xmm15, %xmm3
	unpcklpd	%xmm15, %xmm3
	movd	%eax, %xmm4
	punpcklbw	%xmm4, %xmm4
	pshuflw	$0, %xmm4, %xmm4
	pshufd	$68, %xmm4, %xmm4
	movdqa	%xmm4, 80(%rsp)
	xorl	%esi, %esi
	.p2align	4
.LBB0_6:
	movdqu	(%r15,%rsi), %xmm2
	movdqa	%xmm2, %xmm4
	movdqa	%xmm2, %xmm9
	movdqa	%xmm2, 96(%rsp)
	pxor	%xmm2, %xmm2
	punpckhbw	%xmm2, %xmm4
	movdqa	%xmm4, %xmm5
	punpckhwd	%xmm2, %xmm5
	pshufd	$238, %xmm5, %xmm6
	cvtdq2pd	%xmm6, %xmm14
	cvtdq2pd	%xmm5, %xmm7
	punpcklwd	%xmm2, %xmm4
	pshufd	$238, %xmm4, %xmm5
	cvtdq2pd	%xmm5, %xmm5
	cvtdq2pd	%xmm4, %xmm6
	punpcklbw	%xmm2, %xmm9
	movdqa	%xmm9, %xmm10
	punpcklwd	%xmm2, %xmm10
	pshufd	$238, %xmm10, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	cvtdq2pd	%xmm10, %xmm13
	punpckhwd	%xmm2, %xmm9
	pshufd	$238, %xmm9, %xmm10
	cvtdq2pd	%xmm10, %xmm12
	cvtdq2pd	%xmm9, %xmm11
	movdqu	(%rbx,%rsi), %xmm15
	movdqa	%xmm15, 48(%rsp)
	punpckhbw	%xmm2, %xmm15
	movdqa	%xmm15, %xmm10
	punpckhwd	%xmm2, %xmm10
	pshufd	$238, %xmm10, %xmm9
	cvtdq2pd	%xmm9, %xmm9
	cvtdq2pd	%xmm10, %xmm10
	punpcklwd	%xmm2, %xmm15
	subpd	%xmm0, %xmm14
	subpd	%xmm1, %xmm9
	mulpd	%xmm14, %xmm14
	mulpd	%xmm9, %xmm9
	addpd	%xmm14, %xmm9
	pshufd	$238, %xmm15, %xmm14
	cvtdq2pd	%xmm14, %xmm14
	cvtdq2pd	%xmm15, %xmm15
	subpd	%xmm0, %xmm7
	subpd	%xmm1, %xmm10
	mulpd	%xmm7, %xmm7
	mulpd	%xmm10, %xmm10
	addpd	%xmm7, %xmm10
	movdqa	48(%rsp), %xmm8
	punpcklbw	%xmm2, %xmm8
	subpd	%xmm0, %xmm5
	subpd	%xmm1, %xmm14
	mulpd	%xmm5, %xmm5
	mulpd	%xmm14, %xmm14
	addpd	%xmm5, %xmm14
	movdqa	%xmm8, %xmm7
	punpcklwd	%xmm2, %xmm7
	subpd	%xmm0, %xmm6
	subpd	%xmm1, %xmm15
	mulpd	%xmm6, %xmm6
	mulpd	%xmm15, %xmm15
	addpd	%xmm6, %xmm15
	pshufd	$238, %xmm7, %xmm5
	cvtdq2pd	%xmm5, %xmm5
	cvtdq2pd	%xmm7, %xmm6
	subpd	%xmm0, %xmm4
	subpd	%xmm1, %xmm5
	mulpd	%xmm4, %xmm4
	mulpd	%xmm5, %xmm5
	addpd	%xmm4, %xmm5
	punpckhwd	%xmm2, %xmm8
	subpd	%xmm0, %xmm13
	subpd	%xmm1, %xmm6
	mulpd	%xmm13, %xmm13
	mulpd	%xmm6, %xmm6
	addpd	%xmm13, %xmm6
	pshufd	$238, %xmm8, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	cvtdq2pd	%xmm8, %xmm7
	subpd	%xmm0, %xmm12
	subpd	%xmm1, %xmm4
	mulpd	%xmm12, %xmm12
	mulpd	%xmm4, %xmm4
	addpd	%xmm12, %xmm4
	subpd	%xmm0, %xmm11
	subpd	%xmm1, %xmm7
	mulpd	%xmm11, %xmm11
	mulpd	%xmm7, %xmm7
	addpd	%xmm11, %xmm7
	movapd	64(%rsp), %xmm2
	divpd	%xmm2, %xmm4
	divpd	%xmm2, %xmm7
	movapd	.LCPI0_1(%rip), %xmm11
	andpd	%xmm11, %xmm7
	andpd	%xmm11, %xmm4
	sqrtpd	%xmm4, %xmm4
	sqrtpd	%xmm7, %xmm7
	movapd	%xmm3, %xmm8
	cmpltpd	%xmm7, %xmm8
	movapd	%xmm3, %xmm7
	cmpltpd	%xmm4, %xmm7
	divpd	%xmm2, %xmm5
	divpd	%xmm2, %xmm6
	andpd	%xmm11, %xmm6
	andpd	%xmm11, %xmm5
	sqrtpd	%xmm5, %xmm5
	sqrtpd	%xmm6, %xmm6
	packssdw	%xmm7, %xmm8
	movapd	%xmm3, %xmm4
	cmpltpd	%xmm6, %xmm4
	movapd	%xmm3, %xmm6
	cmpltpd	%xmm5, %xmm6
	packssdw	%xmm6, %xmm4
	divpd	%xmm2, %xmm14
	divpd	%xmm2, %xmm15
	andpd	%xmm11, %xmm15
	andpd	%xmm11, %xmm14
	sqrtpd	%xmm14, %xmm5
	sqrtpd	%xmm15, %xmm6
	packssdw	%xmm8, %xmm4
	movapd	%xmm3, %xmm7
	cmpltpd	%xmm6, %xmm7
	movapd	%xmm3, %xmm6
	cmpltpd	%xmm5, %xmm6
	divpd	%xmm2, %xmm9
	divpd	%xmm2, %xmm10
	andpd	%xmm11, %xmm10
	andpd	%xmm11, %xmm9
	sqrtpd	%xmm9, %xmm5
	sqrtpd	%xmm10, %xmm8
	packssdw	%xmm6, %xmm7
	movapd	%xmm3, %xmm6
	cmpltpd	%xmm8, %xmm6
	movapd	%xmm3, %xmm8
	cmpltpd	%xmm5, %xmm8
	packssdw	%xmm8, %xmm6
	packssdw	%xmm6, %xmm7
	packsswb	%xmm7, %xmm4
	movdqa	%xmm4, %xmm5
	pandn	96(%rsp), %xmm5
	movdqa	80(%rsp), %xmm6
	pand	%xmm4, %xmm6
	por	%xmm6, %xmm5
	movdqu	%xmm5, (%r15,%rsi)
	pandn	48(%rsp), %xmm4
	por	%xmm6, %xmm4
	movdqu	%xmm4, (%rbx,%rsi)
	addq	$16, %rsi
	cmpq	%rsi, %rcx
	jne	.LBB0_6
	cmpq	%rcx, %r14
	movapd	32(%rsp), %xmm13
	movapd	16(%rsp), %xmm14
	movapd	(%rsp), %xmm15
	je	.LBB0_14
	testb	$12, %r14b
	je	.LBB0_12
.LBB0_9:
	movq	%rcx, %rsi
	addq	$12, %rdx
	movq	%rdx, %rcx
	andq	%r14, %rcx
	movapd	%xmm14, %xmm2
	unpcklpd	%xmm14, %xmm2
	movapd	%xmm15, %xmm3
	unpcklpd	%xmm15, %xmm3
	movd	%eax, %xmm4
	punpcklbw	%xmm4, %xmm4
	pshuflw	$0, %xmm4, %xmm4
	pxor	%xmm5, %xmm5
	movapd	.LCPI0_1(%rip), %xmm6
	.p2align	4
.LBB0_10:
	movd	(%r15,%rsi), %xmm7
	movdqa	%xmm7, %xmm8
	punpcklbw	%xmm5, %xmm8
	punpcklwd	%xmm5, %xmm8
	pshufd	$238, %xmm8, %xmm9
	cvtdq2pd	%xmm9, %xmm9
	cvtdq2pd	%xmm8, %xmm10
	movd	(%rbx,%rsi), %xmm8
	movdqa	%xmm8, %xmm11
	punpcklbw	%xmm5, %xmm11
	punpcklwd	%xmm5, %xmm11
	pshufd	$238, %xmm11, %xmm12
	cvtdq2pd	%xmm12, %xmm12
	cvtdq2pd	%xmm11, %xmm11
	subpd	%xmm0, %xmm10
	subpd	%xmm0, %xmm9
	subpd	%xmm1, %xmm11
	subpd	%xmm1, %xmm12
	mulpd	%xmm9, %xmm9
	mulpd	%xmm10, %xmm10
	mulpd	%xmm12, %xmm12
	addpd	%xmm9, %xmm12
	mulpd	%xmm11, %xmm11
	addpd	%xmm10, %xmm11
	divpd	%xmm2, %xmm12
	divpd	%xmm2, %xmm11
	andpd	%xmm6, %xmm11
	andpd	%xmm6, %xmm12
	sqrtpd	%xmm12, %xmm9
	sqrtpd	%xmm11, %xmm10
	movapd	%xmm3, %xmm11
	cmpltpd	%xmm10, %xmm11
	movapd	%xmm3, %xmm10
	cmpltpd	%xmm9, %xmm10
	packssdw	%xmm10, %xmm11
	packssdw	%xmm11, %xmm11
	packsswb	%xmm11, %xmm11
	movdqa	%xmm11, %xmm9
	pandn	%xmm7, %xmm9
	movdqa	%xmm4, %xmm7
	pand	%xmm11, %xmm7
	por	%xmm7, %xmm9
	movd	%xmm9, (%r15,%rsi)
	pandn	%xmm8, %xmm11
	por	%xmm7, %xmm11
	movd	%xmm11, (%rbx,%rsi)
	addq	$4, %rsi
	cmpq	%rsi, %rcx
	jne	.LBB0_10
	cmpq	%rcx, %r14
	je	.LBB0_14
.LBB0_12:
	movapd	.LCPI0_1(%rip), %xmm0
	.p2align	4
.LBB0_13:
	movzbl	(%r15,%rcx), %edx
	movzbl	(%rbx,%rcx), %esi
	movd	%edx, %xmm1
	pinsrw	$2, %esi, %xmm1
	cvtdq2pd	%xmm1, %xmm1
	subpd	%xmm13, %xmm1
	mulpd	%xmm1, %xmm1
	movapd	%xmm1, %xmm2
	unpckhpd	%xmm1, %xmm2
	addsd	%xmm1, %xmm2
	divsd	%xmm14, %xmm2
	andpd	%xmm0, %xmm2
	xorps	%xmm1, %xmm1
	sqrtsd	%xmm2, %xmm1
	ucomisd	%xmm15, %xmm1
	cmoval	%eax, %edx
	cmoval	%eax, %esi
	movb	%dl, (%r15,%rcx)
	movb	%sil, (%rbx,%rcx)
	incq	%rcx
	cmpq	%rcx, %r14
	jne	.LBB0_13
.LBB0_14:
	addq	$112, %rsp
	popq	%rbx
	popq	%r14
	popq	%r15
	retq
.Lfunc_end0:
	.size	ouro_chhard8_any, .Lfunc_end0-ouro_chhard8_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
