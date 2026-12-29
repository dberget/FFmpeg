/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_mesad_avx2
	.p2align	4
	.type	ouro_mesad_avx2,@function
ouro_mesad_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movslq	(%r8), %rcx
	xorl	%r9d, %r9d
	testq	%rcx, %rcx
	jle	.LBB0_41
	movslq	4(%r8), %rsi
	testq	%rsi, %rsi
	jle	.LBB0_41
	movslq	8(%r8), %r8
	cmpl	$3, %esi
	ja	.LBB0_8
	xorl	%r9d, %r9d
	movl	$2, %r10d
	jmp	.LBB0_4
	.p2align	4
.LBB0_7:
	addl	%r11d, %r9d
	addq	%r8, %r10
	decq	%rcx
	je	.LBB0_41
.LBB0_4:
	movzbl	-2(%rdi,%r10), %r11d
	movzbl	-2(%rdx,%r10), %ebx
	cmpb	%bl, %r11b
	movl	%ebx, %ebp
	cmoval	%r11d, %ebp
	cmovbl	%r11d, %ebx
	movzbl	%bpl, %r11d
	movzbl	%bl, %ebx
	subl	%ebx, %r11d
	cmpl	$1, %esi
	je	.LBB0_7
	movzbl	-1(%rdi,%r10), %ebx
	movzbl	-1(%rdx,%r10), %ebp
	cmpb	%bpl, %bl
	movl	%ebp, %r14d
	cmoval	%ebx, %r14d
	movzbl	%r14b, %r14d
	cmovbl	%ebx, %ebp
	movzbl	%bpl, %ebx
	subl	%ebx, %r11d
	addl	%r14d, %r11d
	cmpl	$2, %esi
	je	.LBB0_7
	movzbl	(%rdi,%r10), %ebx
	movzbl	(%rdx,%r10), %ebp
	cmpb	%bpl, %bl
	movl	%ebp, %r14d
	cmoval	%ebx, %r14d
	cmovbl	%ebx, %ebp
	movzbl	%r14b, %ebx
	movzbl	%bpl, %ebp
	subl	%ebp, %r11d
	addl	%ebx, %r11d
	jmp	.LBB0_7
.LBB0_8:
	movl	%esi, %r10d
	andl	$2147483644, %r10d
	cmpl	$32, %esi
	jae	.LBB0_9
	cmpq	%rsi, %r10
	jne	.LBB0_16
	andl	$28, %esi
	xorl	%r9d, %r9d
	movl	$24, %r10d
	jmp	.LBB0_28
	.p2align	4
.LBB0_35:
	vpshufd	$238, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vpshufd	$85, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vmovd	%xmm0, %r11d
	addl	%r11d, %r9d
	addq	%r8, %r10
	decq	%rcx
	je	.LBB0_41
.LBB0_28:
	vmovd	-24(%rdi,%r10), %xmm0
	vmovd	-24(%rdx,%r10), %xmm1
	vpmaxub	%xmm1, %xmm0, %xmm2
	vpmovzxbd	%xmm2, %xmm2
	vpminub	%xmm1, %xmm0, %xmm0
	vpmovzxbd	%xmm0, %xmm0
	vpsubd	%xmm0, %xmm2, %xmm0
	cmpl	$4, %esi
	je	.LBB0_35
	vmovd	-20(%rdi,%r10), %xmm1
	vmovd	-20(%rdx,%r10), %xmm2
	vpmaxub	%xmm2, %xmm1, %xmm3
	vpmovzxbd	%xmm3, %xmm3
	vpminub	%xmm2, %xmm1, %xmm1
	vpmovzxbd	%xmm1, %xmm1
	vpsubd	%xmm1, %xmm0, %xmm0
	vpaddd	%xmm3, %xmm0, %xmm0
	cmpl	$8, %esi
	je	.LBB0_35
	vmovd	-16(%rdi,%r10), %xmm1
	vmovd	-16(%rdx,%r10), %xmm2
	vpmaxub	%xmm2, %xmm1, %xmm3
	vpmovzxbd	%xmm3, %xmm3
	vpminub	%xmm2, %xmm1, %xmm1
	vpmovzxbd	%xmm1, %xmm1
	vpsubd	%xmm1, %xmm0, %xmm0
	vpaddd	%xmm3, %xmm0, %xmm0
	cmpl	$12, %esi
	je	.LBB0_35
	vmovd	-12(%rdi,%r10), %xmm1
	vmovd	-12(%rdx,%r10), %xmm2
	vpmaxub	%xmm2, %xmm1, %xmm3
	vpmovzxbd	%xmm3, %xmm3
	vpminub	%xmm2, %xmm1, %xmm1
	vpmovzxbd	%xmm1, %xmm1
	vpsubd	%xmm1, %xmm0, %xmm0
	vpaddd	%xmm3, %xmm0, %xmm0
	cmpl	$16, %esi
	je	.LBB0_35
	vmovd	-8(%rdi,%r10), %xmm1
	vmovd	-8(%rdx,%r10), %xmm2
	vpmaxub	%xmm2, %xmm1, %xmm3
	vpmovzxbd	%xmm3, %xmm3
	vpminub	%xmm2, %xmm1, %xmm1
	vpmovzxbd	%xmm1, %xmm1
	vpsubd	%xmm1, %xmm0, %xmm0
	vpaddd	%xmm3, %xmm0, %xmm0
	cmpl	$20, %esi
	je	.LBB0_35
	vmovd	-4(%rdi,%r10), %xmm1
	vmovd	-4(%rdx,%r10), %xmm2
	vpmaxub	%xmm2, %xmm1, %xmm3
	vpmovzxbd	%xmm3, %xmm3
	vpminub	%xmm2, %xmm1, %xmm1
	vpmovzxbd	%xmm1, %xmm1
	vpsubd	%xmm1, %xmm0, %xmm0
	vpaddd	%xmm3, %xmm0, %xmm0
	cmpl	$24, %esi
	je	.LBB0_35
	vmovd	(%rdi,%r10), %xmm1
	vmovd	(%rdx,%r10), %xmm2
	vpmaxub	%xmm2, %xmm1, %xmm3
	vpmovzxbd	%xmm3, %xmm3
	vpminub	%xmm2, %xmm1, %xmm1
	vpmovzxbd	%xmm1, %xmm1
	vpsubd	%xmm1, %xmm0, %xmm0
	vpaddd	%xmm3, %xmm0, %xmm0
	jmp	.LBB0_35
.LBB0_9:
	movl	%esi, %r11d
	andl	$2147483616, %r11d
	leaq	24(%rdx), %rbx
	leaq	24(%rdi), %r14
	xorl	%r9d, %r9d
	xorl	%r15d, %r15d
	movq	%r8, -8(%rsp)
	jmp	.LBB0_10
	.p2align	4
.LBB0_40:
	addl	%ebp, %r9d
	incq	%r15
	movq	-8(%rsp), %r8
	addq	%r8, %rbx
	addq	%r8, %r14
	addq	%r8, %rdx
	addq	%r8, %rdi
	cmpq	%rcx, %r15
	je	.LBB0_41
.LBB0_10:
	vpxor	%xmm0, %xmm0, %xmm0
	xorl	%r12d, %r12d
	vpxor	%xmm1, %xmm1, %xmm1
	vpxor	%xmm2, %xmm2, %xmm2
	vpxor	%xmm3, %xmm3, %xmm3
	.p2align	4
.LBB0_11:
	vmovq	-24(%r14,%r12), %xmm4
	vmovq	-16(%r14,%r12), %xmm5
	vmovq	-8(%r14,%r12), %xmm6
	vmovq	(%r14,%r12), %xmm7
	vmovq	-24(%rbx,%r12), %xmm8
	vmovq	-16(%rbx,%r12), %xmm9
	vmovq	-8(%rbx,%r12), %xmm10
	vmovq	(%rbx,%r12), %xmm11
	vpmaxub	%xmm4, %xmm8, %xmm12
	vpmaxub	%xmm5, %xmm9, %xmm13
	vpmaxub	%xmm6, %xmm10, %xmm14
	vpmaxub	%xmm7, %xmm11, %xmm15
	vpmovzxbd	%xmm12, %ymm12
	vpmovzxbd	%xmm13, %ymm13
	vpmovzxbd	%xmm14, %ymm14
	vpmovzxbd	%xmm15, %ymm15
	vpminub	%xmm4, %xmm8, %xmm4
	vpminub	%xmm5, %xmm9, %xmm5
	vpminub	%xmm6, %xmm10, %xmm6
	vpminub	%xmm7, %xmm11, %xmm7
	vpmovzxbd	%xmm4, %ymm4
	vpsubd	%ymm4, %ymm0, %ymm0
	vpaddd	%ymm0, %ymm12, %ymm0
	vpmovzxbd	%xmm5, %ymm4
	vpsubd	%ymm4, %ymm1, %ymm1
	vpaddd	%ymm1, %ymm13, %ymm1
	vpmovzxbd	%xmm6, %ymm4
	vpsubd	%ymm4, %ymm2, %ymm2
	vpaddd	%ymm2, %ymm14, %ymm2
	vpmovzxbd	%xmm7, %ymm4
	vpsubd	%ymm4, %ymm3, %ymm3
	vpaddd	%ymm3, %ymm15, %ymm3
	addq	$32, %r12
	cmpq	%r12, %r11
	jne	.LBB0_11
	vpaddd	%ymm0, %ymm1, %ymm0
	vpaddd	%ymm0, %ymm2, %ymm0
	vpaddd	%ymm0, %ymm3, %ymm0
	vextracti128	$1, %ymm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vpshufd	$238, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vpshufd	$85, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vmovd	%xmm0, %ebp
	cmpq	%rsi, %r11
	je	.LBB0_40
	testb	$28, %sil
	je	.LBB0_14
	vmovd	%ebp, %xmm0
	movq	%r11, %r12
	.p2align	4
.LBB0_37:
	vmovd	(%rdi,%r12), %xmm1
	vmovd	(%rdx,%r12), %xmm2
	vpmaxub	%xmm2, %xmm1, %xmm3
	vpmovzxbd	%xmm3, %xmm3
	vpminub	%xmm2, %xmm1, %xmm1
	vpmovzxbd	%xmm1, %xmm1
	vpsubd	%xmm1, %xmm0, %xmm0
	vpaddd	%xmm3, %xmm0, %xmm0
	addq	$4, %r12
	cmpq	%r12, %r10
	jne	.LBB0_37
	vpshufd	$238, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vpshufd	$85, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vmovd	%xmm0, %ebp
	movq	%r10, %r12
	cmpq	%rsi, %r10
	jne	.LBB0_39
	jmp	.LBB0_40
.LBB0_14:
	movq	%r11, %r12
	.p2align	4
.LBB0_39:
	movzbl	(%rdi,%r12), %eax
	movzbl	(%rdx,%r12), %r8d
	cmpb	%r8b, %al
	movl	%r8d, %r13d
	cmoval	%eax, %r13d
	movzbl	%r13b, %r13d
	cmovbl	%eax, %r8d
	movzbl	%r8b, %eax
	subl	%eax, %ebp
	addl	%r13d, %ebp
	incq	%r12
	cmpq	%r12, %rsi
	jne	.LBB0_39
	jmp	.LBB0_40
.LBB0_16:
	movl	%esi, %eax
	andl	$28, %eax
	xorl	%r9d, %r9d
	movq	%rdi, %rbx
	movq	%rdx, %r14
	xorl	%r15d, %r15d
	movl	%eax, -12(%rsp)
	.p2align	4
.LBB0_17:
	movslq	%r15d, %r12
	imulq	%r8, %r12
	vmovd	(%rdi,%r12), %xmm0
	vmovd	(%rdx,%r12), %xmm1
	vpmaxub	%xmm1, %xmm0, %xmm2
	vpmovzxbd	%xmm2, %xmm2
	vpminub	%xmm1, %xmm0, %xmm0
	vpmovzxbd	%xmm0, %xmm0
	vpsubd	%xmm0, %xmm2, %xmm0
	cmpl	$4, %eax
	je	.LBB0_24
	vmovd	4(%rdi,%r12), %xmm1
	vmovd	4(%rdx,%r12), %xmm2
	vpmaxub	%xmm2, %xmm1, %xmm3
	vpmovzxbd	%xmm3, %xmm3
	vpminub	%xmm2, %xmm1, %xmm1
	vpmovzxbd	%xmm1, %xmm1
	vpsubd	%xmm1, %xmm0, %xmm0
	vpaddd	%xmm3, %xmm0, %xmm0
	cmpl	$8, %eax
	je	.LBB0_24
	vmovd	8(%rdi,%r12), %xmm1
	vmovd	8(%rdx,%r12), %xmm2
	vpmaxub	%xmm2, %xmm1, %xmm3
	vpmovzxbd	%xmm3, %xmm3
	vpminub	%xmm2, %xmm1, %xmm1
	vpmovzxbd	%xmm1, %xmm1
	vpsubd	%xmm1, %xmm0, %xmm0
	vpaddd	%xmm3, %xmm0, %xmm0
	cmpl	$12, %eax
	je	.LBB0_24
	vmovd	12(%rdi,%r12), %xmm1
	vmovd	12(%rdx,%r12), %xmm2
	vpmaxub	%xmm2, %xmm1, %xmm3
	vpmovzxbd	%xmm3, %xmm3
	vpminub	%xmm2, %xmm1, %xmm1
	vpmovzxbd	%xmm1, %xmm1
	vpsubd	%xmm1, %xmm0, %xmm0
	vpaddd	%xmm3, %xmm0, %xmm0
	cmpl	$16, %eax
	je	.LBB0_24
	vmovd	16(%rdi,%r12), %xmm1
	vmovd	16(%rdx,%r12), %xmm2
	vpmaxub	%xmm2, %xmm1, %xmm3
	vpmovzxbd	%xmm3, %xmm3
	vpminub	%xmm2, %xmm1, %xmm1
	vpmovzxbd	%xmm1, %xmm1
	vpsubd	%xmm1, %xmm0, %xmm0
	vpaddd	%xmm3, %xmm0, %xmm0
	cmpl	$20, %eax
	je	.LBB0_24
	vmovd	20(%rdi,%r12), %xmm1
	vmovd	20(%rdx,%r12), %xmm2
	vpmaxub	%xmm2, %xmm1, %xmm3
	vpmovzxbd	%xmm3, %xmm3
	vpminub	%xmm2, %xmm1, %xmm1
	vpmovzxbd	%xmm1, %xmm1
	vpsubd	%xmm1, %xmm0, %xmm0
	vpaddd	%xmm3, %xmm0, %xmm0
	cmpl	$24, %eax
	je	.LBB0_24
	vmovd	24(%rdi,%r12), %xmm1
	vmovd	24(%rdx,%r12), %xmm2
	vpmaxub	%xmm2, %xmm1, %xmm3
	vpmovzxbd	%xmm3, %xmm3
	vpminub	%xmm2, %xmm1, %xmm1
	vpmovzxbd	%xmm1, %xmm1
	vpsubd	%xmm1, %xmm0, %xmm0
	vpaddd	%xmm3, %xmm0, %xmm0
	.p2align	4
.LBB0_24:
	vpshufd	$238, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vpshufd	$85, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vmovd	%xmm0, %ebp
	movq	%r10, %r12
	.p2align	4
.LBB0_25:
	movzbl	(%rbx,%r12), %r13d
	movzbl	(%r14,%r12), %r11d
	cmpb	%r11b, %r13b
	movl	%r11d, %eax
	cmoval	%r13d, %eax
	movzbl	%al, %eax
	cmovbl	%r13d, %r11d
	movzbl	%r11b, %r11d
	subl	%r11d, %ebp
	addl	%eax, %ebp
	incq	%r12
	cmpq	%r12, %rsi
	jne	.LBB0_25
	addl	%ebp, %r9d
	incq	%r15
	addq	%r8, %r14
	addq	%r8, %rbx
	cmpq	%rcx, %r15
	movl	-12(%rsp), %eax
	jne	.LBB0_17
.LBB0_41:
	movq	56(%rsp), %rax
	movl	%r9d, (%rax)
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_mesad_avx2, .Lfunc_end0-ouro_mesad_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
