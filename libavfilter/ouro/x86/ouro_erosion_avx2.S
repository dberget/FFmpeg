/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_erosion_avx2
	.p2align	4
	.type	ouro_erosion_avx2,@function
ouro_erosion_avx2:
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
	movl	%eax, -36(%rsp)
	testq	%rsi, %rsi
	je	.LBB0_41
	movq	168(%rsp), %r11
	movq	136(%rsp), %rbx
	movq	120(%rsp), %r14
	movq	104(%rsp), %r15
	movq	88(%rsp), %r10
	movq	72(%rsp), %rcx
	movq	56(%rsp), %rax
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%r13d, %r13d
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710624, %r12
	cmpq	$32, %rsi
	jae	.LBB0_5
	xorl	%r13d, %r13d
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %r13
	andq	%r12, %r13
	vmovd	-36(%rsp), %xmm0
	vpbroadcastw	%xmm0, %ymm0
	xorl	%r9d, %r9d
	vpxor	%xmm1, %xmm1, %xmm1
	.p2align	4
.LBB0_6:
	vmovdqu	(%rdi,%r9), %ymm2
	vpmovzxbw	16(%rdi,%r9), %ymm3
	vpmovzxbw	%xmm2, %ymm4
	vpsubw	%ymm0, %ymm4, %ymm4
	vpsubw	%ymm0, %ymm3, %ymm3
	vpmaxsw	%ymm1, %ymm3, %ymm3
	vpmaxsw	%ymm1, %ymm4, %ymm4
	vpackuswb	%ymm3, %ymm4, %ymm3
	vpminub	(%rdx,%r9), %ymm2, %ymm2
	vpermq	$216, %ymm3, %ymm3
	vpmaxub	%ymm3, %ymm2, %ymm2
	vpminub	(%r8,%r9), %ymm2, %ymm2
	vpmaxub	%ymm3, %ymm2, %ymm2
	vpminub	(%rax,%r9), %ymm2, %ymm2
	vpmaxub	%ymm3, %ymm2, %ymm2
	vpminub	(%rcx,%r9), %ymm2, %ymm2
	vpmaxub	%ymm3, %ymm2, %ymm2
	vpminub	(%r10,%r9), %ymm2, %ymm2
	vpmaxub	%ymm3, %ymm2, %ymm2
	vpminub	(%r15,%r9), %ymm2, %ymm2
	vpmaxub	%ymm3, %ymm2, %ymm2
	vpminub	(%r14,%r9), %ymm2, %ymm2
	vpmaxub	%ymm3, %ymm2, %ymm2
	vpminub	(%rbx,%r9), %ymm2, %ymm2
	vpmaxub	%ymm3, %ymm2, %ymm2
	vmovdqu	%ymm2, (%r11,%r9)
	addq	$32, %r9
	cmpq	%r9, %r13
	jne	.LBB0_6
	cmpq	%r13, %rsi
	je	.LBB0_41
	testb	$24, %sil
	je	.LBB0_12
.LBB0_9:
	addq	$24, %r12
	movq	%rsi, -24(%rsp)
	andq	%rsi, %r12
	vmovd	-36(%rsp), %xmm0
	vpbroadcastw	%xmm0, %xmm0
	vpxor	%xmm1, %xmm1, %xmm1
	movq	%r10, %r9
	movq	%r12, %rsi
	movq	%rdi, %r12
	movq	%rdx, -16(%rsp)
	movq	%r8, -8(%rsp)
	movq	%rax, %r15
	movq	%r14, %r10
	movq	%rcx, %r14
	movq	%rbx, %rbp
	movq	%r9, %rbx
	movq	%r11, %r9
	movq	104(%rsp), %r11
	movq	%rsi, -32(%rsp)
	.p2align	4
.LBB0_10:
	vmovq	(%r12,%r13), %xmm2
	vpmovzxbw	%xmm2, %xmm3
	vpsubw	%xmm0, %xmm3, %xmm3
	vpmaxsw	%xmm1, %xmm3, %xmm3
	vpackuswb	%xmm3, %xmm3, %xmm3
	vmovq	(%rdx,%r13), %xmm4
	vpminub	%xmm4, %xmm2, %xmm2
	vpmaxub	%xmm3, %xmm2, %xmm2
	vmovq	(%r8,%r13), %xmm4
	vpminub	%xmm4, %xmm2, %xmm2
	vpmaxub	%xmm3, %xmm2, %xmm2
	vmovq	(%r15,%r13), %xmm4
	vpminub	%xmm4, %xmm2, %xmm2
	vpmaxub	%xmm3, %xmm2, %xmm2
	vmovq	(%r14,%r13), %xmm4
	vpminub	%xmm4, %xmm2, %xmm2
	vpmaxub	%xmm3, %xmm2, %xmm2
	vmovq	(%rbx,%r13), %xmm4
	vpminub	%xmm4, %xmm2, %xmm2
	vpmaxub	%xmm3, %xmm2, %xmm2
	vmovq	(%r11,%r13), %xmm4
	vpminub	%xmm4, %xmm2, %xmm2
	vpmaxub	%xmm3, %xmm2, %xmm2
	vmovq	(%r10,%r13), %xmm4
	vpminub	%xmm4, %xmm2, %xmm2
	vpmaxub	%xmm3, %xmm2, %xmm2
	vmovq	(%rbp,%r13), %xmm4
	vpminub	%xmm4, %xmm2, %xmm2
	vpmaxub	%xmm3, %xmm2, %xmm2
	vmovq	%xmm2, (%r9,%r13)
	addq	$-8, %rsi
	addq	$8, %r9
	addq	$8, %rbp
	addq	$8, %r10
	addq	$8, %r11
	addq	$8, %rbx
	addq	$8, %r14
	addq	$8, %r15
	addq	$8, %r8
	addq	$8, %rdx
	addq	$8, %r12
	cmpq	%rsi, %r13
	jne	.LBB0_10
	movq	-32(%rsp), %rdx
	movq	%rdx, %r13
	movq	-24(%rsp), %rsi
	cmpq	%rdx, %rsi
	movq	-8(%rsp), %r8
	movq	-16(%rsp), %rdx
	movq	168(%rsp), %r11
	movq	136(%rsp), %rbx
	movq	120(%rsp), %r14
	movq	104(%rsp), %r15
	movq	88(%rsp), %r10
	jne	.LBB0_12
.LBB0_41:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
	.p2align	4
.LBB0_40:
	movb	%bpl, (%r11,%r13)
	decq	%rsi
	incq	%r11
	incq	%rbx
	incq	%r14
	incq	%r15
	incq	%r10
	incq	%rcx
	incq	%rax
	incq	%r8
	incq	%rdx
	incq	%rdi
	cmpq	%rsi, %r13
	je	.LBB0_41
.LBB0_12:
	movzbl	(%rdi,%r13), %ebp
	movl	%ebp, %r12d
	subl	-36(%rsp), %r12d
	testw	%r12w, %r12w
	movl	$0, %r9d
	cmovlel	%r9d, %r12d
	movzbl	(%rdx,%r13), %r9d
	cmpb	%r9b, %bpl
	cmovael	%r9d, %ebp
	cmpb	%r12b, %bpl
	cmovbel	%r12d, %ebp
	movzbl	(%r8,%r13), %r9d
	cmpb	%r9b, %bpl
	jae	.LBB0_13
	cmpb	%r12b, %bpl
	jbe	.LBB0_15
.LBB0_16:
	movzbl	(%rax,%r13), %r9d
	cmpb	%r9b, %bpl
	jae	.LBB0_17
.LBB0_18:
	cmpb	%r12b, %bpl
	jbe	.LBB0_19
.LBB0_20:
	movzbl	(%rcx,%r13), %r9d
	cmpb	%r9b, %bpl
	jae	.LBB0_21
.LBB0_22:
	cmpb	%r12b, %bpl
	jbe	.LBB0_23
.LBB0_24:
	movzbl	(%r10,%r13), %r9d
	cmpb	%r9b, %bpl
	jae	.LBB0_25
.LBB0_26:
	cmpb	%r12b, %bpl
	jbe	.LBB0_27
.LBB0_28:
	movzbl	(%r15,%r13), %r9d
	cmpb	%r9b, %bpl
	jae	.LBB0_29
.LBB0_30:
	cmpb	%r12b, %bpl
	jbe	.LBB0_31
.LBB0_32:
	movzbl	(%r14,%r13), %r9d
	cmpb	%r9b, %bpl
	jae	.LBB0_33
.LBB0_34:
	cmpb	%r12b, %bpl
	jbe	.LBB0_35
.LBB0_36:
	movzbl	(%rbx,%r13), %r9d
	cmpb	%r9b, %bpl
	jae	.LBB0_37
.LBB0_38:
	cmpb	%r12b, %bpl
	ja	.LBB0_40
	jmp	.LBB0_39
	.p2align	4
.LBB0_13:
	movl	%r9d, %ebp
	cmpb	%r12b, %bpl
	ja	.LBB0_16
.LBB0_15:
	movl	%r12d, %ebp
	movzbl	(%rax,%r13), %r9d
	cmpb	%r9b, %bpl
	jb	.LBB0_18
.LBB0_17:
	movl	%r9d, %ebp
	cmpb	%r12b, %bpl
	ja	.LBB0_20
.LBB0_19:
	movl	%r12d, %ebp
	movzbl	(%rcx,%r13), %r9d
	cmpb	%r9b, %bpl
	jb	.LBB0_22
.LBB0_21:
	movl	%r9d, %ebp
	cmpb	%r12b, %bpl
	ja	.LBB0_24
.LBB0_23:
	movl	%r12d, %ebp
	movzbl	(%r10,%r13), %r9d
	cmpb	%r9b, %bpl
	jb	.LBB0_26
.LBB0_25:
	movl	%r9d, %ebp
	cmpb	%r12b, %bpl
	ja	.LBB0_28
.LBB0_27:
	movl	%r12d, %ebp
	movzbl	(%r15,%r13), %r9d
	cmpb	%r9b, %bpl
	jb	.LBB0_30
.LBB0_29:
	movl	%r9d, %ebp
	cmpb	%r12b, %bpl
	ja	.LBB0_32
.LBB0_31:
	movl	%r12d, %ebp
	movzbl	(%r14,%r13), %r9d
	cmpb	%r9b, %bpl
	jb	.LBB0_34
.LBB0_33:
	movl	%r9d, %ebp
	cmpb	%r12b, %bpl
	ja	.LBB0_36
.LBB0_35:
	movl	%r12d, %ebp
	movzbl	(%rbx,%r13), %r9d
	cmpb	%r9b, %bpl
	jb	.LBB0_38
.LBB0_37:
	movl	%r9d, %ebp
	cmpb	%r12b, %bpl
	ja	.LBB0_40
.LBB0_39:
	movl	%r12d, %ebp
	jmp	.LBB0_40
.Lfunc_end0:
	.size	ouro_erosion_avx2, .Lfunc_end0-ouro_erosion_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
