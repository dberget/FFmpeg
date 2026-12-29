/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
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
.LCPI0_2:
	.long	2147483648
	.long	2147483648
	.long	2147483648
	.long	2147483648
.LCPI0_3:
	.long	2147483903
	.long	2147483903
	.long	2147483903
	.long	2147483903
.LCPI0_4:
	.long	255
	.long	255
	.long	255
	.long	255
.LCPI0_5:
	.long	1
	.long	2
	.long	0
	.long	0
.LCPI0_6:
	.long	4
	.long	6
	.long	0
	.long	0
	.text
	.globl	ouro_unsharp_any
	.p2align	4
	.type	ouro_unsharp_any,@function
ouro_unsharp_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	120(%rsp), %r9
	movq	88(%rsp), %r14
	movl	(%r14), %eax
	movl	4(%r14), %ecx
	cmpl	$-131071, %eax
	movl	$-131072, %r10d
	cmovgel	%eax, %r10d
	cmpl	$327680, %r10d
	movl	$327680, %r13d
	cmovll	%r10d, %r13d
	cmpl	$5, %ecx
	movl	$4, %eax
	cmovll	%eax, %ecx
	cmpl	$8, %ecx
	movl	$8, %r10d
	cmovll	%ecx, %r10d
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
	testq	%rsi, %rsi
	je	.LBB0_54
	movq	56(%rsp), %rcx
	movq	12(%r14), %xmm0
	movq	.LCPI0_5(%rip), %xmm1
	movdqa	%xmm0, %xmm2
	pcmpgtd	%xmm1, %xmm2
	pand	%xmm2, %xmm0
	pandn	%xmm1, %xmm2
	por	%xmm0, %xmm2
	movq	.LCPI0_6(%rip), %xmm0
	movdqa	%xmm0, %xmm1
	pcmpgtd	%xmm2, %xmm1
	pand	%xmm1, %xmm2
	pandn	%xmm0, %xmm1
	por	%xmm2, %xmm1
	pshuflw	$232, %xmm1, %xmm0
	movl	20(%r14), %ebx
	cmpl	$0, 8(%r14)
	movq	%r10, -8(%rsp)
	movl	%r11d, -48(%rsp)
	movl	%eax, -52(%rsp)
	movl	%ebx, -24(%rsp)
	jle	.LBB0_2
	movq	72(%rsp), %r14
	cmpq	$4, %rsi
	jae	.LBB0_16
	xorl	%ebx, %ebx
	jmp	.LBB0_25
.LBB0_54:
	movzwl	4(%r9), %eax
	movw	%ax, (%r9)
	movw	%ax, 2(%r9)
	movzwl	2(%r9,%rsi,2), %eax
	movw	%ax, 4(%r9,%rsi,2)
	movw	%ax, 6(%r9,%rsi,2)
	jmp	.LBB0_53
.LBB0_2:
	cmpq	$3, %rsi
	ja	.LBB0_4
	xorl	%edi, %edi
	jmp	.LBB0_13
.LBB0_16:
	movabsq	$281474976710640, %r12
	cmpq	$16, %rsi
	jae	.LBB0_18
	xorl	%ebx, %ebx
	jmp	.LBB0_22
.LBB0_4:
	movabsq	$281474976710640, %r14
	pshuflw	$0, %xmm0, %xmm1
	pshuflw	$85, %xmm0, %xmm2
	cmpq	$16, %rsi
	jae	.LBB0_6
	xorl	%edi, %edi
	jmp	.LBB0_10
.LBB0_18:
	movl	%r13d, %r10d
	movq	%rsi, %rax
	movq	%rsi, %rbx
	andq	%r12, %rbx
	pshuflw	$0, %xmm0, %xmm1
	pshufd	$68, %xmm1, %xmm1
	pshuflw	$85, %xmm0, %xmm2
	pshufd	$68, %xmm2, %xmm2
	xorl	%r13d, %r13d
	pxor	%xmm3, %xmm3
	.p2align	4
.LBB0_19:
	movq	(%rdi,%r13), %xmm6
	movq	8(%rdi,%r13), %xmm7
	punpcklbw	%xmm3, %xmm6
	punpcklbw	%xmm3, %xmm7
	movq	(%r14,%r13), %xmm5
	movq	8(%r14,%r13), %xmm4
	punpcklbw	%xmm3, %xmm5
	paddw	%xmm6, %xmm5
	punpcklbw	%xmm3, %xmm4
	paddw	%xmm7, %xmm4
	movq	(%rdx,%r13), %xmm6
	movq	8(%rdx,%r13), %xmm7
	punpcklbw	%xmm3, %xmm6
	punpcklbw	%xmm3, %xmm7
	movq	(%rcx,%r13), %xmm8
	movq	8(%rcx,%r13), %xmm9
	punpcklbw	%xmm3, %xmm8
	paddw	%xmm6, %xmm8
	punpcklbw	%xmm3, %xmm9
	paddw	%xmm7, %xmm9
	pmullw	%xmm1, %xmm8
	pmullw	%xmm1, %xmm9
	movq	(%r8,%r13), %xmm6
	movq	8(%r8,%r13), %xmm7
	punpcklbw	%xmm3, %xmm6
	punpcklbw	%xmm3, %xmm7
	pmullw	%xmm2, %xmm6
	paddw	%xmm5, %xmm6
	paddw	%xmm8, %xmm6
	pmullw	%xmm2, %xmm7
	paddw	%xmm4, %xmm7
	paddw	%xmm9, %xmm7
	movdqu	%xmm6, 4(%r9,%r13,2)
	movdqu	%xmm7, 20(%r9,%r13,2)
	addq	$16, %r13
	cmpq	%r13, %rbx
	jne	.LBB0_19
	movq	%rax, %rsi
	cmpq	%rbx, %rax
	movl	%r10d, %r13d
	je	.LBB0_27
	testb	$12, %sil
	je	.LBB0_25
.LBB0_22:
	movl	%r13d, -44(%rsp)
	movq	%rbx, %r13
	addq	$12, %r12
	andq	%rsi, %r12
	pshuflw	$0, %xmm0, %xmm1
	pshuflw	$85, %xmm0, %xmm2
	movq	%r12, -40(%rsp)
	subq	%rbx, %r12
	leaq	(%r9,%rbx,2), %rbp
	addq	$4, %rbp
	leaq	(%r8,%rbx), %r10
	addq	%rcx, %rbx
	leaq	(%rdx,%r13), %rax
	leaq	(%r14,%r13), %r11
	addq	%rdi, %r13
	xorl	%r15d, %r15d
	pxor	%xmm3, %xmm3
	.p2align	4
.LBB0_23:
	movd	(%r13,%r15), %xmm4
	punpcklbw	%xmm3, %xmm4
	movd	(%r11,%r15), %xmm5
	punpcklbw	%xmm3, %xmm5
	paddw	%xmm4, %xmm5
	movd	(%rax,%r15), %xmm4
	punpcklbw	%xmm3, %xmm4
	movd	(%rbx,%r15), %xmm6
	punpcklbw	%xmm3, %xmm6
	paddw	%xmm4, %xmm6
	pmullw	%xmm1, %xmm6
	movd	(%r10,%r15), %xmm4
	punpcklbw	%xmm3, %xmm4
	pmullw	%xmm2, %xmm4
	paddw	%xmm5, %xmm4
	paddw	%xmm6, %xmm4
	movq	%xmm4, (%rbp,%r15,2)
	addq	$4, %r15
	cmpq	%r15, %r12
	jne	.LBB0_23
	movq	-40(%rsp), %rbx
	cmpq	%rbx, %rsi
	movl	-44(%rsp), %r13d
	je	.LBB0_27
.LBB0_25:
	movq	%rsi, %r10
	subq	%rbx, %r10
	leaq	(%r9,%rbx,2), %rax
	addq	$4, %rax
	leaq	(%r8,%rbx), %r11
	addq	%rbx, %rcx
	addq	%rbx, %rdx
	addq	%rbx, %r14
	addq	%rbx, %rdi
	xorl	%r12d, %r12d
	.p2align	4
.LBB0_26:
	movzbl	(%rdi,%r12), %ebx
	movzbl	(%r14,%r12), %ebp
	addl	%ebx, %ebp
	movzbl	(%rdx,%r12), %ebx
	movzbl	(%rcx,%r12), %r15d
	addl	%ebx, %r15d
	movd	%r15d, %xmm1
	movzbl	(%r11,%r12), %ebx
	pinsrw	$1, %ebx, %xmm1
	pmullw	%xmm0, %xmm1
	movd	%xmm1, %ebx
	addl	%ebp, %ebx
	pextrw	$1, %xmm1, %ebp
	addl	%ebx, %ebp
	movw	%bp, (%rax,%r12,2)
	incq	%r12
	cmpq	%r12, %r10
	jne	.LBB0_26
	jmp	.LBB0_27
.LBB0_6:
	movq	%rsi, %rdi
	andq	%r14, %rdi
	pshufd	$68, %xmm1, %xmm3
	pshufd	$68, %xmm2, %xmm4
	xorl	%r15d, %r15d
	pxor	%xmm5, %xmm5
	.p2align	4
.LBB0_7:
	movq	(%rdx,%r15), %xmm6
	movq	8(%rdx,%r15), %xmm7
	punpcklbw	%xmm5, %xmm6
	punpcklbw	%xmm5, %xmm7
	movq	(%rcx,%r15), %xmm8
	movq	8(%rcx,%r15), %xmm9
	punpcklbw	%xmm5, %xmm8
	paddw	%xmm6, %xmm8
	punpcklbw	%xmm5, %xmm9
	paddw	%xmm7, %xmm9
	pmullw	%xmm3, %xmm8
	pmullw	%xmm3, %xmm9
	movq	(%r8,%r15), %xmm6
	movq	8(%r8,%r15), %xmm7
	punpcklbw	%xmm5, %xmm6
	punpcklbw	%xmm5, %xmm7
	pmullw	%xmm4, %xmm6
	paddw	%xmm8, %xmm6
	pmullw	%xmm4, %xmm7
	paddw	%xmm9, %xmm7
	movdqu	%xmm6, 4(%r9,%r15,2)
	movdqu	%xmm7, 20(%r9,%r15,2)
	addq	$16, %r15
	cmpq	%r15, %rdi
	jne	.LBB0_7
	cmpq	%rdi, %rsi
	je	.LBB0_27
	testb	$12, %sil
	je	.LBB0_13
.LBB0_10:
	movq	%rdi, %rax
	addq	$12, %r14
	movq	%r14, %rdi
	andq	%rsi, %rdi
	pxor	%xmm3, %xmm3
	.p2align	4
.LBB0_11:
	movd	(%rdx,%rax), %xmm4
	punpcklbw	%xmm3, %xmm4
	movd	(%rcx,%rax), %xmm5
	punpcklbw	%xmm3, %xmm5
	paddw	%xmm4, %xmm5
	pmullw	%xmm1, %xmm5
	movd	(%r8,%rax), %xmm4
	punpcklbw	%xmm3, %xmm4
	pmullw	%xmm2, %xmm4
	paddw	%xmm5, %xmm4
	movq	%xmm4, 4(%r9,%rax,2)
	addq	$4, %rax
	cmpq	%rax, %rdi
	jne	.LBB0_11
.LBB0_12:
	cmpq	%rdi, %rsi
	je	.LBB0_27
.LBB0_13:
	movzbl	(%rdx,%rdi), %eax
	movzbl	(%rcx,%rdi), %r10d
	addl	%eax, %r10d
	movd	%r10d, %xmm1
	movzbl	(%r8,%rdi), %eax
	pinsrw	$1, %eax, %xmm1
	pmullw	%xmm0, %xmm1
	movdqa	%xmm1, %xmm2
	psrld	$16, %xmm2
	paddw	%xmm1, %xmm2
	movd	%xmm2, %eax
	movw	%ax, 4(%r9,%rdi,2)
	incq	%rdi
	jmp	.LBB0_12
.LBB0_27:
	movq	-8(%rsp), %rbx
	leal	-1(%rbx), %ecx
	movb	$1, %al
	shlb	%cl, %al
	movzwl	4(%r9), %r15d
	movw	%r15w, (%r9)
	movw	%r15w, 2(%r9)
	movzwl	2(%r9,%rsi,2), %ecx
	movw	%cx, 4(%r9,%rsi,2)
	movw	%cx, 6(%r9,%rsi,2)
	movq	104(%rsp), %rdx
	movzbl	%al, %edi
	cmpl	$0, -24(%rsp)
	jle	.LBB0_28
	cmpq	$8, %rsi
	movl	-48(%rsp), %ebp
	movl	-52(%rsp), %r12d
	jae	.LBB0_42
	xorl	%r14d, %r14d
	jmp	.LBB0_46
.LBB0_28:
	cmpq	$8, %rsi
	movl	-48(%rsp), %r11d
	movl	-52(%rsp), %ebp
	jae	.LBB0_30
	xorl	%r14d, %r14d
	jmp	.LBB0_33
.LBB0_42:
	movabsq	$281474976710640, %r14
	orq	$8, %r14
	andq	%rsi, %r14
	movd	%ebp, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movd	%r12d, %xmm1
	pshufd	$0, %xmm1, %xmm1
	movd	%edi, %xmm2
	pshufd	$0, %xmm2, %xmm2
	movdqa	%xmm2, -40(%rsp)
	movd	%ebx, %xmm9
	movd	%r13d, %xmm3
	pshufd	$0, %xmm3, %xmm4
	movd	%r15d, %xmm3
	pslldq	$14, %xmm3
	xorl	%ecx, %ecx
	pxor	%xmm5, %xmm5
	movdqa	%xmm0, -24(%rsp)
	pshufd	$245, %xmm0, %xmm6
	pshufd	$245, %xmm1, %xmm7
	pxor	%xmm8, %xmm8
	movss	%xmm9, %xmm8
	.p2align	4
.LBB0_43:
	movdqa	%xmm3, %xmm14
	movdqu	2(%r9,%rcx,2), %xmm3
	movdqu	4(%r9,%rcx,2), %xmm15
	movdqu	6(%r9,%rcx,2), %xmm0
	movdqu	8(%r9,%rcx,2), %xmm12
	movdqa	%xmm12, %xmm13
	punpckhwd	%xmm5, %xmm13
	movdqa	%xmm3, %xmm10
	punpckhwd	%xmm5, %xmm10
	movdqa	%xmm3, %xmm11
	punpcklwd	%xmm5, %xmm11
	movdqa	%xmm0, %xmm9
	punpckhwd	%xmm5, %xmm9
	paddd	%xmm10, %xmm9
	punpcklwd	%xmm5, %xmm0
	paddd	%xmm11, %xmm0
	pshufd	$245, %xmm9, %xmm10
	movdqa	-24(%rsp), %xmm2
	pmuludq	%xmm2, %xmm9
	pshufd	$232, %xmm9, %xmm11
	pmuludq	%xmm6, %xmm10
	pshufd	$232, %xmm10, %xmm9
	punpckldq	%xmm9, %xmm11
	pshufd	$245, %xmm0, %xmm10
	pmuludq	%xmm2, %xmm0
	pshufd	$232, %xmm0, %xmm9
	pmuludq	%xmm6, %xmm10
	pshufd	$232, %xmm10, %xmm0
	punpckldq	%xmm0, %xmm9
	movdqa	%xmm15, %xmm0
	punpckhwd	%xmm5, %xmm0
	punpcklwd	%xmm5, %xmm15
	movdqa	%xmm1, %xmm10
	pmuludq	%xmm15, %xmm10
	pshufd	$232, %xmm10, %xmm10
	pshufd	$245, %xmm15, %xmm15
	pmuludq	%xmm7, %xmm15
	pshufd	$232, %xmm15, %xmm15
	punpckldq	%xmm15, %xmm10
	movdqa	%xmm1, %xmm15
	pmuludq	%xmm0, %xmm15
	pshufd	$232, %xmm15, %xmm15
	pshufd	$245, %xmm0, %xmm0
	pmuludq	%xmm7, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm15
	movdqa	%xmm3, %xmm0
	pslldq	$2, %xmm0
	psrldq	$14, %xmm14
	por	%xmm0, %xmm14
	punpckhwd	%xmm5, %xmm0
	movdqa	-40(%rsp), %xmm2
	paddd	%xmm2, %xmm13
	paddd	%xmm0, %xmm13
	paddd	%xmm15, %xmm13
	paddd	%xmm11, %xmm13
	punpcklwd	%xmm5, %xmm12
	punpcklwd	%xmm5, %xmm14
	paddd	%xmm2, %xmm12
	paddd	%xmm14, %xmm12
	paddd	%xmm10, %xmm12
	paddd	%xmm9, %xmm12
	psrld	%xmm8, %xmm12
	psrld	%xmm8, %xmm13
	movdqa	%xmm13, %xmm0
	movdqa	.LCPI0_2(%rip), %xmm2
	pxor	%xmm2, %xmm0
	movdqa	.LCPI0_3(%rip), %xmm10
	movdqa	%xmm10, %xmm9
	pcmpgtd	%xmm0, %xmm9
	pand	%xmm9, %xmm13
	movdqa	.LCPI0_4(%rip), %xmm11
	pandn	%xmm11, %xmm9
	por	%xmm13, %xmm9
	movdqa	%xmm12, %xmm0
	pxor	%xmm2, %xmm0
	pcmpgtd	%xmm0, %xmm10
	pand	%xmm10, %xmm12
	pandn	%xmm11, %xmm10
	por	%xmm12, %xmm10
	packuswb	%xmm9, %xmm10
	movq	(%r8,%rcx), %xmm9
	punpcklbw	%xmm5, %xmm9
	movdqa	%xmm9, %xmm0
	psubw	%xmm10, %xmm0
	punpckhwd	%xmm0, %xmm10
	psrad	$16, %xmm10
	punpcklwd	%xmm0, %xmm0
	psrad	$16, %xmm0
	movdqa	%xmm4, %xmm11
	pmuludq	%xmm0, %xmm11
	pshufd	$232, %xmm11, %xmm11
	pshufd	$245, %xmm0, %xmm0
	pshufd	$245, %xmm4, %xmm12
	pmuludq	%xmm12, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm11
	movdqa	%xmm4, %xmm0
	pmuludq	%xmm10, %xmm0
	pshufd	$245, %xmm10, %xmm10
	pmuludq	%xmm12, %xmm10
	pshufd	$232, %xmm0, %xmm0
	pshufd	$232, %xmm10, %xmm10
	punpckldq	%xmm10, %xmm0
	psrad	$16, %xmm0
	psrad	$16, %xmm11
	packssdw	%xmm0, %xmm11
	paddw	%xmm9, %xmm11
	packuswb	%xmm11, %xmm11
	movq	%xmm11, (%rdx,%rcx)
	addq	$8, %rcx
	cmpq	%rcx, %r14
	jne	.LBB0_43
	cmpq	%r14, %rsi
	je	.LBB0_53
	pextrw	$7, %xmm3, %r15d
	jmp	.LBB0_46
	.p2align	4
.LBB0_52:
	movb	%al, (%rdx,%r14)
	incq	%r14
	cmpq	%r14, %rsi
	je	.LBB0_53
.LBB0_46:
	movzwl	%r15w, %eax
	movzwl	8(%r9,%r14,2), %ecx
	movzwl	2(%r9,%r14,2), %r15d
	movzwl	6(%r9,%r14,2), %r11d
	addl	%r15d, %r11d
	imull	%ebp, %r11d
	movzwl	4(%r9,%r14,2), %r10d
	imull	%r12d, %r10d
	addl	%edi, %eax
	addl	%ecx, %eax
	addl	%r10d, %eax
	addl	%r11d, %eax
	movl	%ebx, %ecx
	shrl	%cl, %eax
	cmpl	$255, %eax
	jb	.LBB0_48
	movl	$255, %eax
.LBB0_48:
	movzbl	(%r8,%r14), %ecx
	movl	%ecx, %r10d
	subl	%eax, %r10d
	movswl	%r10w, %eax
	imull	%r13d, %eax
	shrl	$16, %eax
	addl	%ecx, %eax
	testw	%ax, %ax
	jle	.LBB0_49
	movswl	%ax, %ecx
	cmpl	$255, %ecx
	jl	.LBB0_52
	jmp	.LBB0_51
	.p2align	4
.LBB0_49:
	xorl	%eax, %eax
	movswl	%ax, %ecx
	cmpl	$255, %ecx
	jl	.LBB0_52
.LBB0_51:
	movl	$255, %eax
	jmp	.LBB0_52
.LBB0_30:
	movabsq	$281474976710640, %r14
	orq	$8, %r14
	andq	%rsi, %r14
	movd	%r11d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movd	%ebp, %xmm1
	pshufd	$0, %xmm1, %xmm1
	movd	%edi, %xmm2
	pshufd	$0, %xmm2, %xmm2
	movd	%ebx, %xmm8
	movd	%r13d, %xmm3
	pshufd	$0, %xmm3, %xmm3
	xorl	%ecx, %ecx
	pxor	%xmm4, %xmm4
	pshufd	$245, %xmm0, %xmm5
	pshufd	$245, %xmm1, %xmm6
	pxor	%xmm7, %xmm7
	movss	%xmm8, %xmm7
	movdqa	.LCPI0_2(%rip), %xmm8
	movdqa	.LCPI0_3(%rip), %xmm9
	movdqa	.LCPI0_4(%rip), %xmm10
	.p2align	4
.LBB0_31:
	movdqu	2(%r9,%rcx,2), %xmm11
	movdqu	4(%r9,%rcx,2), %xmm13
	movdqu	6(%r9,%rcx,2), %xmm14
	movdqa	%xmm11, %xmm12
	punpckhwd	%xmm4, %xmm12
	punpcklwd	%xmm4, %xmm11
	movdqa	%xmm14, %xmm15
	punpckhwd	%xmm4, %xmm15
	paddd	%xmm12, %xmm15
	punpcklwd	%xmm4, %xmm14
	paddd	%xmm11, %xmm14
	pshufd	$245, %xmm15, %xmm11
	pmuludq	%xmm0, %xmm15
	pshufd	$232, %xmm15, %xmm12
	pmuludq	%xmm5, %xmm11
	pshufd	$232, %xmm11, %xmm11
	punpckldq	%xmm11, %xmm12
	pshufd	$245, %xmm14, %xmm11
	pmuludq	%xmm0, %xmm14
	pshufd	$232, %xmm14, %xmm14
	pmuludq	%xmm5, %xmm11
	pshufd	$232, %xmm11, %xmm11
	punpckldq	%xmm11, %xmm14
	movdqa	%xmm13, %xmm15
	punpckhwd	%xmm4, %xmm15
	punpcklwd	%xmm4, %xmm13
	movdqa	%xmm1, %xmm11
	pmuludq	%xmm13, %xmm11
	pshufd	$232, %xmm11, %xmm11
	pshufd	$245, %xmm13, %xmm13
	pmuludq	%xmm6, %xmm13
	pshufd	$232, %xmm13, %xmm13
	punpckldq	%xmm13, %xmm11
	movdqa	%xmm1, %xmm13
	pmuludq	%xmm15, %xmm13
	pshufd	$232, %xmm13, %xmm13
	pshufd	$245, %xmm15, %xmm15
	pmuludq	%xmm6, %xmm15
	pshufd	$232, %xmm15, %xmm15
	punpckldq	%xmm15, %xmm13
	paddd	%xmm2, %xmm13
	paddd	%xmm12, %xmm13
	paddd	%xmm2, %xmm11
	paddd	%xmm14, %xmm11
	psrld	%xmm7, %xmm11
	psrld	%xmm7, %xmm13
	movdqa	%xmm13, %xmm12
	pxor	%xmm8, %xmm12
	movdqa	%xmm9, %xmm14
	pcmpgtd	%xmm12, %xmm14
	pand	%xmm14, %xmm13
	pandn	%xmm10, %xmm14
	por	%xmm13, %xmm14
	movdqa	%xmm11, %xmm12
	pxor	%xmm8, %xmm12
	movdqa	%xmm9, %xmm13
	pcmpgtd	%xmm12, %xmm13
	pand	%xmm13, %xmm11
	pandn	%xmm10, %xmm13
	por	%xmm11, %xmm13
	packuswb	%xmm14, %xmm13
	movq	(%r8,%rcx), %xmm11
	punpcklbw	%xmm4, %xmm11
	movdqa	%xmm11, %xmm12
	psubw	%xmm13, %xmm12
	punpckhwd	%xmm12, %xmm13
	psrad	$16, %xmm13
	punpcklwd	%xmm12, %xmm12
	psrad	$16, %xmm12
	movdqa	%xmm3, %xmm14
	pmuludq	%xmm12, %xmm14
	pshufd	$232, %xmm14, %xmm14
	pshufd	$245, %xmm12, %xmm12
	pshufd	$245, %xmm3, %xmm15
	pmuludq	%xmm15, %xmm12
	pshufd	$232, %xmm12, %xmm12
	punpckldq	%xmm12, %xmm14
	movdqa	%xmm3, %xmm12
	pmuludq	%xmm13, %xmm12
	pshufd	$232, %xmm12, %xmm12
	pshufd	$245, %xmm13, %xmm13
	pmuludq	%xmm15, %xmm13
	pshufd	$232, %xmm13, %xmm13
	punpckldq	%xmm13, %xmm12
	psrad	$16, %xmm12
	psrad	$16, %xmm14
	packssdw	%xmm12, %xmm14
	paddw	%xmm11, %xmm14
	packuswb	%xmm14, %xmm14
	movq	%xmm14, (%rdx,%rcx)
	addq	$8, %rcx
	cmpq	%rcx, %r14
	jne	.LBB0_31
.LBB0_32:
	cmpq	%r14, %rsi
	je	.LBB0_53
.LBB0_33:
	movzwl	2(%r9,%r14,2), %eax
	movzwl	6(%r9,%r14,2), %ecx
	addl	%eax, %ecx
	imull	%r11d, %ecx
	movzwl	4(%r9,%r14,2), %eax
	imull	%ebp, %eax
	addl	%edi, %eax
	addl	%ecx, %eax
	movl	%ebx, %ecx
	shrl	%cl, %eax
	cmpl	$255, %eax
	jb	.LBB0_35
	movl	$255, %eax
.LBB0_35:
	movzbl	(%r8,%r14), %ecx
	movl	%ecx, %r10d
	subl	%eax, %r10d
	movswl	%r10w, %eax
	imull	%r13d, %eax
	shrl	$16, %eax
	addl	%ecx, %eax
	testw	%ax, %ax
	jg	.LBB0_37
	xorl	%eax, %eax
.LBB0_37:
	movswl	%ax, %ecx
	cmpl	$255, %ecx
	jl	.LBB0_39
	movl	$255, %eax
.LBB0_39:
	movb	%al, (%rdx,%r14)
	incq	%r14
	jmp	.LBB0_32
.LBB0_53:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_unsharp_any, .Lfunc_end0-ouro_unsharp_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
