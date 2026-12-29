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
	.globl	ouro_dilation_avx2
	.p2align	4
	.type	ouro_dilation_avx2,@function
ouro_dilation_avx2:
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
	movq	%rax, -40(%rsp)
	testq	%rsi, %rsi
	je	.LBB0_43
	movq	%rdx, %r9
	movq	168(%rsp), %r11
	movq	136(%rsp), %rbx
	movq	120(%rsp), %r14
	movq	104(%rsp), %r15
	movq	88(%rsp), %r13
	movq	72(%rsp), %rcx
	movq	56(%rsp), %rax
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
	vmovd	-40(%rsp), %xmm0
	vpbroadcastw	%xmm0, %ymm0
	xorl	%edx, %edx
	vpbroadcastw	.LCPI0_2(%rip), %ymm1
	.p2align	4
.LBB0_6:
	vmovdqu	(%rdi,%rdx), %ymm2
	vpmovzxbw	16(%rdi,%rdx), %ymm3
	vpmovzxbw	%xmm2, %ymm4
	vpaddw	%ymm4, %ymm0, %ymm4
	vpaddw	%ymm3, %ymm0, %ymm3
	vpminuw	%ymm1, %ymm3, %ymm3
	vpminuw	%ymm1, %ymm4, %ymm4
	vpackuswb	%ymm3, %ymm4, %ymm3
	vpmaxub	(%r9,%rdx), %ymm2, %ymm2
	vpermq	$216, %ymm3, %ymm3
	vpminub	%ymm3, %ymm2, %ymm2
	vpmaxub	(%r8,%rdx), %ymm2, %ymm2
	vpminub	%ymm3, %ymm2, %ymm2
	vpmaxub	(%rax,%rdx), %ymm2, %ymm2
	vpminub	%ymm3, %ymm2, %ymm2
	vpmaxub	(%rcx,%rdx), %ymm2, %ymm2
	vpminub	%ymm3, %ymm2, %ymm2
	vpmaxub	(%r13,%rdx), %ymm2, %ymm2
	vpminub	%ymm3, %ymm2, %ymm2
	vpmaxub	(%r15,%rdx), %ymm2, %ymm2
	vpminub	%ymm3, %ymm2, %ymm2
	vpmaxub	(%r14,%rdx), %ymm2, %ymm2
	vpminub	%ymm3, %ymm2, %ymm2
	vpmaxub	(%rbx,%rdx), %ymm2, %ymm2
	vpminub	%ymm3, %ymm2, %ymm2
	vmovdqu	%ymm2, (%r11,%rdx)
	addq	$32, %rdx
	cmpq	%rdx, %r12
	jne	.LBB0_6
	cmpq	%r12, %rsi
	je	.LBB0_43
	testb	$24, %sil
	je	.LBB0_12
.LBB0_9:
	addq	$24, %r10
	movq	%rsi, -24(%rsp)
	andq	%rsi, %r10
	vmovd	-40(%rsp), %xmm0
	vpbroadcastw	%xmm0, %xmm0
	vmovdqa	.LCPI0_1(%rip), %xmm1
	movq	%rdi, %rbp
	movq	%r9, -16(%rsp)
	movq	%r9, %rdx
	movq	%r8, -8(%rsp)
	movq	%rax, %r15
	movq	%r10, %rsi
	movq	%r14, %r10
	movq	%rcx, %r14
	movq	%r13, %r9
	movq	%rbx, %r13
	movq	%r9, %rbx
	movq	%r11, %r9
	movq	104(%rsp), %r11
	movq	%rsi, -32(%rsp)
	.p2align	4
.LBB0_10:
	vmovq	(%rbp,%r12), %xmm2
	vpmovzxbw	%xmm2, %xmm3
	vpaddw	%xmm3, %xmm0, %xmm3
	vpminuw	%xmm1, %xmm3, %xmm3
	vpackuswb	%xmm3, %xmm3, %xmm3
	vmovq	(%rdx,%r12), %xmm4
	vpmaxub	%xmm4, %xmm2, %xmm2
	vpminub	%xmm3, %xmm2, %xmm2
	vmovq	(%r8,%r12), %xmm4
	vpmaxub	%xmm4, %xmm2, %xmm2
	vpminub	%xmm3, %xmm2, %xmm2
	vmovq	(%r15,%r12), %xmm4
	vpmaxub	%xmm4, %xmm2, %xmm2
	vpminub	%xmm3, %xmm2, %xmm2
	vmovq	(%r14,%r12), %xmm4
	vpmaxub	%xmm4, %xmm2, %xmm2
	vpminub	%xmm3, %xmm2, %xmm2
	vmovq	(%rbx,%r12), %xmm4
	vpmaxub	%xmm4, %xmm2, %xmm2
	vpminub	%xmm3, %xmm2, %xmm2
	vmovq	(%r11,%r12), %xmm4
	vpmaxub	%xmm4, %xmm2, %xmm2
	vpminub	%xmm3, %xmm2, %xmm2
	vmovq	(%r10,%r12), %xmm4
	vpmaxub	%xmm4, %xmm2, %xmm2
	vpminub	%xmm3, %xmm2, %xmm2
	vmovq	(%r13,%r12), %xmm4
	vpmaxub	%xmm4, %xmm2, %xmm2
	vpminub	%xmm3, %xmm2, %xmm2
	vmovq	%xmm2, (%r9,%r12)
	addq	$-8, %rsi
	addq	$8, %r9
	addq	$8, %r13
	addq	$8, %r10
	addq	$8, %r11
	addq	$8, %rbx
	addq	$8, %r14
	addq	$8, %r15
	addq	$8, %r8
	addq	$8, %rdx
	addq	$8, %rbp
	cmpq	%rsi, %r12
	jne	.LBB0_10
	movq	-32(%rsp), %rdx
	movq	%rdx, %r12
	movq	-24(%rsp), %rsi
	cmpq	%rdx, %rsi
	movq	-8(%rsp), %r8
	movq	-16(%rsp), %r9
	movq	168(%rsp), %r11
	movq	136(%rsp), %rbx
	movq	120(%rsp), %r14
	movq	104(%rsp), %r15
	movq	88(%rsp), %r13
	jne	.LBB0_12
.LBB0_43:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
	.p2align	4
.LBB0_42:
	movb	%r13b, (%r11,%r12)
	decq	%rsi
	incq	%r11
	incq	%rbx
	incq	%r14
	incq	%r15
	movq	%r10, %r13
	incq	%r13
	incq	%rcx
	incq	%rax
	incq	%r8
	incq	%r9
	incq	%rdi
	cmpq	%rsi, %r12
	je	.LBB0_43
.LBB0_12:
	movq	%r13, %r10
	movzbl	(%rdi,%r12), %r13d
	movq	-40(%rsp), %rdx
	leal	(%rdx,%r13), %ebp
	movzwl	%bp, %edx
	cmpl	$255, %edx
	jb	.LBB0_14
	movl	$255, %ebp
.LBB0_14:
	movzbl	(%r9,%r12), %edx
	cmpb	%dl, %r13b
	cmovbel	%edx, %r13d
	cmpb	%bpl, %r13b
	cmovael	%ebp, %r13d
	movzbl	(%r8,%r12), %edx
	cmpb	%dl, %r13b
	jbe	.LBB0_15
	cmpb	%bpl, %r13b
	jae	.LBB0_17
.LBB0_18:
	movzbl	(%rax,%r12), %edx
	cmpb	%dl, %r13b
	jbe	.LBB0_19
.LBB0_20:
	cmpb	%bpl, %r13b
	jae	.LBB0_21
.LBB0_22:
	movzbl	(%rcx,%r12), %edx
	cmpb	%dl, %r13b
	jbe	.LBB0_23
.LBB0_24:
	cmpb	%bpl, %r13b
	jae	.LBB0_25
.LBB0_26:
	movzbl	(%r10,%r12), %edx
	cmpb	%dl, %r13b
	jbe	.LBB0_27
.LBB0_28:
	cmpb	%bpl, %r13b
	jae	.LBB0_29
.LBB0_30:
	movzbl	(%r15,%r12), %edx
	cmpb	%dl, %r13b
	jbe	.LBB0_31
.LBB0_32:
	cmpb	%bpl, %r13b
	jae	.LBB0_33
.LBB0_34:
	movzbl	(%r14,%r12), %edx
	cmpb	%dl, %r13b
	jbe	.LBB0_35
.LBB0_36:
	cmpb	%bpl, %r13b
	jae	.LBB0_37
.LBB0_38:
	movzbl	(%rbx,%r12), %edx
	cmpb	%dl, %r13b
	jbe	.LBB0_39
.LBB0_40:
	cmpb	%bpl, %r13b
	jb	.LBB0_42
	jmp	.LBB0_41
	.p2align	4
.LBB0_15:
	movl	%edx, %r13d
	cmpb	%bpl, %r13b
	jb	.LBB0_18
.LBB0_17:
	movl	%ebp, %r13d
	movzbl	(%rax,%r12), %edx
	cmpb	%dl, %r13b
	ja	.LBB0_20
.LBB0_19:
	movl	%edx, %r13d
	cmpb	%bpl, %r13b
	jb	.LBB0_22
.LBB0_21:
	movl	%ebp, %r13d
	movzbl	(%rcx,%r12), %edx
	cmpb	%dl, %r13b
	ja	.LBB0_24
.LBB0_23:
	movl	%edx, %r13d
	cmpb	%bpl, %r13b
	jb	.LBB0_26
.LBB0_25:
	movl	%ebp, %r13d
	movzbl	(%r10,%r12), %edx
	cmpb	%dl, %r13b
	ja	.LBB0_28
.LBB0_27:
	movl	%edx, %r13d
	cmpb	%bpl, %r13b
	jb	.LBB0_30
.LBB0_29:
	movl	%ebp, %r13d
	movzbl	(%r15,%r12), %edx
	cmpb	%dl, %r13b
	ja	.LBB0_32
.LBB0_31:
	movl	%edx, %r13d
	cmpb	%bpl, %r13b
	jb	.LBB0_34
.LBB0_33:
	movl	%ebp, %r13d
	movzbl	(%r14,%r12), %edx
	cmpb	%dl, %r13b
	ja	.LBB0_36
.LBB0_35:
	movl	%edx, %r13d
	cmpb	%bpl, %r13b
	jb	.LBB0_38
.LBB0_37:
	movl	%ebp, %r13d
	movzbl	(%rbx,%r12), %edx
	cmpb	%dl, %r13b
	ja	.LBB0_40
.LBB0_39:
	movl	%edx, %r13d
	cmpb	%bpl, %r13b
	jb	.LBB0_42
.LBB0_41:
	movl	%ebp, %r13d
	jmp	.LBB0_42
.Lfunc_end0:
	.size	ouro_dilation_avx2, .Lfunc_end0-ouro_dilation_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
