/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_deflate_avx2
	.p2align	4
	.type	ouro_deflate_avx2,@function
ouro_deflate_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	152(%rsp), %rax
	movl	(%rax), %eax
	xorl	%ecx, %ecx
	testl	%eax, %eax
	cmovgl	%eax, %ecx
	cmpl	$255, %ecx
	movl	$255, %r10d
	cmovll	%ecx, %r10d
	testq	%rsi, %rsi
	je	.LBB0_13
	movq	168(%rsp), %rbp
	movq	136(%rsp), %r12
	movq	120(%rsp), %r14
	movq	104(%rsp), %r15
	movq	88(%rsp), %rbx
	movq	72(%rsp), %rcx
	movq	56(%rsp), %rax
	cmpq	$8, %rsi
	movl	%r10d, -44(%rsp)
	jae	.LBB0_3
	xorl	%r13d, %r13d
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710624, %r11
	cmpq	$32, %rsi
	jae	.LBB0_5
	xorl	%r13d, %r13d
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %r13
	andq	%r11, %r13
	vmovd	%r10d, %xmm0
	vpbroadcastw	%xmm0, %ymm0
	xorl	%r9d, %r9d
	vpxor	%xmm1, %xmm1, %xmm1
	.p2align	4
.LBB0_6:
	vmovdqu	(%rdi,%r9), %ymm2
	vpmovzxbw	16(%rdx,%r9), %ymm3
	vpmovzxbw	(%rdx,%r9), %ymm4
	vpmovzxbw	16(%r8,%r9), %ymm5
	vpmovzxbw	(%r8,%r9), %ymm6
	vpaddw	%ymm3, %ymm5, %ymm3
	vpaddw	%ymm4, %ymm6, %ymm4
	vpmovzxbw	(%rax,%r9), %ymm5
	vpmovzxbw	16(%rax,%r9), %ymm6
	vpmovzxbw	16(%rcx,%r9), %ymm7
	vpaddw	%ymm7, %ymm6, %ymm6
	vpaddw	%ymm6, %ymm3, %ymm3
	vpmovzxbw	(%rcx,%r9), %ymm6
	vpaddw	%ymm6, %ymm5, %ymm5
	vpaddw	%ymm5, %ymm4, %ymm4
	vpmovzxbw	(%rbx,%r9), %ymm5
	vpmovzxbw	16(%rbx,%r9), %ymm6
	vpmovzxbw	16(%r15,%r9), %ymm7
	vpaddw	%ymm7, %ymm6, %ymm6
	vpmovzxbw	(%r15,%r9), %ymm7
	vpaddw	%ymm7, %ymm5, %ymm5
	vpmovzxbw	(%r14,%r9), %ymm7
	vpaddw	%ymm7, %ymm5, %ymm5
	vpaddw	%ymm5, %ymm4, %ymm4
	vpmovzxbw	16(%r14,%r9), %ymm5
	vpaddw	%ymm5, %ymm6, %ymm5
	vpaddw	%ymm5, %ymm3, %ymm3
	vpmovzxbw	16(%r12,%r9), %ymm5
	vpmovzxbw	(%r12,%r9), %ymm6
	vpaddw	%ymm5, %ymm3, %ymm3
	vpaddw	%ymm6, %ymm4, %ymm4
	vpsrlw	$3, %ymm3, %ymm3
	vpsrlw	$3, %ymm4, %ymm4
	vpackuswb	%ymm3, %ymm4, %ymm3
	vpermq	$216, %ymm3, %ymm3
	vpmovzxbw	16(%rdi,%r9), %ymm4
	vpminub	%ymm2, %ymm3, %ymm3
	vpmovzxbw	%xmm2, %ymm2
	vpsubw	%ymm0, %ymm2, %ymm2
	vpsubw	%ymm0, %ymm4, %ymm4
	vpmaxsw	%ymm1, %ymm4, %ymm4
	vpmaxsw	%ymm1, %ymm2, %ymm2
	vpackuswb	%ymm4, %ymm2, %ymm2
	vpermq	$216, %ymm2, %ymm2
	vpmaxub	%ymm2, %ymm3, %ymm2
	vmovdqu	%ymm2, (%rbp,%r9)
	addq	$32, %r9
	cmpq	%r9, %r13
	jne	.LBB0_6
	cmpq	%r13, %rsi
	je	.LBB0_13
	testb	$24, %sil
	je	.LBB0_12
.LBB0_9:
	addq	$24, %r11
	movq	%rsi, -24(%rsp)
	andq	%rsi, %r11
	vmovd	-44(%rsp), %xmm0
	vpbroadcastw	%xmm0, %xmm0
	vpxor	%xmm1, %xmm1, %xmm1
	movq	%rdi, -32(%rsp)
	movq	%rdx, -16(%rsp)
	movq	%r8, -8(%rsp)
	movq	%r11, %rsi
	movq	%r15, %r11
	movq	%rax, %r15
	movq	%r14, %r10
	movq	%rcx, %r14
	movq	%r12, %r9
	movq	%rsi, -40(%rsp)
	movq	%rsi, %r12
	.p2align	4
.LBB0_10:
	vpmovzxbw	(%rdx,%r13), %xmm2
	vpmovzxbw	(%r8,%r13), %xmm3
	vpaddw	%xmm2, %xmm3, %xmm2
	vpmovzxbw	(%r15,%r13), %xmm3
	vpmovzxbw	(%r14,%r13), %xmm4
	vmovq	(%rdi,%r13), %xmm5
	vpaddw	%xmm4, %xmm3, %xmm3
	vpmovzxbw	(%rbx,%r13), %xmm4
	vpaddw	%xmm3, %xmm2, %xmm2
	vpmovzxbw	(%r11,%r13), %xmm3
	vpaddw	%xmm3, %xmm4, %xmm3
	vpmovzxbw	(%r10,%r13), %xmm4
	vpaddw	%xmm4, %xmm3, %xmm3
	vpaddw	%xmm3, %xmm2, %xmm2
	vpmovzxbw	(%r9,%r13), %xmm3
	vpaddw	%xmm3, %xmm2, %xmm2
	vpsrlw	$3, %xmm2, %xmm2
	vpackuswb	%xmm2, %xmm2, %xmm2
	vpminub	%xmm5, %xmm2, %xmm2
	vpmovzxbw	%xmm5, %xmm3
	vpsubw	%xmm0, %xmm3, %xmm3
	vpmaxsw	%xmm1, %xmm3, %xmm3
	vpackuswb	%xmm3, %xmm3, %xmm3
	vpmaxub	%xmm3, %xmm2, %xmm2
	vmovq	%xmm2, (%rbp,%r13)
	addq	$-8, %r12
	addq	$8, %rbp
	addq	$8, %r9
	addq	$8, %r10
	addq	$8, %r11
	addq	$8, %rbx
	addq	$8, %r14
	addq	$8, %r15
	addq	$8, %r8
	addq	$8, %rdx
	addq	$8, %rdi
	cmpq	%r12, %r13
	jne	.LBB0_10
	movq	-40(%rsp), %rdx
	movq	%rdx, %r13
	movq	-24(%rsp), %rsi
	cmpq	%rdx, %rsi
	movq	-8(%rsp), %r8
	movq	-16(%rsp), %rdx
	movq	-32(%rsp), %rdi
	movq	168(%rsp), %rbp
	movq	136(%rsp), %r12
	movq	120(%rsp), %r14
	movq	104(%rsp), %r15
	movq	88(%rsp), %rbx
	je	.LBB0_13
	.p2align	4
.LBB0_12:
	movzbl	(%rdx,%r13), %r9d
	movzbl	(%r8,%r13), %r11d
	addl	%r9d, %r11d
	movzbl	(%rax,%r13), %r10d
	movzbl	(%rcx,%r13), %r9d
	addl	%r10d, %r9d
	addl	%r11d, %r9d
	movzbl	(%rbx,%r13), %r10d
	movzbl	(%r15,%r13), %r11d
	addl	%r10d, %r11d
	movzbl	(%r14,%r13), %r10d
	addl	%r11d, %r10d
	addl	%r9d, %r10d
	movzbl	(%r12,%r13), %r11d
	addl	%r10d, %r11d
	movzbl	(%rdi,%r13), %r9d
	movzwl	%r11w, %r10d
	xorl	%r11d, %r11d
	shrl	$3, %r10d
	cmpb	%r9b, %r10b
	cmovaew	%r9w, %r10w
	subl	-44(%rsp), %r9d
	testw	%r9w, %r9w
	cmovlel	%r11d, %r9d
	cmpb	%r9b, %r10b
	cmovbel	%r9d, %r10d
	movb	%r10b, (%rbp,%r13)
	decq	%rsi
	incq	%rbp
	incq	%r12
	incq	%r14
	incq	%r15
	incq	%rbx
	incq	%rcx
	incq	%rax
	incq	%r8
	incq	%rdx
	incq	%rdi
	cmpq	%rsi, %r13
	jne	.LBB0_12
.LBB0_13:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_deflate_avx2, .Lfunc_end0-ouro_deflate_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
