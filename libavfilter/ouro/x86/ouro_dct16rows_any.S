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
	.long	0x3e800000
	.long	0x3e800000
	.long	0x3e800000
	.long	0x3e800000
.LCPI0_5:
	.long	0x3e0df1a9
	.long	0x3e0df1a9
	.long	0x3e0df1a9
	.long	0x3e0df1a9
.LCPI0_6:
	.long	0x3fb425ce
	.long	0x3fb425ce
	.long	0x3fb425ce
	.long	0x3fb425ce
.LCPI0_7:
	.long	0x3ed23045
	.long	0x3ed23045
	.long	0x3ed23045
	.long	0x3ed23045
.LCPI0_8:
	.long	0x3fad3986
	.long	0x3fad3986
	.long	0x3fad3986
	.long	0x3fad3986
.LCPI0_9:
	.long	0x3f2aa9f2
	.long	0x3f2aa9f2
	.long	0x3f2aa9f2
	.long	0x3f2aa9f2
.LCPI0_10:
	.long	0x3f9fa512
	.long	0x3f9fa512
	.long	0x3f9fa512
	.long	0x3f9fa512
.LCPI0_11:
	.long	0x3f65acc6
	.long	0x3f65acc6
	.long	0x3f65acc6
	.long	0x3f65acc6
.LCPI0_12:
	.long	0x3f8bee0a
	.long	0x3f8bee0a
	.long	0x3f8bee0a
	.long	0x3f8bee0a
.LCPI0_13:
	.long	0x3e0a8bd4
	.long	0x3e0a8bd4
	.long	0x3e0a8bd4
	.long	0x3e0a8bd4
.LCPI0_14:
	.long	0x3ea73d75
	.long	0x3ea73d75
	.long	0x3ea73d75
	.long	0x3ea73d75
.LCPI0_15:
	.long	0x3f3504f3
	.long	0x3f3504f3
	.long	0x3f3504f3
	.long	0x3f3504f3
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_16:
	.long	0x3e8d42af
.LCPI0_17:
	.long	0x3fb18a86
.LCPI0_18:
	.long	0x3f49234e
.LCPI0_19:
	.long	0x3f968317
.LCPI0_20:
	.long	0x3e800000
.LCPI0_21:
	.long	0x3e0df1a9
.LCPI0_22:
	.long	0x3fb425ce
.LCPI0_23:
	.long	0x3ed23045
.LCPI0_24:
	.long	0x3fad3986
.LCPI0_25:
	.long	0x3f2aa9f2
.LCPI0_26:
	.long	0x3f9fa512
.LCPI0_27:
	.long	0x3f65acc6
.LCPI0_28:
	.long	0x3f8bee0a
.LCPI0_29:
	.long	0x3e0a8bd4
.LCPI0_30:
	.long	0x3ea73d75
.LCPI0_31:
	.long	0x3f3504f3
	.text
	.globl	ouro_dct16rows_any
	.p2align	4
	.type	ouro_dct16rows_any,@function
ouro_dct16rows_any:
	movslq	(%rdx), %rax
	testq	%rax, %rax
	jle	.LBB0_9
	pushq	%rbx
	subq	$48, %rsp
	cmpl	$4, %eax
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_6
.LBB0_3:
	movl	%eax, %ecx
	andl	$2147483644, %ecx
	movl	%eax, %edx
	shrl	$2, %edx
	andl	$536870911, %edx
	shlq	$4, %rdx
	leaq	(,%rax,4), %rsi
	xorl	%r9d, %r9d
	leaq	(%rsi,%rsi), %r10
	.p2align	4
.LBB0_4:
	movups	60(%rdi,%r9), %xmm1
	movups	(%rdi,%r9), %xmm2
	movups	4(%rdi,%r9), %xmm3
	movups	8(%rdi,%r9), %xmm0
	movups	12(%rdi,%r9), %xmm4
	movups	56(%rdi,%r9), %xmm6
	movaps	%xmm2, %xmm7
	movaps	%xmm2, %xmm9
	movaps	%xmm3, %xmm11
	movaps	%xmm3, %xmm10
	movups	52(%rdi,%r9), %xmm5
	movaps	%xmm0, %xmm14
	addps	%xmm1, %xmm7
	movups	48(%rdi,%r9), %xmm8
	movaps	%xmm4, %xmm13
	movaps	%xmm4, %xmm15
	movups	16(%rdi,%r9), %xmm3
	addps	%xmm6, %xmm11
	movups	44(%rdi,%r9), %xmm12
	movaps	%xmm3, %xmm4
	movups	20(%rdi,%r9), %xmm2
	addps	%xmm5, %xmm14
	movaps	%xmm14, -96(%rsp)
	subps	%xmm1, %xmm9
	movaps	%xmm9, -112(%rsp)
	movups	40(%rdi,%r9), %xmm14
	subps	%xmm6, %xmm10
	movaps	%xmm10, -64(%rsp)
	addps	%xmm8, %xmm13
	movaps	%xmm2, %xmm1
	subps	%xmm5, %xmm0
	movups	24(%rdi,%r9), %xmm10
	addps	%xmm12, %xmm4
	subps	%xmm8, %xmm15
	movaps	%xmm15, -48(%rsp)
	movups	36(%rdi,%r9), %xmm5
	subps	%xmm12, %xmm3
	addps	%xmm14, %xmm1
	movaps	%xmm10, %xmm8
	subps	%xmm14, %xmm2
	movaps	%xmm2, 32(%rsp)
	movups	28(%rdi,%r9), %xmm15
	addps	%xmm5, %xmm8
	subps	%xmm5, %xmm10
	movups	32(%rdi,%r9), %xmm5
	movaps	%xmm15, %xmm12
	addps	%xmm5, %xmm12
	subps	%xmm5, %xmm15
	movaps	%xmm7, %xmm6
	subps	%xmm12, %xmm7
	movaps	%xmm7, -128(%rsp)
	addps	%xmm12, %xmm6
	movaps	%xmm11, %xmm12
	addps	%xmm8, %xmm12
	subps	%xmm8, %xmm11
	movaps	-96(%rsp), %xmm9
	movaps	%xmm9, %xmm5
	addps	%xmm1, %xmm5
	subps	%xmm1, %xmm9
	movaps	%xmm13, %xmm1
	addps	%xmm4, %xmm1
	subps	%xmm4, %xmm13
	movaps	%xmm1, %xmm4
	addps	%xmm6, %xmm4
	movaps	%xmm4, -16(%rsp)
	subps	%xmm1, %xmm6
	movaps	%xmm6, 16(%rsp)
	movaps	%xmm5, %xmm1
	addps	%xmm12, %xmm1
	movaps	%xmm1, -32(%rsp)
	subps	%xmm5, %xmm12
	movaps	%xmm12, (%rsp)
	movaps	%xmm15, %xmm1
	movaps	.LCPI0_5(%rip), %xmm4
	mulps	%xmm4, %xmm1
	movaps	-112(%rsp), %xmm8
	movaps	.LCPI0_6(%rip), %xmm4
	mulps	%xmm4, %xmm8
	addps	%xmm1, %xmm8
	movaps	%xmm10, %xmm1
	movaps	.LCPI0_7(%rip), %xmm4
	mulps	%xmm4, %xmm1
	movaps	-64(%rsp), %xmm7
	movaps	%xmm7, %xmm12
	movaps	.LCPI0_8(%rip), %xmm4
	mulps	%xmm4, %xmm12
	addps	%xmm1, %xmm12
	movaps	%xmm2, %xmm4
	movaps	.LCPI0_9(%rip), %xmm1
	mulps	%xmm1, %xmm4
	movaps	%xmm0, %xmm1
	movaps	.LCPI0_10(%rip), %xmm5
	mulps	%xmm5, %xmm1
	addps	%xmm4, %xmm1
	movaps	%xmm3, %xmm4
	movaps	.LCPI0_11(%rip), %xmm5
	mulps	%xmm5, %xmm4
	movaps	-48(%rsp), %xmm2
	movaps	%xmm2, %xmm14
	movaps	.LCPI0_12(%rip), %xmm6
	mulps	%xmm6, %xmm14
	addps	%xmm4, %xmm14
	movaps	%xmm9, -80(%rsp)
	movaps	.LCPI0_3(%rip), %xmm4
	mulps	%xmm4, %xmm9
	movaps	%xmm9, %xmm5
	movaps	%xmm11, %xmm9
	movaps	.LCPI0_2(%rip), %xmm4
	mulps	%xmm4, %xmm11
	subps	%xmm11, %xmm5
	movaps	%xmm5, -96(%rsp)
	mulps	%xmm6, %xmm3
	mulps	.LCPI0_11(%rip), %xmm2
	subps	%xmm2, %xmm3
	movaps	%xmm13, %xmm6
	movaps	.LCPI0_1(%rip), %xmm11
	mulps	%xmm11, %xmm13
	movaps	-128(%rsp), %xmm2
	movaps	%xmm2, %xmm5
	movaps	.LCPI0_0(%rip), %xmm4
	mulps	%xmm4, %xmm2
	subps	%xmm13, %xmm2
	movaps	%xmm2, -128(%rsp)
	movaps	32(%rsp), %xmm2
	mulps	.LCPI0_10(%rip), %xmm2
	mulps	.LCPI0_9(%rip), %xmm0
	subps	%xmm2, %xmm0
	mulps	.LCPI0_8(%rip), %xmm10
	mulps	.LCPI0_7(%rip), %xmm7
	subps	%xmm7, %xmm10
	mulps	.LCPI0_6(%rip), %xmm15
	movaps	-112(%rsp), %xmm2
	mulps	.LCPI0_5(%rip), %xmm2
	subps	%xmm15, %xmm2
	mulps	%xmm4, %xmm6
	mulps	%xmm11, %xmm5
	addps	%xmm6, %xmm5
	movaps	%xmm14, %xmm13
	addps	%xmm8, %xmm13
	subps	%xmm14, %xmm8
	movaps	%xmm1, %xmm14
	addps	%xmm12, %xmm14
	subps	%xmm1, %xmm12
	movaps	%xmm3, %xmm1
	addps	%xmm2, %xmm1
	movaps	%xmm1, -112(%rsp)
	subps	%xmm2, %xmm3
	movaps	-80(%rsp), %xmm1
	mulps	.LCPI0_2(%rip), %xmm1
	mulps	.LCPI0_3(%rip), %xmm9
	addps	%xmm1, %xmm9
	movaps	%xmm0, %xmm15
	addps	%xmm10, %xmm15
	subps	%xmm10, %xmm0
	movaps	%xmm12, %xmm1
	movaps	.LCPI0_14(%rip), %xmm6
	mulps	%xmm6, %xmm12
	movaps	%xmm8, %xmm4
	movaps	.LCPI0_13(%rip), %xmm7
	mulps	%xmm7, %xmm8
	subps	%xmm12, %xmm8
	movaps	%xmm0, %xmm10
	mulps	%xmm7, %xmm10
	movaps	%xmm3, %xmm2
	mulps	%xmm6, %xmm2
	addps	%xmm10, %xmm2
	mulps	%xmm7, %xmm1
	mulps	%xmm6, %xmm4
	addps	%xmm1, %xmm4
	mulps	%xmm6, %xmm0
	mulps	%xmm7, %xmm3
	movaps	%xmm7, %xmm12
	subps	%xmm0, %xmm3
	movaps	-32(%rsp), %xmm7
	movaps	%xmm7, %xmm0
	movaps	-16(%rsp), %xmm6
	addps	%xmm6, %xmm0
	movaps	.LCPI0_4(%rip), %xmm10
	mulps	%xmm10, %xmm0
	movups	%xmm0, (%r8,%r9)
	movaps	%xmm13, %xmm1
	subps	%xmm14, %xmm1
	addps	%xmm13, %xmm14
	leaq	(%r8,%r9), %rbx
	mulps	%xmm10, %xmm14
	movups	%xmm14, (%rbx,%rax,4)
	movaps	%xmm5, %xmm11
	leaq	(%rbx,%rsi), %r11
	subps	%xmm9, %xmm11
	addps	%xmm5, %xmm9
	mulps	%xmm10, %xmm9
	addq	%rsi, %r11
	movups	%xmm9, (%rbx,%rax,8)
	movaps	%xmm4, %xmm0
	subps	%xmm3, %xmm0
	movaps	.LCPI0_15(%rip), %xmm9
	mulps	%xmm9, %xmm0
	movups	%xmm0, (%r11,%rax,4)
	movaps	(%rsp), %xmm13
	movaps	%xmm13, %xmm0
	mulps	%xmm12, %xmm0
	movaps	16(%rsp), %xmm12
	movaps	%xmm12, %xmm5
	mulps	.LCPI0_14(%rip), %xmm5
	addps	%xmm0, %xmm5
	addps	%xmm4, %xmm3
	movaps	-96(%rsp), %xmm14
	movaps	%xmm14, %xmm0
	mulps	%xmm10, %xmm11
	subps	-128(%rsp), %xmm0
	mulps	%xmm10, %xmm0
	mulps	%xmm10, %xmm1
	movups	%xmm5, (%r11,%rax,8)
	movaps	-112(%rsp), %xmm5
	movaps	%xmm5, %xmm4
	subps	%xmm15, %xmm4
	mulps	%xmm10, %xmm4
	addq	%r10, %r11
	mulps	%xmm9, %xmm3
	movups	%xmm3, (%r11,%rax,4)
	movaps	%xmm11, %xmm3
	leaq	(%r11,%rax,4), %r11
	subps	%xmm0, %xmm3
	mulps	%xmm9, %xmm3
	movups	%xmm3, (%rsi,%r11)
	addq	%rsi, %r11
	movaps	%xmm1, %xmm3
	addps	%xmm4, %xmm3
	mulps	%xmm9, %xmm3
	movups	%xmm3, (%rsi,%r11)
	subps	%xmm7, %xmm6
	addq	%rsi, %r11
	mulps	%xmm10, %xmm6
	movups	%xmm6, (%rsi,%r11)
	subps	%xmm4, %xmm1
	addq	%rsi, %r11
	mulps	%xmm9, %xmm1
	movups	%xmm1, (%rsi,%r11)
	addps	%xmm11, %xmm0
	addq	%rsi, %r11
	mulps	%xmm9, %xmm0
	movups	%xmm0, (%rsi,%r11)
	movaps	%xmm13, %xmm1
	mulps	.LCPI0_14(%rip), %xmm1
	movaps	%xmm12, %xmm0
	mulps	.LCPI0_13(%rip), %xmm0
	subps	%xmm1, %xmm0
	movaps	%xmm0, %xmm1
	addq	%rsi, %r11
	movaps	%xmm8, %xmm0
	subps	%xmm2, %xmm0
	mulps	%xmm9, %xmm0
	movups	%xmm0, (%rsi,%r11)
	addq	%rsi, %r11
	movups	%xmm1, (%rsi,%r11)
	addps	%xmm8, %xmm2
	addq	%rsi, %r11
	mulps	%xmm9, %xmm2
	movups	%xmm2, (%rsi,%r11)
	movaps	-128(%rsp), %xmm0
	addps	%xmm14, %xmm0
	addq	%rsi, %r11
	mulps	%xmm10, %xmm0
	movups	%xmm0, (%rsi,%r11)
	addps	%xmm5, %xmm15
	addq	%rsi, %r11
	mulps	%xmm10, %xmm15
	movups	%xmm15, (%rsi,%r11)
	addq	$16, %r9
	cmpq	%r9, %rdx
	jne	.LBB0_4
	cmpq	%rax, %rcx
	je	.LBB0_8
.LBB0_6:
	leaq	(,%rax,4), %rdx
	leaq	(%rdx,%rdx), %rsi
	.p2align	4
.LBB0_7:
	movss	60(%rdi,%rcx,4), %xmm0
	movss	(%rdi,%rcx,4), %xmm1
	movss	4(%rdi,%rcx,4), %xmm3
	movaps	%xmm1, %xmm10
	movaps	%xmm1, %xmm4
	addss	%xmm0, %xmm10
	movss	56(%rdi,%rcx,4), %xmm2
	movaps	%xmm3, %xmm1
	movaps	%xmm3, %xmm5
	addss	%xmm2, %xmm1
	movss	8(%rdi,%rcx,4), %xmm9
	movss	52(%rdi,%rcx,4), %xmm11
	movaps	%xmm9, %xmm12
	addss	%xmm11, %xmm12
	movss	12(%rdi,%rcx,4), %xmm3
	movss	48(%rdi,%rcx,4), %xmm13
	movaps	%xmm3, %xmm15
	movaps	%xmm3, %xmm8
	addss	%xmm13, %xmm15
	movss	16(%rdi,%rcx,4), %xmm3
	movss	44(%rdi,%rcx,4), %xmm14
	movaps	%xmm3, %xmm7
	addss	%xmm14, %xmm7
	movss	20(%rdi,%rcx,4), %xmm6
	subss	%xmm0, %xmm4
	movss	%xmm4, -80(%rsp)
	movss	40(%rdi,%rcx,4), %xmm0
	subss	%xmm2, %xmm5
	movss	%xmm5, -64(%rsp)
	movaps	%xmm6, %xmm5
	addss	%xmm0, %xmm5
	subss	%xmm11, %xmm9
	movss	24(%rdi,%rcx,4), %xmm11
	subss	%xmm13, %xmm8
	movss	%xmm8, -48(%rsp)
	movss	36(%rdi,%rcx,4), %xmm2
	subss	%xmm14, %xmm3
	movaps	%xmm11, %xmm14
	addss	%xmm2, %xmm14
	subss	%xmm0, %xmm6
	movss	28(%rdi,%rcx,4), %xmm4
	subss	%xmm2, %xmm11
	movss	32(%rdi,%rcx,4), %xmm2
	movaps	%xmm4, %xmm0
	addss	%xmm2, %xmm0
	subss	%xmm2, %xmm4
	movaps	%xmm10, %xmm13
	addss	%xmm0, %xmm13
	subss	%xmm0, %xmm10
	movaps	%xmm1, %xmm8
	addss	%xmm14, %xmm8
	subss	%xmm14, %xmm1
	movaps	%xmm12, %xmm0
	addss	%xmm5, %xmm0
	subss	%xmm5, %xmm12
	movaps	%xmm15, %xmm2
	addss	%xmm7, %xmm2
	subss	%xmm7, %xmm15
	movaps	%xmm2, %xmm5
	addss	%xmm13, %xmm5
	movss	%xmm5, -16(%rsp)
	subss	%xmm2, %xmm13
	movss	%xmm13, -96(%rsp)
	movaps	%xmm0, %xmm2
	addss	%xmm8, %xmm2
	movss	%xmm2, -32(%rsp)
	subss	%xmm0, %xmm8
	movss	%xmm8, -112(%rsp)
	movaps	%xmm15, %xmm0
	movss	.LCPI0_16(%rip), %xmm7
	mulss	%xmm7, %xmm0
	movaps	%xmm10, %xmm2
	movss	.LCPI0_17(%rip), %xmm8
	mulss	%xmm8, %xmm2
	addss	%xmm0, %xmm2
	movss	%xmm2, (%rsp)
	movaps	%xmm12, %xmm0
	movss	.LCPI0_18(%rip), %xmm2
	mulss	%xmm2, %xmm0
	movaps	%xmm1, %xmm14
	movss	.LCPI0_19(%rip), %xmm5
	mulss	%xmm5, %xmm14
	addss	%xmm0, %xmm14
	mulss	%xmm5, %xmm12
	mulss	%xmm2, %xmm1
	subss	%xmm1, %xmm12
	movss	%xmm12, -128(%rsp)
	mulss	%xmm8, %xmm15
	mulss	%xmm7, %xmm10
	subss	%xmm15, %xmm10
	movss	%xmm10, 16(%rsp)
	movaps	%xmm4, %xmm0
	movss	.LCPI0_21(%rip), %xmm2
	mulss	%xmm2, %xmm0
	movss	-80(%rsp), %xmm12
	movaps	%xmm12, %xmm8
	movss	.LCPI0_22(%rip), %xmm2
	mulss	%xmm2, %xmm8
	addss	%xmm0, %xmm8
	movaps	%xmm11, %xmm0
	movss	.LCPI0_23(%rip), %xmm2
	mulss	%xmm2, %xmm0
	movss	-64(%rsp), %xmm1
	movaps	%xmm1, %xmm15
	movss	.LCPI0_24(%rip), %xmm2
	mulss	%xmm2, %xmm15
	addss	%xmm0, %xmm15
	movaps	%xmm6, %xmm0
	movss	.LCPI0_25(%rip), %xmm2
	mulss	%xmm2, %xmm0
	movaps	%xmm9, %xmm5
	movss	.LCPI0_26(%rip), %xmm2
	mulss	%xmm2, %xmm5
	addss	%xmm0, %xmm5
	movaps	%xmm3, %xmm0
	movss	.LCPI0_27(%rip), %xmm7
	mulss	%xmm7, %xmm0
	movss	-48(%rsp), %xmm10
	movaps	%xmm10, %xmm2
	movss	.LCPI0_28(%rip), %xmm13
	mulss	%xmm13, %xmm2
	addss	%xmm0, %xmm2
	mulss	%xmm13, %xmm3
	mulss	%xmm7, %xmm10
	subss	%xmm10, %xmm3
	mulss	.LCPI0_26(%rip), %xmm6
	mulss	.LCPI0_25(%rip), %xmm9
	subss	%xmm6, %xmm9
	mulss	.LCPI0_24(%rip), %xmm11
	movaps	%xmm1, %xmm0
	mulss	.LCPI0_23(%rip), %xmm0
	subss	%xmm0, %xmm11
	mulss	.LCPI0_22(%rip), %xmm4
	movaps	%xmm12, %xmm0
	mulss	.LCPI0_21(%rip), %xmm0
	subss	%xmm4, %xmm0
	movaps	%xmm0, %xmm1
	movaps	%xmm2, %xmm12
	addss	%xmm8, %xmm12
	subss	%xmm2, %xmm8
	movaps	%xmm5, %xmm0
	addss	%xmm15, %xmm0
	subss	%xmm5, %xmm15
	movaps	%xmm15, %xmm4
	movss	.LCPI0_29(%rip), %xmm7
	mulss	%xmm7, %xmm4
	movaps	%xmm8, %xmm2
	movss	.LCPI0_30(%rip), %xmm13
	mulss	%xmm13, %xmm2
	addss	%xmm4, %xmm2
	mulss	%xmm13, %xmm15
	mulss	%xmm7, %xmm8
	subss	%xmm15, %xmm8
	movaps	%xmm3, %xmm15
	addss	%xmm1, %xmm15
	subss	%xmm1, %xmm3
	movaps	%xmm9, %xmm5
	addss	%xmm11, %xmm5
	subss	%xmm11, %xmm9
	movaps	%xmm9, %xmm6
	mulss	%xmm7, %xmm6
	movaps	%xmm3, %xmm4
	mulss	%xmm13, %xmm4
	addss	%xmm6, %xmm4
	mulss	%xmm13, %xmm9
	mulss	%xmm7, %xmm3
	movaps	%xmm7, %xmm6
	subss	%xmm9, %xmm3
	movss	-32(%rsp), %xmm13
	movaps	%xmm13, %xmm1
	movss	-16(%rsp), %xmm7
	addss	%xmm7, %xmm1
	movss	.LCPI0_20(%rip), %xmm9
	mulss	%xmm9, %xmm1
	movss	%xmm1, (%r8,%rcx,4)
	movaps	%xmm12, %xmm1
	subss	%xmm0, %xmm1
	addss	%xmm12, %xmm0
	leaq	(%r8,%rcx,4), %r9
	mulss	%xmm9, %xmm0
	movss	%xmm0, (%r9,%rax,4)
	movss	(%rsp), %xmm0
	movaps	%xmm0, %xmm10
	subss	%xmm14, %xmm10
	leaq	(%r9,%rdx), %r10
	addss	%xmm0, %xmm14
	mulss	%xmm9, %xmm14
	addq	%rdx, %r10
	movss	%xmm14, (%r9,%rax,8)
	movaps	%xmm2, %xmm0
	subss	%xmm3, %xmm0
	movss	.LCPI0_31(%rip), %xmm11
	mulss	%xmm11, %xmm0
	movss	%xmm0, (%r10,%rax,4)
	movss	-112(%rsp), %xmm14
	movaps	%xmm14, %xmm0
	mulss	%xmm6, %xmm0
	movss	-96(%rsp), %xmm12
	movaps	%xmm12, %xmm6
	mulss	.LCPI0_30(%rip), %xmm6
	addss	%xmm0, %xmm6
	mulss	%xmm9, %xmm10
	movss	%xmm6, (%r10,%rax,8)
	movss	-128(%rsp), %xmm0
	movss	16(%rsp), %xmm6
	subss	%xmm6, %xmm0
	mulss	%xmm9, %xmm0
	mulss	%xmm9, %xmm1
	addss	%xmm2, %xmm3
	movaps	%xmm15, %xmm2
	subss	%xmm5, %xmm2
	mulss	%xmm9, %xmm2
	addq	%rsi, %r10
	mulss	%xmm11, %xmm3
	leaq	(%r10,%rax,4), %r9
	movss	%xmm3, (%r10,%rax,4)
	movaps	%xmm10, %xmm3
	subss	%xmm0, %xmm3
	mulss	%xmm11, %xmm3
	movss	%xmm3, (%rdx,%r9)
	addq	%rdx, %r9
	movaps	%xmm1, %xmm3
	addss	%xmm2, %xmm3
	mulss	%xmm11, %xmm3
	movss	%xmm3, (%rdx,%r9)
	subss	%xmm13, %xmm7
	addq	%rdx, %r9
	mulss	%xmm9, %xmm7
	movss	%xmm7, (%rdx,%r9)
	subss	%xmm2, %xmm1
	addq	%rdx, %r9
	mulss	%xmm11, %xmm1
	movss	%xmm1, (%rdx,%r9)
	addss	%xmm10, %xmm0
	addq	%rdx, %r9
	mulss	%xmm11, %xmm0
	movss	%xmm0, (%rdx,%r9)
	addq	%rdx, %r9
	movaps	%xmm8, %xmm0
	subss	%xmm4, %xmm0
	mulss	%xmm11, %xmm0
	movss	%xmm0, (%rdx,%r9)
	movaps	%xmm14, %xmm1
	mulss	.LCPI0_30(%rip), %xmm1
	movaps	%xmm12, %xmm0
	mulss	.LCPI0_29(%rip), %xmm0
	subss	%xmm1, %xmm0
	addq	%rdx, %r9
	movss	%xmm0, (%rdx,%r9)
	addss	%xmm8, %xmm4
	addq	%rdx, %r9
	mulss	%xmm11, %xmm4
	movss	%xmm4, (%rdx,%r9)
	addss	-128(%rsp), %xmm6
	addq	%rdx, %r9
	mulss	%xmm9, %xmm6
	movss	%xmm6, (%rdx,%r9)
	addss	%xmm15, %xmm5
	addq	%rdx, %r9
	mulss	%xmm9, %xmm5
	movss	%xmm5, (%rdx,%r9)
	incq	%rcx
	cmpq	%rcx, %rax
	jne	.LBB0_7
.LBB0_8:
	addq	$48, %rsp
	popq	%rbx
.LBB0_9:
	retq
.Lfunc_end0:
	.size	ouro_dct16rows_any, .Lfunc_end0-ouro_dct16rows_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
