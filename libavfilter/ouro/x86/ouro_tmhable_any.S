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
	.long	0x3e19999a
	.long	0x3e19999a
	.long	0x3e19999a
	.long	0x3e19999a
.LCPI0_2:
	.long	0x3d4ccccd
	.long	0x3d4ccccd
	.long	0x3d4ccccd
	.long	0x3d4ccccd
.LCPI0_3:
	.long	0x3b83126f
	.long	0x3b83126f
	.long	0x3b83126f
	.long	0x3b83126f
.LCPI0_4:
	.long	0x3f000000
	.long	0x3f000000
	.long	0x3f000000
	.long	0x3f000000
.LCPI0_5:
	.long	0x3d75c290
	.long	0x3d75c290
	.long	0x3d75c290
	.long	0x3d75c290
.LCPI0_6:
	.long	0xbd888888
	.long	0xbd888888
	.long	0xbd888888
	.long	0xbd888888
.LCPI0_9:
	.long	0x3d4ccccd
	.long	0x3f000000
	.zero	4
	.zero	4
.LCPI0_10:
	.long	0x3b83126f
	.long	0x3d75c290
	.zero	4
	.zero	4
.LCPI0_12:
	.long	0x3d4ccccd
	.long	0x3f000000
	.long	0x00000000
	.long	0x00000000
.LCPI0_13:
	.long	0x3b83126f
	.long	0x3d75c290
	.long	0x00000000
	.long	0x00000000
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_7:
	.long	0x358637bd
.LCPI0_8:
	.long	0x3e19999a
.LCPI0_11:
	.long	0xbd888888
	.text
	.globl	ouro_tmhable_any
	.p2align	4
	.type	ouro_tmhable_any,@function
ouro_tmhable_any:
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
	movaps	.LCPI0_1(%rip), %xmm3
	movaps	.LCPI0_2(%rip), %xmm4
	movaps	.LCPI0_3(%rip), %xmm5
	movaps	.LCPI0_4(%rip), %xmm6
	movaps	.LCPI0_5(%rip), %xmm7
	movaps	.LCPI0_6(%rip), %xmm8
	.p2align	4
.LBB0_4:
	movups	(%rdi,%rbx), %xmm11
	movups	(%rdx,%rbx), %xmm9
	movaps	%xmm9, %xmm12
	maxps	%xmm11, %xmm12
	movups	(%r8,%rbx), %xmm10
	movaps	%xmm10, %xmm13
	maxps	%xmm12, %xmm13
	maxps	%xmm2, %xmm13
	movaps	%xmm13, %xmm12
	mulps	%xmm3, %xmm12
	movaps	%xmm12, %xmm14
	addps	%xmm4, %xmm14
	mulps	%xmm13, %xmm14
	addps	%xmm5, %xmm14
	addps	%xmm6, %xmm12
	mulps	%xmm13, %xmm12
	addps	%xmm7, %xmm12
	divps	%xmm12, %xmm14
	addps	%xmm8, %xmm14
	divps	%xmm1, %xmm14
	divps	%xmm13, %xmm14
	mulps	%xmm14, %xmm11
	movups	%xmm11, (%rax,%rbx)
	mulps	%xmm14, %xmm9
	movups	%xmm9, (%rcx,%rbx)
	mulps	%xmm10, %xmm14
	movups	%xmm14, (%r9,%rbx)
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
	movss	.LCPI0_7(%rip), %xmm1
	movss	.LCPI0_8(%rip), %xmm2
	movsd	.LCPI0_12(%rip), %xmm3
	movsd	.LCPI0_13(%rip), %xmm4
	movss	.LCPI0_11(%rip), %xmm5
	.p2align	4
.LBB0_7:
	movss	(%rdi,%r10,4), %xmm8
	movss	(%rdx,%r10,4), %xmm6
	movaps	%xmm6, %xmm9
	maxss	%xmm8, %xmm9
	movss	(%r8,%r10,4), %xmm7
	movaps	%xmm7, %xmm10
	maxss	%xmm9, %xmm10
	maxss	%xmm1, %xmm10
	movaps	%xmm10, %xmm9
	mulss	%xmm2, %xmm9
	shufps	$0, %xmm9, %xmm9
	addps	%xmm3, %xmm9
	movaps	%xmm10, %xmm11
	shufps	$0, %xmm10, %xmm11
	mulps	%xmm9, %xmm11
	addps	%xmm4, %xmm11
	movaps	%xmm11, %xmm9
	shufps	$85, %xmm11, %xmm9
	divss	%xmm9, %xmm11
	addss	%xmm5, %xmm11
	divss	%xmm0, %xmm11
	divss	%xmm10, %xmm11
	mulss	%xmm11, %xmm8
	movss	%xmm8, (%rax,%r10,4)
	mulss	%xmm11, %xmm6
	movss	%xmm6, (%rcx,%r10,4)
	mulss	%xmm7, %xmm11
	movss	%xmm11, (%r9,%r10,4)
	incq	%r10
	cmpq	%r10, %rsi
	jne	.LBB0_7
.LBB0_8:
	popq	%rbx
.LBB0_9:
	retq
.Lfunc_end0:
	.size	ouro_tmhable_any, .Lfunc_end0-ouro_tmhable_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
