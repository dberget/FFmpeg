/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	0x3e8d42af
.LCPI0_1:
	.long	0x3fb18a86
.LCPI0_2:
	.long	0x3f49234e
.LCPI0_3:
	.long	0x3f968317
.LCPI0_4:
	.long	0x3e800000
.LCPI0_5:
	.long	0x3e0df1a9
.LCPI0_6:
	.long	0x3fb425ce
.LCPI0_7:
	.long	0x3ed23045
.LCPI0_8:
	.long	0x3fad3986
.LCPI0_9:
	.long	0x3f2aa9f2
.LCPI0_10:
	.long	0x3f9fa512
.LCPI0_11:
	.long	0x3f65acc6
.LCPI0_12:
	.long	0x3f8bee0a
.LCPI0_13:
	.long	0x3e0a8bd4
.LCPI0_14:
	.long	0x3ea73d75
.LCPI0_15:
	.long	0x3f3504f3
	.text
	.globl	ouro_dct16rows_avx2
	.p2align	4
	.type	ouro_dct16rows_avx2,@function
ouro_dct16rows_avx2:
	movslq	(%rdx), %rax
	testq	%rax, %rax
	jle	.LBB0_9
	subq	$328, %rsp
	cmpl	$8, %eax
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_6
.LBB0_3:
	movl	%eax, %ecx
	andl	$2147483640, %ecx
	movl	%eax, %edx
	shrl	$3, %edx
	andl	$268435455, %edx
	shlq	$5, %rdx
	leaq	(,%rax,4), %rsi
	xorl	%r9d, %r9d
	leaq	(%rsi,%rsi), %r10
	.p2align	4
.LBB0_4:
	vmovups	60(%rdi,%r9), %ymm0
	vmovups	(%rdi,%r9), %ymm5
	vmovups	4(%rdi,%r9), %ymm6
	vmovups	8(%rdi,%r9), %ymm9
	vmovups	12(%rdi,%r9), %ymm13
	vaddps	%ymm0, %ymm5, %ymm7
	vmovups	56(%rdi,%r9), %ymm8
	vaddps	%ymm6, %ymm8, %ymm1
	vmovups	%ymm1, -32(%rsp)
	vmovups	52(%rdi,%r9), %ymm11
	vaddps	%ymm11, %ymm9, %ymm1
	vmovups	%ymm1, -64(%rsp)
	vmovups	48(%rdi,%r9), %ymm12
	vmovups	16(%rdi,%r9), %ymm14
	vmovups	44(%rdi,%r9), %ymm15
	vaddps	%ymm12, %ymm13, %ymm1
	vmovups	%ymm1, -128(%rsp)
	vmovups	20(%rdi,%r9), %ymm1
	vmovups	40(%rdi,%r9), %ymm10
	vsubps	%ymm0, %ymm5, %ymm0
	vmovups	%ymm0, 32(%rsp)
	vaddps	%ymm15, %ymm14, %ymm4
	vsubps	%ymm8, %ymm6, %ymm6
	vmovups	24(%rdi,%r9), %ymm0
	vsubps	%ymm11, %ymm9, %ymm2
	vmovups	%ymm2, 64(%rsp)
	vaddps	%ymm1, %ymm10, %ymm11
	vsubps	%ymm12, %ymm13, %ymm2
	vmovups	%ymm2, -96(%rsp)
	vmovups	36(%rdi,%r9), %ymm9
	vsubps	%ymm15, %ymm14, %ymm2
	vmovups	%ymm2, 128(%rsp)
	vaddps	%ymm0, %ymm9, %ymm12
	vsubps	%ymm10, %ymm1, %ymm1
	vmovups	%ymm1, (%rsp)
	vmovups	28(%rdi,%r9), %ymm1
	vsubps	%ymm9, %ymm0, %ymm15
	vmovups	32(%rdi,%r9), %ymm0
	vaddps	%ymm0, %ymm1, %ymm2
	vsubps	%ymm0, %ymm1, %ymm5
	vmovups	%ymm5, 288(%rsp)
	vaddps	%ymm2, %ymm7, %ymm3
	vsubps	%ymm2, %ymm7, %ymm8
	vmovups	%ymm8, 160(%rsp)
	vmovups	-32(%rsp), %ymm0
	vaddps	%ymm0, %ymm12, %ymm1
	vsubps	%ymm12, %ymm0, %ymm12
	vmovups	-64(%rsp), %ymm2
	vaddps	%ymm2, %ymm11, %ymm0
	vsubps	%ymm11, %ymm2, %ymm7
	vmovups	-128(%rsp), %ymm2
	vaddps	%ymm4, %ymm2, %ymm11
	vsubps	%ymm4, %ymm2, %ymm14
	vaddps	%ymm3, %ymm11, %ymm2
	vmovups	%ymm2, 256(%rsp)
	vsubps	%ymm11, %ymm3, %ymm2
	vmovups	%ymm2, -32(%rsp)
	vaddps	%ymm1, %ymm0, %ymm2
	vmovups	%ymm2, 192(%rsp)
	vsubps	%ymm0, %ymm1, %ymm0
	vmovups	%ymm0, -64(%rsp)
	vbroadcastss	.LCPI0_0(%rip), %ymm0
	vmulps	%ymm0, %ymm14, %ymm0
	vbroadcastss	.LCPI0_1(%rip), %ymm1
	vmulps	%ymm1, %ymm8, %ymm1
	vaddps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, 224(%rsp)
	vbroadcastss	.LCPI0_2(%rip), %ymm4
	vmulps	%ymm4, %ymm7, %ymm0
	vbroadcastss	.LCPI0_3(%rip), %ymm1
	vmulps	%ymm1, %ymm12, %ymm1
	vaddps	%ymm1, %ymm0, %ymm0
	vmovups	%ymm0, 96(%rsp)
	vbroadcastss	.LCPI0_5(%rip), %ymm0
	vmulps	%ymm0, %ymm5, %ymm0
	vbroadcastss	.LCPI0_6(%rip), %ymm1
	vmovups	32(%rsp), %ymm5
	vmulps	%ymm1, %ymm5, %ymm3
	vaddps	%ymm0, %ymm3, %ymm9
	vbroadcastss	.LCPI0_7(%rip), %ymm1
	vmulps	%ymm1, %ymm15, %ymm3
	vbroadcastss	.LCPI0_8(%rip), %ymm1
	vmulps	%ymm1, %ymm6, %ymm11
	vmovaps	%ymm6, %ymm13
	vaddps	%ymm3, %ymm11, %ymm10
	vbroadcastss	.LCPI0_9(%rip), %ymm1
	vmovups	(%rsp), %ymm3
	vmulps	%ymm1, %ymm3, %ymm11
	vbroadcastss	.LCPI0_10(%rip), %ymm6
	vmovups	64(%rsp), %ymm2
	vmulps	%ymm6, %ymm2, %ymm1
	vaddps	%ymm1, %ymm11, %ymm8
	vbroadcastss	.LCPI0_3(%rip), %ymm0
	vmulps	%ymm0, %ymm7, %ymm7
	vmulps	%ymm4, %ymm12, %ymm11
	vsubps	%ymm11, %ymm7, %ymm0
	vmovups	%ymm0, -128(%rsp)
	vbroadcastss	.LCPI0_11(%rip), %ymm12
	vmovups	128(%rsp), %ymm1
	vmulps	%ymm1, %ymm12, %ymm7
	vbroadcastss	.LCPI0_12(%rip), %ymm4
	vmovups	-96(%rsp), %ymm0
	vmulps	%ymm4, %ymm0, %ymm11
	vaddps	%ymm7, %ymm11, %ymm7
	vmulps	%ymm4, %ymm1, %ymm11
	vmulps	%ymm0, %ymm12, %ymm12
	vsubps	%ymm12, %ymm11, %ymm11
	vmulps	%ymm6, %ymm3, %ymm12
	vbroadcastss	.LCPI0_9(%rip), %ymm0
	vmulps	%ymm0, %ymm2, %ymm6
	vsubps	%ymm12, %ymm6, %ymm12
	vbroadcastss	.LCPI0_1(%rip), %ymm0
	vmulps	%ymm0, %ymm14, %ymm4
	vbroadcastss	.LCPI0_0(%rip), %ymm0
	vmulps	160(%rsp), %ymm0, %ymm2
	vsubps	%ymm4, %ymm2, %ymm0
	vmovups	%ymm0, 64(%rsp)
	vbroadcastss	.LCPI0_8(%rip), %ymm0
	vmulps	%ymm0, %ymm15, %ymm2
	vbroadcastss	.LCPI0_7(%rip), %ymm0
	vmulps	%ymm0, %ymm13, %ymm4
	vsubps	%ymm4, %ymm2, %ymm2
	vbroadcastss	.LCPI0_6(%rip), %ymm0
	vmulps	288(%rsp), %ymm0, %ymm4
	vbroadcastss	.LCPI0_5(%rip), %ymm0
	vmulps	%ymm0, %ymm5, %ymm5
	vsubps	%ymm4, %ymm5, %ymm5
	vaddps	%ymm7, %ymm9, %ymm4
	vsubps	%ymm7, %ymm9, %ymm9
	vaddps	%ymm10, %ymm8, %ymm13
	vsubps	%ymm8, %ymm10, %ymm1
	vbroadcastss	.LCPI0_13(%rip), %ymm10
	vmulps	%ymm1, %ymm10, %ymm0
	vbroadcastss	.LCPI0_14(%rip), %ymm15
	vmulps	%ymm15, %ymm9, %ymm3
	vaddps	%ymm3, %ymm0, %ymm0
	vaddps	%ymm5, %ymm11, %ymm7
	vsubps	%ymm5, %ymm11, %ymm3
	vaddps	%ymm2, %ymm12, %ymm6
	vsubps	%ymm2, %ymm12, %ymm2
	vmulps	%ymm1, %ymm15, %ymm1
	vmulps	%ymm10, %ymm9, %ymm5
	vsubps	%ymm1, %ymm5, %ymm1
	vmovups	%ymm1, -96(%rsp)
	vmulps	%ymm2, %ymm10, %ymm1
	vmulps	%ymm3, %ymm15, %ymm5
	vaddps	%ymm5, %ymm1, %ymm1
	vmovups	%ymm1, 128(%rsp)
	vmulps	%ymm2, %ymm15, %ymm1
	vmulps	%ymm3, %ymm10, %ymm2
	vsubps	%ymm1, %ymm2, %ymm1
	vmovups	256(%rsp), %ymm9
	vmovups	192(%rsp), %ymm8
	vaddps	%ymm9, %ymm8, %ymm2
	vbroadcastss	.LCPI0_4(%rip), %ymm12
	vmulps	%ymm2, %ymm12, %ymm2
	vmovups	%ymm2, (%r8,%r9)
	vsubps	%ymm13, %ymm4, %ymm2
	vaddps	%ymm4, %ymm13, %ymm3
	vmovups	224(%rsp), %ymm5
	vmovups	96(%rsp), %ymm11
	vsubps	%ymm11, %ymm5, %ymm4
	vaddps	%ymm5, %ymm11, %ymm5
	leaq	(%r8,%r9), %r11
	vmulps	%ymm3, %ymm12, %ymm3
	vmovups	%ymm3, (%r11,%rax,4)
	vmulps	%ymm5, %ymm12, %ymm3
	vmovups	%ymm3, (%r11,%rax,8)
	vmovups	-64(%rsp), %ymm14
	vmulps	%ymm10, %ymm14, %ymm3
	vmovups	-32(%rsp), %ymm10
	vmulps	%ymm15, %ymm10, %ymm5
	vaddps	%ymm5, %ymm3, %ymm3
	vsubps	%ymm1, %ymm0, %ymm5
	vaddps	%ymm1, %ymm0, %ymm11
	vmulps	%ymm4, %ymm12, %ymm0
	addq	%rsi, %r11
	addq	%rsi, %r11
	vbroadcastss	.LCPI0_15(%rip), %ymm13
	vmulps	%ymm5, %ymm13, %ymm1
	vmovups	%ymm1, (%r11,%rax,4)
	vmovups	-128(%rsp), %ymm15
	vmovups	64(%rsp), %ymm5
	vsubps	%ymm5, %ymm15, %ymm1
	vmulps	%ymm1, %ymm12, %ymm1
	vmulps	%ymm2, %ymm12, %ymm2
	vmovups	%ymm3, (%r11,%rax,8)
	vsubps	%ymm6, %ymm7, %ymm3
	vmulps	%ymm3, %ymm12, %ymm3
	vmulps	%ymm13, %ymm11, %ymm4
	addq	%r10, %r11
	vmovups	%ymm4, (%r11,%rax,4)
	vsubps	%ymm1, %ymm0, %ymm4
	vmulps	%ymm4, %ymm13, %ymm4
	leaq	(%r11,%rax,4), %r11
	vmovups	%ymm4, (%rsi,%r11)
	vaddps	%ymm3, %ymm2, %ymm4
	vmulps	%ymm4, %ymm13, %ymm4
	addq	%rsi, %r11
	vmovups	%ymm4, (%rsi,%r11)
	vsubps	%ymm8, %ymm9, %ymm4
	vmulps	%ymm4, %ymm12, %ymm4
	addq	%rsi, %r11
	vmovups	%ymm4, (%rsi,%r11)
	vsubps	%ymm3, %ymm2, %ymm2
	vmulps	%ymm2, %ymm13, %ymm2
	addq	%rsi, %r11
	vmovups	%ymm2, (%rsi,%r11)
	vaddps	%ymm1, %ymm0, %ymm0
	vmulps	%ymm0, %ymm13, %ymm0
	addq	%rsi, %r11
	vmovups	%ymm0, (%rsi,%r11)
	vbroadcastss	.LCPI0_14(%rip), %ymm0
	vmulps	%ymm0, %ymm14, %ymm0
	vbroadcastss	.LCPI0_13(%rip), %ymm1
	vmulps	%ymm1, %ymm10, %ymm1
	addq	%rsi, %r11
	vsubps	%ymm0, %ymm1, %ymm0
	vmovups	-96(%rsp), %ymm2
	vmovups	128(%rsp), %ymm3
	vsubps	%ymm3, %ymm2, %ymm1
	vmulps	%ymm1, %ymm13, %ymm1
	vmovups	%ymm1, (%rsi,%r11)
	addq	%rsi, %r11
	vmovups	%ymm0, (%rsi,%r11)
	vaddps	%ymm3, %ymm2, %ymm0
	addq	%rsi, %r11
	vmulps	%ymm0, %ymm13, %ymm0
	vmovups	%ymm0, (%rsi,%r11)
	vaddps	%ymm5, %ymm15, %ymm0
	addq	%rsi, %r11
	vmulps	%ymm0, %ymm12, %ymm0
	vmovups	%ymm0, (%rsi,%r11)
	vaddps	%ymm7, %ymm6, %ymm0
	addq	%rsi, %r11
	vmulps	%ymm0, %ymm12, %ymm0
	vmovups	%ymm0, (%rsi,%r11)
	addq	$32, %r9
	cmpq	%r9, %rdx
	jne	.LBB0_4
	cmpq	%rax, %rcx
	je	.LBB0_8
.LBB0_6:
	leaq	(,%rax,4), %rdx
	leaq	(%rdx,%rdx), %rsi
	.p2align	4
.LBB0_7:
	vmovss	60(%rdi,%rcx,4), %xmm0
	vmovss	(%rdi,%rcx,4), %xmm7
	vmovss	4(%rdi,%rcx,4), %xmm8
	vaddss	%xmm0, %xmm7, %xmm1
	vmovss	%xmm1, -64(%rsp)
	vmovss	56(%rdi,%rcx,4), %xmm9
	vaddss	%xmm9, %xmm8, %xmm1
	vmovss	%xmm1, -32(%rsp)
	vmovss	8(%rdi,%rcx,4), %xmm10
	vmovss	52(%rdi,%rcx,4), %xmm11
	vaddss	%xmm11, %xmm10, %xmm3
	vmovss	12(%rdi,%rcx,4), %xmm12
	vmovss	48(%rdi,%rcx,4), %xmm13
	vaddss	%xmm13, %xmm12, %xmm1
	vmovss	%xmm1, -96(%rsp)
	vmovss	16(%rdi,%rcx,4), %xmm14
	vmovss	44(%rdi,%rcx,4), %xmm15
	vaddss	%xmm15, %xmm14, %xmm6
	vmovss	20(%rdi,%rcx,4), %xmm4
	vsubss	%xmm0, %xmm7, %xmm0
	vmovss	%xmm0, 32(%rsp)
	vmovss	40(%rdi,%rcx,4), %xmm1
	vsubss	%xmm9, %xmm8, %xmm9
	vaddss	%xmm1, %xmm4, %xmm2
	vsubss	%xmm11, %xmm10, %xmm0
	vmovss	%xmm0, 96(%rsp)
	vmovss	24(%rdi,%rcx,4), %xmm0
	vsubss	%xmm13, %xmm12, %xmm5
	vmovss	%xmm5, -128(%rsp)
	vmovss	36(%rdi,%rcx,4), %xmm12
	vsubss	%xmm15, %xmm14, %xmm10
	vaddss	%xmm0, %xmm12, %xmm13
	vsubss	%xmm1, %xmm4, %xmm1
	vmovss	%xmm1, (%rsp)
	vmovss	28(%rdi,%rcx,4), %xmm1
	vsubss	%xmm12, %xmm0, %xmm11
	vmovss	32(%rdi,%rcx,4), %xmm4
	vaddss	%xmm4, %xmm1, %xmm12
	vsubss	%xmm4, %xmm1, %xmm14
	vmovss	%xmm14, 160(%rsp)
	vmovss	-64(%rsp), %xmm0
	vaddss	%xmm0, %xmm12, %xmm1
	vsubss	%xmm12, %xmm0, %xmm5
	vmovss	-32(%rsp), %xmm0
	vaddss	%xmm0, %xmm13, %xmm12
	vsubss	%xmm13, %xmm0, %xmm4
	vaddss	%xmm2, %xmm3, %xmm13
	vsubss	%xmm2, %xmm3, %xmm2
	vmovss	-96(%rsp), %xmm0
	vaddss	%xmm6, %xmm0, %xmm3
	vsubss	%xmm6, %xmm0, %xmm0
	vaddss	%xmm1, %xmm3, %xmm6
	vmovss	%xmm6, 224(%rsp)
	vsubss	%xmm3, %xmm1, %xmm1
	vmovss	%xmm1, -32(%rsp)
	vaddss	%xmm12, %xmm13, %xmm1
	vmovss	%xmm1, 64(%rsp)
	vsubss	%xmm13, %xmm12, %xmm1
	vmovss	%xmm1, -64(%rsp)
	vmovss	.LCPI0_0(%rip), %xmm8
	vmulss	%xmm0, %xmm8, %xmm12
	vmovss	.LCPI0_1(%rip), %xmm7
	vmulss	%xmm7, %xmm5, %xmm13
	vaddss	%xmm13, %xmm12, %xmm1
	vmovss	%xmm1, 256(%rsp)
	vmovss	.LCPI0_2(%rip), %xmm6
	vmulss	%xmm6, %xmm2, %xmm12
	vmovss	.LCPI0_3(%rip), %xmm3
	vmulss	%xmm3, %xmm4, %xmm1
	vaddss	%xmm1, %xmm12, %xmm1
	vmovss	%xmm1, 192(%rsp)
	vmulss	%xmm3, %xmm2, %xmm1
	vmulss	%xmm6, %xmm4, %xmm2
	vsubss	%xmm2, %xmm1, %xmm1
	vmovss	%xmm1, -96(%rsp)
	vmulss	%xmm7, %xmm0, %xmm0
	vmulss	%xmm5, %xmm8, %xmm1
	vsubss	%xmm0, %xmm1, %xmm0
	vmovss	%xmm0, 128(%rsp)
	vmovss	.LCPI0_5(%rip), %xmm0
	vmulss	%xmm0, %xmm14, %xmm0
	vmovss	.LCPI0_6(%rip), %xmm1
	vmovss	32(%rsp), %xmm6
	vmulss	%xmm1, %xmm6, %xmm1
	vaddss	%xmm0, %xmm1, %xmm13
	vmovss	.LCPI0_7(%rip), %xmm1
	vmulss	%xmm1, %xmm11, %xmm1
	vmovaps	%xmm11, %xmm14
	vmovss	.LCPI0_8(%rip), %xmm2
	vmulss	%xmm2, %xmm9, %xmm4
	vmovaps	%xmm9, %xmm11
	vaddss	%xmm1, %xmm4, %xmm12
	vmovss	.LCPI0_9(%rip), %xmm15
	vmovss	(%rsp), %xmm3
	vmulss	%xmm3, %xmm15, %xmm4
	vmovss	.LCPI0_10(%rip), %xmm9
	vmovss	96(%rsp), %xmm1
	vmulss	%xmm1, %xmm9, %xmm5
	vaddss	%xmm4, %xmm5, %xmm4
	vmovss	.LCPI0_11(%rip), %xmm8
	vmulss	%xmm8, %xmm10, %xmm5
	vmovss	.LCPI0_12(%rip), %xmm7
	vmovss	-128(%rsp), %xmm0
	vmulss	%xmm7, %xmm0, %xmm2
	vaddss	%xmm5, %xmm2, %xmm2
	vmulss	%xmm7, %xmm10, %xmm5
	vmulss	%xmm0, %xmm8, %xmm10
	vsubss	%xmm10, %xmm5, %xmm5
	vmulss	%xmm3, %xmm9, %xmm10
	vmulss	%xmm1, %xmm15, %xmm9
	vsubss	%xmm10, %xmm9, %xmm10
	vmulss	.LCPI0_8(%rip), %xmm14, %xmm7
	vmulss	.LCPI0_7(%rip), %xmm11, %xmm8
	vsubss	%xmm8, %xmm7, %xmm11
	vmovss	.LCPI0_6(%rip), %xmm0
	vmulss	160(%rsp), %xmm0, %xmm7
	vmulss	.LCPI0_5(%rip), %xmm6, %xmm8
	vsubss	%xmm7, %xmm8, %xmm8
	vaddss	%xmm2, %xmm13, %xmm14
	vsubss	%xmm2, %xmm13, %xmm2
	vaddss	%xmm4, %xmm12, %xmm15
	vsubss	%xmm4, %xmm12, %xmm1
	vmovss	.LCPI0_13(%rip), %xmm3
	vmulss	%xmm3, %xmm1, %xmm0
	vmovss	.LCPI0_14(%rip), %xmm13
	vmulss	%xmm2, %xmm13, %xmm4
	vaddss	%xmm4, %xmm0, %xmm0
	vmulss	%xmm1, %xmm13, %xmm1
	vmulss	%xmm3, %xmm2, %xmm2
	vsubss	%xmm1, %xmm2, %xmm1
	vmovss	%xmm1, -128(%rsp)
	vaddss	%xmm5, %xmm8, %xmm1
	vmovss	%xmm1, (%rsp)
	vsubss	%xmm8, %xmm5, %xmm1
	vaddss	%xmm11, %xmm10, %xmm6
	vmovss	%xmm6, 32(%rsp)
	vsubss	%xmm11, %xmm10, %xmm2
	vmulss	%xmm3, %xmm2, %xmm4
	vmulss	%xmm1, %xmm13, %xmm5
	vaddss	%xmm5, %xmm4, %xmm4
	vmovss	%xmm4, 96(%rsp)
	vmulss	%xmm2, %xmm13, %xmm2
	vmulss	%xmm3, %xmm1, %xmm1
	vmovaps	%xmm3, %xmm10
	vsubss	%xmm2, %xmm1, %xmm1
	vmovss	224(%rsp), %xmm8
	vmovss	64(%rsp), %xmm7
	vaddss	%xmm7, %xmm8, %xmm2
	vmovss	.LCPI0_4(%rip), %xmm3
	vmulss	%xmm3, %xmm2, %xmm2
	vmovss	%xmm2, (%r8,%rcx,4)
	vsubss	%xmm15, %xmm14, %xmm2
	vaddss	%xmm14, %xmm15, %xmm4
	leaq	(%r8,%rcx,4), %r9
	vmulss	%xmm3, %xmm4, %xmm4
	vmovss	%xmm4, (%r9,%rax,4)
	vmovss	256(%rsp), %xmm5
	vmovss	192(%rsp), %xmm9
	vsubss	%xmm9, %xmm5, %xmm4
	leaq	(%r9,%rdx), %r10
	vaddss	%xmm5, %xmm9, %xmm5
	vmulss	%xmm3, %xmm5, %xmm5
	addq	%rdx, %r10
	vmovss	%xmm5, (%r9,%rax,8)
	vsubss	%xmm1, %xmm0, %xmm5
	vmovss	.LCPI0_15(%rip), %xmm14
	vmulss	%xmm5, %xmm14, %xmm5
	vmovss	%xmm5, (%r10,%rax,4)
	vmovss	-64(%rsp), %xmm9
	vmulss	%xmm10, %xmm9, %xmm5
	vmovss	-32(%rsp), %xmm15
	vmulss	%xmm13, %xmm15, %xmm11
	vaddss	%xmm5, %xmm11, %xmm5
	vmulss	%xmm3, %xmm4, %xmm11
	vmovss	%xmm5, (%r10,%rax,8)
	vmovss	-96(%rsp), %xmm10
	vmovss	128(%rsp), %xmm5
	vsubss	%xmm5, %xmm10, %xmm4
	vmulss	%xmm3, %xmm4, %xmm12
	vmulss	%xmm3, %xmm2, %xmm2
	vaddss	%xmm1, %xmm0, %xmm0
	vmovss	(%rsp), %xmm4
	vsubss	%xmm6, %xmm4, %xmm1
	vmulss	%xmm3, %xmm1, %xmm1
	addq	%rsi, %r10
	vmulss	%xmm0, %xmm14, %xmm0
	leaq	(%r10,%rax,4), %r9
	vmovss	%xmm0, (%r10,%rax,4)
	vsubss	%xmm12, %xmm11, %xmm0
	vmulss	%xmm0, %xmm14, %xmm0
	vmovss	%xmm0, (%rdx,%r9)
	addq	%rdx, %r9
	vaddss	%xmm1, %xmm2, %xmm0
	vmulss	%xmm0, %xmm14, %xmm0
	vmovss	%xmm0, (%rdx,%r9)
	vsubss	%xmm7, %xmm8, %xmm0
	addq	%rdx, %r9
	vmulss	%xmm3, %xmm0, %xmm0
	vmovss	%xmm0, (%rdx,%r9)
	vsubss	%xmm1, %xmm2, %xmm0
	addq	%rdx, %r9
	vmulss	%xmm0, %xmm14, %xmm0
	vmovss	%xmm0, (%rdx,%r9)
	vaddss	%xmm12, %xmm11, %xmm0
	addq	%rdx, %r9
	vmulss	%xmm0, %xmm14, %xmm0
	vmovss	%xmm0, (%rdx,%r9)
	addq	%rdx, %r9
	vmovss	-128(%rsp), %xmm2
	vmovss	96(%rsp), %xmm6
	vsubss	%xmm6, %xmm2, %xmm0
	vmulss	%xmm0, %xmm14, %xmm0
	vmovss	%xmm0, (%rdx,%r9)
	vmulss	%xmm13, %xmm9, %xmm0
	vmulss	.LCPI0_13(%rip), %xmm15, %xmm1
	vsubss	%xmm0, %xmm1, %xmm0
	addq	%rdx, %r9
	vmovss	%xmm0, (%rdx,%r9)
	vaddss	%xmm6, %xmm2, %xmm0
	addq	%rdx, %r9
	vmulss	%xmm0, %xmm14, %xmm0
	vmovss	%xmm0, (%rdx,%r9)
	vaddss	%xmm5, %xmm10, %xmm0
	addq	%rdx, %r9
	vmulss	%xmm3, %xmm0, %xmm0
	vmovss	%xmm0, (%rdx,%r9)
	vaddss	32(%rsp), %xmm4, %xmm0
	addq	%rdx, %r9
	vmulss	%xmm3, %xmm0, %xmm0
	vmovss	%xmm0, (%rdx,%r9)
	incq	%rcx
	cmpq	%rcx, %rax
	jne	.LBB0_7
.LBB0_8:
	addq	$328, %rsp
.LBB0_9:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_dct16rows_avx2, .Lfunc_end0-ouro_dct16rows_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
