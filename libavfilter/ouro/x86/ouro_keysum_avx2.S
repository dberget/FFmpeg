/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_keysum_avx2
	.p2align	4
	.type	ouro_keysum_avx2,@function
ouro_keysum_avx2:
	testq	%rsi, %rsi
	je	.LBB0_8
	pushq	%rbp
	pushq	%r14
	pushq	%rbx
	movq	48(%rsp), %rax
	movq	32(%rsp), %r10
	movl	(%r10), %ecx
	movl	4(%r10), %r9d
	movl	8(%r10), %r10d
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%r11d, %r11d
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710648, %r11
	andq	%rsi, %r11
	vmovd	%ecx, %xmm0
	vpbroadcastd	%xmm0, %ymm0
	vmovd	%r9d, %xmm1
	vpbroadcastd	%xmm1, %ymm1
	vmovd	%r10d, %xmm2
	vpbroadcastd	%xmm2, %ymm2
	xorl	%ebx, %ebx
	.p2align	4
.LBB0_5:
	vpmovzxbd	(%rdi,%rbx), %ymm3
	vpsubd	%ymm0, %ymm3, %ymm3
	vpmovzxbd	(%rdx,%rbx), %ymm4
	vpsubd	%ymm1, %ymm4, %ymm4
	vpmovzxbd	(%r8,%rbx), %ymm5
	vpsubd	%ymm2, %ymm5, %ymm5
	vpmulld	%ymm3, %ymm3, %ymm3
	vpmulld	%ymm4, %ymm4, %ymm4
	vpaddd	%ymm3, %ymm4, %ymm3
	vpmulld	%ymm5, %ymm5, %ymm4
	vpaddd	%ymm4, %ymm3, %ymm3
	vmovdqu	%ymm3, (%rax,%rbx,4)
	addq	$8, %rbx
	cmpq	%rbx, %r11
	jne	.LBB0_5
	jmp	.LBB0_6
.LBB0_3:
	movzbl	(%rdi,%r11), %ebx
	subl	%ecx, %ebx
	movzbl	(%rdx,%r11), %ebp
	subl	%r9d, %ebp
	movzbl	(%r8,%r11), %r14d
	subl	%r10d, %r14d
	imull	%ebx, %ebx
	imull	%ebp, %ebp
	addl	%ebx, %ebp
	imull	%r14d, %r14d
	addl	%ebp, %r14d
	movl	%r14d, (%rax,%r11,4)
	incq	%r11
.LBB0_6:
	cmpq	%r11, %rsi
	jne	.LBB0_3
	popq	%rbx
	popq	%r14
	popq	%rbp
.LBB0_8:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_keysum_avx2, .Lfunc_end0-ouro_keysum_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
