/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.zero	32,128
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_1:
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
.LCPI0_2:
	.byte	128
	.text
	.globl	ouro_pubayer_avx2
	.p2align	4
	.type	ouro_pubayer_avx2,@function
ouro_pubayer_avx2:
	testq	%rsi, %rsi
	je	.LBB0_15
	xorl	%eax, %eax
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
	vpbroadcastb	.LCPI0_2(%rip), %ymm0
	.p2align	4
.LBB0_6:
	vpmovzxbw	(%rdi,%r10), %ymm1
	vpmovzxbw	16(%rdi,%r10), %ymm2
	vpmovsxbw	(%rdx,%r10), %ymm3
	vpmovsxbw	16(%rdx,%r10), %ymm4
	vpaddw	%ymm1, %ymm3, %ymm1
	vpaddw	%ymm2, %ymm4, %ymm2
	vpackuswb	%ymm2, %ymm1, %ymm1
	vpermq	$216, %ymm1, %ymm1
	vpxor	%ymm0, %ymm1, %ymm1
	vmovdqu	%ymm1, (%r8,%r10)
	addq	$32, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_6
	cmpq	%rcx, %rsi
	je	.LBB0_15
	testb	$24, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%rcx, %r10
	addq	$24, %r9
	movq	%r9, %rcx
	andq	%rsi, %rcx
	vmovdqa	.LCPI0_1(%rip), %xmm0
	.p2align	4
.LBB0_10:
	vpmovzxbw	(%rdi,%r10), %xmm1
	vpmovsxbw	(%rdx,%r10), %xmm2
	vpaddw	%xmm1, %xmm2, %xmm1
	vpackuswb	%xmm1, %xmm1, %xmm1
	vpxor	%xmm0, %xmm1, %xmm1
	vmovq	%xmm1, (%r8,%r10)
	addq	$8, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_10
.LBB0_11:
	cmpq	%rcx, %rsi
	je	.LBB0_15
.LBB0_12:
	movzbl	(%rdi,%rcx), %r10d
	movsbl	(%rdx,%rcx), %r9d
	addl	%r10d, %r9d
	testw	%r9w, %r9w
	cmovlel	%eax, %r9d
	movswl	%r9w, %r10d
	cmpl	$255, %r10d
	jl	.LBB0_14
	movl	$255, %r9d
.LBB0_14:
	addb	$-128, %r9b
	movb	%r9b, (%r8,%rcx)
	incq	%rcx
	jmp	.LBB0_11
.LBB0_15:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_pubayer_avx2, .Lfunc_end0-ouro_pubayer_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
