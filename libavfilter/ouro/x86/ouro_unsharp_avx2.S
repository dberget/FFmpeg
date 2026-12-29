/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.long	1
	.long	2
	.zero	4
	.zero	4
.LCPI0_1:
	.long	4
	.long	6
	.zero	4
	.zero	4
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_2:
	.long	255
	.text
	.globl	ouro_unsharp_avx2
	.p2align	4
	.type	ouro_unsharp_avx2,@function
ouro_unsharp_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rsi, %rbx
	movq	120(%rsp), %r9
	movq	88(%rsp), %r14
	movl	(%r14), %eax
	movl	4(%r14), %ecx
	cmpl	$-131071, %eax
	movl	$-131072, %esi
	cmovgel	%eax, %esi
	cmpl	$327680, %esi
	movl	$327680, %r10d
	cmovll	%esi, %r10d
	cmpl	$5, %ecx
	movl	$4, %eax
	cmovll	%eax, %ecx
	cmpl	$8, %ecx
	movl	$8, %esi
	cmovll	%ecx, %esi
	movl	24(%r14), %ecx
	cmpl	$2, %ecx
	movl	$1, %r11d
	cmovgel	%ecx, %r11d
	cmpl	$4, %r11d
	cmovgel	%eax, %r11d
	movl	28(%r14), %eax
	cmpl	$3, %eax
	movl	$2, %ecx
	cmovgel	%eax, %ecx
	cmpl	$6, %ecx
	movl	$6, %eax
	cmovll	%ecx, %eax
	testq	%rbx, %rbx
	je	.LBB0_60
	movq	56(%rsp), %rcx
	vmovq	12(%r14), %xmm0
	vpmaxsd	.LCPI0_0(%rip), %xmm0, %xmm0
	vpminsd	.LCPI0_1(%rip), %xmm0, %xmm0
	vpshuflw	$232, %xmm0, %xmm0
	movl	20(%r14), %ebp
	cmpl	$0, 8(%r14)
	movl	%r10d, -24(%rsp)
	movq	%rsi, -8(%rsp)
	movl	%r11d, -28(%rsp)
	movl	%eax, -32(%rsp)
	movl	%ebp, -20(%rsp)
	jle	.LBB0_2
	movq	72(%rsp), %r14
	cmpq	$4, %rbx
	jae	.LBB0_16
	xorl	%esi, %esi
	jmp	.LBB0_25
.LBB0_60:
	movzwl	4(%r9), %eax
	movw	%ax, (%r9)
	movw	%ax, 2(%r9)
	movzwl	2(%r9,%rbx,2), %eax
	movw	%ax, 4(%r9,%rbx,2)
	movw	%ax, 6(%r9,%rbx,2)
	jmp	.LBB0_59
.LBB0_2:
	cmpq	$7, %rbx
	ja	.LBB0_4
	xorl	%edi, %edi
	jmp	.LBB0_13
.LBB0_16:
	movabsq	$281474976710640, %r12
	cmpq	$16, %rbx
	jae	.LBB0_18
	xorl	%esi, %esi
	jmp	.LBB0_22
.LBB0_4:
	movabsq	$281474976710640, %r14
	cmpq	$64, %rbx
	jae	.LBB0_6
	xorl	%edi, %edi
	jmp	.LBB0_10
.LBB0_18:
	movq	%rbx, %rsi
	andq	%r12, %rsi
	vpbroadcastw	%xmm0, %ymm1
	vpsrld	$16, %xmm0, %xmm2
	vpbroadcastw	%xmm2, %ymm2
	xorl	%eax, %eax
	.p2align	4
.LBB0_19:
	vpmovzxbw	(%rdi,%rax), %ymm3
	vpmovzxbw	(%r14,%rax), %ymm4
	vpaddw	%ymm3, %ymm4, %ymm3
	vpmovzxbw	(%rdx,%rax), %ymm4
	vpmovzxbw	(%rcx,%rax), %ymm5
	vpaddw	%ymm4, %ymm5, %ymm4
	vpmullw	%ymm1, %ymm4, %ymm4
	vpmovzxbw	(%r8,%rax), %ymm5
	vpmullw	%ymm5, %ymm2, %ymm5
	vpaddw	%ymm5, %ymm3, %ymm3
	vpaddw	%ymm3, %ymm4, %ymm3
	vmovdqu	%ymm3, 4(%r9,%rax,2)
	addq	$16, %rax
	cmpq	%rax, %rsi
	jne	.LBB0_19
	cmpq	%rsi, %rbx
	je	.LBB0_27
	testb	$12, %bl
	je	.LBB0_25
.LBB0_22:
	movq	%rsi, %r13
	addq	$12, %r12
	movq	%r12, %rsi
	movq	%rbx, -16(%rsp)
	andq	%rbx, %rsi
	vpbroadcastw	%xmm0, %xmm1
	vpshuflw	$85, %xmm0, %xmm2
	movq	%rsi, %r12
	subq	%r13, %r12
	leaq	(%r9,%r13,2), %rbp
	addq	$4, %rbp
	leaq	(%r8,%r13), %r10
	leaq	(%rcx,%r13), %rbx
	leaq	(%rdx,%r13), %rax
	leaq	(%r14,%r13), %r11
	addq	%rdi, %r13
	xorl	%r15d, %r15d
	.p2align	4
.LBB0_23:
	vmovd	(%r13,%r15), %xmm3
	vpmovzxbw	%xmm3, %xmm3
	vmovd	(%r11,%r15), %xmm4
	vpmovzxbw	%xmm4, %xmm4
	vpaddw	%xmm3, %xmm4, %xmm3
	vmovd	(%rax,%r15), %xmm4
	vpmovzxbw	%xmm4, %xmm4
	vmovd	(%rbx,%r15), %xmm5
	vpmovzxbw	%xmm5, %xmm5
	vpaddw	%xmm4, %xmm5, %xmm4
	vpmullw	%xmm1, %xmm4, %xmm4
	vmovd	(%r10,%r15), %xmm5
	vpmovzxbw	%xmm5, %xmm5
	vpmullw	%xmm5, %xmm2, %xmm5
	vpaddw	%xmm5, %xmm3, %xmm3
	vpaddw	%xmm3, %xmm4, %xmm3
	vmovq	%xmm3, (%rbp,%r15,2)
	addq	$4, %r15
	cmpq	%r15, %r12
	jne	.LBB0_23
	movq	-16(%rsp), %rbx
	cmpq	%rsi, %rbx
	je	.LBB0_27
.LBB0_25:
	movq	%rbx, %r12
	subq	%rsi, %r12
	leaq	(%r9,%rsi,2), %r13
	addq	$4, %r13
	leaq	(%r8,%rsi), %rbp
	addq	%rsi, %rcx
	addq	%rsi, %rdx
	addq	%rsi, %r14
	addq	%rsi, %rdi
	xorl	%eax, %eax
	.p2align	4
.LBB0_26:
	movzbl	(%rdi,%rax), %esi
	movzbl	(%r14,%rax), %r10d
	addl	%esi, %r10d
	movzbl	(%rdx,%rax), %esi
	movzbl	(%rcx,%rax), %r11d
	addl	%esi, %r11d
	vmovd	%r11d, %xmm1
	movzbl	(%rbp,%rax), %esi
	vpinsrw	$1, %esi, %xmm1, %xmm1
	vpmullw	%xmm0, %xmm1, %xmm1
	vmovd	%xmm1, %esi
	addl	%r10d, %esi
	vpextrw	$1, %xmm1, %r10d
	addl	%esi, %r10d
	movw	%r10w, (%r13,%rax,2)
	incq	%rax
	cmpq	%rax, %r12
	jne	.LBB0_26
	jmp	.LBB0_27
.LBB0_6:
	leaq	-48(%r14), %rdi
	andq	%rbx, %rdi
	vpbroadcastw	%xmm0, %ymm1
	vpsrld	$16, %xmm0, %xmm2
	vpbroadcastw	%xmm2, %ymm2
	xorl	%r15d, %r15d
	.p2align	4
.LBB0_7:
	vpmovzxbw	(%rdx,%r15), %ymm3
	vpmovzxbw	16(%rdx,%r15), %ymm4
	vpmovzxbw	32(%rdx,%r15), %ymm5
	vpmovzxbw	48(%rdx,%r15), %ymm6
	vpmovzxbw	(%rcx,%r15), %ymm7
	vpaddw	%ymm3, %ymm7, %ymm3
	vpmovzxbw	16(%rcx,%r15), %ymm7
	vpaddw	%ymm4, %ymm7, %ymm4
	vpmovzxbw	32(%rcx,%r15), %ymm7
	vpmovzxbw	48(%rcx,%r15), %ymm8
	vpaddw	%ymm5, %ymm7, %ymm5
	vpaddw	%ymm6, %ymm8, %ymm6
	vpmullw	%ymm1, %ymm3, %ymm3
	vpmullw	%ymm1, %ymm4, %ymm4
	vpmullw	%ymm1, %ymm5, %ymm5
	vpmullw	%ymm1, %ymm6, %ymm6
	vpmovzxbw	(%r8,%r15), %ymm7
	vpmovzxbw	16(%r8,%r15), %ymm8
	vpmovzxbw	32(%r8,%r15), %ymm9
	vpmovzxbw	48(%r8,%r15), %ymm10
	vpmullw	%ymm7, %ymm2, %ymm7
	vpaddw	%ymm7, %ymm3, %ymm3
	vpmullw	%ymm2, %ymm8, %ymm7
	vpaddw	%ymm7, %ymm4, %ymm4
	vpmullw	%ymm2, %ymm9, %ymm7
	vpaddw	%ymm7, %ymm5, %ymm5
	vpmullw	%ymm2, %ymm10, %ymm7
	vpaddw	%ymm7, %ymm6, %ymm6
	vmovdqu	%ymm3, 4(%r9,%r15,2)
	vmovdqu	%ymm4, 36(%r9,%r15,2)
	vmovdqu	%ymm5, 68(%r9,%r15,2)
	vmovdqu	%ymm6, 100(%r9,%r15,2)
	addq	$64, %r15
	cmpq	%r15, %rdi
	jne	.LBB0_7
	cmpq	%rdi, %rbx
	je	.LBB0_27
	testb	$56, %bl
	je	.LBB0_13
.LBB0_10:
	movq	%rdi, %rax
	addq	$8, %r14
	movq	%r14, %rdi
	andq	%rbx, %rdi
	vpbroadcastw	%xmm0, %xmm1
	vpshuflw	$85, %xmm0, %xmm2
	vpbroadcastq	%xmm2, %xmm2
	.p2align	4
.LBB0_11:
	vpmovzxbw	(%rdx,%rax), %xmm3
	vpmovzxbw	(%rcx,%rax), %xmm4
	vpaddw	%xmm3, %xmm4, %xmm3
	vpmullw	%xmm1, %xmm3, %xmm3
	vpmovzxbw	(%r8,%rax), %xmm4
	vpmullw	%xmm4, %xmm2, %xmm4
	vpaddw	%xmm4, %xmm3, %xmm3
	vmovdqu	%xmm3, 4(%r9,%rax,2)
	addq	$8, %rax
	cmpq	%rax, %rdi
	jne	.LBB0_11
.LBB0_12:
	cmpq	%rdi, %rbx
	je	.LBB0_27
.LBB0_13:
	movzbl	(%rdx,%rdi), %eax
	movzbl	(%rcx,%rdi), %esi
	addl	%eax, %esi
	vmovd	%esi, %xmm1
	movzbl	(%r8,%rdi), %eax
	vpinsrw	$1, %eax, %xmm1, %xmm1
	vpmullw	%xmm0, %xmm1, %xmm1
	vpsrld	$16, %xmm1, %xmm2
	vpaddw	%xmm2, %xmm1, %xmm1
	vpextrw	$0, %xmm1, 4(%r9,%rdi,2)
	incq	%rdi
	jmp	.LBB0_12
.LBB0_27:
	movq	-8(%rsp), %r12
	leal	-1(%r12), %ecx
	movb	$1, %al
	shlb	%cl, %al
	movzwl	4(%r9), %r15d
	movw	%r15w, (%r9)
	movw	%r15w, 2(%r9)
	movzwl	2(%r9,%rbx,2), %ecx
	movw	%cx, 4(%r9,%rbx,2)
	movw	%cx, 6(%r9,%rbx,2)
	movq	104(%rsp), %rdx
	movzbl	%al, %edi
	cmpl	$0, -20(%rsp)
	jle	.LBB0_28
	cmpq	$16, %rbx
	movl	-24(%rsp), %r11d
	movl	-28(%rsp), %ebp
	movl	-32(%rsp), %r13d
	jae	.LBB0_48
	xorl	%r14d, %r14d
	jmp	.LBB0_52
.LBB0_28:
	cmpq	$3, %rbx
	movl	-24(%rsp), %r10d
	movl	-28(%rsp), %r11d
	movl	-32(%rsp), %ebp
	ja	.LBB0_30
	xorl	%r14d, %r14d
	jmp	.LBB0_39
.LBB0_48:
	movabsq	$281474976710640, %r14
	andq	%rbx, %r14
	vmovd	%ebp, %xmm0
	vpbroadcastd	%xmm0, %ymm0
	vmovd	%r13d, %xmm1
	vpbroadcastd	%xmm1, %ymm1
	vmovd	%edi, %xmm2
	vpbroadcastd	%xmm2, %ymm2
	vmovd	%r12d, %xmm3
	vpbroadcastd	%xmm3, %ymm3
	vmovd	%r11d, %xmm4
	vpbroadcastd	%xmm4, %ymm4
	vmovd	%r15d, %xmm5
	vpslldq	$14, %xmm5, %xmm5
	vinserti128	$1, %xmm5, %ymm0, %ymm5
	xorl	%ecx, %ecx
	vpbroadcastd	.LCPI0_2(%rip), %ymm6
	.p2align	4
.LBB0_49:
	vmovdqa	%ymm5, %ymm7
	vpmovzxwd	24(%r9,%rcx,2), %ymm8
	vpmovzxwd	8(%r9,%rcx,2), %ymm9
	vmovdqu	2(%r9,%rcx,2), %ymm5
	vperm2i128	$33, %ymm5, %ymm7, %ymm7
	vpalignr	$14, %ymm7, %ymm5, %ymm7
	vextracti128	$1, %ymm7, %xmm10
	vpmovzxwd	%xmm10, %ymm10
	vpmovzxwd	%xmm7, %ymm7
	vpmovzxwd	18(%r9,%rcx,2), %ymm11
	vpmovzxwd	2(%r9,%rcx,2), %ymm12
	vpmovzxwd	22(%r9,%rcx,2), %ymm13
	vpaddd	%ymm11, %ymm13, %ymm11
	vpmovzxwd	6(%r9,%rcx,2), %ymm13
	vpaddd	%ymm12, %ymm13, %ymm12
	vpmulld	%ymm0, %ymm11, %ymm11
	vpmulld	%ymm0, %ymm12, %ymm12
	vpmovzxwd	20(%r9,%rcx,2), %ymm13
	vpmovzxwd	4(%r9,%rcx,2), %ymm14
	vpmulld	%ymm14, %ymm1, %ymm14
	vpmulld	%ymm13, %ymm1, %ymm13
	vpaddd	%ymm2, %ymm8, %ymm8
	vpaddd	%ymm10, %ymm8, %ymm8
	vpaddd	%ymm13, %ymm8, %ymm8
	vpaddd	%ymm11, %ymm8, %ymm8
	vpaddd	%ymm2, %ymm9, %ymm9
	vpaddd	%ymm7, %ymm9, %ymm7
	vpaddd	%ymm7, %ymm14, %ymm7
	vpaddd	%ymm7, %ymm12, %ymm7
	vpsrlvd	%ymm3, %ymm7, %ymm7
	vpsrlvd	%ymm3, %ymm8, %ymm8
	vpminud	%ymm6, %ymm8, %ymm8
	vpminud	%ymm6, %ymm7, %ymm7
	vpackusdw	%ymm8, %ymm7, %ymm7
	vpermq	$216, %ymm7, %ymm7
	vpmovzxbw	(%r8,%rcx), %ymm8
	vpsubw	%ymm7, %ymm8, %ymm7
	vextracti128	$1, %ymm7, %xmm9
	vpmovsxwd	%xmm9, %ymm9
	vpmovsxwd	%xmm7, %ymm7
	vpmulld	%ymm7, %ymm4, %ymm7
	vpmulld	%ymm9, %ymm4, %ymm9
	vpsrld	$16, %ymm9, %ymm9
	vpsrld	$16, %ymm7, %ymm7
	vpackusdw	%ymm9, %ymm7, %ymm7
	vpermq	$216, %ymm7, %ymm7
	vpaddw	%ymm7, %ymm8, %ymm7
	vextracti128	$1, %ymm7, %xmm8
	vpackuswb	%xmm8, %xmm7, %xmm7
	vmovdqu	%xmm7, (%rdx,%rcx)
	addq	$16, %rcx
	cmpq	%rcx, %r14
	jne	.LBB0_49
	cmpq	%r14, %rbx
	je	.LBB0_59
	vextracti128	$1, %ymm5, %xmm0
	vpextrw	$7, %xmm0, %r15d
	jmp	.LBB0_52
	.p2align	4
.LBB0_58:
	movb	%al, (%rdx,%r14)
	incq	%r14
	cmpq	%r14, %rbx
	je	.LBB0_59
.LBB0_52:
	movzwl	%r15w, %eax
	movzwl	8(%r9,%r14,2), %ecx
	movzwl	2(%r9,%r14,2), %r15d
	movzwl	6(%r9,%r14,2), %esi
	addl	%r15d, %esi
	imull	%ebp, %esi
	movzwl	4(%r9,%r14,2), %r10d
	imull	%r13d, %r10d
	addl	%edi, %eax
	addl	%ecx, %eax
	addl	%r10d, %eax
	addl	%esi, %eax
	movl	%r12d, %ecx
	shrl	%cl, %eax
	cmpl	$255, %eax
	jb	.LBB0_54
	movl	$255, %eax
.LBB0_54:
	movzbl	(%r8,%r14), %ecx
	movl	%ecx, %esi
	subl	%eax, %esi
	movswl	%si, %eax
	imull	%r11d, %eax
	shrl	$16, %eax
	addl	%ecx, %eax
	testw	%ax, %ax
	jle	.LBB0_55
	movswl	%ax, %ecx
	cmpl	$255, %ecx
	jl	.LBB0_58
	jmp	.LBB0_57
	.p2align	4
.LBB0_55:
	xorl	%eax, %eax
	movswl	%ax, %ecx
	cmpl	$255, %ecx
	jl	.LBB0_58
.LBB0_57:
	movl	$255, %eax
	jmp	.LBB0_58
.LBB0_30:
	movabsq	$281474976710640, %rcx
	vmovd	%r11d, %xmm0
	vmovd	%ebp, %xmm1
	vmovd	%edi, %xmm2
	vmovd	%r12d, %xmm3
	vmovd	%r10d, %xmm4
	cmpq	$16, %rbx
	jae	.LBB0_32
	xorl	%r14d, %r14d
	jmp	.LBB0_36
.LBB0_32:
	movq	%rbx, %r14
	andq	%rcx, %r14
	vpbroadcastd	%xmm0, %ymm5
	vpbroadcastd	%xmm1, %ymm6
	vpbroadcastd	%xmm2, %ymm7
	vpbroadcastd	%xmm3, %ymm8
	vpbroadcastd	%xmm4, %ymm9
	xorl	%r15d, %r15d
	vpbroadcastd	.LCPI0_2(%rip), %ymm10
	.p2align	4
.LBB0_33:
	vpmovzxwd	18(%r9,%r15,2), %ymm11
	vpmovzxwd	2(%r9,%r15,2), %ymm12
	vpmovzxwd	22(%r9,%r15,2), %ymm13
	vpaddd	%ymm11, %ymm13, %ymm11
	vpmovzxwd	6(%r9,%r15,2), %ymm13
	vpaddd	%ymm12, %ymm13, %ymm12
	vpmulld	%ymm5, %ymm11, %ymm11
	vpmulld	%ymm5, %ymm12, %ymm12
	vpmovzxwd	20(%r9,%r15,2), %ymm13
	vpmovzxwd	4(%r9,%r15,2), %ymm14
	vpmulld	%ymm14, %ymm6, %ymm14
	vpmulld	%ymm13, %ymm6, %ymm13
	vpaddd	%ymm7, %ymm13, %ymm13
	vpaddd	%ymm13, %ymm11, %ymm11
	vpaddd	%ymm7, %ymm14, %ymm13
	vpaddd	%ymm13, %ymm12, %ymm12
	vpsrlvd	%ymm8, %ymm12, %ymm12
	vpsrlvd	%ymm8, %ymm11, %ymm11
	vpminud	%ymm10, %ymm11, %ymm11
	vpminud	%ymm10, %ymm12, %ymm12
	vpackusdw	%ymm11, %ymm12, %ymm11
	vpermq	$216, %ymm11, %ymm11
	vpmovzxbw	(%r8,%r15), %ymm12
	vpsubw	%ymm11, %ymm12, %ymm11
	vextracti128	$1, %ymm11, %xmm13
	vpmovsxwd	%xmm13, %ymm13
	vpmovsxwd	%xmm11, %ymm11
	vpmulld	%ymm11, %ymm9, %ymm11
	vpmulld	%ymm13, %ymm9, %ymm13
	vpsrld	$16, %ymm13, %ymm13
	vpsrld	$16, %ymm11, %ymm11
	vpackusdw	%ymm13, %ymm11, %ymm11
	vpermq	$216, %ymm11, %ymm11
	vpaddw	%ymm12, %ymm11, %ymm11
	vextracti128	$1, %ymm11, %xmm12
	vpackuswb	%xmm12, %xmm11, %xmm11
	vmovdqu	%xmm11, (%rdx,%r15)
	addq	$16, %r15
	cmpq	%r15, %r14
	jne	.LBB0_33
	cmpq	%r14, %rbx
	je	.LBB0_59
	testb	$12, %bl
	je	.LBB0_39
.LBB0_36:
	movq	%r14, %r15
	addq	$12, %rcx
	movq	%rcx, %r14
	andq	%rbx, %r14
	vpbroadcastd	%xmm0, %xmm0
	vpbroadcastd	%xmm1, %xmm1
	vpbroadcastd	%xmm2, %xmm2
	vpbroadcastd	%xmm3, %xmm3
	vpbroadcastd	%xmm4, %xmm4
	vpbroadcastd	.LCPI0_2(%rip), %xmm5
	.p2align	4
.LBB0_37:
	vpmovzxwd	2(%r9,%r15,2), %xmm6
	vpmovzxwd	6(%r9,%r15,2), %xmm7
	vpaddd	%xmm6, %xmm7, %xmm6
	vpmulld	%xmm0, %xmm6, %xmm6
	vpmovzxwd	4(%r9,%r15,2), %xmm7
	vpmulld	%xmm7, %xmm1, %xmm7
	vpaddd	%xmm7, %xmm2, %xmm7
	vpaddd	%xmm7, %xmm6, %xmm6
	vpsrlvd	%xmm3, %xmm6, %xmm6
	vpminud	%xmm5, %xmm6, %xmm6
	vpackusdw	%xmm6, %xmm6, %xmm6
	vmovd	(%r8,%r15), %xmm7
	vpmovzxbw	%xmm7, %xmm7
	vpsubw	%xmm6, %xmm7, %xmm6
	vpmovsxwd	%xmm6, %xmm6
	vpmulld	%xmm6, %xmm4, %xmm6
	vpsrld	$16, %xmm6, %xmm6
	vpackusdw	%xmm6, %xmm6, %xmm6
	vpaddw	%xmm7, %xmm6, %xmm6
	vpackuswb	%xmm6, %xmm6, %xmm6
	vmovd	%xmm6, (%rdx,%r15)
	addq	$4, %r15
	cmpq	%r15, %r14
	jne	.LBB0_37
.LBB0_38:
	cmpq	%r14, %rbx
	je	.LBB0_59
.LBB0_39:
	movzwl	2(%r9,%r14,2), %eax
	movzwl	6(%r9,%r14,2), %ecx
	addl	%eax, %ecx
	imull	%r11d, %ecx
	movzwl	4(%r9,%r14,2), %eax
	imull	%ebp, %eax
	addl	%edi, %eax
	addl	%ecx, %eax
	movl	%r12d, %ecx
	shrl	%cl, %eax
	cmpl	$255, %eax
	jb	.LBB0_41
	movl	$255, %eax
.LBB0_41:
	movzbl	(%r8,%r14), %ecx
	movl	%ecx, %esi
	subl	%eax, %esi
	movswl	%si, %eax
	imull	%r10d, %eax
	shrl	$16, %eax
	addl	%ecx, %eax
	testw	%ax, %ax
	jg	.LBB0_43
	xorl	%eax, %eax
.LBB0_43:
	movswl	%ax, %ecx
	cmpl	$255, %ecx
	jl	.LBB0_45
	movl	$255, %eax
.LBB0_45:
	movb	%al, (%rdx,%r14)
	incq	%r14
	jmp	.LBB0_38
.LBB0_59:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_unsharp_avx2, .Lfunc_end0-ouro_unsharp_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
