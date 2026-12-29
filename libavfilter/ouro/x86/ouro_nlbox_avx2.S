/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_nlbox_avx2
	.p2align	4
	.type	ouro_nlbox_avx2,@function
ouro_nlbox_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$328, %rsp
	movq	%rdx, 16(%rsp)
	movq	%rdi, 40(%rsp)
	movslq	4(%r8), %rax
	movslq	20(%r8), %r13
	leaq	(,%r13,2), %r9
	addq	%r9, %rax
	movq	%rax, 200(%rsp)
	jle	.LBB0_44
	movq	472(%rsp), %rsi
	movq	456(%rsp), %rdi
	movslq	8(%r8), %rax
	movl	12(%r8), %ebp
	leaq	(%rax,%r13,2), %r10
	movslq	16(%r8), %rcx
	movq	%rcx, 160(%rsp)
	movq	%r10, %rcx
	shlq	$30, %rcx
	movl	$3221225472, %r11d
	addq	%r11, %rcx
	movq	%rcx, 176(%rsp)
	movq	%rcx, %rbx
	sarq	$32, %rbx
	leaq	(,%rbx,4), %rcx
	cmpq	%rdi, %rcx
	setbe	%dl
	cmpq	%rsi, %rcx
	setb	%cl
	andb	%dl, %cl
	movb	%cl, 7(%rsp)
	xorl	%ecx, %ecx
	subq	$3, %rdi
	cmovbq	%rcx, %rdi
	movq	%rdi, 104(%rsp)
	subq	$3, %rsi
	cmovbq	%rcx, %rsi
	movq	%rsi, 96(%rsp)
	movslq	(%r8), %rdx
	movq	%rdx, 56(%rsp)
	movl	$64, %edx
	subq	%rax, %rdx
	movq	%rdx, 152(%rsp)
	movq	496(%rsp), %r14
	leaq	-64(%rax), %rdx
	movq	%rdx, 232(%rsp)
	leaq	96(%r14,%rax,4), %rdx
	movq	%rdx, 144(%rsp)
	leaq	(%r14,%rax,4), %rdx
	movq	%rdx, 136(%rsp)
	shlq	$26, %rax
	addq	%r11, %rax
	addq	$1006632960, %rax
	sarq	$32, %rax
	movq	%rax, 72(%rsp)
	movabsq	$9223372036854775776, %rax
	leaq	24(%rax), %rdx
	andq	%r10, %rdx
	movq	%rdx, 128(%rsp)
	movslq	%ebp, %rdx
	vmovq	%rdx, %xmm0
	vpbroadcastq	%xmm0, %ymm10
	movq	%rdx, 224(%rsp)
	vmovd	%edx, %xmm0
	vpbroadcastd	%xmm0, %ymm11
	addq	$30, %rax
	movq	%rbx, 32(%rsp)
	andq	%rbx, %rax
	movq	%rax, 112(%rsp)
	addq	$1073741824, %r11
	movq	%r11, 168(%rsp)
	movq	448(%rsp), %r8
	movq	384(%rsp), %r12
	movq	16(%rsp), %rax
	addq	%r13, %rax
	movq	%rax, 120(%rsp)
	xorl	%r15d, %r15d
	movq	%r13, 216(%rsp)
	movq	%r9, 192(%rsp)
	movl	%ebp, 52(%rsp)
	movq	%r10, 184(%rsp)
	jmp	.LBB0_2
	.p2align	4
.LBB0_43:
	movq	64(%rsp), %r15
	incq	%r15
	movq	56(%rsp), %rax
	addq	%rax, 16(%rsp)
	addq	%rax, 40(%rsp)
	cmpq	200(%rsp), %r15
	movq	192(%rsp), %r9
	movq	184(%rsp), %r10
	movq	208(%rsp), %rcx
	movq	448(%rsp), %r8
	je	.LBB0_44
.LBB0_2:
	movq	%rcx, %rax
	incq	%rcx
	cmpq	%r9, %rax
	movl	$0, %edx
	cmovneq	%rcx, %rdx
	movq	%rdx, 208(%rsp)
	testq	%r10, %r10
	jle	.LBB0_8
	imulq	%r10, %rax
	movq	432(%rsp), %rcx
	leaq	(%rcx,%rax,4), %rax
	xorl	%ecx, %ecx
	cmpq	$8, %r10
	jb	.LBB0_7
	movq	128(%rsp), %rsi
	.p2align	4
.LBB0_5:
	movq	40(%rsp), %rdx
	vmovq	(%rdx,%rcx), %xmm0
	movq	16(%rsp), %rdx
	vmovq	(%rdx,%rcx), %xmm1
	vpmaxub	%xmm1, %xmm0, %xmm2
	vpmovzxbd	%xmm2, %ymm2
	vpminub	%xmm1, %xmm0, %xmm0
	vpmovzxbd	%xmm0, %ymm0
	vpsubd	%ymm0, %ymm2, %ymm0
	vpmulld	%ymm0, %ymm0, %ymm0
	vmovdqu	(%r8,%rcx,4), %ymm1
	vpsubd	(%rax,%rcx,4), %ymm1, %ymm1
	vpaddd	%ymm0, %ymm1, %ymm1
	vmovdqu	%ymm1, (%r8,%rcx,4)
	vmovdqu	%ymm0, (%rax,%rcx,4)
	addq	$8, %rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_5
	movq	%rsi, %rcx
	cmpq	%rsi, %r10
	je	.LBB0_8
	.p2align	4
.LBB0_7:
	movq	40(%rsp), %rdx
	movzbl	(%rdx,%rcx), %esi
	movq	16(%rsp), %rdx
	movzbl	(%rdx,%rcx), %edx
	cmpb	%dl, %sil
	movl	%edx, %edi
	cmoval	%esi, %edi
	cmovbl	%esi, %edx
	movzbl	%dil, %esi
	movzbl	%dl, %edx
	subl	%edx, %esi
	imull	%esi, %esi
	movl	(%r8,%rcx,4), %edx
	subl	(%rax,%rcx,4), %edx
	addl	%esi, %edx
	movl	%edx, (%r8,%rcx,4)
	movl	%esi, (%rax,%rcx,4)
	incq	%rcx
	cmpq	%rcx, %r10
	jne	.LBB0_7
.LBB0_8:
	movq	%r15, 64(%rsp)
	subq	%r9, %r15
	movq	464(%rsp), %rdi
	jl	.LBB0_43
	movl	$0, (%rdi)
	cmpq	$0, 32(%rsp)
	movq	448(%rsp), %rbx
	jle	.LBB0_25
	cmpb	$0, 7(%rsp)
	je	.LBB0_11
	cmpq	$1, 32(%rsp)
	jne	.LBB0_16
	vpxor	%xmm0, %xmm0, %xmm0
	xorl	%eax, %eax
	jmp	.LBB0_18
	.p2align	4
.LBB0_16:
	vpxor	%xmm0, %xmm0, %xmm0
	movq	112(%rsp), %rcx
	xorl	%eax, %eax
	.p2align	4
.LBB0_17:
	vmovdqu	(%rbx,%rax,4), %xmm1
	vpslldq	$4, %xmm1, %xmm2
	vpaddd	%xmm1, %xmm2, %xmm1
	vpslldq	$8, %xmm1, %xmm2
	vpaddd	%xmm2, %xmm1, %xmm1
	vpaddd	%xmm0, %xmm1, %xmm2
	vmovdqu	%xmm2, 4(%rdi,%rax,4)
	vpshufd	$255, %xmm1, %xmm1
	vpaddd	%xmm0, %xmm1, %xmm0
	vmovdqu	16(%rbx,%rax,4), %xmm1
	vpslldq	$4, %xmm1, %xmm2
	vpaddd	%xmm1, %xmm2, %xmm1
	vpslldq	$8, %xmm1, %xmm2
	vpaddd	%xmm2, %xmm1, %xmm1
	vpaddd	%xmm0, %xmm1, %xmm2
	vmovdqu	%xmm2, 20(%rdi,%rax,4)
	vpshufd	$255, %xmm1, %xmm1
	vpaddd	%xmm0, %xmm1, %xmm0
	addq	$8, %rax
	addq	$-2, %rcx
	jne	.LBB0_17
.LBB0_18:
	movq	168(%rsp), %rcx
	testq	%rcx, 176(%rsp)
	je	.LBB0_25
	vmovdqu	(%rbx,%rax,4), %xmm1
	vpslldq	$4, %xmm1, %xmm2
	vpaddd	%xmm1, %xmm2, %xmm1
	vpslldq	$8, %xmm1, %xmm2
	vpaddd	%xmm2, %xmm1, %xmm1
	vpaddd	%xmm0, %xmm1, %xmm0
	vmovdqu	%xmm0, 4(%rdi,%rax,4)
.LBB0_25:
	cmpq	$0, 72(%rsp)
	jle	.LBB0_43
	imulq	160(%rsp), %r15
	movq	64(%rsp), %rax
	subq	%r13, %rax
	imulq	56(%rsp), %rax
	addq	120(%rsp), %rax
	movq	%rax, 8(%rsp)
	movq	400(%rsp), %rax
	leaq	(%rax,%r15,4), %rax
	movq	%rax, 272(%rsp)
	movq	416(%rsp), %rax
	leaq	(%rax,%r15,4), %rax
	movq	%rax, 240(%rsp)
	movq	136(%rsp), %r8
	movq	144(%rsp), %r9
	movq	152(%rsp), %r10
	xorl	%edx, %edx
	jmp	.LBB0_27
	.p2align	4
.LBB0_42:
	incq	%rdx
	addq	$64, %r10
	addq	$-256, %r9
	addq	$-256, %r8
	cmpq	72(%rsp), %rdx
	je	.LBB0_43
.LBB0_27:
	cmpq	$2, %r10
	movl	$1, %ebx
	cmovgeq	%r10, %rbx
	movq	%rdx, %r11
	shlq	$6, %r11
	movq	%rdx, %r15
	shlq	$8, %r15
	leaq	(%rdi,%r15), %rax
	vmovdqu	4(%rax,%r13,8), %ymm0
	vmovdqu	36(%rax,%r13,8), %ymm1
	vmovdqu	68(%rax,%r13,8), %ymm2
	vpsubd	(%rdi,%r15), %ymm0, %ymm0
	vpsubd	32(%rdi,%r15), %ymm1, %ymm1
	vpsubd	64(%rdi,%r15), %ymm2, %ymm2
	vmovdqu	100(%rax,%r13,8), %ymm3
	vpsubd	96(%rdi,%r15), %ymm3, %ymm3
	vpmovzxdq	%xmm0, %ymm4
	vextracti128	$1, %ymm0, %xmm0
	vpmovzxdq	%xmm0, %ymm0
	vpmovzxdq	%xmm1, %ymm5
	vextracti128	$1, %ymm1, %xmm1
	vpmovzxdq	%xmm1, %ymm1
	vpmovzxdq	%xmm2, %ymm6
	vextracti128	$1, %ymm2, %xmm2
	vpmovzxdq	%xmm2, %ymm2
	vpmovzxdq	%xmm3, %ymm7
	vpcmpgtq	%ymm10, %ymm0, %ymm8
	vblendvpd	%ymm8, %ymm10, %ymm0, %ymm0
	vextracti128	$1, %ymm3, %xmm3
	vpcmpgtq	%ymm10, %ymm4, %ymm8
	vblendvpd	%ymm8, %ymm10, %ymm4, %ymm4
	vpmovzxdq	%xmm3, %ymm3
	vpcmpgtq	%ymm10, %ymm1, %ymm8
	vblendvpd	%ymm8, %ymm10, %ymm1, %ymm1
	vshufps	$136, %ymm0, %ymm4, %ymm0
	vpcmpgtq	%ymm10, %ymm5, %ymm4
	vblendvpd	%ymm4, %ymm10, %ymm5, %ymm4
	vshufps	$136, %ymm1, %ymm4, %ymm1
	vpcmpgtq	%ymm10, %ymm2, %ymm4
	vblendvpd	%ymm4, %ymm10, %ymm2, %ymm2
	vpcmpgtq	%ymm10, %ymm6, %ymm4
	vblendvpd	%ymm4, %ymm10, %ymm6, %ymm4
	vshufps	$136, %ymm2, %ymm4, %ymm2
	vpcmpgtq	%ymm10, %ymm3, %ymm4
	vblendvpd	%ymm4, %ymm10, %ymm3, %ymm3
	vpcmpgtq	%ymm10, %ymm7, %ymm4
	vblendvpd	%ymm4, %ymm10, %ymm7, %ymm4
	vshufps	$136, %ymm3, %ymm4, %ymm3
	vpermpd	$216, %ymm0, %ymm0
	vpermpd	$216, %ymm1, %ymm1
	vpermpd	$216, %ymm2, %ymm2
	vpermpd	$216, %ymm3, %ymm3
	vmovups	%ymm0, (%r14)
	vmovups	%ymm1, 32(%r14)
	vmovups	%ymm2, 64(%r14)
	vmovups	%ymm3, 96(%r14)
	vmovdqu	132(%rax,%r13,8), %ymm0
	vmovdqu	164(%rax,%r13,8), %ymm1
	vmovdqu	196(%rax,%r13,8), %ymm2
	vpsubd	128(%rdi,%r15), %ymm0, %ymm0
	vpsubd	160(%rdi,%r15), %ymm1, %ymm1
	vpsubd	192(%rdi,%r15), %ymm2, %ymm2
	vmovdqu	228(%rax,%r13,8), %ymm3
	vpsubd	224(%rdi,%r15), %ymm3, %ymm3
	vpmovzxdq	%xmm0, %ymm4
	vextracti128	$1, %ymm0, %xmm0
	vpmovzxdq	%xmm0, %ymm0
	vpmovzxdq	%xmm1, %ymm5
	vextracti128	$1, %ymm1, %xmm1
	vpmovzxdq	%xmm1, %ymm1
	vpmovzxdq	%xmm2, %ymm6
	vextracti128	$1, %ymm2, %xmm2
	vpmovzxdq	%xmm2, %ymm2
	vpmovzxdq	%xmm3, %ymm7
	vpcmpgtq	%ymm10, %ymm0, %ymm8
	vblendvpd	%ymm8, %ymm10, %ymm0, %ymm0
	vextracti128	$1, %ymm3, %xmm3
	vpcmpgtq	%ymm10, %ymm4, %ymm8
	vblendvpd	%ymm8, %ymm10, %ymm4, %ymm4
	vpmovzxdq	%xmm3, %ymm3
	vpcmpgtq	%ymm10, %ymm1, %ymm8
	vblendvpd	%ymm8, %ymm10, %ymm1, %ymm1
	vshufps	$136, %ymm0, %ymm4, %ymm0
	vpcmpgtq	%ymm10, %ymm5, %ymm4
	vblendvpd	%ymm4, %ymm10, %ymm5, %ymm4
	vshufps	$136, %ymm1, %ymm4, %ymm1
	vpcmpgtq	%ymm10, %ymm2, %ymm4
	vblendvpd	%ymm4, %ymm10, %ymm2, %ymm2
	vpcmpgtq	%ymm10, %ymm6, %ymm4
	vblendvpd	%ymm4, %ymm10, %ymm6, %ymm4
	vshufps	$136, %ymm2, %ymm4, %ymm2
	vpcmpgtq	%ymm10, %ymm3, %ymm4
	vblendvpd	%ymm4, %ymm10, %ymm3, %ymm3
	vpcmpgtq	%ymm10, %ymm7, %ymm4
	vblendvpd	%ymm4, %ymm10, %ymm7, %ymm4
	vshufps	$136, %ymm3, %ymm4, %ymm3
	vpermpd	$216, %ymm0, %ymm0
	vpermpd	$216, %ymm1, %ymm1
	vpermpd	$216, %ymm2, %ymm2
	vpermpd	$216, %ymm3, %ymm3
	vmovups	%ymm0, 128(%r14)
	vmovups	%ymm1, 160(%r14)
	vmovups	%ymm2, 192(%r14)
	vmovups	%ymm3, 224(%r14)
	cmpq	232(%rsp), %r11
	jle	.LBB0_40
	cmpq	$4, %r10
	jge	.LBB0_31
	xorl	%ecx, %ecx
	jmp	.LBB0_30
	.p2align	4
.LBB0_31:
	cmpq	$32, %r10
	jae	.LBB0_33
	xorl	%ecx, %ecx
	jmp	.LBB0_37
.LBB0_33:
	movq	%rbx, %rcx
	movabsq	$9223372036854775776, %rax
	andq	%rax, %rcx
	xorl	%eax, %eax
	.p2align	4
.LBB0_34:
	vmovdqu	%ymm11, -96(%r9,%rax,4)
	vmovdqu	%ymm11, -64(%r9,%rax,4)
	vmovdqu	%ymm11, -32(%r9,%rax,4)
	vmovdqu	%ymm11, (%r9,%rax,4)
	addq	$32, %rax
	cmpq	%rax, %rcx
	jne	.LBB0_34
	cmpq	%rcx, %rbx
	je	.LBB0_40
	testb	$28, %bl
	je	.LBB0_30
.LBB0_37:
	movq	%rcx, %r15
	movq	%rbx, %rax
	movabsq	$9223372036854775804, %rcx
	andq	%rcx, %rax
	movabsq	$9223372036854775776, %rcx
	addq	$28, %rcx
	andq	%rbx, %rcx
	.p2align	4
.LBB0_38:
	vmovdqu	%xmm11, (%r8,%r15,4)
	addq	$4, %r15
	cmpq	%r15, %rax
	jne	.LBB0_38
	jmp	.LBB0_39
	.p2align	4
.LBB0_30:
	movl	%ebp, (%r8,%rcx,4)
	incq	%rcx
.LBB0_39:
	cmpq	%rcx, %rbx
	jne	.LBB0_30
.LBB0_40:
	vmovdqu	(%r14), %xmm0
	vpminud	16(%r14), %xmm0, %xmm0
	vpminud	32(%r14), %xmm0, %xmm0
	vpminud	48(%r14), %xmm0, %xmm0
	vpminud	64(%r14), %xmm0, %xmm0
	vpminud	80(%r14), %xmm0, %xmm0
	vpminud	96(%r14), %xmm0, %xmm0
	vpminud	112(%r14), %xmm0, %xmm0
	vpminud	128(%r14), %xmm0, %xmm0
	vpminud	144(%r14), %xmm0, %xmm0
	vpminud	160(%r14), %xmm0, %xmm0
	vpminud	176(%r14), %xmm0, %xmm0
	vpminud	192(%r14), %xmm0, %xmm0
	vpminud	208(%r14), %xmm0, %xmm0
	vpminud	224(%r14), %xmm0, %xmm0
	vpminud	240(%r14), %xmm0, %xmm0
	vpshufd	$78, %xmm0, %xmm1
	vpminud	%xmm1, %xmm0, %xmm0
	vpshufd	$57, %xmm0, %xmm1
	vpminud	%xmm1, %xmm0, %xmm0
	vmovd	%xmm0, %eax
	cmpq	224(%rsp), %rax
	jge	.LBB0_42
	movl	(%r14), %eax
	movl	4(%r14), %edi
	movl	8(%r14), %ebx
	movl	12(%r14), %r15d
	movl	16(%r14), %ebp
	movl	20(%r14), %r13d
	movl	24(%r14), %ecx
	vmovd	(%r12,%rax,4), %xmm0
	vpinsrd	$1, (%r12,%rdi,4), %xmm0, %xmm0
	vpinsrd	$2, (%r12,%rbx,4), %xmm0, %xmm0
	movl	28(%r14), %eax
	vpinsrd	$3, (%r12,%r15,4), %xmm0, %xmm0
	vmovd	(%r12,%rbp,4), %xmm1
	vpinsrd	$1, (%r12,%r13,4), %xmm1, %xmm1
	vpinsrd	$2, (%r12,%rcx,4), %xmm1, %xmm1
	vpinsrd	$3, (%r12,%rax,4), %xmm1, %xmm1
	movq	480(%rsp), %rsi
	vmovdqu	%xmm1, 16(%rsi)
	vmovdqu	%xmm0, (%rsi)
	movl	32(%r14), %eax
	movl	36(%r14), %ecx
	movl	40(%r14), %edi
	movl	44(%r14), %ebx
	movl	48(%r14), %r15d
	movl	52(%r14), %r13d
	movl	56(%r14), %ebp
	vmovd	(%r12,%rax,4), %xmm0
	vpinsrd	$1, (%r12,%rcx,4), %xmm0, %xmm0
	vpinsrd	$2, (%r12,%rdi,4), %xmm0, %xmm0
	movl	60(%r14), %eax
	vpinsrd	$3, (%r12,%rbx,4), %xmm0, %xmm0
	vmovd	(%r12,%r15,4), %xmm1
	vpinsrd	$1, (%r12,%r13,4), %xmm1, %xmm1
	vpinsrd	$2, (%r12,%rbp,4), %xmm1, %xmm1
	vpinsrd	$3, (%r12,%rax,4), %xmm1, %xmm1
	vmovdqu	%xmm1, 48(%rsi)
	vmovdqu	%xmm0, 32(%rsi)
	movl	64(%r14), %eax
	movl	68(%r14), %ecx
	movl	72(%r14), %edi
	movl	76(%r14), %ebx
	movl	80(%r14), %r15d
	movl	84(%r14), %r13d
	movl	88(%r14), %ebp
	vmovd	(%r12,%rax,4), %xmm0
	vpinsrd	$1, (%r12,%rcx,4), %xmm0, %xmm0
	vpinsrd	$2, (%r12,%rdi,4), %xmm0, %xmm0
	movl	92(%r14), %eax
	vpinsrd	$3, (%r12,%rbx,4), %xmm0, %xmm0
	vmovd	(%r12,%r15,4), %xmm1
	vpinsrd	$1, (%r12,%r13,4), %xmm1, %xmm1
	vpinsrd	$2, (%r12,%rbp,4), %xmm1, %xmm1
	vpinsrd	$3, (%r12,%rax,4), %xmm1, %xmm1
	vmovdqu	%xmm1, 80(%rsi)
	vmovdqu	%xmm0, 64(%rsi)
	movl	96(%r14), %eax
	movl	100(%r14), %ecx
	movl	104(%r14), %edi
	movl	108(%r14), %ebx
	movl	112(%r14), %r15d
	movl	116(%r14), %r13d
	movl	120(%r14), %ebp
	vmovd	(%r12,%rax,4), %xmm0
	vpinsrd	$1, (%r12,%rcx,4), %xmm0, %xmm0
	vpinsrd	$2, (%r12,%rdi,4), %xmm0, %xmm0
	movl	124(%r14), %eax
	vpinsrd	$3, (%r12,%rbx,4), %xmm0, %xmm0
	vmovd	(%r12,%r15,4), %xmm1
	vpinsrd	$1, (%r12,%r13,4), %xmm1, %xmm1
	vpinsrd	$2, (%r12,%rbp,4), %xmm1, %xmm1
	vpinsrd	$3, (%r12,%rax,4), %xmm1, %xmm1
	vmovdqu	%xmm1, 112(%rsi)
	vmovdqu	%xmm0, 96(%rsi)
	movl	128(%r14), %eax
	movl	132(%r14), %ecx
	movl	136(%r14), %edi
	movl	140(%r14), %ebx
	movl	144(%r14), %r15d
	movl	148(%r14), %r13d
	movl	152(%r14), %ebp
	vmovd	(%r12,%rax,4), %xmm0
	vpinsrd	$1, (%r12,%rcx,4), %xmm0, %xmm0
	vpinsrd	$2, (%r12,%rdi,4), %xmm0, %xmm0
	movl	156(%r14), %eax
	vpinsrd	$3, (%r12,%rbx,4), %xmm0, %xmm0
	vmovd	(%r12,%r15,4), %xmm1
	vpinsrd	$1, (%r12,%r13,4), %xmm1, %xmm1
	vpinsrd	$2, (%r12,%rbp,4), %xmm1, %xmm1
	vpinsrd	$3, (%r12,%rax,4), %xmm1, %xmm1
	vmovdqu	%xmm1, 144(%rsi)
	vmovdqu	%xmm0, 128(%rsi)
	movl	160(%r14), %eax
	movl	164(%r14), %ecx
	movl	168(%r14), %edi
	movl	172(%r14), %ebx
	movl	176(%r14), %r15d
	movl	180(%r14), %r13d
	movl	184(%r14), %ebp
	vmovd	(%r12,%rax,4), %xmm0
	vpinsrd	$1, (%r12,%rcx,4), %xmm0, %xmm0
	vpinsrd	$2, (%r12,%rdi,4), %xmm0, %xmm0
	movl	188(%r14), %eax
	vpinsrd	$3, (%r12,%rbx,4), %xmm0, %xmm0
	vmovd	(%r12,%r15,4), %xmm1
	vpinsrd	$1, (%r12,%r13,4), %xmm1, %xmm1
	vpinsrd	$2, (%r12,%rbp,4), %xmm1, %xmm1
	vpinsrd	$3, (%r12,%rax,4), %xmm1, %xmm1
	vmovdqu	%xmm1, 176(%rsi)
	vmovdqu	%xmm0, 160(%rsi)
	movl	192(%r14), %eax
	movl	196(%r14), %ecx
	movl	200(%r14), %edi
	movl	204(%r14), %ebx
	movl	208(%r14), %r15d
	movl	212(%r14), %r13d
	movl	216(%r14), %ebp
	vmovd	(%r12,%rax,4), %xmm0
	vpinsrd	$1, (%r12,%rcx,4), %xmm0, %xmm0
	vpinsrd	$2, (%r12,%rdi,4), %xmm0, %xmm0
	movl	220(%r14), %eax
	vpinsrd	$3, (%r12,%rbx,4), %xmm0, %xmm0
	vmovd	(%r12,%r15,4), %xmm1
	vpinsrd	$1, (%r12,%r13,4), %xmm1, %xmm1
	vpinsrd	$2, (%r12,%rbp,4), %xmm1, %xmm1
	vpinsrd	$3, (%r12,%rax,4), %xmm1, %xmm1
	vmovdqu	%xmm1, 208(%rsi)
	vmovdqu	%xmm0, 192(%rsi)
	movl	224(%r14), %eax
	movl	228(%r14), %ecx
	movl	232(%r14), %edi
	movl	236(%r14), %ebx
	movl	240(%r14), %r15d
	movl	244(%r14), %r13d
	movl	248(%r14), %ebp
	vmovd	(%r12,%rax,4), %xmm0
	vpinsrd	$1, (%r12,%rcx,4), %xmm0, %xmm0
	vpinsrd	$2, (%r12,%rdi,4), %xmm0, %xmm0
	movl	252(%r14), %eax
	vpinsrd	$3, (%r12,%rbx,4), %xmm0, %xmm0
	vmovd	(%r12,%r15,4), %xmm1
	vpinsrd	$1, (%r12,%r13,4), %xmm1, %xmm1
	movq	216(%rsp), %r13
	vpinsrd	$2, (%r12,%rbp,4), %xmm1, %xmm1
	movl	52(%rsp), %ebp
	vpinsrd	$3, (%r12,%rax,4), %xmm1, %xmm1
	vmovdqu	%xmm1, 240(%rsi)
	vmovdqu	%xmm0, 224(%rsi)
	movq	272(%rsp), %rcx
	vmovups	(%rcx,%r11,4), %ymm0
	vmovups	32(%rcx,%r11,4), %ymm1
	vmovups	64(%rcx,%r11,4), %ymm2
	vmovups	96(%rcx,%r11,4), %ymm3
	vaddps	(%rsi), %ymm0, %ymm0
	vaddps	32(%rsi), %ymm1, %ymm1
	vaddps	64(%rsi), %ymm2, %ymm2
	vaddps	96(%rsi), %ymm3, %ymm3
	vmovups	%ymm0, (%rcx,%r11,4)
	vmovups	%ymm1, 32(%rcx,%r11,4)
	vmovups	%ymm2, 64(%rcx,%r11,4)
	vmovups	%ymm3, 96(%rcx,%r11,4)
	vmovups	128(%rcx,%r11,4), %ymm0
	vmovups	160(%rcx,%r11,4), %ymm1
	vmovups	192(%rcx,%r11,4), %ymm4
	vmovups	224(%rcx,%r11,4), %ymm5
	vaddps	128(%rsi), %ymm0, %ymm3
	vaddps	160(%rsi), %ymm1, %ymm2
	vaddps	192(%rsi), %ymm4, %ymm1
	vaddps	224(%rsi), %ymm5, %ymm0
	movq	8(%rsp), %rax
	vpmovzxbd	(%rax,%r11), %ymm4
	vpmovzxbd	8(%rax,%r11), %ymm5
	vcvtdq2pd	%xmm4, %ymm6
	vextracti128	$1, %ymm4, %xmm4
	vcvtdq2pd	%xmm4, %ymm4
	vcvtdq2pd	%xmm5, %ymm7
	vextracti128	$1, %ymm5, %xmm5
	vcvtdq2pd	%xmm5, %ymm5
	vcvtps2pd	(%rsi), %ymm8
	vcvtps2pd	16(%rsi), %ymm9
	vmulpd	%ymm6, %ymm8, %ymm6
	vcvtps2pd	32(%rsi), %ymm8
	vmulpd	%ymm4, %ymm9, %ymm4
	vcvtps2pd	48(%rsi), %ymm9
	vmulpd	%ymm7, %ymm8, %ymm7
	vmulpd	%ymm5, %ymm9, %ymm5
	vcvtpd2ps	%ymm6, %xmm6
	vcvtpd2ps	%ymm4, %xmm4
	vcvtpd2ps	%ymm7, %xmm7
	vinsertf128	$1, %xmm4, %ymm6, %ymm4
	vcvtpd2ps	%ymm5, %xmm5
	vinsertf128	$1, %xmm5, %ymm7, %ymm5
	movq	240(%rsp), %rbx
	vaddps	(%rbx,%r11,4), %ymm4, %ymm4
	vaddps	32(%rbx,%r11,4), %ymm5, %ymm5
	vpmovzxbd	16(%rax,%r11), %ymm6
	vpmovzxbd	24(%rax,%r11), %ymm7
	vmovups	%ymm3, 128(%rcx,%r11,4)
	vcvtdq2pd	%xmm6, %ymm3
	vextracti128	$1, %ymm6, %xmm6
	vcvtdq2pd	%xmm6, %ymm6
	vcvtdq2pd	%xmm7, %ymm8
	vmovups	%ymm2, 160(%rcx,%r11,4)
	vextracti128	$1, %ymm7, %xmm2
	vcvtdq2pd	%xmm2, %ymm2
	vmovups	%ymm4, (%rbx,%r11,4)
	vcvtps2pd	64(%rsi), %ymm4
	vmovups	%ymm5, 32(%rbx,%r11,4)
	vcvtps2pd	80(%rsi), %ymm5
	vmulpd	%ymm4, %ymm3, %ymm3
	vcvtps2pd	96(%rsi), %ymm4
	vmulpd	%ymm5, %ymm6, %ymm5
	vcvtps2pd	112(%rsi), %ymm6
	vmulpd	%ymm4, %ymm8, %ymm4
	vmulpd	%ymm6, %ymm2, %ymm2
	vcvtpd2ps	%ymm3, %xmm3
	vcvtpd2ps	%ymm5, %xmm5
	vcvtpd2ps	%ymm4, %xmm4
	vinsertf128	$1, %xmm5, %ymm3, %ymm3
	vcvtpd2ps	%ymm2, %xmm2
	vinsertf128	$1, %xmm2, %ymm4, %ymm2
	vaddps	64(%rbx,%r11,4), %ymm3, %ymm3
	vaddps	96(%rbx,%r11,4), %ymm2, %ymm2
	vpmovzxbd	32(%rax,%r11), %ymm4
	vpmovzxbd	40(%rax,%r11), %ymm5
	vmovups	%ymm1, 192(%rcx,%r11,4)
	vcvtdq2pd	%xmm4, %ymm1
	vextracti128	$1, %ymm4, %xmm4
	vcvtdq2pd	%xmm4, %ymm4
	vcvtdq2pd	%xmm5, %ymm6
	vmovups	%ymm0, 224(%rcx,%r11,4)
	vextracti128	$1, %ymm5, %xmm0
	vcvtdq2pd	%xmm0, %ymm0
	vmovups	%ymm3, 64(%rbx,%r11,4)
	vcvtps2pd	128(%rsi), %ymm3
	vmovups	%ymm2, 96(%rbx,%r11,4)
	vcvtps2pd	144(%rsi), %ymm2
	vmulpd	%ymm3, %ymm1, %ymm1
	vcvtps2pd	160(%rsi), %ymm3
	vmulpd	%ymm2, %ymm4, %ymm2
	vcvtps2pd	176(%rsi), %ymm4
	vmulpd	%ymm3, %ymm6, %ymm3
	vmulpd	%ymm4, %ymm0, %ymm0
	vcvtpd2ps	%ymm1, %xmm1
	vcvtpd2ps	%ymm2, %xmm2
	vcvtpd2ps	%ymm3, %xmm3
	vinsertf128	$1, %xmm2, %ymm1, %ymm1
	vcvtpd2ps	%ymm0, %xmm0
	vinsertf128	$1, %xmm0, %ymm3, %ymm0
	vaddps	128(%rbx,%r11,4), %ymm1, %ymm1
	vaddps	160(%rbx,%r11,4), %ymm0, %ymm0
	vpmovzxbd	48(%rax,%r11), %ymm2
	vpmovzxbd	56(%rax,%r11), %ymm3
	vmovups	%ymm1, 128(%rbx,%r11,4)
	vcvtdq2pd	%xmm2, %ymm1
	vextracti128	$1, %ymm2, %xmm2
	vcvtdq2pd	%xmm2, %ymm2
	vcvtdq2pd	%xmm3, %ymm4
	vmovups	%ymm0, 160(%rbx,%r11,4)
	vextracti128	$1, %ymm3, %xmm0
	vcvtdq2pd	%xmm0, %ymm0
	vcvtps2pd	192(%rsi), %ymm3
	vmulpd	%ymm3, %ymm1, %ymm1
	vcvtps2pd	208(%rsi), %ymm3
	vmulpd	%ymm3, %ymm2, %ymm2
	vcvtps2pd	224(%rsi), %ymm3
	vmulpd	%ymm3, %ymm4, %ymm3
	vcvtps2pd	240(%rsi), %ymm4
	movq	464(%rsp), %rdi
	vmulpd	%ymm4, %ymm0, %ymm0
	vcvtpd2ps	%ymm1, %xmm1
	vcvtpd2ps	%ymm2, %xmm2
	vcvtpd2ps	%ymm3, %xmm3
	vcvtpd2ps	%ymm0, %xmm0
	vinsertf128	$1, %xmm2, %ymm1, %ymm1
	vinsertf128	$1, %xmm0, %ymm3, %ymm0
	vaddps	192(%rbx,%r11,4), %ymm1, %ymm1
	vaddps	224(%rbx,%r11,4), %ymm0, %ymm0
	vmovups	%ymm1, 192(%rbx,%r11,4)
	vmovups	%ymm0, 224(%rbx,%r11,4)
	jmp	.LBB0_42
.LBB0_11:
	vpxor	%xmm2, %xmm2, %xmm2
	movl	$1, %ecx
	movq	32(%rsp), %rdx
.LBB0_12:
	leaq	-1(%rcx), %rax
	cmpq	104(%rsp), %rax
	jae	.LBB0_20
	vmovdqu	-4(%rbx,%rcx,4), %xmm0
.LBB0_21:
	vpslldq	$4, %xmm0, %xmm1
	vpaddd	%xmm0, %xmm1, %xmm0
	vpslldq	$8, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm1
	vpaddd	%xmm2, %xmm1, %xmm0
	cmpq	96(%rsp), %rcx
	jae	.LBB0_23
	vmovdqu	%xmm0, (%rdi,%rcx,4)
.LBB0_24:
	vpshufd	$255, %xmm1, %xmm0
	vpaddd	%xmm2, %xmm0, %xmm2
	addq	$4, %rcx
	decq	%rdx
	jne	.LBB0_12
	jmp	.LBB0_25
.LBB0_20:
	movq	%rbx, %rdi
	movq	456(%rsp), %rsi
	movq	%rcx, 8(%rsp)
	movq	%rdx, 24(%rsp)
	movq	%rax, %rdx
	vmovdqu	%ymm10, 272(%rsp)
	vmovdqu	%ymm11, 240(%rsp)
	vmovdqa	%xmm2, 80(%rsp)
	vzeroupper
	callq	ouro.sixteen.i32
	movq	24(%rsp), %rdx
	movq	8(%rsp), %rcx
	vmovdqa	80(%rsp), %xmm2
	movq	464(%rsp), %rdi
	vmovdqu	240(%rsp), %ymm11
	vmovdqu	272(%rsp), %ymm10
	jmp	.LBB0_21
.LBB0_23:
	movq	472(%rsp), %rsi
	movq	%rcx, 8(%rsp)
	movq	%rdx, 24(%rsp)
	movq	8(%rsp), %rdx
	vmovdqu	%ymm10, 272(%rsp)
	vmovdqu	%ymm11, 240(%rsp)
	vmovdqa	%xmm2, 80(%rsp)
	vmovdqa	%xmm1, 304(%rsp)
	vzeroupper
	callq	ouro.lay.sixteen.i32
	vmovdqa	304(%rsp), %xmm1
	movq	24(%rsp), %rdx
	movq	8(%rsp), %rcx
	vmovdqa	80(%rsp), %xmm2
	movq	464(%rsp), %rdi
	vmovdqu	240(%rsp), %ymm11
	vmovdqu	272(%rsp), %ymm10
	jmp	.LBB0_24
.LBB0_44:
	addq	$328, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_nlbox_avx2, .Lfunc_end0-ouro_nlbox_avx2
	.section	.text.unlikely.,"ax",@progbits
	.p2align	4
	.type	ouro.sixteen.i32,@function
ouro.sixteen.i32:
	vpxor	%xmm0, %xmm0, %xmm0
	cmpq	%rsi, %rdx
	jae	.LBB1_2
	vmovd	(%rdi,%rdx,4), %xmm0
.LBB1_2:
	leaq	1(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_4
	vpinsrd	$1, 4(%rdi,%rdx,4), %xmm0, %xmm0
.LBB1_4:
	leaq	2(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_6
	vpinsrd	$2, 8(%rdi,%rdx,4), %xmm0, %xmm0
.LBB1_6:
	leaq	3(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB1_8
	vpinsrd	$3, 12(%rdi,%rdx,4), %xmm0, %xmm0
.LBB1_8:
	retq
.Lfunc_end1:
	.size	ouro.sixteen.i32, .Lfunc_end1-ouro.sixteen.i32
	.p2align	4
	.type	ouro.lay.sixteen.i32,@function
ouro.lay.sixteen.i32:
	cmpq	%rsi, %rdx
	jae	.LBB2_2
	vmovss	%xmm0, (%rdi,%rdx,4)
.LBB2_2:
	leaq	1(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_4
	vextractps	$1, %xmm0, 4(%rdi,%rdx,4)
.LBB2_4:
	leaq	2(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_6
	vextractps	$2, %xmm0, 8(%rdi,%rdx,4)
.LBB2_6:
	leaq	3(%rdx), %rax
	cmpq	%rsi, %rax
	jae	.LBB2_8
	vextractps	$3, %xmm0, 12(%rdi,%rdx,4)
.LBB2_8:
	retq
.Lfunc_end2:
	.size	ouro.lay.sixteen.i32, .Lfunc_end2-ouro.lay.sixteen.i32
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
