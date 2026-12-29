/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
.LCPI0_1:
	.zero	32,128
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_2:
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
.LCPI0_3:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.section	.rodata,"a",@progbits
	.p2align	1, 0x0
.LCPI0_4:
	.short	255
.LCPI0_5:
	.byte	128
	.text
	.globl	ouro_pufloyd_avx2
	.p2align	4
	.type	ouro_pufloyd_avx2,@function
ouro_pufloyd_avx2:
	testq	%rsi, %rsi
	je	.LBB0_25
	movq	8(%rsp), %rax
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710624, %r9
	cmpq	$32, %rsi
	jae	.LBB0_5
	xorl	%ecx, %ecx
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %rcx
	andq	%r9, %rcx
	xorl	%r10d, %r10d
	vpxor	%xmm0, %xmm0, %xmm0
	vpbroadcastw	.LCPI0_4(%rip), %ymm1
	vpbroadcastb	.LCPI0_5(%rip), %ymm2
	.p2align	4
.LBB0_6:
	vpmovzxbw	(%rdx,%r10), %ymm3
	vpmovzxbw	16(%rdx,%r10), %ymm4
	vpmovzxbw	(%r8,%r10), %ymm5
	vpsubw	%ymm5, %ymm3, %ymm7
	vpmovzxbw	16(%r8,%r10), %ymm3
	vpsubw	%ymm3, %ymm4, %ymm8
	vpmovzxbw	20(%rdx,%r10), %ymm3
	vpmovzxbw	4(%rdx,%r10), %ymm4
	vpmovzxbw	20(%r8,%r10), %ymm5
	vpmovzxbw	4(%r8,%r10), %ymm9
	vpsubw	%ymm5, %ymm3, %ymm6
	vpsubw	%ymm9, %ymm4, %ymm5
	vpmovzxbw	8(%rdx,%r10), %ymm3
	vpmovzxbw	24(%rdx,%r10), %ymm9
	vpmovzxbw	8(%r8,%r10), %ymm4
	vpsubw	%ymm4, %ymm3, %ymm4
	vpmovzxbw	24(%r8,%r10), %ymm3
	vpsubw	%ymm3, %ymm9, %ymm3
	vpsraw	$15, %ymm8, %ymm9
	vpsrlw	$12, %ymm9, %ymm9
	vpaddw	%ymm8, %ymm9, %ymm8
	vpsraw	$15, %ymm7, %ymm9
	vpsrlw	$12, %ymm9, %ymm9
	vpaddw	%ymm7, %ymm9, %ymm7
	vpmovzxbw	(%rdi,%r10), %ymm9
	vpsraw	$4, %ymm7, %ymm7
	vpaddw	%ymm7, %ymm9, %ymm7
	vpmovzxbw	16(%rdi,%r10), %ymm9
	vpsraw	$4, %ymm8, %ymm8
	vpaddw	%ymm9, %ymm8, %ymm8
	vpsllw	$2, %ymm6, %ymm9
	vpaddw	%ymm6, %ymm9, %ymm9
	vpsraw	$15, %ymm6, %ymm6
	vpsrlw	$12, %ymm6, %ymm6
	vpaddw	%ymm6, %ymm9, %ymm6
	vpsllw	$2, %ymm5, %ymm9
	vpaddw	%ymm5, %ymm9, %ymm9
	vpsraw	$15, %ymm5, %ymm5
	vpsrlw	$12, %ymm5, %ymm5
	vpaddw	%ymm5, %ymm9, %ymm5
	vpmaxsw	%ymm0, %ymm8, %ymm8
	vpminsw	%ymm1, %ymm8, %ymm8
	vpsraw	$4, %ymm6, %ymm6
	vpaddw	%ymm6, %ymm8, %ymm6
	vpmaxsw	%ymm0, %ymm7, %ymm7
	vpminsw	%ymm1, %ymm7, %ymm7
	vpsraw	$4, %ymm5, %ymm5
	vpaddw	%ymm5, %ymm7, %ymm5
	vpaddw	%ymm4, %ymm4, %ymm7
	vpaddw	%ymm7, %ymm4, %ymm7
	vpsraw	$15, %ymm4, %ymm4
	vpsrlw	$12, %ymm4, %ymm4
	vpaddw	%ymm7, %ymm4, %ymm4
	vpaddw	%ymm3, %ymm3, %ymm7
	vpaddw	%ymm7, %ymm3, %ymm7
	vpsraw	$15, %ymm3, %ymm3
	vpsrlw	$12, %ymm3, %ymm3
	vpaddw	%ymm7, %ymm3, %ymm3
	vpmaxsw	%ymm0, %ymm5, %ymm5
	vpminsw	%ymm1, %ymm5, %ymm5
	vpsraw	$4, %ymm4, %ymm4
	vpaddw	%ymm4, %ymm5, %ymm4
	vpmaxsw	%ymm0, %ymm6, %ymm5
	vpminsw	%ymm1, %ymm5, %ymm5
	vpsraw	$4, %ymm3, %ymm3
	vpaddw	%ymm3, %ymm5, %ymm3
	vpackuswb	%ymm3, %ymm4, %ymm3
	vpermq	$216, %ymm3, %ymm3
	vpxor	%ymm2, %ymm3, %ymm3
	vmovdqu	%ymm3, (%rax,%r10)
	addq	$32, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_6
	cmpq	%rcx, %rsi
	je	.LBB0_25
	testb	$24, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%rcx, %r10
	addq	$24, %r9
	movq	%r9, %rcx
	andq	%rsi, %rcx
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqa	.LCPI0_2(%rip), %xmm1
	vmovdqa	.LCPI0_3(%rip), %xmm2
	.p2align	4
.LBB0_10:
	vpmovzxbw	(%rdx,%r10), %xmm3
	vpmovzxbw	(%r8,%r10), %xmm4
	vpmovzxbw	4(%rdx,%r10), %xmm5
	vpsubw	%xmm4, %xmm3, %xmm3
	vpmovzxbw	4(%r8,%r10), %xmm4
	vpsubw	%xmm4, %xmm5, %xmm4
	vpmovzxbw	8(%rdx,%r10), %xmm5
	vpmovzxbw	8(%r8,%r10), %xmm6
	vpsubw	%xmm6, %xmm5, %xmm5
	vpsllw	$2, %xmm4, %xmm6
	vpaddw	%xmm6, %xmm4, %xmm6
	vpaddw	%xmm5, %xmm5, %xmm7
	vpaddw	%xmm7, %xmm5, %xmm7
	vpmovzxbw	(%rdi,%r10), %xmm8
	vpsraw	$15, %xmm3, %xmm9
	vpsrlw	$12, %xmm9, %xmm9
	vpaddw	%xmm3, %xmm9, %xmm3
	vpsraw	$4, %xmm3, %xmm3
	vpaddw	%xmm3, %xmm8, %xmm3
	vpmaxsw	%xmm0, %xmm3, %xmm3
	vpminsw	%xmm1, %xmm3, %xmm3
	vpsraw	$15, %xmm4, %xmm4
	vpsrlw	$12, %xmm4, %xmm4
	vpaddw	%xmm6, %xmm4, %xmm4
	vpsraw	$4, %xmm4, %xmm4
	vpaddw	%xmm4, %xmm3, %xmm3
	vpmaxsw	%xmm0, %xmm3, %xmm3
	vpminsw	%xmm1, %xmm3, %xmm3
	vpsraw	$15, %xmm5, %xmm4
	vpsrlw	$12, %xmm4, %xmm4
	vpaddw	%xmm7, %xmm4, %xmm4
	vpsraw	$4, %xmm4, %xmm4
	vpaddw	%xmm4, %xmm3, %xmm3
	vpackuswb	%xmm3, %xmm3, %xmm3
	vpxor	%xmm2, %xmm3, %xmm3
	vmovq	%xmm3, (%rax,%r10)
	addq	$8, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_10
.LBB0_11:
	cmpq	%rcx, %rsi
	je	.LBB0_25
.LBB0_12:
	movzbl	(%rdx,%rcx), %r9d
	movzbl	(%r8,%rcx), %r10d
	subl	%r10d, %r9d
	movzbl	(%rdi,%rcx), %r10d
	movl	%r9d, %r11d
	shrl	$15, %r11d
	andl	$15, %r11d
	addl	%r9d, %r11d
	movswl	%r11w, %r9d
	sarl	$4, %r9d
	addl	%r10d, %r9d
	testw	%r9w, %r9w
	jg	.LBB0_14
	xorl	%r9d, %r9d
.LBB0_14:
	movswl	%r9w, %r10d
	cmpl	$255, %r10d
	jl	.LBB0_16
	movl	$255, %r9d
.LBB0_16:
	movzbl	4(%rdx,%rcx), %r10d
	movzbl	4(%r8,%rcx), %r11d
	subl	%r11d, %r10d
	leal	(%r10,%r10,4), %r11d
	shrl	$15, %r10d
	andl	$15, %r10d
	addl	%r11d, %r10d
	movswl	%r10w, %r10d
	sarl	$4, %r10d
	addl	%r9d, %r10d
	testw	%r10w, %r10w
	jg	.LBB0_18
	xorl	%r10d, %r10d
.LBB0_18:
	movswl	%r10w, %r9d
	cmpl	$255, %r9d
	jl	.LBB0_20
	movl	$255, %r10d
.LBB0_20:
	movzbl	8(%rdx,%rcx), %r9d
	movzbl	8(%r8,%rcx), %r11d
	subl	%r11d, %r9d
	leal	(%r9,%r9,2), %r11d
	shrl	$15, %r9d
	andl	$15, %r9d
	addl	%r11d, %r9d
	movswl	%r9w, %r9d
	sarl	$4, %r9d
	addl	%r10d, %r9d
	testw	%r9w, %r9w
	jg	.LBB0_22
	xorl	%r9d, %r9d
.LBB0_22:
	movswl	%r9w, %r10d
	cmpl	$255, %r10d
	jl	.LBB0_24
	movl	$255, %r9d
.LBB0_24:
	addb	$-128, %r9b
	movb	%r9b, (%rax,%rcx)
	incq	%rcx
	jmp	.LBB0_11
.LBB0_25:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_pufloyd_avx2, .Lfunc_end0-ouro_pufloyd_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
