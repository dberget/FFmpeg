/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.long	0
	.long	1
	.long	2
	.long	3
.LCPI0_1:
	.short	65535
	.short	0
	.short	65535
	.short	0
	.short	65535
	.short	0
	.short	65535
	.short	0
.LCPI0_2:
	.long	65536
	.long	65536
	.long	65536
	.long	65536
.LCPI0_3:
	.long	4
	.long	4
	.long	4
	.long	4
.LCPI0_4:
	.byte	255
	.byte	0
	.byte	255
	.byte	0
	.byte	255
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
.LCPI0_5:
	.long	4294934528
	.long	4294934528
	.long	4294934528
	.long	4294934528
.LCPI0_6:
	.long	32767
	.long	32767
	.long	32767
	.long	32767
.LCPI0_7:
	.long	511
	.long	511
	.long	511
	.long	511
.LCPI0_8:
	.short	255
	.short	0
	.short	255
	.short	0
	.short	255
	.short	0
	.short	255
	.short	0
	.text
	.globl	ouro_rotate1_any
	.p2align	4
	.type	ouro_rotate1_any,@function
ouro_rotate1_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$136, %rsp
	movq	%r8, 72(%rsp)
	movl	(%rdx), %r8d
	cmpl	$-999999999, %r8d
	movl	$-1000000000, %ebp
	cmovll	%ebp, %r8d
	cmpl	$1000000000, %r8d
	movl	$1000000000, %eax
	cmovgel	%eax, %r8d
	movl	4(%rdx), %ecx
	cmpl	$-999999999, %ecx
	cmovgel	%ecx, %ebp
	cmpl	$1000000000, %ebp
	cmovgel	%eax, %ebp
	movl	8(%rdx), %r9d
	cmpl	$-65535, %r9d
	movl	$-65536, %ecx
	cmovll	%ecx, %r9d
	cmpl	$65536, %r9d
	movl	$65536, %eax
	cmovgel	%eax, %r9d
	movl	%r9d, (%rsp)
	movl	12(%rdx), %r9d
	cmpl	$-65535, %r9d
	cmovgel	%r9d, %ecx
	movq	%rsi, 16(%rsp)
	cmpl	$65536, %ecx
	cmovgel	%eax, %ecx
	movl	16(%rdx), %eax
	xorl	%r9d, %r9d
	testl	%eax, %eax
	cmovlel	%r9d, %eax
	cmpl	$65535, %eax
	movl	$65535, %r10d
	cmovll	%eax, %r10d
	movl	20(%rdx), %esi
	testl	%esi, %esi
	movl	$0, %eax
	cmovgl	%esi, %eax
	cmpl	$1024, %eax
	movl	$1024, %r12d
	cmovll	%eax, %r12d
	movl	24(%rdx), %eax
	cmpl	$2, %eax
	movl	$1, %r11d
	cmovgel	%eax, %r11d
	cmpl	$32767, %r11d
	movl	$32767, %eax
	cmovgel	%eax, %r11d
	movl	28(%rdx), %edx
	testl	%edx, %edx
	cmovgl	%edx, %r9d
	cmpl	$32767, %r9d
	cmovgel	%eax, %r9d
	testl	%esi, %esi
	jle	.LBB0_26
	movq	224(%rsp), %rax
	leal	-1(%r11), %edx
	movd	%ecx, %xmm2
	movd	%ebp, %xmm4
	cmpl	$4, %esi
	movl	%ecx, 12(%rsp)
	movl	%esi, 28(%rsp)
	jae	.LBB0_3
	xorl	%r13d, %r13d
	jmp	.LBB0_6
.LBB0_3:
	movl	%r12d, %r13d
	andl	$2044, %r13d
	movd	%edx, %xmm0
	pshuflw	$0, %xmm0, %xmm0
	movdqa	%xmm0, 112(%rsp)
	movd	(%rsp), %xmm0
	pshufd	$0, %xmm0, %xmm1
	movd	%r8d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movdqa	%xmm0, 96(%rsp)
	movdqa	%xmm2, 48(%rsp)
	pshufd	$0, %xmm2, %xmm3
	movdqa	%xmm4, 32(%rsp)
	pshufd	$0, %xmm4, %xmm0
	movdqa	%xmm0, 80(%rsp)
	movd	%r11d, %xmm0
	pshuflw	$0, %xmm0, %xmm0
	movd	%r9d, %xmm4
	pshuflw	$0, %xmm4, %xmm6
	movd	%r10d, %xmm4
	pshufd	$0, %xmm4, %xmm15
	leaq	(,%r12,4), %r15
	andq	$-16, %r15
	movdqa	.LCPI0_0(%rip), %xmm8
	xorl	%esi, %esi
	pshufd	$245, %xmm1, %xmm9
	pshufd	$245, %xmm3, %xmm10
	pxor	%xmm11, %xmm11
	pshufd	$245, %xmm15, %xmm12
	movq	208(%rsp), %r14
	movq	192(%rsp), %rbx
	.p2align	4
.LBB0_4:
	movdqa	%xmm1, %xmm4
	pmuludq	%xmm8, %xmm4
	pshufd	$232, %xmm4, %xmm13
	pshufd	$245, %xmm8, %xmm4
	movdqa	%xmm9, %xmm5
	pmuludq	%xmm4, %xmm5
	pshufd	$232, %xmm5, %xmm5
	punpckldq	%xmm5, %xmm13
	paddd	96(%rsp), %xmm13
	movdqa	%xmm3, %xmm5
	pmuludq	%xmm8, %xmm5
	pshufd	$232, %xmm5, %xmm5
	pmuludq	%xmm10, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm5
	movdqa	80(%rsp), %xmm4
	psubd	%xmm5, %xmm4
	movdqa	%xmm13, %xmm2
	psrad	$16, %xmm2
	packssdw	%xmm2, %xmm2
	movdqa	%xmm0, %xmm5
	pcmpgtw	%xmm2, %xmm5
	pmaxsw	%xmm11, %xmm2
	movdqa	%xmm2, %xmm14
	psubusw	%xmm0, %xmm14
	psubw	%xmm14, %xmm2
	psrad	$16, %xmm4
	packssdw	%xmm4, %xmm4
	pmaxsw	%xmm11, %xmm4
	movdqa	%xmm4, %xmm14
	psubusw	%xmm6, %xmm14
	psubw	%xmm14, %xmm4
	movdqa	%xmm2, %xmm14
	psubusw	112(%rsp), %xmm14
	psubw	%xmm14, %xmm2
	movdqa	%xmm4, %xmm14
	punpcklwd	%xmm11, %xmm14
	movdqa	%xmm15, %xmm7
	pmuludq	%xmm14, %xmm7
	pshufd	$232, %xmm7, %xmm7
	pshufd	$245, %xmm14, %xmm14
	pmuludq	%xmm12, %xmm14
	pshufd	$232, %xmm14, %xmm14
	punpckldq	%xmm14, %xmm7
	punpcklwd	%xmm11, %xmm2
	paddd	%xmm2, %xmm7
	movdqu	%xmm7, (%rbx,%rsi)
	pcmpeqd	%xmm7, %xmm7
	psubw	%xmm7, %xmm4
	movdqa	%xmm4, %xmm7
	psubusw	%xmm6, %xmm7
	psubw	%xmm7, %xmm4
	punpcklwd	%xmm11, %xmm4
	movdqa	%xmm15, %xmm7
	pmuludq	%xmm4, %xmm7
	pshufd	$232, %xmm7, %xmm7
	pshufd	$245, %xmm4, %xmm4
	pmuludq	%xmm12, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm7
	paddd	%xmm2, %xmm7
	movdqu	%xmm7, (%r14,%rsi)
	punpcklwd	%xmm5, %xmm5
	pand	.LCPI0_1(%rip), %xmm13
	pand	%xmm5, %xmm13
	pandn	.LCPI0_2(%rip), %xmm5
	por	%xmm13, %xmm5
	movdqu	%xmm5, (%rax,%rsi)
	paddd	.LCPI0_3(%rip), %xmm8
	addq	$16, %rsi
	cmpq	%rsi, %r15
	jne	.LBB0_4
	cmpl	%r12d, %r13d
	movdqa	48(%rsp), %xmm2
	movdqa	32(%rsp), %xmm4
	jne	.LBB0_6
.LBB0_12:
	movq	256(%rsp), %r9
	movq	240(%rsp), %r13
	xorl	%r14d, %r14d
	movq	16(%rsp), %rbx
	subq	$1, %rbx
	cmovbq	%r14, %rbx
	movq	208(%rsp), %rcx
	movq	192(%rsp), %rsi
	.p2align	4
.LBB0_13:
	movslq	(%rsi,%r14,4), %rdx
	cmpq	%rdx, %rbx
	jbe	.LBB0_27
	movzwl	(%rdi,%rdx), %eax
	movw	%ax, (%r13,%r14,2)
	movslq	(%rcx,%r14,4), %rdx
	cmpq	%rdx, %rbx
	jbe	.LBB0_30
.LBB0_29:
	movzwl	(%rdi,%rdx), %eax
.LBB0_31:
	movw	%ax, (%r9,%r14,2)
	incq	%r14
	cmpq	%r14, %r12
	jne	.LBB0_13
	jmp	.LBB0_15
.LBB0_27:
	movq	%rdi, (%rsp)
	movq	(%rsp), %rdi
	movq	16(%rsp), %rsi
	movdqa	%xmm2, 48(%rsp)
	movdqa	%xmm4, 32(%rsp)
	callq	ouro.two.i8
	movq	256(%rsp), %r9
	movdqa	32(%rsp), %xmm4
	movdqa	48(%rsp), %xmm2
	movq	192(%rsp), %rsi
	movq	208(%rsp), %rcx
	movq	(%rsp), %rdi
	movw	%ax, (%r13,%r14,2)
	movslq	(%rcx,%r14,4), %rdx
	cmpq	%rdx, %rbx
	ja	.LBB0_29
.LBB0_30:
	movq	%rdi, (%rsp)
	movq	(%rsp), %rdi
	movq	16(%rsp), %rsi
	movdqa	%xmm2, 48(%rsp)
	movdqa	%xmm4, 32(%rsp)
	callq	ouro.two.i8
	movq	256(%rsp), %r9
	movdqa	32(%rsp), %xmm4
	movdqa	48(%rsp), %xmm2
	movq	192(%rsp), %rsi
	movq	208(%rsp), %rcx
	movq	(%rsp), %rdi
	jmp	.LBB0_31
.LBB0_15:
	xorl	%eax, %eax
	cmpl	$4, 28(%rsp)
	jae	.LBB0_17
	xorl	%ecx, %ecx
	movl	12(%rsp), %r10d
	movq	224(%rsp), %r11
	jmp	.LBB0_20
.LBB0_6:
	movl	%ecx, %eax
	imull	%r13d, %eax
	movl	%ebp, %esi
	subl	%eax, %esi
	movl	(%rsp), %eax
	imull	%r13d, %eax
	addl	%eax, %r8d
	jmp	.LBB0_7
	.p2align	4
.LBB0_11:
	movzwl	%r14w, %ecx
	imull	%r10d, %ecx
	addl	%ebx, %ecx
	movq	208(%rsp), %rbx
	movl	%ecx, (%rbx,%r13,4)
	cmpw	%r11w, %ax
	movzwl	%r8w, %eax
	movl	$65536, %ecx
	cmovgel	%ecx, %eax
	movq	224(%rsp), %rcx
	movl	%eax, (%rcx,%r13,4)
	incq	%r13
	subl	12(%rsp), %esi
	addl	(%rsp), %r8d
	cmpq	%r13, %r12
	movl	%r15d, %edx
	je	.LBB0_12
.LBB0_7:
	movl	%r8d, %eax
	shrl	$16, %eax
	testw	%ax, %ax
	movl	%eax, %ebx
	movl	$0, %ecx
	cmovlel	%ecx, %ebx
	cmpw	%r11w, %bx
	cmovael	%r11d, %ebx
	movl	%esi, %r14d
	shrl	$16, %r14d
	testw	%r14w, %r14w
	cmovlel	%ecx, %r14d
	cmpw	%r9w, %r14w
	cmovael	%r9d, %r14d
	cmpw	%dx, %bx
	jb	.LBB0_9
	movl	%edx, %ebx
.LBB0_9:
	movl	%edx, %r15d
	movzwl	%r14w, %ecx
	imull	%r10d, %ecx
	movzwl	%bx, %ebx
	addl	%ebx, %ecx
	movq	192(%rsp), %rdx
	movl	%ecx, (%rdx,%r13,4)
	incl	%r14d
	cmpw	%r9w, %r14w
	jb	.LBB0_11
	movl	%r9d, %r14d
	jmp	.LBB0_11
.LBB0_17:
	movl	%r12d, %ecx
	andl	$2044, %ecx
	pshufd	$0, %xmm2, %xmm0
	pshufd	$0, %xmm4, %xmm1
	movdqa	.LCPI0_0(%rip), %xmm2
	xorl	%edx, %edx
	movdqa	.LCPI0_2(%rip), %xmm4
	pshufd	$245, %xmm0, %xmm5
	movq	.LCPI0_4(%rip), %xmm6
	movdqa	.LCPI0_5(%rip), %xmm7
	movdqa	.LCPI0_6(%rip), %xmm8
	movdqa	.LCPI0_3(%rip), %xmm12
	movl	12(%rsp), %r10d
	movq	224(%rsp), %r11
	movq	72(%rsp), %rsi
	.p2align	4
.LBB0_18:
	movdqu	(%r11,%rdx,4), %xmm13
	movdqa	%xmm13, %xmm14
	pxor	%xmm3, %xmm3
	pcmpgtd	%xmm3, %xmm14
	pand	%xmm13, %xmm14
	movdqa	%xmm4, %xmm15
	pcmpgtd	%xmm14, %xmm15
	pand	%xmm15, %xmm14
	pandn	%xmm4, %xmm15
	por	%xmm14, %xmm15
	movdqa	%xmm0, %xmm13
	pmuludq	%xmm2, %xmm13
	pshufd	$232, %xmm13, %xmm13
	pshufd	$245, %xmm2, %xmm14
	pmuludq	%xmm5, %xmm14
	pshufd	$232, %xmm14, %xmm14
	punpckldq	%xmm14, %xmm13
	movdqa	%xmm1, %xmm14
	psubd	%xmm13, %xmm14
	movq	(%r13,%rdx,2), %xmm13
	movq	(%r9,%rdx,2), %xmm3
	movdqa	%xmm13, %xmm9
	pand	%xmm6, %xmm9
	pxor	%xmm10, %xmm10
	punpcklwd	%xmm9, %xmm10
	psrlw	$8, %xmm13
	psubw	%xmm9, %xmm13
	punpcklwd	%xmm13, %xmm9
	psrad	$16, %xmm9
	movdqa	%xmm15, %xmm13
	pmuludq	%xmm9, %xmm13
	pshufd	$232, %xmm13, %xmm13
	pshufd	$245, %xmm9, %xmm9
	pshufd	$245, %xmm15, %xmm11
	pmuludq	%xmm11, %xmm9
	pshufd	$232, %xmm9, %xmm9
	punpckldq	%xmm9, %xmm13
	paddd	%xmm10, %xmm13
	movdqa	%xmm3, %xmm9
	pand	%xmm6, %xmm9
	pxor	%xmm10, %xmm10
	punpcklwd	%xmm9, %xmm10
	psrlw	$8, %xmm3
	psubw	%xmm9, %xmm3
	punpcklwd	%xmm3, %xmm3
	psrad	$16, %xmm3
	pmuludq	%xmm3, %xmm15
	pshufd	$232, %xmm15, %xmm15
	pshufd	$245, %xmm3, %xmm3
	pmuludq	%xmm11, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm15
	paddd	%xmm10, %xmm15
	psubd	%xmm13, %xmm15
	movdqa	%xmm15, %xmm3
	psrad	$9, %xmm3
	movdqa	%xmm3, %xmm9
	pcmpgtd	%xmm7, %xmm9
	pand	%xmm9, %xmm3
	pandn	%xmm7, %xmm9
	por	%xmm3, %xmm9
	movdqa	%xmm8, %xmm3
	pcmpgtd	%xmm9, %xmm3
	pand	%xmm3, %xmm9
	pandn	%xmm8, %xmm3
	por	%xmm9, %xmm3
	pshuflw	$232, %xmm14, %xmm9
	pand	.LCPI0_1(%rip), %xmm14
	pshufd	$245, %xmm3, %xmm10
	pmuludq	%xmm14, %xmm3
	pshufd	$245, %xmm14, %xmm11
	pmuludq	%xmm10, %xmm11
	pshufd	$232, %xmm3, %xmm3
	pshufd	$232, %xmm11, %xmm10
	punpckldq	%xmm10, %xmm3
	pand	.LCPI0_7(%rip), %xmm15
	packssdw	%xmm15, %xmm15
	pshufhw	$232, %xmm9, %xmm9
	pshufd	$232, %xmm9, %xmm9
	movdqa	%xmm15, %xmm10
	pmulhuw	%xmm9, %xmm10
	pmullw	%xmm9, %xmm15
	punpcklwd	%xmm10, %xmm15
	pslld	$7, %xmm13
	psrld	$9, %xmm15
	paddd	%xmm13, %xmm15
	paddd	%xmm3, %xmm15
	psrld	$23, %xmm15
	pand	.LCPI0_8(%rip), %xmm15
	packuswb	%xmm15, %xmm15
	packuswb	%xmm15, %xmm15
	movd	%xmm15, (%rsi,%rdx)
	addq	$4, %rdx
	paddd	%xmm12, %xmm2
	cmpq	%rdx, %rcx
	jne	.LBB0_18
	cmpl	%r12d, %ecx
	jne	.LBB0_20
.LBB0_26:
	addq	$136, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.LBB0_20:
	movl	%r10d, %edx
	imull	%ecx, %edx
	subl	%edx, %ebp
	movl	$65536, %edx
	jmp	.LBB0_21
	.p2align	4
.LBB0_25:
	shll	$7, %esi
	movzwl	%bp, %r9d
	imull	%r9d, %r8d
	andl	$511, %edi
	imull	%r9d, %edi
	shrl	$9, %edi
	addl	%esi, %edi
	addl	%r8d, %edi
	shrl	$23, %edi
	movq	72(%rsp), %rsi
	movb	%dil, (%rsi,%rcx)
	incq	%rcx
	subl	%r10d, %ebp
	cmpq	%rcx, %r12
	movq	%rbx, %r9
	je	.LBB0_26
.LBB0_21:
	movl	(%r11,%rcx,4), %r8d
	testl	%r8d, %r8d
	cmovlel	%eax, %r8d
	cmpl	$65536, %r8d
	cmovgel	%edx, %r8d
	movzwl	(%r13,%rcx,2), %esi
	movq	%r9, %rbx
	movzwl	(%r9,%rcx,2), %edi
	movzbl	%sil, %r9d
	shrl	$8, %esi
	subl	%r9d, %esi
	shll	$16, %r9d
	movswl	%si, %esi
	imull	%r8d, %esi
	addl	%r9d, %esi
	movzbl	%dil, %r9d
	shrl	$8, %edi
	subl	%r9d, %edi
	shll	$16, %r9d
	movswl	%di, %edi
	imull	%r8d, %edi
	addl	%r9d, %edi
	subl	%esi, %edi
	movl	%edi, %r8d
	sarl	$9, %r8d
	cmpl	$-32767, %r8d
	jge	.LBB0_23
	movl	$-32768, %r8d
.LBB0_23:
	cmpl	$32767, %r8d
	jl	.LBB0_25
	movl	$32767, %r8d
	jmp	.LBB0_25
.Lfunc_end0:
	.size	ouro_rotate1_any, .Lfunc_end0-ouro_rotate1_any
	.section	.text.unlikely.,"ax",@progbits
	.p2align	4
	.type	ouro.two.i8,@function
ouro.two.i8:
	cmpq	%rsi, %rdx
	jae	.LBB1_1
	movzbl	(%rdi,%rdx), %eax
	jmp	.LBB1_3
.LBB1_1:
	xorl	%eax, %eax
.LBB1_3:
	incq	%rdx
	cmpq	%rsi, %rdx
	jae	.LBB1_4
	movzbl	(%rdi,%rdx), %ecx
	shll	$8, %ecx
	jmp	.LBB1_6
.LBB1_4:
	xorl	%ecx, %ecx
.LBB1_6:
	movzwl	%ax, %eax
	orl	%ecx, %eax
	retq
.Lfunc_end1:
	.size	ouro.two.i8, .Lfunc_end1-ouro.two.i8
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
