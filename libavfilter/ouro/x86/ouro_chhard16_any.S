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
	.globl	ouro_chhard16_any
	.p2align	4
	.type	ouro_chhard16_any,@function
ouro_chhard16_any:
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	subq	$48, %rsp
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
	movapd	(%rsp), %xmm4
	movapd	16(%rsp), %xmm3
	movapd	32(%rsp), %xmm15
	cvttsd2si	%xmm0, %rax
	ucomisd	.LCPI0_0(%rip), %xmm0
	movabsq	$9223372036854775807, %rcx
	cmovbeq	%rax, %rcx
	xorl	%eax, %eax
	ucomisd	%xmm0, %xmm0
	cmovnpq	%rcx, %rax
	testq	%r14, %r14
	je	.LBB0_8
	cmpq	$8, %r14
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %rcx
	andq	%r14, %rcx
	movapd	%xmm15, %xmm0
	unpcklpd	%xmm15, %xmm0
	movapd	%xmm15, %xmm1
	unpckhpd	%xmm15, %xmm1
	movapd	%xmm3, %xmm2
	unpcklpd	%xmm3, %xmm2
	movapd	%xmm4, %xmm3
	unpcklpd	%xmm4, %xmm3
	movd	%eax, %xmm4
	pshuflw	$0, %xmm4, %xmm4
	pshufd	$68, %xmm4, %xmm4
	leaq	(%r14,%r14), %rsi
	movabsq	$562949953421296, %rdx
	andq	%rsi, %rdx
	xorl	%esi, %esi
	pxor	%xmm5, %xmm5
	movapd	.LCPI0_1(%rip), %xmm6
	.p2align	4
.LBB0_4:
	movdqu	(%r15,%rsi), %xmm7
	movdqa	%xmm7, %xmm8
	punpcklwd	%xmm5, %xmm8
	pshufd	$238, %xmm8, %xmm9
	cvtdq2pd	%xmm9, %xmm14
	cvtdq2pd	%xmm8, %xmm13
	movdqa	%xmm7, %xmm8
	punpckhwd	%xmm5, %xmm8
	pshufd	$238, %xmm8, %xmm9
	cvtdq2pd	%xmm9, %xmm12
	cvtdq2pd	%xmm8, %xmm11
	movdqu	(%rbx,%rsi), %xmm8
	movdqa	%xmm8, %xmm10
	punpcklwd	%xmm5, %xmm10
	pshufd	$238, %xmm10, %xmm9
	cvtdq2pd	%xmm9, %xmm9
	cvtdq2pd	%xmm10, %xmm10
	subpd	%xmm0, %xmm14
	subpd	%xmm1, %xmm9
	mulpd	%xmm14, %xmm14
	mulpd	%xmm9, %xmm9
	addpd	%xmm14, %xmm9
	movdqa	%xmm8, %xmm14
	punpckhwd	%xmm5, %xmm14
	subpd	%xmm0, %xmm13
	subpd	%xmm1, %xmm10
	mulpd	%xmm13, %xmm13
	mulpd	%xmm10, %xmm10
	addpd	%xmm13, %xmm10
	pshufd	$238, %xmm14, %xmm13
	cvtdq2pd	%xmm13, %xmm13
	cvtdq2pd	%xmm14, %xmm14
	subpd	%xmm0, %xmm12
	subpd	%xmm1, %xmm13
	mulpd	%xmm12, %xmm12
	mulpd	%xmm13, %xmm13
	addpd	%xmm12, %xmm13
	subpd	%xmm0, %xmm11
	subpd	%xmm1, %xmm14
	mulpd	%xmm11, %xmm11
	mulpd	%xmm14, %xmm14
	addpd	%xmm11, %xmm14
	divpd	%xmm2, %xmm13
	divpd	%xmm2, %xmm14
	andpd	%xmm6, %xmm14
	andpd	%xmm6, %xmm13
	sqrtpd	%xmm13, %xmm11
	sqrtpd	%xmm14, %xmm12
	movapd	%xmm3, %xmm13
	cmpltpd	%xmm12, %xmm13
	movapd	%xmm3, %xmm12
	cmpltpd	%xmm11, %xmm12
	divpd	%xmm2, %xmm9
	divpd	%xmm2, %xmm10
	andpd	%xmm6, %xmm10
	andpd	%xmm6, %xmm9
	sqrtpd	%xmm9, %xmm9
	sqrtpd	%xmm10, %xmm10
	packssdw	%xmm12, %xmm13
	movapd	%xmm3, %xmm11
	cmpltpd	%xmm10, %xmm11
	movapd	%xmm3, %xmm10
	cmpltpd	%xmm9, %xmm10
	packssdw	%xmm10, %xmm11
	packssdw	%xmm13, %xmm11
	movdqa	%xmm11, %xmm9
	pandn	%xmm7, %xmm9
	movdqa	%xmm4, %xmm7
	pand	%xmm11, %xmm7
	por	%xmm7, %xmm9
	movdqu	%xmm9, (%r15,%rsi)
	pandn	%xmm8, %xmm11
	por	%xmm7, %xmm11
	movdqu	%xmm11, (%rbx,%rsi)
	addq	$16, %rsi
	cmpq	%rsi, %rdx
	jne	.LBB0_4
	cmpq	%rcx, %r14
	movapd	16(%rsp), %xmm3
	movapd	(%rsp), %xmm4
	je	.LBB0_8
.LBB0_6:
	movapd	.LCPI0_1(%rip), %xmm0
	.p2align	4
.LBB0_7:
	movzwl	(%r15,%rcx,2), %edx
	movd	%edx, %xmm1
	movzwl	(%rbx,%rcx,2), %esi
	pinsrw	$2, %esi, %xmm1
	cvtdq2pd	%xmm1, %xmm1
	subpd	%xmm15, %xmm1
	mulpd	%xmm1, %xmm1
	movapd	%xmm1, %xmm2
	unpckhpd	%xmm1, %xmm2
	addsd	%xmm1, %xmm2
	divsd	%xmm3, %xmm2
	andpd	%xmm0, %xmm2
	xorps	%xmm1, %xmm1
	sqrtsd	%xmm2, %xmm1
	ucomisd	%xmm4, %xmm1
	cmoval	%eax, %edx
	cmoval	%eax, %esi
	movw	%dx, (%r15,%rcx,2)
	movw	%si, (%rbx,%rcx,2)
	incq	%rcx
	cmpq	%rcx, %r14
	jne	.LBB0_7
.LBB0_8:
	addq	$48, %rsp
	popq	%rbx
	popq	%r14
	popq	%r15
	retq
.Lfunc_end0:
	.size	ouro_chhard16_any, .Lfunc_end0-ouro_chhard16_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
