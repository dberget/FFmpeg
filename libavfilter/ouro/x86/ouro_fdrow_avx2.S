/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.byte	2
	.byte	128
	.byte	128
	.byte	128
	.byte	6
	.byte	128
	.byte	128
	.byte	128
	.byte	10
	.byte	128
	.byte	128
	.byte	128
	.byte	14
	.byte	128
	.byte	128
	.byte	128
	.byte	18
	.byte	128
	.byte	128
	.byte	128
	.byte	22
	.byte	128
	.byte	128
	.byte	128
	.byte	26
	.byte	128
	.byte	128
	.byte	128
	.byte	30
	.byte	128
	.byte	128
	.byte	128
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_1:
	.byte	2
	.byte	6
	.byte	10
	.byte	14
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_2:
	.byte	2
	.byte	6
	.byte	10
	.byte	14
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.text
	.globl	ouro_fdrow_avx2
	.p2align	4
	.type	ouro_fdrow_avx2,@function
ouro_fdrow_avx2:
	testq	%rsi, %rsi
	je	.LBB0_13
	movl	(%rdx), %eax
	movl	4(%rdx), %ecx
	cmpq	$4, %rsi
	jae	.LBB0_4
	xorl	%edx, %edx
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710624, %r8
	vmovd	%eax, %xmm0
	vmovd	%ecx, %xmm1
	cmpq	$32, %rsi
	jae	.LBB0_6
	xorl	%edx, %edx
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %rdx
	andq	%r8, %rdx
	vpbroadcastd	%xmm0, %ymm2
	vpbroadcastd	%xmm1, %ymm3
	xorl	%r9d, %r9d
	vmovdqa	.LCPI0_0(%rip), %ymm4
	.p2align	4
.LBB0_7:
	vpmovzxbd	24(%rdi,%r9), %ymm5
	vpmovzxbd	16(%rdi,%r9), %ymm6
	vpmovzxbd	(%rdi,%r9), %ymm7
	vpmovzxbd	8(%rdi,%r9), %ymm8
	vpmulld	%ymm8, %ymm2, %ymm8
	vpmulld	%ymm7, %ymm2, %ymm7
	vpmulld	%ymm6, %ymm2, %ymm6
	vpmulld	%ymm5, %ymm2, %ymm5
	vpaddd	%ymm3, %ymm5, %ymm5
	vpaddd	%ymm3, %ymm6, %ymm6
	vpaddd	%ymm3, %ymm7, %ymm7
	vpaddd	%ymm3, %ymm8, %ymm8
	vpshufb	%ymm4, %ymm8, %ymm8
	vpshufb	%ymm4, %ymm7, %ymm7
	vpackusdw	%ymm8, %ymm7, %ymm7
	vpermq	$216, %ymm7, %ymm7
	vpshufb	%ymm4, %ymm6, %ymm6
	vpshufb	%ymm4, %ymm5, %ymm5
	vpackusdw	%ymm5, %ymm6, %ymm5
	vpermq	$216, %ymm5, %ymm5
	vpackuswb	%ymm5, %ymm7, %ymm5
	vpermq	$216, %ymm5, %ymm5
	vmovdqu	%ymm5, (%rdi,%r9)
	addq	$32, %r9
	cmpq	%r9, %rdx
	jne	.LBB0_7
	cmpq	%rdx, %rsi
	je	.LBB0_13
	testb	$28, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%rdx, %r9
	addq	$28, %r8
	movq	%r8, %rdx
	andq	%rsi, %rdx
	vpbroadcastd	%xmm0, %xmm0
	vpbroadcastd	%xmm1, %xmm1
	vmovd	.LCPI0_2(%rip), %xmm2
	.p2align	4
.LBB0_11:
	vpmovzxbd	(%rdi,%r9), %xmm3
	vpmulld	%xmm3, %xmm0, %xmm3
	vpaddd	%xmm1, %xmm3, %xmm3
	vpshufb	%xmm2, %xmm3, %xmm3
	vmovd	%xmm3, (%rdi,%r9)
	addq	$4, %r9
	cmpq	%r9, %rdx
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzbl	(%rdi,%rdx), %r8d
	imull	%eax, %r8d
	addl	%ecx, %r8d
	shrl	$16, %r8d
	movb	%r8b, (%rdi,%rdx)
	incq	%rdx
.LBB0_12:
	cmpq	%rdx, %rsi
	jne	.LBB0_3
.LBB0_13:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_fdrow_avx2, .Lfunc_end0-ouro_fdrow_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
