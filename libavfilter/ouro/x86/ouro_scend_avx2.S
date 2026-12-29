/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	255
	.text
	.globl	ouro_scend_avx2
	.p2align	4
	.type	ouro_scend_avx2,@function
ouro_scend_avx2:
	testq	%rsi, %rsi
	je	.LBB0_16
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%eax, %eax
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %rcx
	cmpq	$16, %rsi
	jae	.LBB0_5
	xorl	%eax, %eax
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %rax
	andq	%rcx, %rax
	xorl	%r8d, %r8d
	vpbroadcastd	.LCPI0_0(%rip), %ymm0
	vpxor	%xmm1, %xmm1, %xmm1
	.p2align	4
.LBB0_6:
	vpmovzxbd	8(%rdi,%r8), %ymm2
	vpmovzxbd	(%rdi,%r8), %ymm3
	vpmovsxwd	16(%rdx,%r8,2), %ymm4
	vpmovsxwd	(%rdx,%r8,2), %ymm5
	vpaddd	%ymm2, %ymm4, %ymm2
	vpaddd	%ymm3, %ymm5, %ymm3
	vpminsd	%ymm0, %ymm2, %ymm2
	vpminsd	%ymm0, %ymm3, %ymm3
	vpackssdw	%ymm2, %ymm3, %ymm2
	vpermq	$216, %ymm2, %ymm2
	vpmaxsw	%ymm1, %ymm2, %ymm2
	vextracti128	$1, %ymm2, %xmm3
	vpackuswb	%xmm3, %xmm2, %xmm2
	vmovdqu	%xmm2, (%rdi,%r8)
	addq	$16, %r8
	cmpq	%r8, %rax
	jne	.LBB0_6
	cmpq	%rax, %rsi
	je	.LBB0_16
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%rax, %r8
	addq	$12, %rcx
	movq	%rcx, %rax
	andq	%rsi, %rax
	vpbroadcastd	.LCPI0_0(%rip), %xmm0
	vpxor	%xmm1, %xmm1, %xmm1
	.p2align	4
.LBB0_10:
	vpmovzxbd	(%rdi,%r8), %xmm2
	vpmovsxwd	(%rdx,%r8,2), %xmm3
	vpaddd	%xmm2, %xmm3, %xmm2
	vpminsd	%xmm0, %xmm2, %xmm2
	vpackssdw	%xmm2, %xmm2, %xmm2
	vpmaxsw	%xmm1, %xmm2, %xmm2
	vpackuswb	%xmm2, %xmm2, %xmm2
	vmovd	%xmm2, (%rdi,%r8)
	addq	$4, %r8
	cmpq	%r8, %rax
	jne	.LBB0_10
	cmpq	%rax, %rsi
	jne	.LBB0_12
.LBB0_16:
	vzeroupper
	retq
.LBB0_12:
	movl	$255, %ecx
	jmp	.LBB0_13
	.p2align	4
.LBB0_15:
	movb	%r8b, (%rdi,%rax)
	incq	%rax
	cmpq	%rax, %rsi
	je	.LBB0_16
.LBB0_13:
	movzbl	(%rdi,%rax), %r9d
	movswl	(%rdx,%rax,2), %r8d
	addl	%r9d, %r8d
	cmpl	$255, %r8d
	cmovgel	%ecx, %r8d
	testw	%r8w, %r8w
	jg	.LBB0_15
	xorl	%r8d, %r8d
	jmp	.LBB0_15
.Lfunc_end0:
	.size	ouro_scend_avx2, .Lfunc_end0-ouro_scend_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
