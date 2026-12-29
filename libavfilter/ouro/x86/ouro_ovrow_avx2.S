/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	128
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_1:
	.byte	0
	.byte	1
	.byte	4
	.byte	5
	.byte	8
	.byte	9
	.byte	12
	.byte	13
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_2:
	.byte	0
	.byte	1
	.byte	4
	.byte	5
	.byte	8
	.byte	9
	.byte	12
	.byte	13
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.text
	.globl	ouro_ovrow_avx2
	.p2align	4
	.type	ouro_ovrow_avx2,@function
ouro_ovrow_avx2:
	testq	%rsi, %rsi
	je	.LBB0_14
	pushq	%rbx
	movq	%r8, %rax
	cmpq	$4, %rsi
	jae	.LBB0_4
	xorl	%ecx, %ecx
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710624, %r8
	cmpq	$32, %rsi
	jae	.LBB0_6
	xorl	%ecx, %ecx
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %rcx
	andq	%r8, %rcx
	xorl	%r9d, %r9d
	vpcmpeqd	%ymm0, %ymm0, %ymm0
	vpbroadcastd	.LCPI0_0(%rip), %ymm1
	vpxor	%xmm2, %xmm2, %xmm2
	.p2align	4
.LBB0_7:
	vpmovzxbd	16(%rax,%r9), %ymm3
	vpmovzxbd	24(%rax,%r9), %ymm4
	vpmovzxbd	(%rax,%r9), %ymm5
	vpmovzxbd	8(%rax,%r9), %ymm6
	vmovdqu	(%rdx,%r9), %ymm7
	vpxor	%ymm0, %ymm7, %ymm8
	vextracti128	$1, %ymm8, %xmm9
	vpmovzxbd	%xmm9, %ymm10
	vpmaddwd	%ymm3, %ymm10, %ymm3
	vpshufd	$238, %xmm9, %xmm9
	vpmovzxbd	%xmm9, %ymm9
	vpmaddwd	%ymm4, %ymm9, %ymm4
	vpmovzxbd	%xmm8, %ymm9
	vpmaddwd	%ymm5, %ymm9, %ymm5
	vpshufd	$238, %xmm8, %xmm8
	vpmovzxbd	%xmm8, %ymm8
	vpmaddwd	%ymm6, %ymm8, %ymm6
	vpmovzxbd	16(%rdi,%r9), %ymm8
	vpmovzxbd	24(%rdi,%r9), %ymm9
	vpmovzxbd	(%rdi,%r9), %ymm10
	vpmovzxbd	8(%rdi,%r9), %ymm11
	vpmovzxbd	16(%rdx,%r9), %ymm12
	vpbroadcastq	24(%rdx,%r9), %xmm13
	vpmaddwd	%ymm12, %ymm8, %ymm8
	vpmovzxbd	%xmm13, %ymm12
	vpmaddwd	%ymm12, %ymm9, %ymm9
	vpmovzxbd	%xmm7, %ymm7
	vpmaddwd	%ymm7, %ymm10, %ymm7
	vpbroadcastq	8(%rdx,%r9), %xmm10
	vpmovzxbd	%xmm10, %ymm10
	vpmaddwd	%ymm10, %ymm11, %ymm10
	vpaddd	%ymm1, %ymm10, %ymm10
	vpaddd	%ymm6, %ymm10, %ymm6
	vpaddd	%ymm1, %ymm7, %ymm7
	vpaddd	%ymm7, %ymm5, %ymm5
	vpaddd	%ymm1, %ymm9, %ymm7
	vpaddd	%ymm7, %ymm4, %ymm4
	vpaddd	%ymm1, %ymm8, %ymm7
	vpaddd	%ymm7, %ymm3, %ymm3
	vpblendw	$170, %ymm2, %ymm3, %ymm7
	vpblendw	$170, %ymm2, %ymm4, %ymm8
	vpackusdw	%ymm8, %ymm7, %ymm7
	vpblendw	$170, %ymm2, %ymm5, %ymm8
	vpblendw	$170, %ymm2, %ymm6, %ymm9
	vpackusdw	%ymm9, %ymm8, %ymm8
	vpsrld	$8, %ymm5, %ymm5
	vpsrld	$8, %ymm6, %ymm6
	vpackusdw	%ymm6, %ymm5, %ymm5
	vpaddw	%ymm5, %ymm8, %ymm5
	vpsrld	$8, %ymm3, %ymm3
	vpsrld	$8, %ymm4, %ymm4
	vpackusdw	%ymm4, %ymm3, %ymm3
	vpaddw	%ymm7, %ymm3, %ymm3
	vpermq	$216, %ymm5, %ymm4
	vpermq	$216, %ymm3, %ymm3
	vpsrlw	$8, %ymm3, %ymm3
	vpsrlw	$8, %ymm4, %ymm4
	vpackuswb	%ymm3, %ymm4, %ymm3
	vpermq	$216, %ymm3, %ymm3
	vmovdqu	%ymm3, (%rax,%r9)
	addq	$32, %r9
	cmpq	%r9, %rcx
	jne	.LBB0_7
	cmpq	%rcx, %rsi
	je	.LBB0_13
	testb	$28, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%rcx, %r9
	addq	$28, %r8
	movq	%r8, %rcx
	andq	%rsi, %rcx
	vpcmpeqd	%xmm0, %xmm0, %xmm0
	vpbroadcastd	.LCPI0_0(%rip), %xmm1
	vmovq	.LCPI0_2(%rip), %xmm2
	.p2align	4
.LBB0_11:
	vpmovzxbd	(%rax,%r9), %xmm3
	vpackusdw	%xmm3, %xmm3, %xmm3
	vmovd	(%rdx,%r9), %xmm4
	vpxor	%xmm0, %xmm4, %xmm5
	vpmovzxbd	(%rdi,%r9), %xmm6
	vpackusdw	%xmm6, %xmm6, %xmm6
	vpmovzxbw	%xmm4, %xmm4
	vpunpcklwd	%xmm4, %xmm3, %xmm3
	vpmovzxbw	%xmm5, %xmm4
	vpunpcklwd	%xmm6, %xmm4, %xmm4
	vpmaddwd	%xmm3, %xmm4, %xmm3
	vpaddd	%xmm1, %xmm3, %xmm3
	vpshufb	%xmm2, %xmm3, %xmm4
	vpsrld	$8, %xmm3, %xmm3
	vpackusdw	%xmm3, %xmm3, %xmm3
	vpaddw	%xmm4, %xmm3, %xmm3
	vpsrlw	$8, %xmm3, %xmm3
	vpackuswb	%xmm3, %xmm3, %xmm3
	vmovd	%xmm3, (%rax,%r9)
	addq	$4, %r9
	cmpq	%r9, %rcx
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzbl	(%rax,%rcx), %r8d
	movzbl	(%rdx,%rcx), %r9d
	movzbl	(%rdi,%rcx), %r10d
	imull	%r9d, %r10d
	notb	%r9b
	movzbl	%r9b, %r9d
	imull	%r8d, %r9d
	leal	(%r9,%r10), %r8d
	addl	%r10d, %r9d
	addl	$128, %r9d
	shrl	$8, %r9d
	leal	(%r9,%r8), %ebx
	addl	$128, %ebx
	movb	%bh, (%rax,%rcx)
	incq	%rcx
.LBB0_12:
	cmpq	%rcx, %rsi
	jne	.LBB0_3
.LBB0_13:
	popq	%rbx
.LBB0_14:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_ovrow_avx2, .Lfunc_end0-ouro_ovrow_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
