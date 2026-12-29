/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.long	2147483648
	.long	2147483648
	.long	2147483648
	.long	2147483648
.LCPI0_1:
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
.LCPI0_2:
	.long	256
	.long	256
	.long	256
	.long	256
.LCPI0_3:
	.short	256
	.short	256
	.short	256
	.short	256
	.zero	2
	.zero	2
	.zero	2
	.zero	2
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
	.long	32768
	.long	32768
	.long	32768
	.long	32768
	.text
	.globl	ouro_perspective_any
	.p2align	4
	.type	ouro_perspective_any,@function
ouro_perspective_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$72, %rsp
	movl	(%r8), %eax
	movl	4(%r8), %r13d
	xorl	%r10d, %r10d
	testl	%eax, %eax
	cmovlel	%r10d, %eax
	cmpl	$65535, %eax
	movl	$65535, %ecx
	cmovll	%eax, %ecx
	movl	%ecx, (%rsp)
	cmpl	$2, %r13d
	movl	$1, %r9d
	cmovll	%r9d, %r13d
	cmpl	$32767, %r13d
	movl	$32767, %eax
	cmovgel	%eax, %r13d
	movl	8(%r8), %ecx
	cmpl	$2, %ecx
	cmovgel	%ecx, %r9d
	cmpl	$32767, %r9d
	cmovgel	%eax, %r9d
	movl	12(%r8), %r12d
	testl	%r12d, %r12d
	movl	$0, %eax
	cmovgl	%r12d, %eax
	cmpl	$1024, %eax
	movl	$1024, %ebp
	cmovll	%eax, %ebp
	movl	16(%r8), %eax
	testl	%eax, %eax
	movl	$0, %r11d
	cmovgl	%eax, %r11d
	cmpl	$3, %r11d
	movl	$3, %ecx
	cmovgel	%ecx, %r11d
	movl	%r11d, 8(%rsp)
	movl	20(%r8), %r8d
	testl	%r8d, %r8d
	cmovgl	%r8d, %r10d
	movq	%rsi, 16(%rsp)
	cmpl	$3, %r10d
	cmovgel	%ecx, %r10d
	movl	%r10d, 12(%rsp)
	movq	240(%rsp), %r8
	movq	224(%rsp), %r15
	testl	%eax, %eax
	jle	.LBB0_4
	testl	%r12d, %r12d
	jle	.LBB0_41
	movl	8(%rsp), %ecx
	cmpl	$1, %r12d
	jne	.LBB0_11
	xorl	%eax, %eax
	jmp	.LBB0_13
.LBB0_4:
	testl	%r12d, %r12d
	jle	.LBB0_41
	cmpl	$8, %r12d
	jae	.LBB0_7
	xorl	%eax, %eax
	jmp	.LBB0_10
.LBB0_11:
	movl	%ebp, %r10d
	andl	$2046, %r10d
	movl	$2, %r11d
	xorl	%eax, %eax
	.p2align	4
.LBB0_12:
	leaq	-2(%r11), %rbx
	shlq	%cl, %rbx
	movl	(%rdx,%rbx,4), %r14d
	movl	%r14d, -4(%r15,%r11,2)
	movl	4(%rdx,%rbx,4), %ebx
	movq	%r11, %r14
	shlq	%cl, %r14
	movl	%ebx, -4(%r8,%r11,2)
	movl	(%rdx,%r14,4), %ebx
	movl	%ebx, (%r15,%r11,2)
	movl	4(%rdx,%r14,4), %ebx
	movl	%ebx, (%r8,%r11,2)
	addq	$2, %rax
	addq	$4, %r11
	cmpq	%rax, %r10
	jne	.LBB0_12
.LBB0_13:
	testb	$1, %bpl
	je	.LBB0_15
	leaq	(%rax,%rax), %r10
	shlq	%cl, %r10
	movl	(%rdx,%r10,4), %ecx
	movl	%ecx, (%r15,%rax,4)
	movl	4(%rdx,%r10,4), %ecx
	movl	%ecx, (%r8,%rax,4)
	jmp	.LBB0_15
.LBB0_7:
	movl	%ebp, %eax
	andl	$2040, %eax
	leaq	(,%rbp,2), %rcx
	andq	$-16, %rcx
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_8:
	movups	(%rdx,%r10,4), %xmm0
	movups	16(%rdx,%r10,4), %xmm1
	movups	32(%rdx,%r10,4), %xmm2
	movups	48(%rdx,%r10,4), %xmm3
	movaps	%xmm0, %xmm4
	shufps	$136, %xmm1, %xmm4
	shufps	$221, %xmm1, %xmm0
	movaps	%xmm2, %xmm1
	shufps	$136, %xmm3, %xmm1
	shufps	$221, %xmm3, %xmm2
	movups	%xmm4, (%r15,%r10,2)
	movups	%xmm1, 16(%r15,%r10,2)
	movups	%xmm0, (%r8,%r10,2)
	movups	%xmm2, 16(%r8,%r10,2)
	addq	$16, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_8
	cmpl	%ebp, %eax
	je	.LBB0_15
	.p2align	4
.LBB0_10:
	movl	(%rdx,%rax,8), %ecx
	movl	%ecx, (%r15,%rax,4)
	movl	4(%rdx,%rax,8), %ecx
	movl	%ecx, (%r8,%rax,4)
	incq	%rax
	cmpq	%rax, %rbp
	jne	.LBB0_10
.LBB0_15:
	movq	176(%rsp), %r11
	movq	160(%rsp), %r14
	leal	-1(%r13), %eax
	movzwl	%ax, %edx
	leal	-1(%r9), %eax
	movq	%r9, %rcx
	movzwl	%ax, %ebx
	xorl	%r10d, %r10d
	movl	%r12d, 28(%rsp)
	cmpl	$4, %r12d
	jae	.LBB0_17
	movq	%rcx, %rsi
	movq	%r13, %r9
	xorl	%r12d, %r12d
	jmp	.LBB0_20
.LBB0_17:
	movl	%ebp, %r12d
	andl	$2044, %r12d
	movd	%edx, %xmm0
	pshufd	$0, %xmm0, %xmm5
	movd	%ebx, %xmm1
	pshufd	$0, %xmm1, %xmm8
	movss	8(%rsp), %xmm7
	movss	12(%rsp), %xmm0
	movd	(%rsp), %xmm2
	pshufd	$0, %xmm2, %xmm1
	movq	%r13, %r9
	movd	%r13d, %xmm3
	pshufd	$0, %xmm3, %xmm2
	movq	%rcx, %rsi
	movd	%ecx, %xmm4
	pshufd	$0, %xmm4, %xmm3
	xorl	%ecx, %ecx
	xorps	%xmm6, %xmm6
	movss	%xmm7, %xmm6
	xorps	%xmm7, %xmm7
	movss	%xmm0, %xmm7
	movdqa	%xmm1, 48(%rsp)
	pshufd	$245, %xmm1, %xmm0
	movdqa	%xmm0, 32(%rsp)
	movdqa	.LCPI0_0(%rip), %xmm9
	pxor	%xmm9, %xmm2
	movdqa	%xmm2, %xmm4
	movdqa	.LCPI0_1(%rip), %xmm10
	movdqa	.LCPI0_2(%rip), %xmm11
	pxor	%xmm9, %xmm3
	movq	144(%rsp), %rax
	.p2align	4
.LBB0_18:
	movdqu	(%r15,%rcx,4), %xmm2
	psrad	%xmm6, %xmm2
	movdqu	(%r8,%rcx,4), %xmm12
	psrad	%xmm7, %xmm12
	movdqa	%xmm2, %xmm13
	psrad	$8, %xmm13
	movdqa	%xmm12, %xmm14
	psrad	$8, %xmm14
	movdqa	%xmm13, %xmm15
	pxor	%xmm1, %xmm1
	pcmpgtd	%xmm1, %xmm15
	pand	%xmm13, %xmm15
	movdqa	%xmm5, %xmm0
	pcmpgtd	%xmm15, %xmm0
	pand	%xmm0, %xmm15
	pandn	%xmm5, %xmm0
	por	%xmm15, %xmm0
	movdqa	%xmm14, %xmm15
	pcmpgtd	%xmm1, %xmm15
	pand	%xmm14, %xmm15
	movdqa	%xmm8, %xmm1
	pcmpgtd	%xmm15, %xmm1
	pand	%xmm1, %xmm15
	pandn	%xmm8, %xmm1
	por	%xmm15, %xmm1
	pshufd	$245, %xmm1, %xmm15
	pmuludq	48(%rsp), %xmm1
	pshufd	$232, %xmm1, %xmm1
	pmuludq	32(%rsp), %xmm15
	pshufd	$232, %xmm15, %xmm15
	punpckldq	%xmm15, %xmm1
	paddd	%xmm0, %xmm1
	movdqu	%xmm1, (%rax,%rcx,4)
	pxor	%xmm9, %xmm13
	movdqa	%xmm4, %xmm0
	pcmpgtd	%xmm13, %xmm0
	movdqa	%xmm2, %xmm1
	pand	%xmm10, %xmm1
	pand	%xmm0, %xmm1
	pandn	%xmm11, %xmm0
	por	%xmm1, %xmm0
	psrad	$31, %xmm2
	pandn	%xmm0, %xmm2
	movdqu	%xmm2, (%r14,%rcx,4)
	pxor	%xmm9, %xmm14
	movdqa	%xmm3, %xmm0
	pcmpgtd	%xmm14, %xmm0
	movdqa	%xmm12, %xmm1
	pand	%xmm10, %xmm1
	pand	%xmm0, %xmm1
	pandn	%xmm11, %xmm0
	por	%xmm1, %xmm0
	psrad	$31, %xmm12
	pandn	%xmm0, %xmm12
	movdqu	%xmm12, (%r11,%rcx,4)
	addq	$4, %rcx
	cmpq	%rcx, %r12
	jne	.LBB0_18
	cmpl	%ebp, %r12d
	jne	.LBB0_20
.LBB0_26:
	movq	208(%rsp), %r9
	movq	192(%rsp), %r13
	xorl	%r12d, %r12d
	movq	16(%rsp), %r14
	subq	$1, %r14
	cmovbq	%r12, %r14
	movl	(%rsp), %r15d
	movq	144(%rsp), %rcx
	.p2align	4
.LBB0_27:
	movslq	(%rcx,%r12,4), %rbx
	cmpq	%rbx, %r14
	jbe	.LBB0_29
	movzwl	(%rdi,%rbx), %eax
	movw	%ax, (%r13,%r12,2)
	addq	%r15, %rbx
	cmpq	%r14, %rbx
	jae	.LBB0_32
.LBB0_31:
	movzwl	(%rdi,%rbx), %eax
	movw	%ax, (%r9,%r12,2)
	incq	%r12
	cmpq	%r12, %rbp
	jne	.LBB0_27
	jmp	.LBB0_34
.LBB0_29:
	movq	%rdi, (%rsp)
	movq	(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	%rbx, %rdx
	callq	ouro.two.i8
	movq	208(%rsp), %r9
	movq	144(%rsp), %rcx
	movq	(%rsp), %rdi
	movw	%ax, (%r13,%r12,2)
	addq	%r15, %rbx
	cmpq	%r14, %rbx
	jb	.LBB0_31
.LBB0_32:
	movq	%rdi, (%rsp)
	movq	(%rsp), %rdi
	movq	16(%rsp), %rsi
	movq	%rbx, %rdx
	movq	%r9, %rbx
	callq	ouro.two.i8
	movq	%rbx, %r9
	movq	144(%rsp), %rcx
	movq	(%rsp), %rdi
	movw	%ax, (%r9,%r12,2)
	incq	%r12
	cmpq	%r12, %rbp
	jne	.LBB0_27
.LBB0_34:
	xorl	%eax, %eax
	cmpl	$4, 28(%rsp)
	jae	.LBB0_36
	xorl	%ecx, %ecx
	movq	176(%rsp), %rbx
	movq	160(%rsp), %r14
	movq	128(%rsp), %r12
	jmp	.LBB0_39
.LBB0_20:
	movl	$256, %eax
	jmp	.LBB0_21
	.p2align	4
.LBB0_25:
	imull	(%rsp), %r13d
	addl	%r14d, %r13d
	movq	144(%rsp), %r14
	movl	%r13d, (%r14,%r12,4)
	movq	160(%rsp), %r14
	movl	%ecx, (%r14,%r12,4)
	movq	176(%rsp), %rcx
	movl	%r11d, (%rcx,%r12,4)
	incq	%r12
	cmpq	%r12, %rbp
	je	.LBB0_26
.LBB0_21:
	movl	(%r15,%r12,4), %r14d
	movl	8(%rsp), %ecx
	sarl	%cl, %r14d
	movl	(%r8,%r12,4), %r13d
	movl	12(%rsp), %ecx
	sarl	%cl, %r13d
	movzbl	%r14b, %ecx
	sarl	$8, %r14d
	movzbl	%r13b, %r11d
	sarl	$8, %r13d
	cmpl	%r9d, %r14d
	cmovael	%eax, %ecx
	cmpl	%esi, %r13d
	cmovael	%eax, %r11d
	testl	%r13d, %r13d
	cmovlel	%r10d, %r13d
	cmovsl	%r10d, %r11d
	testl	%r14d, %r14d
	cmovlel	%r10d, %r14d
	cmovsl	%r10d, %ecx
	cmpl	%edx, %r14d
	jl	.LBB0_23
	movl	%edx, %r14d
.LBB0_23:
	cmpl	%ebx, %r13d
	jl	.LBB0_25
	movl	%ebx, %r13d
	jmp	.LBB0_25
.LBB0_36:
	movl	%ebp, %ecx
	andl	$2044, %ecx
	xorl	%edx, %edx
	pxor	%xmm0, %xmm0
	movdqa	.LCPI0_2(%rip), %xmm1
	movdqa	.LCPI0_3(%rip), %xmm2
	movq	.LCPI0_4(%rip), %xmm3
	movdqa	.LCPI0_5(%rip), %xmm4
	movdqa	.LCPI0_1(%rip), %xmm5
	movq	176(%rsp), %rbx
	movq	160(%rsp), %r14
	movq	128(%rsp), %r12
	.p2align	4
.LBB0_37:
	movdqu	(%r14,%rdx,4), %xmm6
	movdqa	%xmm6, %xmm8
	pcmpgtd	%xmm0, %xmm8
	pand	%xmm6, %xmm8
	movdqa	%xmm1, %xmm7
	pcmpgtd	%xmm8, %xmm7
	pand	%xmm7, %xmm8
	pandn	%xmm1, %xmm7
	por	%xmm8, %xmm7
	packssdw	%xmm7, %xmm7
	movdqu	(%rbx,%rdx,4), %xmm6
	movdqa	%xmm6, %xmm8
	pcmpgtd	%xmm0, %xmm8
	pand	%xmm6, %xmm8
	movdqa	%xmm1, %xmm6
	pcmpgtd	%xmm8, %xmm6
	pand	%xmm6, %xmm8
	pandn	%xmm1, %xmm6
	por	%xmm8, %xmm6
	movq	(%r13,%rdx,2), %xmm9
	movq	(%r9,%rdx,2), %xmm8
	movdqa	%xmm2, %xmm10
	psubw	%xmm7, %xmm10
	movdqa	%xmm9, %xmm11
	pand	%xmm3, %xmm11
	pmullw	%xmm10, %xmm11
	punpcklwd	%xmm0, %xmm11
	psrlw	$8, %xmm9
	pmullw	%xmm7, %xmm9
	punpcklwd	%xmm0, %xmm9
	paddd	%xmm11, %xmm9
	movdqa	%xmm8, %xmm11
	pand	%xmm3, %xmm11
	pmullw	%xmm10, %xmm11
	punpcklwd	%xmm0, %xmm11
	psrlw	$8, %xmm8
	pmullw	%xmm7, %xmm8
	punpcklwd	%xmm0, %xmm8
	paddd	%xmm11, %xmm8
	movdqa	%xmm1, %xmm7
	psubd	%xmm6, %xmm7
	pshufd	$245, %xmm9, %xmm10
	pmuludq	%xmm7, %xmm9
	pshufd	$232, %xmm9, %xmm9
	pshufd	$245, %xmm7, %xmm7
	pmuludq	%xmm10, %xmm7
	pshufd	$232, %xmm7, %xmm7
	punpckldq	%xmm7, %xmm9
	pshufd	$245, %xmm8, %xmm7
	pmuludq	%xmm6, %xmm8
	pshufd	$232, %xmm8, %xmm8
	pshufd	$245, %xmm6, %xmm6
	pmuludq	%xmm7, %xmm6
	pshufd	$232, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm8
	paddd	%xmm9, %xmm8
	paddd	%xmm4, %xmm8
	psrld	$16, %xmm8
	pand	%xmm5, %xmm8
	packuswb	%xmm8, %xmm8
	packuswb	%xmm8, %xmm8
	movd	%xmm8, (%r12,%rdx)
	addq	$4, %rdx
	cmpq	%rdx, %rcx
	jne	.LBB0_37
	cmpl	%ebp, %ecx
	je	.LBB0_41
.LBB0_39:
	movl	$256, %edx
	.p2align	4
.LBB0_40:
	movl	(%r14,%rcx,4), %edi
	testl	%edi, %edi
	cmovlel	%eax, %edi
	cmpl	$256, %edi
	cmovgel	%edx, %edi
	movl	(%rbx,%rcx,4), %esi
	testl	%esi, %esi
	cmovlel	%eax, %esi
	cmpl	$256, %esi
	cmovgel	%edx, %esi
	movzwl	(%r13,%rcx,2), %r8d
	movq	%r9, %r15
	movzwl	(%r9,%rcx,2), %r9d
	movl	$256, %r10d
	subl	%edi, %r10d
	movzbl	%r8b, %r11d
	imull	%r10d, %r11d
	movzwl	%r11w, %r11d
	shrl	$8, %r8d
	imull	%edi, %r8d
	movzwl	%r8w, %r8d
	addl	%r11d, %r8d
	movzbl	%r9b, %r11d
	imull	%r10d, %r11d
	movzwl	%r11w, %r10d
	shrl	$8, %r9d
	imull	%edi, %r9d
	movzwl	%r9w, %edi
	addl	%r10d, %edi
	movl	$256, %r9d
	subl	%esi, %r9d
	imull	%r8d, %r9d
	imull	%esi, %edi
	leal	(%rdi,%r9), %esi
	addl	$32768, %esi
	movq	%r15, %r9
	shrl	$16, %esi
	movb	%sil, (%r12,%rcx)
	incq	%rcx
	cmpq	%rcx, %rbp
	jne	.LBB0_40
.LBB0_41:
	addq	$72, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_perspective_any, .Lfunc_end0-ouro_perspective_any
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
