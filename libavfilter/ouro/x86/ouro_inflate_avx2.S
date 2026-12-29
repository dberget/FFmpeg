/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_1:
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.section	.rodata,"a",@progbits
	.p2align	1, 0x0
.LCPI0_2:
	.short	255
	.text
	.globl	ouro_inflate_avx2
	.p2align	4
	.type	ouro_inflate_avx2,@function
ouro_inflate_avx2:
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
	movl	$255, %eax
	cmovll	%ecx, %eax
	movl	%eax, -44(%rsp)
	testq	%rsi, %rsi
	je	.LBB0_15
	movq	168(%rsp), %r13
	movq	136(%rsp), %r14
	movq	120(%rsp), %r15
	movq	104(%rsp), %r11
	movq	88(%rsp), %rcx
	movq	72(%rsp), %rax
	movq	56(%rsp), %rbx
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%r12d, %r12d
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710624, %r10
	cmpq	$32, %rsi
	jae	.LBB0_5
	xorl	%r12d, %r12d
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %r12
	andq	%r10, %r12
	vmovd	-44(%rsp), %xmm0
	vpbroadcastw	%xmm0, %ymm0
	xorl	%r9d, %r9d
	vpbroadcastw	.LCPI0_2(%rip), %ymm1
	.p2align	4
.LBB0_6:
	vmovdqu	(%rdi,%r9), %ymm2
	vpmovzxbw	16(%rdx,%r9), %ymm3
	vpmovzxbw	(%rdx,%r9), %ymm4
	vpmovzxbw	16(%r8,%r9), %ymm5
	vpmovzxbw	(%r8,%r9), %ymm6
	vpaddw	%ymm3, %ymm5, %ymm3
	vpaddw	%ymm4, %ymm6, %ymm4
	vpmovzxbw	(%rbx,%r9), %ymm5
	vpmovzxbw	16(%rbx,%r9), %ymm6
	vpmovzxbw	16(%rax,%r9), %ymm7
	vpaddw	%ymm7, %ymm6, %ymm6
	vpaddw	%ymm6, %ymm3, %ymm3
	vpmovzxbw	(%rax,%r9), %ymm6
	vpaddw	%ymm6, %ymm5, %ymm5
	vpaddw	%ymm5, %ymm4, %ymm4
	vpmovzxbw	(%rcx,%r9), %ymm5
	vpmovzxbw	16(%rcx,%r9), %ymm6
	vpmovzxbw	16(%r11,%r9), %ymm7
	vpaddw	%ymm7, %ymm6, %ymm6
	vpmovzxbw	(%r11,%r9), %ymm7
	vpaddw	%ymm7, %ymm5, %ymm5
	vpmovzxbw	(%r15,%r9), %ymm7
	vpaddw	%ymm7, %ymm5, %ymm5
	vpaddw	%ymm5, %ymm4, %ymm4
	vpmovzxbw	16(%r15,%r9), %ymm5
	vpaddw	%ymm5, %ymm6, %ymm5
	vpaddw	%ymm5, %ymm3, %ymm3
	vpmovzxbw	16(%r14,%r9), %ymm5
	vpmovzxbw	(%r14,%r9), %ymm6
	vpaddw	%ymm5, %ymm3, %ymm3
	vpaddw	%ymm6, %ymm4, %ymm4
	vpsrlw	$3, %ymm3, %ymm3
	vpsrlw	$3, %ymm4, %ymm4
	vpackuswb	%ymm3, %ymm4, %ymm3
	vpermq	$216, %ymm3, %ymm3
	vpmovzxbw	16(%rdi,%r9), %ymm4
	vpmaxub	%ymm2, %ymm3, %ymm3
	vpmovzxbw	%xmm2, %ymm2
	vpaddw	%ymm2, %ymm0, %ymm2
	vpaddw	%ymm4, %ymm0, %ymm4
	vpminuw	%ymm1, %ymm4, %ymm4
	vpminuw	%ymm1, %ymm2, %ymm2
	vpackuswb	%ymm4, %ymm2, %ymm2
	vpermq	$216, %ymm2, %ymm2
	vpminub	%ymm2, %ymm3, %ymm2
	vmovdqu	%ymm2, (%r13,%r9)
	addq	$32, %r9
	cmpq	%r9, %r12
	jne	.LBB0_6
	cmpq	%r12, %rsi
	je	.LBB0_15
	testb	$24, %sil
	je	.LBB0_12
.LBB0_9:
	addq	$24, %r10
	movq	%rsi, -8(%rsp)
	andq	%rsi, %r10
	vmovd	-44(%rsp), %xmm0
	vpbroadcastw	%xmm0, %xmm0
	vmovdqa	.LCPI0_1(%rip), %xmm1
	movq	%rdi, -16(%rsp)
	movq	%rdi, %rbp
	movq	%rdx, -40(%rsp)
	movq	%r8, -32(%rsp)
	movq	%r10, %rsi
	movq	%r15, %r10
	movq	%rbx, %r15
	movq	%r14, %rdi
	movq	%rax, %r14
	movq	%rcx, %rbx
	movq	%r13, %r9
	movq	%rsi, -24(%rsp)
	movq	%rsi, %r13
	.p2align	4
.LBB0_10:
	vpmovzxbw	(%rdx,%r12), %xmm2
	vpmovzxbw	(%r8,%r12), %xmm3
	vpaddw	%xmm2, %xmm3, %xmm2
	vpmovzxbw	(%r15,%r12), %xmm3
	vpmovzxbw	(%r14,%r12), %xmm4
	vmovq	(%rbp,%r12), %xmm5
	vpaddw	%xmm4, %xmm3, %xmm3
	vpmovzxbw	(%rbx,%r12), %xmm4
	vpaddw	%xmm3, %xmm2, %xmm2
	vpmovzxbw	(%r11,%r12), %xmm3
	vpaddw	%xmm3, %xmm4, %xmm3
	vpmovzxbw	(%r10,%r12), %xmm4
	vpaddw	%xmm4, %xmm3, %xmm3
	vpaddw	%xmm3, %xmm2, %xmm2
	vpmovzxbw	(%rdi,%r12), %xmm3
	vpaddw	%xmm3, %xmm2, %xmm2
	vpsrlw	$3, %xmm2, %xmm2
	vpackuswb	%xmm2, %xmm2, %xmm2
	vpmaxub	%xmm5, %xmm2, %xmm2
	vpmovzxbw	%xmm5, %xmm3
	vpaddw	%xmm3, %xmm0, %xmm3
	vpminuw	%xmm1, %xmm3, %xmm3
	vpackuswb	%xmm3, %xmm3, %xmm3
	vpminub	%xmm3, %xmm2, %xmm2
	vmovq	%xmm2, (%r9,%r12)
	addq	$-8, %r13
	addq	$8, %r9
	addq	$8, %rdi
	addq	$8, %r10
	addq	$8, %r11
	addq	$8, %rbx
	addq	$8, %r14
	addq	$8, %r15
	addq	$8, %r8
	addq	$8, %rdx
	addq	$8, %rbp
	cmpq	%r13, %r12
	jne	.LBB0_10
	movq	-24(%rsp), %rdx
	movq	%rdx, %r12
	movq	-8(%rsp), %rsi
	cmpq	%rdx, %rsi
	movq	-32(%rsp), %r8
	movq	-40(%rsp), %rdx
	movq	-16(%rsp), %rdi
	movq	168(%rsp), %r13
	movq	136(%rsp), %r14
	movq	120(%rsp), %r15
	movq	104(%rsp), %r11
	movq	56(%rsp), %rbx
	jne	.LBB0_12
.LBB0_15:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
	.p2align	4
.LBB0_14:
	cmpb	%r11b, %r10b
	cmovael	%r11d, %r10d
	movb	%r10b, (%r13,%r12)
	decq	%rsi
	incq	%r13
	incq	%r14
	incq	%r15
	movq	%rcx, %r11
	incq	%r11
	movq	%rax, %rcx
	incq	%rcx
	movq	-32(%rsp), %rax
	incq	%rax
	movq	-40(%rsp), %rbx
	incq	%rbx
	incq	%r8
	incq	%rdx
	incq	%rdi
	cmpq	%rsi, %r12
	je	.LBB0_15
.LBB0_12:
	movq	%r11, %rbp
	movzbl	(%rdi,%r12), %r11d
	movzbl	(%rdx,%r12), %r9d
	movzbl	(%r8,%r12), %r10d
	addl	%r9d, %r10d
	movq	%rbx, -40(%rsp)
	movzbl	(%rbx,%r12), %ebx
	movq	%rax, -32(%rsp)
	movzbl	(%rax,%r12), %r9d
	addl	%ebx, %r9d
	addl	%r10d, %r9d
	movq	%rcx, %rax
	movzbl	(%rcx,%r12), %ebx
	movq	%rbp, %rcx
	movzbl	(%rbp,%r12), %r10d
	addl	%ebx, %r10d
	movzbl	(%r15,%r12), %ebx
	addl	%r10d, %ebx
	addl	%r9d, %ebx
	movzbl	(%r14,%r12), %r9d
	addl	%ebx, %r9d
	movzwl	%r9w, %r10d
	shrl	$3, %r10d
	cmpb	%r11b, %r10b
	cmovbew	%r11w, %r10w
	addl	-44(%rsp), %r11d
	movzwl	%r11w, %r9d
	cmpl	$255, %r9d
	jb	.LBB0_14
	movl	$255, %r11d
	jmp	.LBB0_14
.Lfunc_end0:
	.size	ouro_inflate_avx2, .Lfunc_end0-ouro_inflate_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
