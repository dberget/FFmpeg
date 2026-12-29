/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.byte	0
	.byte	1
	.byte	4
	.byte	5
	.byte	8
	.byte	9
	.byte	12
	.byte	13
	.byte	8
	.byte	9
	.byte	12
	.byte	13
	.byte	12
	.byte	13
	.byte	14
	.byte	15
	.text
	.globl	ouro_nlbox3_avx2
	.p2align	4
	.type	ouro_nlbox3_avx2,@function
ouro_nlbox3_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$56, %rsp
	movslq	4(%r8), %rax
	movq	%rax, -104(%rsp)
	cmpq	$-5, %rax
	jl	.LBB0_45
	movq	224(%rsp), %rcx
	movq	192(%rsp), %r15
	movq	176(%rsp), %r12
	movslq	8(%r8), %rsi
	leaq	6(%rsi), %rbx
	movl	12(%r8), %ebp
	movslq	16(%r8), %rax
	movq	%rax, -32(%rsp)
	movslq	(%r8), %rax
	movq	%rax, -96(%rsp)
	movq	%rsi, %rax
	shlq	$26, %rax
	movl	$4227858432, %r8d
	addq	%rax, %r8
	sarq	$32, %r8
	movq	%r8, -80(%rsp)
	movl	$64, %eax
	subq	%rsi, %rax
	movq	%rax, -40(%rsp)
	addq	$5, -104(%rsp)
	leaq	68(%rsi), %rax
	movq	%rbx, %r8
	andq	$-16, %r8
	movq	%r8, -112(%rsp)
	vmovd	%ebp, %xmm0
	vpbroadcastd	%xmm0, %ymm0
	movq	%rbx, %r8
	andq	$-4, %r8
	movq	%r8, -72(%rsp)
	movq	%rax, -24(%rsp)
	andq	$-64, %rax
	movq	%rax, -120(%rsp)
	vmovd	%ebp, %xmm1
	vpbroadcastw	%xmm1, %ymm1
	vmovdqa	.LCPI0_0(%rip), %xmm2
	vpxor	%xmm3, %xmm3, %xmm3
	movq	112(%rsp), %r11
	leaq	3(%rdx), %rax
	movq	%rax, -48(%rsp)
	leaq	-64(%rsi), %rax
	movq	%rax, 48(%rsp)
	leaq	96(%rcx,%rsi,2), %rax
	movq	%rax, -56(%rsp)
	movq	%rsi, -88(%rsp)
	leaq	(%rcx,%rsi,2), %rax
	movq	%rax, -64(%rsp)
	xorl	%eax, %eax
	movq	$0, -128(%rsp)
	movq	%rbx, -16(%rsp)
	jmp	.LBB0_2
	.p2align	4
.LBB0_44:
	movq	8(%rsp), %rdx
	movq	-96(%rsp), %rax
	addq	%rax, %rdx
	movq	(%rsp), %rdi
	addq	%rax, %rdi
	movq	-128(%rsp), %rax
	cmpq	-104(%rsp), %rax
	leaq	1(%rax), %rax
	movq	%rax, -128(%rsp)
	movq	-16(%rsp), %rbx
	movq	-8(%rsp), %rax
	je	.LBB0_45
.LBB0_2:
	leaq	1(%rax), %rsi
	cmpq	$6, %rax
	movl	$0, %r8d
	cmovneq	%rsi, %r8
	movq	%r8, -8(%rsp)
	cmpl	$-5, -88(%rsp)
	jl	.LBB0_17
	imulq	%rbx, %rax
	movq	160(%rsp), %rsi
	leaq	(%rsi,%rax,2), %rax
	cmpq	$4, %rbx
	jae	.LBB0_5
	xorl	%esi, %esi
	jmp	.LBB0_14
	.p2align	4
.LBB0_5:
	cmpq	$16, %rbx
	jae	.LBB0_7
	xorl	%r8d, %r8d
	jmp	.LBB0_11
.LBB0_7:
	xorl	%esi, %esi
	movq	-112(%rsp), %r8
	.p2align	4
.LBB0_8:
	vmovdqu	(%rdi,%rsi), %xmm4
	vmovdqu	(%rdx,%rsi), %xmm5
	vpmaxub	%xmm5, %xmm4, %xmm6
	vpmovzxbd	%xmm6, %ymm7
	vpshufd	$238, %xmm6, %xmm6
	vpmovzxbd	%xmm6, %ymm6
	vpminub	%xmm5, %xmm4, %xmm4
	vpmovzxbd	%xmm4, %ymm5
	vpsubd	%ymm5, %ymm7, %ymm5
	vpshufd	$238, %xmm4, %xmm4
	vpmovzxbd	%xmm4, %ymm4
	vpsubd	%ymm4, %ymm6, %ymm4
	vpmulld	%ymm5, %ymm5, %ymm5
	vpmulld	%ymm4, %ymm4, %ymm4
	vpminsd	%ymm4, %ymm0, %ymm4
	vpminsd	%ymm5, %ymm0, %ymm5
	vpblendw	$170, %ymm3, %ymm5, %ymm5
	vpblendw	$170, %ymm3, %ymm4, %ymm4
	vpackusdw	%ymm4, %ymm5, %ymm4
	vpermq	$216, %ymm4, %ymm4
	vmovdqu	(%r12,%rsi,2), %ymm5
	vpsubw	(%rax,%rsi,2), %ymm5, %ymm5
	vpaddw	%ymm4, %ymm5, %ymm5
	vmovdqu	%ymm5, (%r12,%rsi,2)
	vmovdqu	%ymm4, (%rax,%rsi,2)
	addq	$16, %rsi
	cmpq	%rsi, %r8
	jne	.LBB0_8
	cmpq	%r8, %rbx
	je	.LBB0_17
	movq	-112(%rsp), %rsi
	movq	%rsi, %r8
	testb	$12, %bl
	je	.LBB0_14
.LBB0_11:
	movq	-72(%rsp), %r9
	.p2align	4
.LBB0_12:
	vmovd	(%rdi,%r8), %xmm4
	vmovd	(%rdx,%r8), %xmm5
	vpmaxub	%xmm5, %xmm4, %xmm6
	vpmovzxbd	%xmm6, %xmm6
	vpminub	%xmm5, %xmm4, %xmm4
	vpmovzxbd	%xmm4, %xmm4
	vpsubd	%xmm4, %xmm6, %xmm4
	vpmulld	%xmm4, %xmm4, %xmm4
	vpminsd	%xmm4, %xmm0, %xmm4
	vpshufb	%xmm2, %xmm4, %xmm4
	vmovq	(%r12,%r8,2), %xmm5
	vmovq	(%rax,%r8,2), %xmm6
	vpsubw	%xmm6, %xmm5, %xmm5
	vpaddw	%xmm4, %xmm5, %xmm5
	vmovq	%xmm5, (%r12,%r8,2)
	vmovq	%xmm4, (%rax,%r8,2)
	addq	$4, %r8
	cmpq	%r8, %r9
	jne	.LBB0_12
	movq	%r9, %rsi
	cmpq	%r9, %rbx
	jne	.LBB0_14
	.p2align	4
.LBB0_17:
	movq	%rdi, (%rsp)
	movq	%rdx, 8(%rsp)
	cmpq	$6, -128(%rsp)
	jb	.LBB0_44
	cmpl	$-67, -88(%rsp)
	movq	-24(%rsp), %rsi
	jl	.LBB0_26
	movzwl	(%r12), %eax
	cmpq	$64, %rsi
	jae	.LBB0_21
	xorl	%edx, %edx
	jmp	.LBB0_25
	.p2align	4
.LBB0_16:
	movzwl	(%r12,%rsi,2), %r8d
	subw	(%rax,%rsi,2), %r8w
	addl	%r9d, %r8d
	movw	%r8w, (%r12,%rsi,2)
	movw	%r9w, (%rax,%rsi,2)
	incq	%rsi
	cmpq	%rsi, %rbx
	je	.LBB0_17
.LBB0_14:
	movzbl	(%rdi,%rsi), %r10d
	movzbl	(%rdx,%rsi), %r9d
	cmpb	%r9b, %r10b
	movl	%r9d, %r8d
	cmoval	%r10d, %r8d
	movzbl	%r8b, %r8d
	cmovbl	%r10d, %r9d
	movzbl	%r9b, %r9d
	subl	%r9d, %r8d
	imull	%r8d, %r8d
	movl	%ebp, %r9d
	cmpl	%r8d, %ebp
	jl	.LBB0_16
	movl	%r8d, %r9d
	jmp	.LBB0_16
.LBB0_21:
	vmovd	%eax, %xmm4
	vpslldq	$14, %xmm4, %xmm4
	vinserti128	$1, %xmm4, %ymm0, %ymm4
	xorl	%eax, %eax
	movq	-120(%rsp), %rdx
	.p2align	4
.LBB0_22:
	vmovdqu	2(%r12,%rax,2), %ymm5
	vmovdqu	34(%r12,%rax,2), %ymm6
	vmovdqu	66(%r12,%rax,2), %ymm7
	vperm2i128	$33, %ymm5, %ymm4, %ymm8
	vmovdqu	98(%r12,%rax,2), %ymm4
	vpalignr	$14, %ymm8, %ymm5, %ymm8
	vperm2i128	$33, %ymm6, %ymm5, %ymm9
	vpalignr	$14, %ymm9, %ymm6, %ymm9
	vperm2i128	$33, %ymm7, %ymm6, %ymm10
	vpalignr	$14, %ymm10, %ymm7, %ymm10
	vperm2i128	$33, %ymm4, %ymm7, %ymm11
	vpalignr	$14, %ymm11, %ymm4, %ymm11
	vpaddw	%ymm5, %ymm8, %ymm5
	vpaddw	%ymm6, %ymm9, %ymm6
	vpaddw	%ymm7, %ymm10, %ymm7
	vpaddw	%ymm4, %ymm11, %ymm8
	vmovdqu	%ymm5, (%r15,%rax,2)
	vmovdqu	%ymm6, 32(%r15,%rax,2)
	vmovdqu	%ymm7, 64(%r15,%rax,2)
	vmovdqu	%ymm8, 96(%r15,%rax,2)
	addq	$64, %rax
	cmpq	%rax, %rdx
	jne	.LBB0_22
	cmpq	%rdx, %rsi
	je	.LBB0_26
	vextracti128	$1, %ymm4, %xmm4
	vpextrw	$7, %xmm4, %eax
	movq	-120(%rsp), %rdx
	.p2align	4
.LBB0_25:
	movzwl	2(%r12,%rdx,2), %edi
	addl	%edi, %eax
	movw	%ax, (%r15,%rdx,2)
	incq	%rdx
	movl	%edi, %eax
	cmpq	%rdx, %rsi
	jne	.LBB0_25
.LBB0_26:
	cmpq	$0, -80(%rsp)
	jle	.LBB0_44
	movq	-128(%rsp), %rdx
	leal	-6(%rdx), %eax
	cltq
	imulq	-32(%rsp), %rax
	addq	$-3, %rdx
	imulq	-96(%rsp), %rdx
	addq	-48(%rsp), %rdx
	movq	%rdx, 32(%rsp)
	movq	128(%rsp), %rdx
	leaq	(%rdx,%rax,4), %rdx
	movq	%rdx, 24(%rsp)
	movq	144(%rsp), %rdx
	leaq	(%rdx,%rax,4), %rax
	movq	%rax, 16(%rsp)
	movq	-64(%rsp), %rax
	movq	-56(%rsp), %r8
	movq	-40(%rsp), %r13
	xorl	%r10d, %r10d
	jmp	.LBB0_28
	.p2align	4
.LBB0_43:
	incq	%r10
	addq	$64, %r13
	addq	$-128, %r8
	addq	$-128, %rax
	cmpq	-80(%rsp), %r10
	je	.LBB0_44
.LBB0_28:
	cmpq	$2, %r13
	movl	$1, %r9d
	cmovgeq	%r13, %r9
	movq	%r10, %rbx
	shlq	$6, %rbx
	movq	%r10, %rdi
	shlq	$7, %rdi
	vmovdqu	4(%r15,%rdi), %ymm4
	vpaddw	(%r15,%rdi), %ymm4, %ymm4
	vpaddw	8(%r15,%rdi), %ymm4, %ymm4
	vpaddw	12(%r12,%rdi), %ymm4, %ymm4
	vextracti128	$1, %ymm4, %xmm5
	vpmovzxwd	%xmm5, %ymm5
	vpmovzxwd	%xmm4, %ymm4
	vpminsd	%ymm4, %ymm0, %ymm4
	vpminsd	%ymm5, %ymm0, %ymm5
	vpblendw	$170, %ymm3, %ymm5, %ymm5
	vpblendw	$170, %ymm3, %ymm4, %ymm4
	vpackusdw	%ymm5, %ymm4, %ymm4
	vpermq	$216, %ymm4, %ymm4
	vmovdqu	36(%r15,%rdi), %ymm5
	vpaddw	32(%r15,%rdi), %ymm5, %ymm5
	vpaddw	40(%r15,%rdi), %ymm5, %ymm5
	vmovdqu	%ymm4, (%rcx)
	vpaddw	44(%r12,%rdi), %ymm5, %ymm4
	vextracti128	$1, %ymm4, %xmm5
	vpmovzxwd	%xmm5, %ymm5
	vpmovzxwd	%xmm4, %ymm4
	vpminsd	%ymm4, %ymm0, %ymm4
	vpminsd	%ymm5, %ymm0, %ymm5
	vpblendw	$170, %ymm3, %ymm5, %ymm5
	vpblendw	$170, %ymm3, %ymm4, %ymm4
	vpackusdw	%ymm5, %ymm4, %ymm4
	vpermq	$216, %ymm4, %ymm4
	vmovdqu	%ymm4, 32(%rcx)
	vmovdqu	68(%r15,%rdi), %ymm4
	vpaddw	64(%r15,%rdi), %ymm4, %ymm4
	vpaddw	72(%r15,%rdi), %ymm4, %ymm4
	vpaddw	76(%r12,%rdi), %ymm4, %ymm4
	vextracti128	$1, %ymm4, %xmm5
	vpmovzxwd	%xmm5, %ymm5
	vpmovzxwd	%xmm4, %ymm4
	vpminsd	%ymm4, %ymm0, %ymm4
	vpminsd	%ymm5, %ymm0, %ymm5
	vpblendw	$170, %ymm3, %ymm5, %ymm5
	vpblendw	$170, %ymm3, %ymm4, %ymm4
	vpackusdw	%ymm5, %ymm4, %ymm4
	vpermq	$216, %ymm4, %ymm4
	vmovdqu	100(%r15,%rdi), %ymm5
	vpaddw	96(%r15,%rdi), %ymm5, %ymm5
	vpaddw	104(%r15,%rdi), %ymm5, %ymm5
	vpaddw	108(%r12,%rdi), %ymm5, %ymm5
	vmovdqu	%ymm4, 64(%rcx)
	vextracti128	$1, %ymm5, %xmm4
	vpmovzxwd	%xmm4, %ymm4
	vpmovzxwd	%xmm5, %ymm5
	vpminsd	%ymm5, %ymm0, %ymm5
	vpminsd	%ymm4, %ymm0, %ymm4
	vpblendw	$170, %ymm3, %ymm4, %ymm4
	vpblendw	$170, %ymm3, %ymm5, %ymm5
	vpackusdw	%ymm4, %ymm5, %ymm4
	vpermq	$216, %ymm4, %ymm4
	vmovdqu	%ymm4, 96(%rcx)
	cmpq	48(%rsp), %rbx
	jle	.LBB0_41
	cmpq	$8, %r13
	jge	.LBB0_32
	xorl	%edi, %edi
	jmp	.LBB0_31
	.p2align	4
.LBB0_32:
	cmpq	$64, %r13
	jae	.LBB0_34
	xorl	%edi, %edi
	jmp	.LBB0_38
.LBB0_34:
	movq	%r9, %rdi
	movabsq	$9223372036854775744, %rdx
	andq	%rdx, %rdi
	xorl	%edx, %edx
	.p2align	4
.LBB0_35:
	vmovdqu	%ymm1, -96(%r8,%rdx,2)
	vmovdqu	%ymm1, -64(%r8,%rdx,2)
	vmovdqu	%ymm1, -32(%r8,%rdx,2)
	vmovdqu	%ymm1, (%r8,%rdx,2)
	addq	$64, %rdx
	cmpq	%rdx, %rdi
	jne	.LBB0_35
	cmpq	%rdi, %r9
	je	.LBB0_41
	testb	$56, %r9b
	je	.LBB0_31
.LBB0_38:
	movq	%rdi, %r14
	movq	%r9, %rdx
	movabsq	$9223372036854775800, %rsi
	andq	%rsi, %rdx
	movabsq	$9223372036854775744, %rsi
	leaq	56(%rsi), %rdi
	andq	%r9, %rdi
	.p2align	4
.LBB0_39:
	vmovdqu	%xmm1, (%rax,%r14,2)
	addq	$8, %r14
	cmpq	%r14, %rdx
	jne	.LBB0_39
	jmp	.LBB0_40
	.p2align	4
.LBB0_31:
	movw	%bp, (%rax,%rdi,2)
	incq	%rdi
.LBB0_40:
	cmpq	%rdi, %r9
	jne	.LBB0_31
.LBB0_41:
	vmovdqu	(%rcx), %xmm4
	vpminuw	16(%rcx), %xmm4, %xmm4
	vpminuw	32(%rcx), %xmm4, %xmm4
	vpminuw	48(%rcx), %xmm4, %xmm4
	vpminuw	64(%rcx), %xmm4, %xmm4
	vpminuw	80(%rcx), %xmm4, %xmm4
	vpminuw	96(%rcx), %xmm4, %xmm4
	vpminuw	112(%rcx), %xmm4, %xmm4
	vphminposuw	%xmm4, %xmm4
	vpextrw	$0, %xmm4, %edx
	cmpl	%edx, %ebp
	jle	.LBB0_43
	movzwl	(%rcx), %edx
	movzwl	2(%rcx), %edi
	movzwl	4(%rcx), %r9d
	movzwl	6(%rcx), %r14d
	movq	%r13, 40(%rsp)
	movzwl	8(%rcx), %esi
	movzwl	10(%rcx), %r12d
	movzwl	12(%rcx), %r13d
	vmovd	(%r11,%rdx,4), %xmm4
	vpinsrd	$1, (%r11,%rdi,4), %xmm4, %xmm4
	vpinsrd	$2, (%r11,%r9,4), %xmm4, %xmm4
	movzwl	14(%rcx), %edx
	vpinsrd	$3, (%r11,%r14,4), %xmm4, %xmm4
	vmovd	(%r11,%rsi,4), %xmm5
	vpinsrd	$1, (%r11,%r12,4), %xmm5, %xmm5
	vpinsrd	$2, (%r11,%r13,4), %xmm5, %xmm5
	vpinsrd	$3, (%r11,%rdx,4), %xmm5, %xmm5
	movq	208(%rsp), %r15
	vmovdqu	%xmm5, 16(%r15)
	vmovdqu	%xmm4, (%r15)
	movzwl	16(%rcx), %edx
	movzwl	18(%rcx), %esi
	movzwl	20(%rcx), %edi
	movzwl	22(%rcx), %r9d
	movzwl	24(%rcx), %r14d
	movzwl	26(%rcx), %r12d
	movzwl	28(%rcx), %r13d
	vmovd	(%r11,%rdx,4), %xmm4
	vpinsrd	$1, (%r11,%rsi,4), %xmm4, %xmm4
	vpinsrd	$2, (%r11,%rdi,4), %xmm4, %xmm4
	movzwl	30(%rcx), %edx
	vpinsrd	$3, (%r11,%r9,4), %xmm4, %xmm4
	vmovd	(%r11,%r14,4), %xmm5
	vpinsrd	$1, (%r11,%r12,4), %xmm5, %xmm5
	vpinsrd	$2, (%r11,%r13,4), %xmm5, %xmm5
	vpinsrd	$3, (%r11,%rdx,4), %xmm5, %xmm5
	vmovdqu	%xmm5, 48(%r15)
	vmovdqu	%xmm4, 32(%r15)
	movzwl	32(%rcx), %edx
	movzwl	34(%rcx), %esi
	movzwl	36(%rcx), %edi
	movzwl	38(%rcx), %r9d
	movzwl	40(%rcx), %r14d
	movzwl	42(%rcx), %r12d
	movzwl	44(%rcx), %r13d
	vmovd	(%r11,%rdx,4), %xmm4
	vpinsrd	$1, (%r11,%rsi,4), %xmm4, %xmm4
	vpinsrd	$2, (%r11,%rdi,4), %xmm4, %xmm4
	movzwl	46(%rcx), %edx
	vpinsrd	$3, (%r11,%r9,4), %xmm4, %xmm4
	vmovd	(%r11,%r14,4), %xmm5
	vpinsrd	$1, (%r11,%r12,4), %xmm5, %xmm5
	vpinsrd	$2, (%r11,%r13,4), %xmm5, %xmm5
	vpinsrd	$3, (%r11,%rdx,4), %xmm5, %xmm5
	vmovdqu	%xmm5, 80(%r15)
	vmovdqu	%xmm4, 64(%r15)
	movzwl	48(%rcx), %edx
	movzwl	50(%rcx), %esi
	movzwl	52(%rcx), %edi
	movzwl	54(%rcx), %r9d
	movzwl	56(%rcx), %r14d
	movzwl	58(%rcx), %r12d
	movzwl	60(%rcx), %r13d
	vmovd	(%r11,%rdx,4), %xmm4
	vpinsrd	$1, (%r11,%rsi,4), %xmm4, %xmm4
	vpinsrd	$2, (%r11,%rdi,4), %xmm4, %xmm4
	movzwl	62(%rcx), %edx
	vpinsrd	$3, (%r11,%r9,4), %xmm4, %xmm4
	vmovd	(%r11,%r14,4), %xmm5
	vpinsrd	$1, (%r11,%r12,4), %xmm5, %xmm5
	vpinsrd	$2, (%r11,%r13,4), %xmm5, %xmm5
	vpinsrd	$3, (%r11,%rdx,4), %xmm5, %xmm5
	vmovdqu	%xmm5, 112(%r15)
	vmovdqu	%xmm4, 96(%r15)
	movzwl	64(%rcx), %edx
	movzwl	66(%rcx), %esi
	movzwl	68(%rcx), %edi
	movzwl	70(%rcx), %r9d
	movzwl	72(%rcx), %r14d
	movzwl	74(%rcx), %r12d
	movzwl	76(%rcx), %r13d
	vmovd	(%r11,%rdx,4), %xmm4
	vpinsrd	$1, (%r11,%rsi,4), %xmm4, %xmm4
	vpinsrd	$2, (%r11,%rdi,4), %xmm4, %xmm4
	movzwl	78(%rcx), %edx
	vpinsrd	$3, (%r11,%r9,4), %xmm4, %xmm4
	vmovd	(%r11,%r14,4), %xmm5
	vpinsrd	$1, (%r11,%r12,4), %xmm5, %xmm5
	vpinsrd	$2, (%r11,%r13,4), %xmm5, %xmm5
	vpinsrd	$3, (%r11,%rdx,4), %xmm5, %xmm5
	vmovdqu	%xmm5, 144(%r15)
	vmovdqu	%xmm4, 128(%r15)
	movzwl	80(%rcx), %edx
	movzwl	82(%rcx), %esi
	movzwl	84(%rcx), %edi
	movzwl	86(%rcx), %r9d
	movzwl	88(%rcx), %r14d
	movzwl	90(%rcx), %r12d
	movzwl	92(%rcx), %r13d
	vmovd	(%r11,%rdx,4), %xmm4
	vpinsrd	$1, (%r11,%rsi,4), %xmm4, %xmm4
	vpinsrd	$2, (%r11,%rdi,4), %xmm4, %xmm4
	movzwl	94(%rcx), %edx
	vpinsrd	$3, (%r11,%r9,4), %xmm4, %xmm4
	vmovd	(%r11,%r14,4), %xmm5
	vpinsrd	$1, (%r11,%r12,4), %xmm5, %xmm5
	vpinsrd	$2, (%r11,%r13,4), %xmm5, %xmm5
	vpinsrd	$3, (%r11,%rdx,4), %xmm5, %xmm5
	vmovdqu	%xmm5, 176(%r15)
	vmovdqu	%xmm4, 160(%r15)
	movzwl	96(%rcx), %edx
	movzwl	98(%rcx), %esi
	movzwl	100(%rcx), %edi
	movzwl	102(%rcx), %r9d
	movzwl	104(%rcx), %r14d
	movzwl	106(%rcx), %r12d
	movzwl	108(%rcx), %r13d
	vmovd	(%r11,%rdx,4), %xmm4
	vpinsrd	$1, (%r11,%rsi,4), %xmm4, %xmm4
	vpinsrd	$2, (%r11,%rdi,4), %xmm4, %xmm4
	movzwl	110(%rcx), %edx
	vpinsrd	$3, (%r11,%r9,4), %xmm4, %xmm4
	vmovd	(%r11,%r14,4), %xmm5
	vpinsrd	$1, (%r11,%r12,4), %xmm5, %xmm5
	vpinsrd	$2, (%r11,%r13,4), %xmm5, %xmm5
	vpinsrd	$3, (%r11,%rdx,4), %xmm5, %xmm5
	vmovdqu	%xmm5, 208(%r15)
	vmovdqu	%xmm4, 192(%r15)
	movzwl	112(%rcx), %edx
	movzwl	114(%rcx), %esi
	movzwl	116(%rcx), %edi
	movzwl	118(%rcx), %r9d
	movzwl	120(%rcx), %r14d
	movzwl	122(%rcx), %r12d
	movzwl	124(%rcx), %r13d
	vmovd	(%r11,%rdx,4), %xmm4
	vpinsrd	$1, (%r11,%rsi,4), %xmm4, %xmm4
	vpinsrd	$2, (%r11,%rdi,4), %xmm4, %xmm4
	movzwl	126(%rcx), %edx
	vpinsrd	$3, (%r11,%r9,4), %xmm4, %xmm4
	vmovd	(%r11,%r14,4), %xmm5
	vpinsrd	$1, (%r11,%r12,4), %xmm5, %xmm5
	movq	176(%rsp), %r12
	vpinsrd	$2, (%r11,%r13,4), %xmm5, %xmm5
	vpinsrd	$3, (%r11,%rdx,4), %xmm5, %xmm5
	vmovdqu	%xmm5, 240(%r15)
	vmovdqu	%xmm4, 224(%r15)
	movq	24(%rsp), %rsi
	vmovups	(%rsi,%rbx,4), %ymm4
	vmovups	32(%rsi,%rbx,4), %ymm5
	vmovups	64(%rsi,%rbx,4), %ymm6
	vmovups	96(%rsi,%rbx,4), %ymm7
	vaddps	(%r15), %ymm4, %ymm4
	vaddps	32(%r15), %ymm5, %ymm5
	vaddps	64(%r15), %ymm6, %ymm6
	vaddps	96(%r15), %ymm7, %ymm7
	vmovups	%ymm4, (%rsi,%rbx,4)
	vmovups	%ymm5, 32(%rsi,%rbx,4)
	vmovups	%ymm6, 64(%rsi,%rbx,4)
	vmovups	%ymm7, 96(%rsi,%rbx,4)
	vmovups	128(%rsi,%rbx,4), %ymm4
	vmovups	160(%rsi,%rbx,4), %ymm5
	vmovups	192(%rsi,%rbx,4), %ymm8
	vmovups	224(%rsi,%rbx,4), %ymm9
	vaddps	128(%r15), %ymm4, %ymm7
	vaddps	160(%r15), %ymm5, %ymm6
	vaddps	192(%r15), %ymm8, %ymm5
	vaddps	224(%r15), %ymm9, %ymm4
	movq	32(%rsp), %rdx
	vpmovzxbd	(%rdx,%rbx), %ymm8
	vpmovzxbd	8(%rdx,%rbx), %ymm9
	vcvtdq2pd	%xmm8, %ymm10
	vextracti128	$1, %ymm8, %xmm8
	vcvtdq2pd	%xmm8, %ymm8
	vcvtdq2pd	%xmm9, %ymm11
	vextracti128	$1, %ymm9, %xmm9
	vcvtdq2pd	%xmm9, %ymm9
	vcvtps2pd	(%r15), %ymm12
	vcvtps2pd	16(%r15), %ymm13
	vmulpd	%ymm12, %ymm10, %ymm10
	vcvtps2pd	32(%r15), %ymm12
	vmulpd	%ymm13, %ymm8, %ymm8
	vcvtps2pd	48(%r15), %ymm13
	vmulpd	%ymm12, %ymm11, %ymm11
	vmulpd	%ymm13, %ymm9, %ymm9
	vcvtpd2ps	%ymm10, %xmm10
	vcvtpd2ps	%ymm8, %xmm8
	vcvtpd2ps	%ymm11, %xmm11
	vinsertf128	$1, %xmm8, %ymm10, %ymm8
	vcvtpd2ps	%ymm9, %xmm9
	vinsertf128	$1, %xmm9, %ymm11, %ymm9
	movq	16(%rsp), %rdi
	vaddps	(%rdi,%rbx,4), %ymm8, %ymm8
	vaddps	32(%rdi,%rbx,4), %ymm9, %ymm9
	vpmovzxbd	16(%rdx,%rbx), %ymm10
	vpmovzxbd	24(%rdx,%rbx), %ymm11
	vmovups	%ymm7, 128(%rsi,%rbx,4)
	vcvtdq2pd	%xmm10, %ymm7
	vextracti128	$1, %ymm10, %xmm10
	vcvtdq2pd	%xmm10, %ymm10
	vcvtdq2pd	%xmm11, %ymm12
	vmovups	%ymm6, 160(%rsi,%rbx,4)
	vextracti128	$1, %ymm11, %xmm6
	vcvtdq2pd	%xmm6, %ymm6
	vmovups	%ymm8, (%rdi,%rbx,4)
	vcvtps2pd	64(%r15), %ymm8
	vmovups	%ymm9, 32(%rdi,%rbx,4)
	vcvtps2pd	80(%r15), %ymm9
	vmulpd	%ymm7, %ymm8, %ymm7
	vcvtps2pd	96(%r15), %ymm8
	vmulpd	%ymm9, %ymm10, %ymm9
	vcvtps2pd	112(%r15), %ymm10
	vmulpd	%ymm8, %ymm12, %ymm8
	vmulpd	%ymm6, %ymm10, %ymm6
	vcvtpd2ps	%ymm7, %xmm7
	vcvtpd2ps	%ymm9, %xmm9
	vcvtpd2ps	%ymm8, %xmm8
	vinsertf128	$1, %xmm9, %ymm7, %ymm7
	vcvtpd2ps	%ymm6, %xmm6
	vinsertf128	$1, %xmm6, %ymm8, %ymm6
	vaddps	64(%rdi,%rbx,4), %ymm7, %ymm7
	vaddps	96(%rdi,%rbx,4), %ymm6, %ymm6
	vpmovzxbd	32(%rdx,%rbx), %ymm8
	vpmovzxbd	40(%rdx,%rbx), %ymm9
	vmovups	%ymm5, 192(%rsi,%rbx,4)
	vcvtdq2pd	%xmm8, %ymm5
	vextracti128	$1, %ymm8, %xmm8
	vcvtdq2pd	%xmm8, %ymm8
	vcvtdq2pd	%xmm9, %ymm10
	vmovups	%ymm4, 224(%rsi,%rbx,4)
	movq	40(%rsp), %r13
	vextracti128	$1, %ymm9, %xmm4
	vcvtdq2pd	%xmm4, %ymm4
	vmovups	%ymm7, 64(%rdi,%rbx,4)
	vcvtps2pd	128(%r15), %ymm7
	vmovups	%ymm6, 96(%rdi,%rbx,4)
	vcvtps2pd	144(%r15), %ymm6
	vmulpd	%ymm7, %ymm5, %ymm5
	vcvtps2pd	160(%r15), %ymm7
	vmulpd	%ymm6, %ymm8, %ymm6
	vcvtps2pd	176(%r15), %ymm8
	vmulpd	%ymm7, %ymm10, %ymm7
	vmulpd	%ymm4, %ymm8, %ymm4
	vcvtpd2ps	%ymm5, %xmm5
	vcvtpd2ps	%ymm6, %xmm6
	vcvtpd2ps	%ymm7, %xmm7
	vinsertf128	$1, %xmm6, %ymm5, %ymm5
	vcvtpd2ps	%ymm4, %xmm4
	vinsertf128	$1, %xmm4, %ymm7, %ymm4
	vaddps	128(%rdi,%rbx,4), %ymm5, %ymm5
	vaddps	160(%rdi,%rbx,4), %ymm4, %ymm4
	vpmovzxbd	48(%rdx,%rbx), %ymm6
	vpmovzxbd	56(%rdx,%rbx), %ymm7
	vmovups	%ymm5, 128(%rdi,%rbx,4)
	vcvtdq2pd	%xmm6, %ymm5
	vextracti128	$1, %ymm6, %xmm6
	vcvtdq2pd	%xmm6, %ymm6
	vcvtdq2pd	%xmm7, %ymm8
	vmovups	%ymm4, 160(%rdi,%rbx,4)
	vextracti128	$1, %ymm7, %xmm4
	vcvtdq2pd	%xmm4, %ymm4
	vcvtps2pd	192(%r15), %ymm7
	vmulpd	%ymm7, %ymm5, %ymm5
	vcvtps2pd	208(%r15), %ymm7
	vmulpd	%ymm7, %ymm6, %ymm6
	vcvtps2pd	224(%r15), %ymm7
	vmulpd	%ymm7, %ymm8, %ymm7
	vcvtps2pd	240(%r15), %ymm8
	movq	192(%rsp), %r15
	vmulpd	%ymm4, %ymm8, %ymm4
	vcvtpd2ps	%ymm5, %xmm5
	vcvtpd2ps	%ymm6, %xmm6
	vcvtpd2ps	%ymm7, %xmm7
	vcvtpd2ps	%ymm4, %xmm4
	vinsertf128	$1, %xmm6, %ymm5, %ymm5
	vinsertf128	$1, %xmm4, %ymm7, %ymm4
	vaddps	192(%rdi,%rbx,4), %ymm5, %ymm5
	vaddps	224(%rdi,%rbx,4), %ymm4, %ymm4
	vmovups	%ymm5, 192(%rdi,%rbx,4)
	vmovups	%ymm4, 224(%rdi,%rbx,4)
	jmp	.LBB0_43
.LBB0_45:
	addq	$56, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_nlbox3_avx2, .Lfunc_end0-ouro_nlbox3_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
