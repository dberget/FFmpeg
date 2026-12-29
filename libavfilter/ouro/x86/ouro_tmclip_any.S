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
.LCPI0_1:
	.quad	0x3ff0000000000000
	.quad	0x3ff0000000000000
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_2:
	.long	0x358637bd
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_3:
	.quad	0x3ff0000000000000
	.text
	.globl	ouro_tmclip_any
	.p2align	4
	.type	ouro_tmclip_any,@function
ouro_tmclip_any:
	testq	%rsi, %rsi
	je	.LBB0_9
	pushq	%rbx
	movq	64(%rsp), %r9
	movq	48(%rsp), %rcx
	movq	32(%rsp), %rax
	movq	16(%rsp), %r10
	movss	(%r10), %xmm0
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%r10d, %r10d
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710652, %r10
	andq	%rsi, %r10
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	leaq	(,%rsi,4), %rbx
	movabsq	$1125899906842608, %r11
	andq	%rbx, %r11
	xorl	%ebx, %ebx
	movaps	.LCPI0_0(%rip), %xmm2
	movapd	.LCPI0_1(%rip), %xmm3
	.p2align	4
.LBB0_4:
	movups	(%rdi,%rbx), %xmm6
	movups	(%rdx,%rbx), %xmm4
	movaps	%xmm4, %xmm7
	maxps	%xmm6, %xmm7
	movups	(%r8,%rbx), %xmm5
	movaps	%xmm5, %xmm8
	maxps	%xmm7, %xmm8
	maxps	%xmm2, %xmm8
	movaps	%xmm1, %xmm7
	mulps	%xmm8, %xmm7
	cvtps2pd	%xmm7, %xmm9
	movhlps	%xmm7, %xmm7
	cvtps2pd	%xmm7, %xmm7
	minpd	%xmm3, %xmm7
	minpd	%xmm3, %xmm9
	xorpd	%xmm10, %xmm10
	cmpltpd	%xmm9, %xmm10
	xorpd	%xmm11, %xmm11
	cmpltpd	%xmm7, %xmm11
	andpd	%xmm7, %xmm11
	andpd	%xmm9, %xmm10
	cvtpd2ps	%xmm10, %xmm7
	cvtpd2ps	%xmm11, %xmm9
	unpcklpd	%xmm9, %xmm7
	divps	%xmm8, %xmm7
	mulps	%xmm7, %xmm6
	movups	%xmm6, (%rax,%rbx)
	mulps	%xmm7, %xmm4
	movups	%xmm4, (%rcx,%rbx)
	mulps	%xmm5, %xmm7
	movups	%xmm7, (%r9,%rbx)
	addq	$16, %rbx
	cmpq	%rbx, %r11
	jne	.LBB0_4
	cmpq	%r10, %rsi
	je	.LBB0_8
.LBB0_6:
	subq	%r10, %rsi
	leaq	(%r9,%r10,4), %r9
	leaq	(%rcx,%r10,4), %rcx
	leaq	(%rax,%r10,4), %rax
	leaq	(%r8,%r10,4), %r8
	leaq	(%rdx,%r10,4), %rdx
	leaq	(%rdi,%r10,4), %rdi
	xorl	%r10d, %r10d
	movss	.LCPI0_2(%rip), %xmm1
	movsd	.LCPI0_3(%rip), %xmm2
	xorpd	%xmm3, %xmm3
	.p2align	4
.LBB0_7:
	movss	(%rdi,%r10,4), %xmm4
	movss	(%rdx,%r10,4), %xmm5
	movaps	%xmm5, %xmm6
	maxss	%xmm4, %xmm6
	movss	(%r8,%r10,4), %xmm7
	movaps	%xmm7, %xmm8
	maxss	%xmm6, %xmm8
	maxss	%xmm1, %xmm8
	movaps	%xmm0, %xmm6
	mulss	%xmm8, %xmm6
	cvtss2sd	%xmm6, %xmm6
	minsd	%xmm2, %xmm6
	maxsd	%xmm3, %xmm6
	cvtsd2ss	%xmm6, %xmm6
	divss	%xmm8, %xmm6
	mulss	%xmm6, %xmm4
	movss	%xmm4, (%rax,%r10,4)
	mulss	%xmm6, %xmm5
	movss	%xmm5, (%rcx,%r10,4)
	mulss	%xmm7, %xmm6
	movss	%xmm6, (%r9,%r10,4)
	incq	%r10
	cmpq	%r10, %rsi
	jne	.LBB0_7
.LBB0_8:
	popq	%rbx
.LBB0_9:
	retq
.Lfunc_end0:
	.size	ouro_tmclip_any, .Lfunc_end0-ouro_tmclip_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
