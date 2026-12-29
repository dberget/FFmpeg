/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_join4_avx2
	.p2align	4
	.type	ouro_join4_avx2,@function
ouro_join4_avx2:
	testq	%rsi, %rsi
	je	.LBB0_13
	movq	24(%rsp), %rax
	movq	8(%rsp), %rcx
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%r9d, %r9d
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710624, %r10
	cmpq	$32, %rsi
	jae	.LBB0_6
	xorl	%r9d, %r9d
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %r9
	andq	%r10, %r9
	xorl	%r11d, %r11d
	.p2align	4
.LBB0_7:
	vmovdqu	(%rdi,%r11), %ymm0
	vmovdqu	(%rdx,%r11), %ymm1
	vmovdqu	(%r8,%r11), %ymm2
	vmovdqu	(%rcx,%r11), %ymm3
	vpunpcklbw	%ymm1, %ymm0, %ymm4
	vpunpckhbw	%ymm1, %ymm0, %ymm0
	vpunpcklbw	%ymm3, %ymm2, %ymm1
	vpunpckhbw	%ymm3, %ymm2, %ymm2
	vpunpcklwd	%ymm1, %ymm4, %ymm3
	vpunpckhwd	%ymm1, %ymm4, %ymm1
	vpunpcklwd	%ymm2, %ymm0, %ymm4
	vpunpckhwd	%ymm2, %ymm0, %ymm0
	vinserti128	$1, %xmm1, %ymm3, %ymm2
	vinserti128	$1, %xmm0, %ymm4, %ymm5
	vperm2i128	$49, %ymm1, %ymm3, %ymm1
	vperm2i128	$49, %ymm0, %ymm4, %ymm0
	vmovdqu	%ymm0, 96(%rax,%r11,4)
	vmovdqu	%ymm1, 64(%rax,%r11,4)
	vmovdqu	%ymm5, 32(%rax,%r11,4)
	vmovdqu	%ymm2, (%rax,%r11,4)
	addq	$32, %r11
	cmpq	%r11, %r9
	jne	.LBB0_7
	cmpq	%r9, %rsi
	je	.LBB0_13
	testb	$24, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%r9, %r11
	addq	$24, %r10
	movq	%r10, %r9
	andq	%rsi, %r9
	.p2align	4
.LBB0_11:
	vmovq	(%rdi,%r11), %xmm0
	vmovq	(%rdx,%r11), %xmm1
	vpunpcklbw	%xmm1, %xmm0, %xmm0
	vmovq	(%r8,%r11), %xmm1
	vmovq	(%rcx,%r11), %xmm2
	vpunpcklbw	%xmm2, %xmm1, %xmm1
	vpunpcklwd	%xmm1, %xmm0, %xmm2
	vpunpckhwd	%xmm1, %xmm0, %xmm0
	vmovdqu	%xmm0, 16(%rax,%r11,4)
	vmovdqu	%xmm2, (%rax,%r11,4)
	addq	$8, %r11
	cmpq	%r11, %r9
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzbl	(%rdi,%r9), %r10d
	movb	%r10b, (%rax,%r9,4)
	movzbl	(%rdx,%r9), %r10d
	movb	%r10b, 1(%rax,%r9,4)
	movzbl	(%r8,%r9), %r10d
	movb	%r10b, 2(%rax,%r9,4)
	movzbl	(%rcx,%r9), %r10d
	movb	%r10b, 3(%rax,%r9,4)
	incq	%r9
.LBB0_12:
	cmpq	%r9, %rsi
	jne	.LBB0_3
.LBB0_13:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_join4_avx2, .Lfunc_end0-ouro_join4_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
