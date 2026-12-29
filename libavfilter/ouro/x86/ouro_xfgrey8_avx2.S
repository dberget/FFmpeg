/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_1:
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.section	.rodata,"a",@progbits
	.p2align	1, 0x0
.LCPI0_2:
	.short	21846
	.text
	.globl	ouro_xfgrey8_avx2
	.p2align	4
	.type	ouro_xfgrey8_avx2,@function
ouro_xfgrey8_avx2:
	testq	%rsi, %rsi
	je	.LBB0_13
	movq	8(%rsp), %rax
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%ecx, %ecx
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710624, %r9
	cmpq	$32, %rsi
	jae	.LBB0_6
	xorl	%ecx, %ecx
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %rcx
	andq	%r9, %rcx
	xorl	%r10d, %r10d
	vpbroadcastw	.LCPI0_2(%rip), %ymm0
	.p2align	4
.LBB0_7:
	vpmovzxbw	(%rdi,%r10), %ymm1
	vpmovzxbw	16(%rdi,%r10), %ymm2
	vpmovzxbw	(%rdx,%r10), %ymm3
	vpaddw	%ymm1, %ymm3, %ymm1
	vpmovzxbw	16(%rdx,%r10), %ymm3
	vpmovzxbw	16(%r8,%r10), %ymm4
	vpaddw	%ymm2, %ymm3, %ymm2
	vpaddw	%ymm4, %ymm2, %ymm2
	vpmovzxbw	(%r8,%r10), %ymm3
	vpaddw	%ymm3, %ymm1, %ymm1
	vpmulhuw	%ymm0, %ymm2, %ymm2
	vpmulhuw	%ymm0, %ymm1, %ymm1
	vpackuswb	%ymm2, %ymm1, %ymm1
	vpermq	$216, %ymm1, %ymm1
	vmovdqu	%ymm1, (%rax,%r10)
	addq	$32, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_7
	cmpq	%rcx, %rsi
	je	.LBB0_13
	testb	$24, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%rcx, %r10
	addq	$24, %r9
	movq	%r9, %rcx
	andq	%rsi, %rcx
	vmovdqa	.LCPI0_1(%rip), %xmm0
	.p2align	4
.LBB0_11:
	vpmovzxbw	(%rdi,%r10), %xmm1
	vpmovzxbw	(%rdx,%r10), %xmm2
	vpaddw	%xmm1, %xmm2, %xmm1
	vpmovzxbw	(%r8,%r10), %xmm2
	vpaddw	%xmm2, %xmm1, %xmm1
	vpmulhuw	%xmm0, %xmm1, %xmm1
	vpackuswb	%xmm1, %xmm1, %xmm1
	vmovq	%xmm1, (%rax,%r10)
	addq	$8, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzbl	(%rdi,%rcx), %r9d
	movzbl	(%rdx,%rcx), %r10d
	addl	%r9d, %r10d
	movzbl	(%r8,%rcx), %r9d
	addl	%r10d, %r9d
	imull	$21846, %r9d, %r9d
	shrl	$16, %r9d
	movb	%r9b, (%rax,%rcx)
	incq	%rcx
.LBB0_12:
	cmpq	%rcx, %rsi
	jne	.LBB0_3
.LBB0_13:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_xfgrey8_avx2, .Lfunc_end0-ouro_xfgrey8_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
