/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	0x358637bd
.LCPI0_1:
	.long	0x3e19999a
.LCPI0_2:
	.long	0x3d4ccccd
.LCPI0_3:
	.long	0x3b83126f
.LCPI0_4:
	.long	0x3f000000
.LCPI0_5:
	.long	0x3d75c290
.LCPI0_6:
	.long	0xbd888888
	.text
	.globl	ouro_tmhable_avx2
	.p2align	4
	.type	ouro_tmhable_avx2,@function
ouro_tmhable_avx2:
	testq	%rsi, %rsi
	je	.LBB0_9
	pushq	%rbx
	movq	64(%rsp), %r9
	movq	48(%rsp), %rcx
	movq	32(%rsp), %rax
	movq	16(%rsp), %r10
	vmovss	(%r10), %xmm0
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%r10d, %r10d
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %r10
	andq	%rsi, %r10
	vbroadcastss	%xmm0, %ymm1
	leaq	(,%rsi,4), %rbx
	movabsq	$1125899906842592, %r11
	andq	%rbx, %r11
	xorl	%ebx, %ebx
	vbroadcastss	.LCPI0_0(%rip), %ymm2
	vbroadcastss	.LCPI0_1(%rip), %ymm3
	vbroadcastss	.LCPI0_2(%rip), %ymm4
	vbroadcastss	.LCPI0_3(%rip), %ymm5
	vbroadcastss	.LCPI0_4(%rip), %ymm6
	vbroadcastss	.LCPI0_5(%rip), %ymm7
	vbroadcastss	.LCPI0_6(%rip), %ymm8
	.p2align	4
.LBB0_4:
	vmovups	(%rdi,%rbx), %ymm9
	vmovups	(%rdx,%rbx), %ymm10
	vmaxps	%ymm9, %ymm10, %ymm11
	vmovups	(%r8,%rbx), %ymm12
	vmaxps	%ymm11, %ymm12, %ymm11
	vmaxps	%ymm2, %ymm11, %ymm11
	vmulps	%ymm3, %ymm11, %ymm13
	vaddps	%ymm4, %ymm13, %ymm14
	vmulps	%ymm14, %ymm11, %ymm14
	vaddps	%ymm5, %ymm14, %ymm14
	vaddps	%ymm6, %ymm13, %ymm13
	vmulps	%ymm13, %ymm11, %ymm13
	vaddps	%ymm7, %ymm13, %ymm13
	vdivps	%ymm13, %ymm14, %ymm13
	vaddps	%ymm8, %ymm13, %ymm13
	vdivps	%ymm1, %ymm13, %ymm13
	vdivps	%ymm11, %ymm13, %ymm11
	vmulps	%ymm11, %ymm9, %ymm9
	vmovups	%ymm9, (%rax,%rbx)
	vmulps	%ymm11, %ymm10, %ymm9
	vmovups	%ymm9, (%rcx,%rbx)
	vmulps	%ymm11, %ymm12, %ymm9
	vmovups	%ymm9, (%r9,%rbx)
	addq	$32, %rbx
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
	vmovss	.LCPI0_0(%rip), %xmm1
	vmovss	.LCPI0_1(%rip), %xmm2
	vmovss	.LCPI0_2(%rip), %xmm3
	vmovss	.LCPI0_3(%rip), %xmm4
	vmovss	.LCPI0_4(%rip), %xmm5
	vmovss	.LCPI0_5(%rip), %xmm6
	vmovss	.LCPI0_6(%rip), %xmm7
	.p2align	4
.LBB0_7:
	vmovss	(%rdi,%r10,4), %xmm8
	vmovss	(%rdx,%r10,4), %xmm9
	vmaxss	%xmm8, %xmm9, %xmm10
	vmovss	(%r8,%r10,4), %xmm11
	vmaxss	%xmm10, %xmm11, %xmm10
	vmaxss	%xmm1, %xmm10, %xmm10
	vmulss	%xmm2, %xmm10, %xmm12
	vaddss	%xmm3, %xmm12, %xmm13
	vmulss	%xmm13, %xmm10, %xmm13
	vaddss	%xmm4, %xmm13, %xmm13
	vaddss	%xmm5, %xmm12, %xmm12
	vmulss	%xmm12, %xmm10, %xmm12
	vaddss	%xmm6, %xmm12, %xmm12
	vdivss	%xmm12, %xmm13, %xmm12
	vaddss	%xmm7, %xmm12, %xmm12
	vdivss	%xmm0, %xmm12, %xmm12
	vdivss	%xmm10, %xmm12, %xmm10
	vmulss	%xmm10, %xmm8, %xmm8
	vmovss	%xmm8, (%rax,%r10,4)
	vmulss	%xmm10, %xmm9, %xmm8
	vmovss	%xmm8, (%rcx,%r10,4)
	vmulss	%xmm10, %xmm11, %xmm8
	vmovss	%xmm8, (%r9,%r10,4)
	incq	%r10
	cmpq	%r10, %rsi
	jne	.LBB0_7
.LBB0_8:
	popq	%rbx
.LBB0_9:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_tmhable_avx2, .Lfunc_end0-ouro_tmhable_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
