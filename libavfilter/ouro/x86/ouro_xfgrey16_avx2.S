/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	1431655766
	.text
	.globl	ouro_xfgrey16_avx2
	.p2align	4
	.type	ouro_xfgrey16_avx2,@function
ouro_xfgrey16_avx2:
	testq	%rsi, %rsi
	je	.LBB0_13
	movq	8(%rsp), %rax
	cmpq	$4, %rsi
	jae	.LBB0_4
	xorl	%ecx, %ecx
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710640, %r9
	cmpq	$16, %rsi
	jae	.LBB0_6
	xorl	%ecx, %ecx
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %rcx
	andq	%r9, %rcx
	leaq	(%rsi,%rsi), %r11
	movabsq	$562949953421280, %r10
	andq	%r11, %r10
	xorl	%r11d, %r11d
	vpbroadcastd	.LCPI0_0(%rip), %ymm0
	.p2align	4
.LBB0_7:
	vpmovzxwd	(%rdi,%r11), %ymm1
	vpmovzxwd	16(%rdi,%r11), %ymm2
	vpmovzxwd	(%rdx,%r11), %ymm3
	vpaddd	%ymm1, %ymm3, %ymm1
	vpmovzxwd	16(%rdx,%r11), %ymm3
	vpmovzxwd	16(%r8,%r11), %ymm4
	vpaddd	%ymm2, %ymm3, %ymm2
	vpaddd	%ymm4, %ymm2, %ymm2
	vpmovzxwd	(%r8,%r11), %ymm3
	vpaddd	%ymm3, %ymm1, %ymm1
	vpshufd	$245, %ymm2, %ymm3
	vpmuludq	%ymm0, %ymm3, %ymm3
	vpmuludq	%ymm0, %ymm2, %ymm2
	vpshufd	$245, %ymm2, %ymm2
	vpblendd	$170, %ymm3, %ymm2, %ymm2
	vpshufd	$245, %ymm1, %ymm3
	vpmuludq	%ymm0, %ymm3, %ymm3
	vpmuludq	%ymm0, %ymm1, %ymm1
	vpshufd	$245, %ymm1, %ymm1
	vpblendd	$170, %ymm3, %ymm1, %ymm1
	vpackusdw	%ymm2, %ymm1, %ymm1
	vpermq	$216, %ymm1, %ymm1
	vmovdqu	%ymm1, (%rax,%r11)
	addq	$32, %r11
	cmpq	%r11, %r10
	jne	.LBB0_7
	cmpq	%rcx, %rsi
	je	.LBB0_13
	testb	$12, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%rcx, %r10
	addq	$12, %r9
	movq	%r9, %rcx
	andq	%rsi, %rcx
	vpbroadcastd	.LCPI0_0(%rip), %xmm0
	.p2align	4
.LBB0_11:
	vpmovzxwd	(%rdi,%r10,2), %xmm1
	vpmovzxwd	(%rdx,%r10,2), %xmm2
	vpaddd	%xmm1, %xmm2, %xmm1
	vpmovzxwd	(%r8,%r10,2), %xmm2
	vpaddd	%xmm2, %xmm1, %xmm1
	vpshufd	$245, %xmm1, %xmm2
	vpmuludq	%xmm0, %xmm2, %xmm2
	vpmuludq	%xmm0, %xmm1, %xmm1
	vpshufd	$245, %xmm1, %xmm1
	vpblendd	$10, %xmm2, %xmm1, %xmm1
	vpackusdw	%xmm1, %xmm1, %xmm1
	vmovq	%xmm1, (%rax,%r10,2)
	addq	$4, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzwl	(%rdi,%rcx,2), %r9d
	movzwl	(%rdx,%rcx,2), %r10d
	addl	%r9d, %r10d
	movzwl	(%r8,%rcx,2), %r9d
	addl	%r10d, %r9d
	imulq	$1431655766, %r9, %r9
	shrq	$32, %r9
	movw	%r9w, (%rax,%rcx,2)
	incq	%rcx
.LBB0_12:
	cmpq	%rcx, %rsi
	jne	.LBB0_3
.LBB0_13:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_xfgrey16_avx2, .Lfunc_end0-ouro_xfgrey16_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
