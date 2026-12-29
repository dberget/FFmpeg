/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_fdrow16_avx2
	.p2align	4
	.type	ouro_fdrow16_avx2,@function
ouro_fdrow16_avx2:
	testq	%rsi, %rsi
	je	.LBB0_13
	movl	(%rdx), %eax
	movl	4(%rdx), %ecx
	cmpq	$4, %rsi
	jae	.LBB0_4
	xorl	%edx, %edx
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710640, %r8
	vmovd	%eax, %xmm0
	vmovd	%ecx, %xmm1
	cmpq	$16, %rsi
	jae	.LBB0_6
	xorl	%edx, %edx
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %rdx
	andq	%r8, %rdx
	vpbroadcastd	%xmm0, %ymm2
	vpbroadcastd	%xmm1, %ymm3
	leaq	(%rsi,%rsi), %r10
	movabsq	$562949953421280, %r9
	andq	%r10, %r9
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_7:
	vpmovzxwd	(%rdi,%r10), %ymm4
	vpmovzxwd	16(%rdi,%r10), %ymm5
	vpmulld	%ymm5, %ymm2, %ymm5
	vpmulld	%ymm4, %ymm2, %ymm4
	vpaddd	%ymm3, %ymm4, %ymm4
	vpaddd	%ymm3, %ymm5, %ymm5
	vpsrld	$16, %ymm5, %ymm5
	vpsrld	$16, %ymm4, %ymm4
	vpackusdw	%ymm5, %ymm4, %ymm4
	vpermq	$216, %ymm4, %ymm4
	vmovdqu	%ymm4, (%rdi,%r10)
	addq	$32, %r10
	cmpq	%r10, %r9
	jne	.LBB0_7
	cmpq	%rdx, %rsi
	je	.LBB0_13
	testb	$12, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%rdx, %r9
	addq	$12, %r8
	movq	%r8, %rdx
	andq	%rsi, %rdx
	vpbroadcastd	%xmm0, %xmm0
	vpbroadcastd	%xmm1, %xmm1
	.p2align	4
.LBB0_11:
	vpmovzxwd	(%rdi,%r9,2), %xmm2
	vpmulld	%xmm2, %xmm0, %xmm2
	vpaddd	%xmm1, %xmm2, %xmm2
	vpsrld	$16, %xmm2, %xmm2
	vpackusdw	%xmm2, %xmm2, %xmm2
	vmovq	%xmm2, (%rdi,%r9,2)
	addq	$4, %r9
	cmpq	%r9, %rdx
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzwl	(%rdi,%rdx,2), %r8d
	imull	%eax, %r8d
	addl	%ecx, %r8d
	shrl	$16, %r8d
	movw	%r8w, (%rdi,%rdx,2)
	incq	%rdx
.LBB0_12:
	cmpq	%rdx, %rsi
	jne	.LBB0_3
.LBB0_13:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_fdrow16_avx2, .Lfunc_end0-ouro_fdrow16_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
