/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.zero	16,1
.LCPI0_1:
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.text
	.globl	ouro_fmcols_avx2
	.p2align	4
	.type	ouro_fmcols_avx2,@function
ouro_fmcols_avx2:
	testq	%rsi, %rsi
	je	.LBB0_13
	movq	8(%rsp), %rax
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%ecx, %ecx
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710592, %r9
	cmpq	$64, %rsi
	jae	.LBB0_6
	xorl	%ecx, %ecx
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %rcx
	andq	%r9, %rcx
	xorl	%r10d, %r10d
	vmovdqa	.LCPI0_0(%rip), %xmm0
	.p2align	4
.LBB0_7:
	vmovdqu	(%rdi,%r10), %xmm1
	vmovdqu	16(%rdi,%r10), %xmm2
	vmovdqu	32(%rdi,%r10), %xmm3
	vmovdqu	48(%rdi,%r10), %xmm4
	vpand	(%rdx,%r10), %xmm1, %xmm1
	vpand	16(%rdx,%r10), %xmm2, %xmm2
	vpand	32(%rdx,%r10), %xmm3, %xmm3
	vpand	48(%rdx,%r10), %xmm4, %xmm4
	vpand	(%r8,%r10), %xmm1, %xmm1
	vpand	16(%r8,%r10), %xmm2, %xmm2
	vpand	32(%r8,%r10), %xmm3, %xmm3
	vpand	48(%r8,%r10), %xmm4, %xmm4
	vpand	%xmm0, %xmm1, %xmm1
	vpand	%xmm0, %xmm2, %xmm2
	vpand	%xmm0, %xmm3, %xmm3
	vpand	%xmm0, %xmm4, %xmm4
	vpmovzxbw	%xmm1, %ymm1
	vpmovzxbw	%xmm2, %ymm2
	vpmovzxbw	%xmm3, %ymm3
	vpmovzxbw	%xmm4, %ymm4
	vpaddw	(%rax,%r10,2), %ymm1, %ymm1
	vpaddw	32(%rax,%r10,2), %ymm2, %ymm2
	vpaddw	64(%rax,%r10,2), %ymm3, %ymm3
	vpaddw	96(%rax,%r10,2), %ymm4, %ymm4
	vmovdqu	%ymm1, (%rax,%r10,2)
	vmovdqu	%ymm2, 32(%rax,%r10,2)
	vmovdqu	%ymm3, 64(%rax,%r10,2)
	vmovdqu	%ymm4, 96(%rax,%r10,2)
	addq	$64, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_7
	cmpq	%rcx, %rsi
	je	.LBB0_13
	testb	$56, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%rcx, %r10
	addq	$56, %r9
	movq	%r9, %rcx
	andq	%rsi, %rcx
	vmovdqa	.LCPI0_1(%rip), %xmm0
	.p2align	4
.LBB0_11:
	movq	(%rdi,%r10), %r9
	andq	(%rdx,%r10), %r9
	andq	(%r8,%r10), %r9
	vmovq	%r9, %xmm1
	vpand	%xmm0, %xmm1, %xmm1
	vpmovzxbw	%xmm1, %xmm1
	vpaddw	(%rax,%r10,2), %xmm1, %xmm1
	vmovdqu	%xmm1, (%rax,%r10,2)
	addq	$8, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzbl	(%rdi,%rcx), %r9d
	movzbl	(%r8,%rcx), %r10d
	movzbl	(%rdx,%rcx), %r11d
	andl	%r9d, %r11d
	andl	%r10d, %r11d
	andl	$1, %r11d
	addw	%r11w, (%rax,%rcx,2)
	incq	%rcx
.LBB0_12:
	cmpq	%rcx, %rsi
	jne	.LBB0_3
.LBB0_13:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_fmcols_avx2, .Lfunc_end0-ouro_fmcols_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
