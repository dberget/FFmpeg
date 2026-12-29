/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	512
.LCPI0_1:
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_2:
	.byte	0
	.byte	4
	.byte	8
	.byte	12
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
.LCPI0_3:
	.byte	0
	.byte	4
	.byte	8
	.byte	12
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
	.globl	ouro_blend10_avx2
	.p2align	4
	.type	ouro_blend10_avx2,@function
ouro_blend10_avx2:
	movl	(%r8), %ecx
	xorl	%eax, %eax
	testl	%ecx, %ecx
	cmovgl	%ecx, %eax
	cmpl	$1024, %eax
	movl	$1024, %ecx
	cmovgel	%ecx, %eax
	testq	%rsi, %rsi
	je	.LBB0_13
	movq	8(%rsp), %r8
	subl	%eax, %ecx
	cmpq	$4, %rsi
	jae	.LBB0_4
	xorl	%r9d, %r9d
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710624, %r10
	vmovd	%eax, %xmm0
	vmovd	%ecx, %xmm1
	cmpq	$32, %rsi
	jae	.LBB0_6
	xorl	%r9d, %r9d
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %r9
	andq	%r10, %r9
	vpbroadcastd	%xmm0, %ymm2
	vpbroadcastd	%xmm1, %ymm3
	xorl	%r11d, %r11d
	vpbroadcastd	.LCPI0_0(%rip), %ymm4
	vpbroadcastd	.LCPI0_1(%rip), %ymm5
	.p2align	4
.LBB0_7:
	vpmovzxbd	24(%rdx,%r11), %ymm6
	vpmovzxbd	16(%rdx,%r11), %ymm7
	vpmovzxbd	(%rdx,%r11), %ymm8
	vpmovzxbd	8(%rdx,%r11), %ymm9
	vpmulld	%ymm9, %ymm2, %ymm9
	vpmulld	%ymm8, %ymm2, %ymm8
	vpmulld	%ymm7, %ymm2, %ymm7
	vpmovzxbd	24(%rdi,%r11), %ymm10
	vpmovzxbd	16(%rdi,%r11), %ymm11
	vpmovzxbd	(%rdi,%r11), %ymm12
	vpmulld	%ymm6, %ymm2, %ymm6
	vpmovzxbd	8(%rdi,%r11), %ymm13
	vpmaddwd	%ymm3, %ymm13, %ymm13
	vpaddd	%ymm13, %ymm9, %ymm9
	vpmaddwd	%ymm3, %ymm12, %ymm12
	vpaddd	%ymm12, %ymm8, %ymm8
	vpmaddwd	%ymm3, %ymm11, %ymm11
	vpaddd	%ymm7, %ymm11, %ymm7
	vpmaddwd	%ymm3, %ymm10, %ymm10
	vpaddd	%ymm6, %ymm10, %ymm6
	vpaddd	%ymm4, %ymm9, %ymm9
	vpaddd	%ymm4, %ymm8, %ymm8
	vpaddd	%ymm4, %ymm7, %ymm7
	vpaddd	%ymm4, %ymm6, %ymm6
	vpsrld	$10, %ymm6, %ymm6
	vpsrld	$10, %ymm7, %ymm7
	vpsrld	$10, %ymm8, %ymm8
	vpsrld	$10, %ymm9, %ymm9
	vpand	%ymm5, %ymm9, %ymm9
	vpand	%ymm5, %ymm8, %ymm8
	vpackusdw	%ymm9, %ymm8, %ymm8
	vpermq	$216, %ymm8, %ymm8
	vpand	%ymm5, %ymm7, %ymm7
	vpand	%ymm5, %ymm6, %ymm6
	vpackusdw	%ymm6, %ymm7, %ymm6
	vpermq	$216, %ymm6, %ymm6
	vpackuswb	%ymm6, %ymm8, %ymm6
	vpermq	$216, %ymm6, %ymm6
	vmovdqu	%ymm6, (%r8,%r11)
	addq	$32, %r11
	cmpq	%r11, %r9
	jne	.LBB0_7
	cmpq	%r9, %rsi
	je	.LBB0_13
	testb	$28, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%r9, %r11
	addq	$28, %r10
	movq	%r10, %r9
	andq	%rsi, %r9
	vpbroadcastd	%xmm0, %xmm0
	vpbroadcastd	%xmm1, %xmm1
	vpbroadcastd	.LCPI0_0(%rip), %xmm2
	vmovd	.LCPI0_3(%rip), %xmm3
	.p2align	4
.LBB0_11:
	vpmovzxbd	(%rdx,%r11), %xmm4
	vpmulld	%xmm4, %xmm0, %xmm4
	vpmovzxbd	(%rdi,%r11), %xmm5
	vpmaddwd	%xmm5, %xmm1, %xmm5
	vpaddd	%xmm5, %xmm4, %xmm4
	vpaddd	%xmm2, %xmm4, %xmm4
	vpsrld	$10, %xmm4, %xmm4
	vpshufb	%xmm3, %xmm4, %xmm4
	vmovd	%xmm4, (%r8,%r11)
	addq	$4, %r11
	cmpq	%r11, %r9
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzbl	(%rdx,%r9), %r10d
	imull	%eax, %r10d
	movzbl	(%rdi,%r9), %r11d
	imull	%ecx, %r11d
	addl	%r11d, %r10d
	addl	$512, %r10d
	shrl	$10, %r10d
	movb	%r10b, (%r8,%r9)
	incq	%r9
.LBB0_12:
	cmpq	%r9, %rsi
	jne	.LBB0_3
.LBB0_13:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_blend10_avx2, .Lfunc_end0-ouro_blend10_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
