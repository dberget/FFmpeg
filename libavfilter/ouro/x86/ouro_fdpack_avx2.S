/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_fdpack_avx2
	.p2align	4
	.type	ouro_fdpack_avx2,@function
ouro_fdpack_avx2:
	testq	%rsi, %rsi
	je	.LBB0_11
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%eax, %eax
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %rax
	andq	%rsi, %rax
	xorl	%ecx, %ecx
	.p2align	4
.LBB0_4:
	vpmovzxbd	(%rdi,%rcx), %ymm0
	vpmulld	(%rdx,%rcx,4), %ymm0, %ymm0
	vpaddd	(%r8,%rcx,4), %ymm0, %ymm0
	vpsrld	$16, %ymm0, %ymm0
	vextracti128	$1, %ymm0, %xmm1
	vpackusdw	%xmm1, %xmm0, %xmm0
	vpackuswb	%xmm0, %xmm0, %xmm0
	vmovq	%xmm0, (%rdi,%rcx)
	addq	$8, %rcx
	cmpq	%rcx, %rax
	jne	.LBB0_4
.LBB0_5:
	cmpq	%rax, %rsi
	je	.LBB0_11
.LBB0_6:
	movzbl	(%rdi,%rax), %ecx
	imull	(%rdx,%rax,4), %ecx
	addl	(%r8,%rax,4), %ecx
	shrl	$16, %ecx
	testw	%cx, %cx
	jg	.LBB0_8
	xorl	%ecx, %ecx
.LBB0_8:
	movswl	%cx, %r9d
	cmpl	$255, %r9d
	jl	.LBB0_10
	movl	$255, %ecx
.LBB0_10:
	movb	%cl, (%rdi,%rax)
	incq	%rax
	jmp	.LBB0_5
.LBB0_11:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_fdpack_avx2, .Lfunc_end0-ouro_fdpack_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
