/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	1785
.LCPI0_1:
	.long	8002
.LCPI0_2:
	.long	13193
	.text
	.globl	ouro_vmaf_along_avx2
	.p2align	4
	.type	ouro_vmaf_along_avx2,@function
ouro_vmaf_along_avx2:
	cmpq	$5, %rsi
	jb	.LBB0_8
	movzwl	(%rdi), %ecx
	addq	$-4, %rsi
	cmpq	$16, %rsi
	jae	.LBB0_3
	xorl	%eax, %eax
	jmp	.LBB0_7
.LBB0_3:
	movq	%rsi, %rax
	andq	$-16, %rax
	vmovd	%ecx, %xmm0
	vpslldq	$14, %xmm0, %xmm0
	vinserti128	$1, %xmm0, %ymm0, %ymm0
	xorl	%ecx, %ecx
	vpbroadcastd	.LCPI0_0(%rip), %ymm1
	vpbroadcastd	.LCPI0_1(%rip), %ymm2
	vpbroadcastd	.LCPI0_2(%rip), %ymm3
	.p2align	4
.LBB0_4:
	vpmovzxwd	8(%rdi,%rcx,2), %ymm4
	vpmovzxwd	24(%rdi,%rcx,2), %ymm5
	vmovdqa	%ymm0, %ymm6
	vmovdqu	2(%rdi,%rcx,2), %ymm0
	vperm2i128	$33, %ymm0, %ymm6, %ymm6
	vpalignr	$14, %ymm6, %ymm0, %ymm6
	vpmovzxwd	%xmm6, %ymm7
	vpaddd	%ymm7, %ymm4, %ymm4
	vextracti128	$1, %ymm6, %xmm6
	vpmovzxwd	%xmm6, %ymm6
	vpaddd	%ymm6, %ymm5, %ymm5
	vpmulld	%ymm1, %ymm4, %ymm4
	vpmovzxwd	2(%rdi,%rcx,2), %ymm6
	vpmovzxwd	18(%rdi,%rcx,2), %ymm7
	vpmovzxwd	6(%rdi,%rcx,2), %ymm8
	vpmulld	%ymm1, %ymm5, %ymm5
	vpaddd	%ymm6, %ymm8, %ymm6
	vpmovzxwd	22(%rdi,%rcx,2), %ymm8
	vpaddd	%ymm7, %ymm8, %ymm7
	vpmulld	%ymm2, %ymm6, %ymm6
	vpmovzxwd	4(%rdi,%rcx,2), %ymm8
	vpmulld	%ymm2, %ymm7, %ymm7
	vpmovzxwd	20(%rdi,%rcx,2), %ymm9
	vpmulld	%ymm3, %ymm9, %ymm9
	vpaddd	%ymm7, %ymm9, %ymm7
	vpaddd	%ymm5, %ymm7, %ymm5
	vpmulld	%ymm3, %ymm8, %ymm7
	vpaddd	%ymm7, %ymm6, %ymm6
	vpaddd	%ymm4, %ymm6, %ymm4
	vpsrld	$15, %ymm5, %ymm5
	vpsrld	$15, %ymm4, %ymm4
	vpackusdw	%ymm5, %ymm4, %ymm4
	vpermq	$216, %ymm4, %ymm4
	vmovdqu	%ymm4, (%rdx,%rcx,2)
	addq	$16, %rcx
	cmpq	%rcx, %rax
	jne	.LBB0_4
	cmpq	%rax, %rsi
	je	.LBB0_8
	vextracti128	$1, %ymm0, %xmm0
	vpextrw	$7, %xmm0, %ecx
	.p2align	4
.LBB0_7:
	movzwl	%cx, %ecx
	movzwl	8(%rdi,%rax,2), %r8d
	addl	%ecx, %r8d
	imull	$1785, %r8d, %r8d
	movzwl	2(%rdi,%rax,2), %ecx
	movzwl	6(%rdi,%rax,2), %r9d
	addl	%ecx, %r9d
	imull	$8002, %r9d, %r9d
	addl	%r8d, %r9d
	movzwl	4(%rdi,%rax,2), %r8d
	imull	$13193, %r8d, %r8d
	addl	%r9d, %r8d
	shrl	$15, %r8d
	movw	%r8w, (%rdx,%rax,2)
	incq	%rax
	cmpq	%rax, %rsi
	jne	.LBB0_7
.LBB0_8:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_vmaf_along_avx2, .Lfunc_end0-ouro_vmaf_along_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
