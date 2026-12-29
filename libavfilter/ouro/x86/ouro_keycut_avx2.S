/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_keycut_avx2
	.p2align	4
	.type	ouro_keycut_avx2,@function
ouro_keycut_avx2:
	testq	%rsi, %rsi
	je	.LBB0_14
	pushq	%r14
	pushq	%rbx
	movq	40(%rsp), %rax
	movq	24(%rsp), %r9
	movl	(%r9), %ecx
	vmovq	4(%r9), %xmm0
	movslq	12(%r9), %r9
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%r10d, %r10d
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710624, %r11
	vmovq	%r9, %xmm2
	vmovd	%ecx, %xmm3
	vpbroadcastd	%xmm0, %ymm1
	vpshufd	$85, %xmm0, %xmm4
	cmpq	$32, %rsi
	jae	.LBB0_6
	xorl	%r10d, %r10d
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %r10
	andq	%r11, %r10
	vpbroadcastq	%xmm2, %ymm5
	vpbroadcastd	%xmm3, %ymm6
	vpbroadcastd	%xmm4, %ymm7
	xorl	%ebx, %ebx
	vpcmpeqd	%ymm8, %ymm8, %ymm8
	.p2align	4
.LBB0_7:
	vpmovzxbd	8(%rdi,%rbx), %ymm11
	vpmovzxbd	(%rdi,%rbx), %ymm12
	vpmovzxbd	16(%rdi,%rbx), %ymm10
	vpmovzxbd	24(%rdi,%rbx), %ymm9
	vpsubd	%ymm6, %ymm9, %ymm9
	vpsubd	%ymm6, %ymm10, %ymm10
	vpsubd	%ymm6, %ymm11, %ymm11
	vpmovzxbd	8(%rdx,%rbx), %ymm13
	vpmovzxbd	(%rdx,%rbx), %ymm14
	vpsubd	%ymm1, %ymm13, %ymm13
	vpmulld	%ymm11, %ymm11, %ymm11
	vpmulld	%ymm13, %ymm13, %ymm13
	vpaddd	%ymm11, %ymm13, %ymm11
	vpmovzxbd	16(%rdx,%rbx), %ymm13
	vpsubd	%ymm6, %ymm12, %ymm12
	vpsubd	%ymm1, %ymm14, %ymm14
	vpmulld	%ymm12, %ymm12, %ymm12
	vpmulld	%ymm14, %ymm14, %ymm14
	vpaddd	%ymm12, %ymm14, %ymm12
	vpmovzxbd	24(%rdx,%rbx), %ymm14
	vpsubd	%ymm1, %ymm14, %ymm14
	vpsubd	%ymm1, %ymm13, %ymm13
	vpmulld	%ymm10, %ymm10, %ymm10
	vpmulld	%ymm13, %ymm13, %ymm13
	vpaddd	%ymm10, %ymm13, %ymm10
	vpmovzxbd	24(%r8,%rbx), %ymm13
	vpmulld	%ymm9, %ymm9, %ymm9
	vpmulld	%ymm14, %ymm14, %ymm14
	vpaddd	%ymm9, %ymm14, %ymm9
	vpsubd	%ymm7, %ymm13, %ymm13
	vpmulld	%ymm13, %ymm13, %ymm13
	vpaddd	%ymm13, %ymm9, %ymm9
	vpmovzxbd	16(%r8,%rbx), %ymm13
	vpsubd	%ymm7, %ymm13, %ymm13
	vpmulld	%ymm13, %ymm13, %ymm13
	vpaddd	%ymm13, %ymm10, %ymm10
	vpmovzxbd	(%r8,%rbx), %ymm13
	vpsubd	%ymm7, %ymm13, %ymm13
	vpmulld	%ymm13, %ymm13, %ymm13
	vpaddd	%ymm13, %ymm12, %ymm12
	vpmovzxbd	8(%r8,%rbx), %ymm13
	vpsubd	%ymm7, %ymm13, %ymm13
	vpmulld	%ymm13, %ymm13, %ymm13
	vpaddd	%ymm13, %ymm11, %ymm11
	vpmovzxdq	%xmm11, %ymm13
	vextracti128	$1, %ymm11, %xmm11
	vpmovzxdq	%xmm11, %ymm11
	vpcmpgtq	%ymm11, %ymm5, %ymm11
	vpcmpgtq	%ymm13, %ymm5, %ymm13
	vpackssdw	%ymm11, %ymm13, %ymm11
	vpmovzxdq	%xmm12, %ymm13
	vextracti128	$1, %ymm12, %xmm12
	vpmovzxdq	%xmm12, %ymm12
	vpcmpgtq	%ymm12, %ymm5, %ymm12
	vpcmpgtq	%ymm13, %ymm5, %ymm13
	vpackssdw	%ymm12, %ymm13, %ymm12
	vpermq	$216, %ymm11, %ymm11
	vpxor	%ymm8, %ymm11, %ymm11
	vpermq	$216, %ymm12, %ymm12
	vpxor	%ymm8, %ymm12, %ymm12
	vpackssdw	%ymm11, %ymm12, %ymm11
	vpmovzxdq	%xmm10, %ymm12
	vextracti128	$1, %ymm10, %xmm10
	vpmovzxdq	%xmm10, %ymm10
	vpcmpgtq	%ymm10, %ymm5, %ymm10
	vpcmpgtq	%ymm12, %ymm5, %ymm12
	vpackssdw	%ymm10, %ymm12, %ymm10
	vpmovzxdq	%xmm9, %ymm12
	vextracti128	$1, %ymm9, %xmm9
	vpmovzxdq	%xmm9, %ymm9
	vpcmpgtq	%ymm9, %ymm5, %ymm9
	vpcmpgtq	%ymm12, %ymm5, %ymm12
	vpackssdw	%ymm9, %ymm12, %ymm9
	vpermq	$216, %ymm10, %ymm10
	vpxor	%ymm8, %ymm10, %ymm10
	vpermq	$216, %ymm9, %ymm9
	vpxor	%ymm8, %ymm9, %ymm9
	vpackssdw	%ymm9, %ymm10, %ymm9
	vpermq	$216, %ymm11, %ymm10
	vpermq	$216, %ymm9, %ymm9
	vpacksswb	%ymm9, %ymm10, %ymm9
	vpermq	$216, %ymm9, %ymm9
	vmovdqu	%ymm9, (%rax,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r10
	jne	.LBB0_7
	cmpq	%r10, %rsi
	je	.LBB0_13
	testb	$24, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%r10, %rbx
	addq	$24, %r11
	movq	%r11, %r10
	andq	%rsi, %r10
	vpbroadcastq	%xmm2, %ymm2
	vpbroadcastd	%xmm3, %ymm3
	vpbroadcastd	%xmm4, %ymm4
	vpcmpeqd	%ymm5, %ymm5, %ymm5
	.p2align	4
.LBB0_11:
	vpmovzxbd	(%rdi,%rbx), %ymm6
	vpmovzxbd	(%rdx,%rbx), %ymm7
	vpsubd	%ymm3, %ymm6, %ymm6
	vpsubd	%ymm1, %ymm7, %ymm7
	vpmovzxbd	(%r8,%rbx), %ymm8
	vpsubd	%ymm4, %ymm8, %ymm8
	vpmulld	%ymm6, %ymm6, %ymm6
	vpmulld	%ymm7, %ymm7, %ymm7
	vpaddd	%ymm6, %ymm7, %ymm6
	vpmulld	%ymm8, %ymm8, %ymm7
	vpaddd	%ymm7, %ymm6, %ymm6
	vpmovzxdq	%xmm6, %ymm7
	vextracti128	$1, %ymm6, %xmm6
	vpmovzxdq	%xmm6, %ymm6
	vpcmpgtq	%ymm6, %ymm2, %ymm6
	vpcmpgtq	%ymm7, %ymm2, %ymm7
	vpackssdw	%ymm6, %ymm7, %ymm6
	vpxor	%ymm5, %ymm6, %ymm6
	vextracti128	$1, %ymm6, %xmm7
	vpackssdw	%xmm7, %xmm6, %xmm6
	vpshufd	$216, %xmm6, %xmm6
	vpacksswb	%xmm6, %xmm6, %xmm6
	vmovq	%xmm6, (%rax,%rbx)
	addq	$8, %rbx
	cmpq	%rbx, %r10
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzbl	(%rdi,%r10), %r11d
	subl	%ecx, %r11d
	imull	%r11d, %r11d
	movzbl	(%rdx,%r10), %ebx
	vmovd	%ebx, %xmm1
	vpinsrb	$1, (%r8,%r10), %xmm1, %xmm1
	vpmovzxbd	%xmm1, %xmm1
	vpsubd	%xmm0, %xmm1, %xmm1
	vpmulld	%xmm1, %xmm1, %xmm1
	vmovd	%xmm1, %ebx
	vpextrd	$1, %xmm1, %r14d
	addl	%r11d, %ebx
	addl	%ebx, %r14d
	cmpq	%r9, %r14
	setge	%r11b
	negb	%r11b
	movb	%r11b, (%rax,%r10)
	incq	%r10
.LBB0_12:
	cmpq	%r10, %rsi
	jne	.LBB0_3
.LBB0_13:
	popq	%rbx
	popq	%r14
.LBB0_14:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_keycut_avx2, .Lfunc_end0-ouro_keycut_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
