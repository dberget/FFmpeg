/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.long	0x3e8d42af
	.long	0x3e8d42af
	.long	0x3e8d42af
	.long	0x3e8d42af
.LCPI0_1:
	.long	0x3fb18a86
	.long	0x3fb18a86
	.long	0x3fb18a86
	.long	0x3fb18a86
.LCPI0_2:
	.long	0x3f49234e
	.long	0x3f49234e
	.long	0x3f49234e
	.long	0x3f49234e
.LCPI0_3:
	.long	0x3f968317
	.long	0x3f968317
	.long	0x3f968317
	.long	0x3f968317
.LCPI0_4:
	.long	0x3eb504f3
	.long	0x3eb504f3
	.long	0x3eb504f3
	.long	0x3eb504f3
.LCPI0_5:
	.long	0x3e43ef15
	.long	0x3e43ef15
	.long	0x3e43ef15
	.long	0x3e43ef15
.LCPI0_6:
	.long	0x3eec835e
	.long	0x3eec835e
	.long	0x3eec835e
	.long	0x3eec835e
.LCPI0_7:
	.long	0x3f3504f3
	.long	0x3f3504f3
	.long	0x3f3504f3
	.long	0x3f3504f3
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_8:
	.long	0x3e8d42af
.LCPI0_9:
	.long	0x3fb18a86
.LCPI0_10:
	.long	0x3f49234e
.LCPI0_11:
	.long	0x3f968317
.LCPI0_12:
	.long	0x3eb504f3
.LCPI0_13:
	.long	0x3e43ef15
.LCPI0_14:
	.long	0x3eec835e
.LCPI0_15:
	.long	0x3f3504f3
	.text
	.globl	ouro_dct8rows_any
	.p2align	4
	.type	ouro_dct8rows_any,@function
ouro_dct8rows_any:
	movslq	(%rdx), %rax
	testq	%rax, %rax
	jle	.LBB0_10
	pushq	%rbx
	movss	(%rdi), %xmm0
	cmpl	$4, %eax
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_7
.LBB0_3:
	movl	%eax, %ecx
	andl	$2147483644, %ecx
	shufps	$0, %xmm0, %xmm0
	movl	%eax, %edx
	shrl	$2, %edx
	andl	$536870911, %edx
	shlq	$4, %rdx
	leaq	(,%rax,4), %rsi
	xorl	%r9d, %r9d
	leaq	(%rsi,%rsi), %r10
	movaps	.LCPI0_2(%rip), %xmm8
	.p2align	4
.LBB0_4:
	movaps	%xmm0, %xmm9
	movups	28(%rdi,%r9), %xmm1
	movups	4(%rdi,%r9), %xmm0
	movups	8(%rdi,%r9), %xmm3
	movups	12(%rdi,%r9), %xmm4
	movups	16(%rdi,%r9), %xmm2
	shufps	$3, %xmm0, %xmm9
	shufps	$152, %xmm0, %xmm9
	movaps	%xmm9, %xmm11
	addps	%xmm1, %xmm11
	movups	24(%rdi,%r9), %xmm13
	movaps	%xmm0, %xmm12
	addps	%xmm13, %xmm12
	movups	20(%rdi,%r9), %xmm14
	movaps	%xmm3, %xmm10
	addps	%xmm14, %xmm10
	movaps	%xmm4, %xmm15
	addps	%xmm2, %xmm15
	subps	%xmm1, %xmm9
	movaps	%xmm0, %xmm6
	subps	%xmm13, %xmm6
	subps	%xmm14, %xmm3
	subps	%xmm2, %xmm4
	movaps	%xmm11, %xmm13
	addps	%xmm15, %xmm13
	movaps	%xmm12, %xmm14
	addps	%xmm10, %xmm14
	subps	%xmm15, %xmm11
	subps	%xmm10, %xmm12
	movaps	%xmm4, %xmm2
	movaps	.LCPI0_0(%rip), %xmm15
	mulps	%xmm15, %xmm2
	movaps	%xmm9, %xmm1
	movaps	.LCPI0_1(%rip), %xmm7
	mulps	%xmm7, %xmm1
	addps	%xmm2, %xmm1
	movaps	%xmm3, %xmm10
	mulps	%xmm8, %xmm10
	movaps	%xmm6, %xmm2
	movaps	.LCPI0_3(%rip), %xmm5
	mulps	%xmm5, %xmm2
	addps	%xmm10, %xmm2
	mulps	%xmm5, %xmm3
	mulps	%xmm8, %xmm6
	subps	%xmm6, %xmm3
	mulps	%xmm7, %xmm4
	mulps	%xmm15, %xmm9
	subps	%xmm4, %xmm9
	movaps	%xmm14, %xmm4
	addps	%xmm13, %xmm4
	movaps	.LCPI0_4(%rip), %xmm5
	mulps	%xmm5, %xmm4
	movups	%xmm4, (%r8,%r9)
	movaps	%xmm1, %xmm15
	subps	%xmm2, %xmm15
	mulps	%xmm5, %xmm15
	leaq	(%r8,%r9), %r11
	addps	%xmm1, %xmm2
	mulps	%xmm5, %xmm2
	movups	%xmm2, (%r11,%rax,4)
	movaps	%xmm12, %xmm1
	movaps	.LCPI0_5(%rip), %xmm4
	mulps	%xmm4, %xmm1
	movaps	%xmm11, %xmm2
	movaps	.LCPI0_6(%rip), %xmm6
	mulps	%xmm6, %xmm2
	addps	%xmm1, %xmm2
	movaps	%xmm3, %xmm1
	subps	%xmm9, %xmm1
	mulps	%xmm5, %xmm1
	leaq	(%r11,%rsi), %rbx
	addq	%rsi, %rbx
	movups	%xmm2, (%r11,%rax,8)
	movaps	%xmm15, %xmm2
	subps	%xmm1, %xmm2
	movaps	.LCPI0_7(%rip), %xmm7
	mulps	%xmm7, %xmm2
	movups	%xmm2, (%rbx,%rax,4)
	subps	%xmm14, %xmm13
	mulps	%xmm5, %xmm13
	movups	%xmm13, (%rbx,%rax,8)
	addps	%xmm15, %xmm1
	addq	%r10, %rbx
	mulps	%xmm7, %xmm1
	movups	%xmm1, (%rbx,%rax,4)
	mulps	%xmm6, %xmm12
	mulps	%xmm4, %xmm11
	subps	%xmm12, %xmm11
	leaq	(%rbx,%rax,4), %r11
	movups	%xmm11, (%rsi,%r11)
	addps	%xmm3, %xmm9
	addq	%rsi, %r11
	mulps	%xmm5, %xmm9
	movups	%xmm9, (%rsi,%r11)
	addq	$16, %r9
	cmpq	%r9, %rdx
	jne	.LBB0_4
	cmpq	%rax, %rcx
	je	.LBB0_9
	shufps	$255, %xmm0, %xmm0
.LBB0_7:
	leaq	(,%rax,4), %rdx
	leaq	(%rdx,%rdx), %rsi
	.p2align	4
.LBB0_8:
	movss	28(%rdi,%rcx,4), %xmm1
	movaps	%xmm0, %xmm10
	addss	%xmm1, %xmm10
	movss	4(%rdi,%rcx,4), %xmm6
	movss	8(%rdi,%rcx,4), %xmm3
	movss	24(%rdi,%rcx,4), %xmm2
	movaps	%xmm6, %xmm12
	addss	%xmm2, %xmm12
	movss	20(%rdi,%rcx,4), %xmm13
	movaps	%xmm3, %xmm11
	addss	%xmm13, %xmm11
	movss	12(%rdi,%rcx,4), %xmm4
	movss	16(%rdi,%rcx,4), %xmm14
	movaps	%xmm4, %xmm15
	addss	%xmm14, %xmm15
	subss	%xmm1, %xmm0
	movaps	%xmm6, %xmm9
	subss	%xmm2, %xmm9
	subss	%xmm13, %xmm3
	subss	%xmm14, %xmm4
	movaps	%xmm10, %xmm13
	addss	%xmm15, %xmm13
	movaps	%xmm12, %xmm14
	addss	%xmm11, %xmm14
	subss	%xmm15, %xmm10
	subss	%xmm11, %xmm12
	movaps	%xmm4, %xmm2
	movss	.LCPI0_8(%rip), %xmm15
	mulss	%xmm15, %xmm2
	movaps	%xmm0, %xmm1
	movss	.LCPI0_9(%rip), %xmm7
	mulss	%xmm7, %xmm1
	addss	%xmm2, %xmm1
	movaps	%xmm3, %xmm11
	movss	.LCPI0_10(%rip), %xmm8
	mulss	%xmm8, %xmm11
	movaps	%xmm9, %xmm2
	movss	.LCPI0_11(%rip), %xmm5
	mulss	%xmm5, %xmm2
	addss	%xmm11, %xmm2
	mulss	%xmm5, %xmm3
	mulss	%xmm8, %xmm9
	subss	%xmm9, %xmm3
	mulss	%xmm7, %xmm4
	mulss	%xmm15, %xmm0
	subss	%xmm4, %xmm0
	movaps	%xmm14, %xmm4
	addss	%xmm13, %xmm4
	movss	.LCPI0_12(%rip), %xmm5
	mulss	%xmm5, %xmm4
	movss	%xmm4, (%r8,%rcx,4)
	movaps	%xmm1, %xmm15
	subss	%xmm2, %xmm15
	mulss	%xmm5, %xmm15
	leaq	(%r8,%rcx,4), %r9
	addss	%xmm1, %xmm2
	mulss	%xmm5, %xmm2
	movss	%xmm2, (%r9,%rax,4)
	movaps	%xmm12, %xmm1
	movss	.LCPI0_13(%rip), %xmm4
	mulss	%xmm4, %xmm1
	movaps	%xmm10, %xmm2
	movss	.LCPI0_14(%rip), %xmm7
	mulss	%xmm7, %xmm2
	addss	%xmm1, %xmm2
	movaps	%xmm3, %xmm1
	subss	%xmm0, %xmm1
	mulss	%xmm5, %xmm1
	leaq	(%r9,%rdx), %r10
	addq	%rdx, %r10
	movss	%xmm2, (%r9,%rax,8)
	movaps	%xmm15, %xmm2
	subss	%xmm1, %xmm2
	movss	.LCPI0_15(%rip), %xmm8
	mulss	%xmm8, %xmm2
	movss	%xmm2, (%r10,%rax,4)
	subss	%xmm14, %xmm13
	mulss	%xmm5, %xmm13
	movss	%xmm13, (%r10,%rax,8)
	addss	%xmm15, %xmm1
	addq	%rsi, %r10
	mulss	%xmm8, %xmm1
	movss	%xmm1, (%r10,%rax,4)
	mulss	%xmm7, %xmm12
	mulss	%xmm4, %xmm10
	subss	%xmm12, %xmm10
	leaq	(%r10,%rax,4), %r9
	movss	%xmm10, (%rdx,%r9)
	addss	%xmm3, %xmm0
	addq	%rdx, %r9
	mulss	%xmm5, %xmm0
	movss	%xmm0, (%rdx,%r9)
	incq	%rcx
	movaps	%xmm6, %xmm0
	cmpq	%rcx, %rax
	jne	.LBB0_8
.LBB0_9:
	popq	%rbx
.LBB0_10:
	retq
.Lfunc_end0:
	.size	ouro_dct8rows_any, .Lfunc_end0-ouro_dct8rows_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
