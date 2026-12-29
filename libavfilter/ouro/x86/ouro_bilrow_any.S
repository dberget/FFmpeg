/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.long	1065353216
	.long	1065353216
	.long	1065353216
	.long	1065353216
	.text
	.globl	ouro_bilrow_any
	.p2align	4
	.type	ouro_bilrow_any,@function
ouro_bilrow_any:
	pushq	%r14
	pushq	%rbx
	movq	72(%rsp), %rax
	movq	56(%rsp), %rcx
	movq	40(%rsp), %r9
	movq	24(%rsp), %r10
	movss	(%r8), %xmm0
	movups	(%rdx), %xmm1
	movups	16(%rdx), %xmm2
	movups	32(%rdx), %xmm3
	movups	48(%rdx), %xmm4
	movups	%xmm4, 48(%rcx)
	movups	%xmm3, 32(%rcx)
	movups	%xmm2, 16(%rcx)
	movups	%xmm1, (%rcx)
	movups	(%rdx), %xmm1
	movups	16(%rdx), %xmm2
	movups	32(%rdx), %xmm3
	movups	48(%rdx), %xmm4
	movups	%xmm4, 48(%r10)
	movups	%xmm3, 32(%r10)
	movups	%xmm2, 16(%r10)
	movups	%xmm1, (%r10)
	movaps	.LCPI0_0(%rip), %xmm1
	movups	%xmm1, (%rax)
	movups	%xmm1, (%r9)
	movups	%xmm1, 16(%rax)
	movups	%xmm1, 16(%r9)
	movups	%xmm1, 32(%rax)
	movups	%xmm1, 32(%r9)
	movups	%xmm1, 48(%rax)
	movups	%xmm1, 48(%r9)
	movq	%rsi, %r8
	shrq	$4, %r8
	leaq	-1(%r8), %r11
	cmpq	$32, %rsi
	jb	.LBB0_4
	movups	(%rcx), %xmm6
	movups	16(%rcx), %xmm7
	movups	32(%rcx), %xmm8
	movups	48(%rcx), %xmm9
	movups	(%rax), %xmm2
	movups	16(%rax), %xmm3
	movups	32(%rax), %xmm4
	movups	48(%rax), %xmm5
	movaps	%xmm0, %xmm10
	shufps	$0, %xmm0, %xmm10
	movl	$112, %ebx
	movq	%r11, %r14
	.p2align	4
.LBB0_2:
	movups	-48(%rdi,%rbx), %xmm11
	mulps	%xmm6, %xmm11
	movups	-48(%rdx,%rbx), %xmm6
	mulps	%xmm10, %xmm6
	addps	%xmm11, %xmm6
	movups	%xmm6, -48(%r10,%rbx)
	movups	-32(%rdi,%rbx), %xmm11
	mulps	%xmm7, %xmm11
	movups	-32(%rdx,%rbx), %xmm7
	mulps	%xmm10, %xmm7
	addps	%xmm11, %xmm7
	movups	%xmm7, -32(%r10,%rbx)
	movups	-16(%rdi,%rbx), %xmm11
	mulps	%xmm8, %xmm11
	movups	-16(%rdx,%rbx), %xmm8
	mulps	%xmm10, %xmm8
	addps	%xmm11, %xmm8
	movups	%xmm8, -16(%r10,%rbx)
	movups	(%rdi,%rbx), %xmm11
	mulps	%xmm9, %xmm11
	movups	(%rdx,%rbx), %xmm9
	mulps	%xmm10, %xmm9
	addps	%xmm11, %xmm9
	movups	%xmm9, (%r10,%rbx)
	movups	-48(%rdi,%rbx), %xmm11
	mulps	%xmm11, %xmm2
	addps	%xmm10, %xmm2
	movups	%xmm2, -48(%r9,%rbx)
	movups	-32(%rdi,%rbx), %xmm11
	mulps	%xmm11, %xmm3
	addps	%xmm10, %xmm3
	movups	%xmm3, -32(%r9,%rbx)
	movups	-16(%rdi,%rbx), %xmm11
	mulps	%xmm11, %xmm4
	addps	%xmm10, %xmm4
	movups	%xmm4, -16(%r9,%rbx)
	movups	(%rdi,%rbx), %xmm11
	mulps	%xmm11, %xmm5
	addps	%xmm10, %xmm5
	movups	%xmm5, (%r9,%rbx)
	addq	$64, %rbx
	decq	%r14
	jne	.LBB0_2
	movups	%xmm6, (%rcx)
	movups	%xmm7, 16(%rcx)
	movups	%xmm8, 32(%rcx)
	movups	%xmm9, 48(%rcx)
	movups	%xmm2, (%rax)
	movups	%xmm3, 16(%rax)
	movups	%xmm4, 32(%rax)
	movups	%xmm5, 48(%rax)
.LBB0_4:
	shlq	$6, %r8
	movq	%r11, %rbx
	shlq	$6, %rbx
	movups	-64(%rdx,%r8), %xmm2
	movups	-48(%rdx,%r8), %xmm3
	movups	-32(%rdx,%r8), %xmm4
	movups	-16(%rdx,%r8), %xmm5
	movups	%xmm5, 48(%rcx)
	movups	%xmm4, 32(%rcx)
	movups	%xmm3, 16(%rcx)
	movups	%xmm2, (%rcx)
	movups	%xmm1, (%rax)
	movups	(%r10,%rbx), %xmm2
	movups	(%rdx,%rbx), %xmm3
	addps	%xmm2, %xmm3
	movups	%xmm3, (%r10,%rbx)
	movups	(%r9,%rbx), %xmm2
	addps	%xmm1, %xmm2
	movups	%xmm2, (%r9,%rbx)
	movups	%xmm1, 16(%rax)
	movups	16(%r10,%rbx), %xmm2
	movups	16(%rdx,%rbx), %xmm3
	addps	%xmm2, %xmm3
	movups	%xmm3, 16(%r10,%rbx)
	movups	16(%r9,%rbx), %xmm2
	addps	%xmm1, %xmm2
	movups	%xmm2, 16(%r9,%rbx)
	movups	%xmm1, 32(%rax)
	movups	32(%r10,%rbx), %xmm2
	movups	32(%rdx,%rbx), %xmm3
	addps	%xmm2, %xmm3
	movups	%xmm3, 32(%r10,%rbx)
	movups	32(%r9,%rbx), %xmm2
	addps	%xmm1, %xmm2
	movups	%xmm2, 32(%r9,%rbx)
	movups	%xmm1, 48(%rax)
	movups	48(%r10,%rbx), %xmm2
	movups	48(%rdx,%rbx), %xmm3
	addps	%xmm2, %xmm3
	movups	%xmm3, 48(%r10,%rbx)
	movups	48(%r9,%rbx), %xmm2
	addps	%xmm1, %xmm2
	movups	%xmm2, 48(%r9,%rbx)
	cmpq	$32, %rsi
	jb	.LBB0_8
	movups	(%rcx), %xmm5
	movups	16(%rcx), %xmm6
	movups	32(%rcx), %xmm7
	movups	48(%rcx), %xmm8
	movups	(%rax), %xmm1
	movups	16(%rax), %xmm2
	movups	32(%rax), %xmm3
	movups	48(%rax), %xmm4
	shufps	$0, %xmm0, %xmm0
	.p2align	4
.LBB0_6:
	movups	-64(%rdi,%r8), %xmm9
	mulps	%xmm5, %xmm9
	movups	-128(%rdx,%r8), %xmm5
	mulps	%xmm0, %xmm5
	addps	%xmm9, %xmm5
	movups	-128(%r10,%r8), %xmm10
	movups	-112(%r10,%r8), %xmm11
	movups	-96(%r10,%r8), %xmm12
	movups	-80(%r10,%r8), %xmm9
	addps	%xmm5, %xmm10
	movups	%xmm10, -128(%r10,%r8)
	movups	-48(%rdi,%r8), %xmm10
	mulps	%xmm6, %xmm10
	movups	-112(%rdx,%r8), %xmm6
	mulps	%xmm0, %xmm6
	addps	%xmm10, %xmm6
	addps	%xmm6, %xmm11
	movups	%xmm11, -112(%r10,%r8)
	movups	-32(%rdi,%r8), %xmm10
	mulps	%xmm7, %xmm10
	movups	-96(%rdx,%r8), %xmm7
	mulps	%xmm0, %xmm7
	addps	%xmm10, %xmm7
	addps	%xmm7, %xmm12
	movups	%xmm12, -96(%r10,%r8)
	movups	-16(%rdi,%r8), %xmm10
	mulps	%xmm8, %xmm10
	movups	-80(%rdx,%r8), %xmm8
	mulps	%xmm0, %xmm8
	addps	%xmm10, %xmm8
	addps	%xmm8, %xmm9
	movups	%xmm9, -80(%r10,%r8)
	movups	-64(%rdi,%r8), %xmm9
	mulps	%xmm9, %xmm1
	addps	%xmm0, %xmm1
	movups	-128(%r9,%r8), %xmm9
	movups	-112(%r9,%r8), %xmm10
	movups	-96(%r9,%r8), %xmm11
	movups	-80(%r9,%r8), %xmm12
	addps	%xmm1, %xmm9
	movups	%xmm9, -128(%r9,%r8)
	movups	-48(%rdi,%r8), %xmm9
	mulps	%xmm9, %xmm2
	addps	%xmm0, %xmm2
	addps	%xmm2, %xmm10
	movups	%xmm10, -112(%r9,%r8)
	movups	-32(%rdi,%r8), %xmm9
	mulps	%xmm9, %xmm3
	addps	%xmm0, %xmm3
	addps	%xmm3, %xmm11
	movups	%xmm11, -96(%r9,%r8)
	movups	-16(%rdi,%r8), %xmm9
	mulps	%xmm9, %xmm4
	addps	%xmm0, %xmm4
	addps	%xmm4, %xmm12
	movups	%xmm12, -80(%r9,%r8)
	addq	$-64, %r8
	decq	%r11
	jne	.LBB0_6
	movups	%xmm5, (%rcx)
	movups	%xmm6, 16(%rcx)
	movups	%xmm7, 32(%rcx)
	movups	%xmm8, 48(%rcx)
	movups	%xmm1, (%rax)
	movups	%xmm2, 16(%rax)
	movups	%xmm3, 32(%rax)
	movups	%xmm4, 48(%rax)
.LBB0_8:
	popq	%rbx
	popq	%r14
	retq
.Lfunc_end0:
	.size	ouro_bilrow_any, .Lfunc_end0-ouro_bilrow_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
