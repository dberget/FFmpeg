/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.long	0x358637bd
	.long	0x358637bd
	.long	0x358637bd
	.long	0x358637bd
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_1:
	.long	0x358637bd
	.text
	.globl	ouro_tmmobius_any
	.p2align	4
	.type	ouro_tmmobius_any,@function
ouro_tmmobius_any:
	testq	%rsi, %rsi
	je	.LBB0_12
	pushq	%rbx
	movq	64(%rsp), %r9
	movq	48(%rsp), %rcx
	movq	32(%rsp), %rax
	movq	16(%rsp), %r10
	movss	(%r10), %xmm1
	movss	4(%r10), %xmm9
	movsd	8(%r10), %xmm2
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%r10d, %r10d
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710652, %r10
	andq	%rsi, %r10
	movaps	%xmm2, %xmm3
	shufps	$0, %xmm2, %xmm3
	movaps	%xmm9, -16(%rsp)
	movaps	%xmm9, %xmm4
	shufps	$0, %xmm9, %xmm4
	movaps	%xmm2, %xmm5
	shufps	$85, %xmm2, %xmm5
	movaps	%xmm1, %xmm0
	shufps	$0, %xmm1, %xmm0
	leaq	(,%rsi,4), %rbx
	movabsq	$1125899906842608, %r11
	andq	%rbx, %r11
	xorl	%ebx, %ebx
	movaps	.LCPI0_0(%rip), %xmm7
	.p2align	4
.LBB0_4:
	movups	(%rdi,%rbx), %xmm10
	movups	(%rdx,%rbx), %xmm8
	movaps	%xmm8, %xmm11
	maxps	%xmm10, %xmm11
	movups	(%r8,%rbx), %xmm9
	movaps	%xmm9, %xmm13
	maxps	%xmm11, %xmm13
	maxps	%xmm7, %xmm13
	cvtps2pd	%xmm13, %xmm11
	movaps	%xmm3, %xmm14
	addps	%xmm13, %xmm14
	movaps	%xmm5, %xmm15
	addps	%xmm13, %xmm15
	movaps	%xmm13, %xmm12
	unpckhpd	%xmm13, %xmm12
	cvtps2pd	%xmm12, %xmm12
	mulps	%xmm4, %xmm14
	divps	%xmm15, %xmm14
	cvtps2pd	%xmm14, %xmm15
	movaps	%xmm0, %xmm6
	cmpltps	%xmm13, %xmm6
	movhlps	%xmm14, %xmm14
	cvtps2pd	%xmm14, %xmm13
	movaps	%xmm6, %xmm14
	unpckhps	%xmm6, %xmm14
	unpcklps	%xmm6, %xmm6
	andps	%xmm6, %xmm15
	andnps	%xmm11, %xmm6
	orps	%xmm15, %xmm6
	andps	%xmm14, %xmm13
	andnps	%xmm12, %xmm14
	orps	%xmm13, %xmm14
	divpd	%xmm11, %xmm6
	cvtpd2ps	%xmm6, %xmm6
	divpd	%xmm12, %xmm14
	cvtpd2ps	%xmm14, %xmm11
	unpcklpd	%xmm11, %xmm6
	mulps	%xmm6, %xmm10
	movups	%xmm10, (%rax,%rbx)
	mulps	%xmm6, %xmm8
	movups	%xmm8, (%rcx,%rbx)
	mulps	%xmm9, %xmm6
	movups	%xmm6, (%r9,%rbx)
	addq	$16, %rbx
	cmpq	%rbx, %r11
	jne	.LBB0_4
	cmpq	%r10, %rsi
	movaps	-16(%rsp), %xmm9
	jne	.LBB0_6
.LBB0_11:
	popq	%rbx
.LBB0_12:
	retq
.LBB0_6:
	subq	%r10, %rsi
	leaq	(%r9,%r10,4), %r9
	leaq	(%rcx,%r10,4), %rcx
	leaq	(%rax,%r10,4), %rax
	leaq	(%r8,%r10,4), %r8
	leaq	(%rdx,%r10,4), %rdx
	leaq	(%rdi,%r10,4), %rdi
	xorl	%r10d, %r10d
	movss	.LCPI0_1(%rip), %xmm3
	jmp	.LBB0_7
	.p2align	4
.LBB0_9:
	movaps	%xmm7, %xmm8
.LBB0_10:
	divsd	%xmm7, %xmm8
	xorps	%xmm0, %xmm0
	cvtsd2ss	%xmm8, %xmm0
	mulss	%xmm0, %xmm6
	movss	%xmm6, (%rax,%r10,4)
	mulss	%xmm0, %xmm4
	movss	%xmm4, (%rcx,%r10,4)
	mulss	%xmm0, %xmm5
	movss	%xmm5, (%r9,%r10,4)
	incq	%r10
	cmpq	%r10, %rsi
	je	.LBB0_11
.LBB0_7:
	movss	(%rdi,%r10,4), %xmm6
	movss	(%rdx,%r10,4), %xmm4
	movaps	%xmm4, %xmm0
	maxss	%xmm6, %xmm0
	movss	(%r8,%r10,4), %xmm5
	movaps	%xmm5, %xmm8
	maxss	%xmm0, %xmm8
	maxss	%xmm3, %xmm8
	xorps	%xmm7, %xmm7
	cvtss2sd	%xmm8, %xmm7
	ucomiss	%xmm1, %xmm8
	jbe	.LBB0_9
	shufps	$0, %xmm8, %xmm8
	addps	%xmm2, %xmm8
	movaps	%xmm9, %xmm0
	mulss	%xmm8, %xmm0
	shufps	$85, %xmm8, %xmm8
	divss	%xmm8, %xmm0
	xorps	%xmm8, %xmm8
	cvtss2sd	%xmm0, %xmm8
	jmp	.LBB0_10
.Lfunc_end0:
	.size	ouro_tmmobius_any, .Lfunc_end0-ouro_tmmobius_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
