/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_bilreal16_avx2
	.p2align	4
	.type	ouro_bilreal16_avx2,@function
ouro_bilreal16_avx2:
	testq	%rsi, %rsi
	je	.LBB0_13
	cmpq	$4, %rsi
	jae	.LBB0_4
	xorl	%eax, %eax
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710624, %rcx
	cmpq	$32, %rsi
	jae	.LBB0_6
	xorl	%eax, %eax
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %rax
	andq	%rcx, %rax
	leaq	(%rsi,%rsi), %r9
	movabsq	$562949953421248, %r8
	andq	%r9, %r8
	xorl	%r9d, %r9d
	.p2align	4
.LBB0_7:
	vpmovzxwd	(%rdi,%r9), %ymm0
	vpmovzxwd	16(%rdi,%r9), %ymm1
	vpmovzxwd	32(%rdi,%r9), %ymm2
	vpmovzxwd	48(%rdi,%r9), %ymm3
	vcvtdq2ps	%ymm0, %ymm0
	vcvtdq2ps	%ymm1, %ymm1
	vcvtdq2ps	%ymm2, %ymm2
	vcvtdq2ps	%ymm3, %ymm3
	vmovups	%ymm0, (%rdx,%r9,2)
	vmovups	%ymm1, 32(%rdx,%r9,2)
	vmovups	%ymm2, 64(%rdx,%r9,2)
	vmovups	%ymm3, 96(%rdx,%r9,2)
	addq	$64, %r9
	cmpq	%r9, %r8
	jne	.LBB0_7
	cmpq	%rax, %rsi
	je	.LBB0_13
	testb	$28, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%rax, %r8
	addq	$28, %rcx
	movq	%rcx, %rax
	andq	%rsi, %rax
	.p2align	4
.LBB0_11:
	vpmovzxwd	(%rdi,%r8,2), %xmm0
	vcvtdq2ps	%xmm0, %xmm0
	vmovups	%xmm0, (%rdx,%r8,4)
	addq	$4, %r8
	cmpq	%r8, %rax
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzwl	(%rdi,%rax,2), %ecx
	vcvtsi2ss	%ecx, %xmm15, %xmm0
	vmovss	%xmm0, (%rdx,%rax,4)
	incq	%rax
.LBB0_12:
	cmpq	%rax, %rsi
	jne	.LBB0_3
.LBB0_13:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_bilreal16_avx2, .Lfunc_end0-ouro_bilreal16_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
