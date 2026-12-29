/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_nlbox3_any
	.p2align	4
	.type	ouro_nlbox3_any,@function
ouro_nlbox3_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$32, %rsp
	movslq	4(%r8), %rax
	movq	%rax, -112(%rsp)
	cmpq	$-5, %rax
	jl	.LBB0_41
	movq	200(%rsp), %rcx
	movq	184(%rsp), %rsi
	movq	168(%rsp), %r9
	movq	152(%rsp), %r13
	movslq	8(%r8), %r10
	leaq	6(%r10), %r15
	movl	12(%r8), %ebp
	movslq	16(%r8), %rax
	movq	%rax, -40(%rsp)
	movslq	(%r8), %rax
	movq	%rax, -104(%rsp)
	movq	%r10, %rax
	shlq	$26, %rax
	movl	$4227858432, %r8d
	addq	%rax, %r8
	sarq	$32, %r8
	movq	%r8, -88(%rsp)
	movl	$64, %eax
	subq	%r10, %rax
	movq	%rax, -48(%rsp)
	addq	$5, -112(%rsp)
	leaq	68(%r10), %rax
	movq	%r15, %r8
	andq	$-8, %r8
	movq	%r8, -80(%rsp)
	movd	%ebp, %xmm1
	pshufd	$0, %xmm1, %xmm0
	movq	%rax, -32(%rsp)
	andq	$-16, %rax
	movq	%rax, -120(%rsp)
	pshuflw	$0, %xmm1, %xmm1
	pshufd	$68, %xmm1, %xmm2
	pxor	%xmm3, %xmm3
	movq	88(%rsp), %rax
	leaq	3(%rdx), %r8
	movq	%r8, -56(%rsp)
	leaq	-64(%r10), %r8
	movq	%r8, 16(%rsp)
	leaq	16(%rcx,%r10,2), %r8
	movq	%r8, -64(%rsp)
	movq	%r10, -96(%rsp)
	leaq	(%rcx,%r10,2), %r8
	movq	%r8, -72(%rsp)
	xorl	%r8d, %r8d
	movq	$0, -128(%rsp)
	movq	%r15, -24(%rsp)
	jmp	.LBB0_2
	.p2align	4
.LBB0_40:
	movq	(%rsp), %rdx
	movq	-104(%rsp), %r8
	addq	%r8, %rdx
	movq	-8(%rsp), %rdi
	addq	%r8, %rdi
	movq	-128(%rsp), %r8
	cmpq	-112(%rsp), %r8
	leaq	1(%r8), %r8
	movq	%r8, -128(%rsp)
	movq	-24(%rsp), %r15
	movq	-16(%rsp), %r8
	je	.LBB0_41
.LBB0_2:
	leaq	1(%r8), %r10
	cmpq	$6, %r8
	movl	$0, %r11d
	cmovneq	%r10, %r11
	movq	%r11, -16(%rsp)
	cmpl	$-5, -96(%rsp)
	jl	.LBB0_11
	imulq	%r15, %r8
	movq	136(%rsp), %r10
	leaq	(%r10,%r8,2), %rbx
	cmpq	$8, %r15
	jae	.LBB0_5
	xorl	%r14d, %r14d
	jmp	.LBB0_8
	.p2align	4
.LBB0_5:
	xorl	%r8d, %r8d
	movq	-80(%rsp), %r10
	.p2align	4
.LBB0_6:
	movq	(%rdi,%r8), %xmm4
	movq	(%rdx,%r8), %xmm5
	movdqa	%xmm4, %xmm6
	pmaxub	%xmm5, %xmm6
	pminub	%xmm5, %xmm4
	punpcklbw	%xmm3, %xmm4
	punpcklbw	%xmm3, %xmm6
	psubw	%xmm4, %xmm6
	movdqa	%xmm6, %xmm4
	pmulhw	%xmm6, %xmm4
	pmullw	%xmm6, %xmm6
	movdqa	%xmm6, %xmm5
	punpckhwd	%xmm4, %xmm5
	punpcklwd	%xmm4, %xmm6
	movdqa	%xmm6, %xmm4
	pcmpgtd	%xmm0, %xmm4
	movdqa	%xmm0, %xmm7
	pand	%xmm4, %xmm7
	pandn	%xmm6, %xmm4
	por	%xmm7, %xmm4
	movdqa	%xmm5, %xmm6
	pcmpgtd	%xmm0, %xmm6
	movdqa	%xmm0, %xmm7
	pand	%xmm6, %xmm7
	pandn	%xmm5, %xmm6
	por	%xmm7, %xmm6
	pslld	$16, %xmm6
	psrad	$16, %xmm6
	pslld	$16, %xmm4
	psrad	$16, %xmm4
	packssdw	%xmm6, %xmm4
	movdqu	(%r13,%r8,2), %xmm5
	movdqu	(%rbx,%r8,2), %xmm6
	psubw	%xmm6, %xmm5
	paddw	%xmm4, %xmm5
	movdqu	%xmm5, (%r13,%r8,2)
	movdqu	%xmm4, (%rbx,%r8,2)
	addq	$8, %r8
	cmpq	%r8, %r10
	jne	.LBB0_6
	movq	%r10, %r14
	cmpq	%r10, %r15
	jne	.LBB0_8
	.p2align	4
.LBB0_11:
	movq	%rdi, -8(%rsp)
	movq	%rdx, (%rsp)
	cmpq	$6, -128(%rsp)
	jb	.LBB0_40
	cmpl	$-67, -96(%rsp)
	movq	-32(%rsp), %r10
	jl	.LBB0_20
	movzwl	(%r13), %edx
	cmpq	$16, %r10
	jae	.LBB0_15
	xorl	%edi, %edi
	jmp	.LBB0_19
	.p2align	4
.LBB0_10:
	movzwl	(%r13,%r14,2), %r10d
	subw	(%rbx,%r14,2), %r10w
	addl	%r8d, %r10d
	movw	%r10w, (%r13,%r14,2)
	movw	%r8w, (%rbx,%r14,2)
	incq	%r14
	cmpq	%r14, %r15
	je	.LBB0_11
.LBB0_8:
	movzbl	(%rdi,%r14), %r8d
	movzbl	(%rdx,%r14), %r11d
	cmpb	%r11b, %r8b
	movl	%r11d, %r10d
	cmoval	%r8d, %r10d
	movzbl	%r10b, %r10d
	cmovbl	%r8d, %r11d
	movzbl	%r11b, %r8d
	subl	%r8d, %r10d
	imull	%r10d, %r10d
	movl	%ebp, %r8d
	cmpl	%r10d, %ebp
	jl	.LBB0_10
	movl	%r10d, %r8d
	jmp	.LBB0_10
.LBB0_15:
	movd	%edx, %xmm4
	pslldq	$14, %xmm4
	xorl	%edx, %edx
	movq	-120(%rsp), %rdi
	.p2align	4
.LBB0_16:
	movdqu	2(%r13,%rdx,2), %xmm5
	movdqa	%xmm5, %xmm6
	pslldq	$2, %xmm6
	psrldq	$14, %xmm4
	por	%xmm6, %xmm4
	paddw	%xmm5, %xmm4
	movdqu	%xmm4, (%r9,%rdx,2)
	movdqu	18(%r13,%rdx,2), %xmm4
	psrldq	$14, %xmm5
	movdqa	%xmm4, %xmm6
	pslldq	$2, %xmm6
	por	%xmm5, %xmm6
	paddw	%xmm4, %xmm6
	movdqu	%xmm6, 16(%r9,%rdx,2)
	addq	$16, %rdx
	cmpq	%rdx, %rdi
	jne	.LBB0_16
	cmpq	%rdi, %r10
	je	.LBB0_20
	pextrw	$7, %xmm4, %edx
	movq	-120(%rsp), %rdi
	.p2align	4
.LBB0_19:
	movzwl	2(%r13,%rdi,2), %r8d
	addl	%r8d, %edx
	movw	%dx, (%r9,%rdi,2)
	incq	%rdi
	movl	%r8d, %edx
	cmpq	%rdi, %r10
	jne	.LBB0_19
.LBB0_20:
	cmpq	$0, -88(%rsp)
	jle	.LBB0_40
	movq	-128(%rsp), %rdi
	leal	-6(%rdi), %edx
	movslq	%edx, %rdx
	imulq	-40(%rsp), %rdx
	addq	$-3, %rdi
	imulq	-104(%rsp), %rdi
	addq	-56(%rsp), %rdi
	movq	%rdi, 8(%rsp)
	movq	104(%rsp), %rdi
	leaq	(%rdi,%rdx,4), %r11
	movq	120(%rsp), %rdi
	leaq	(%rdi,%rdx,4), %r8
	movq	-72(%rsp), %r15
	movq	-64(%rsp), %rbx
	movq	-48(%rsp), %rdi
	xorl	%edx, %edx
	jmp	.LBB0_22
	.p2align	4
.LBB0_39:
	incq	%rdx
	movq	24(%rsp), %rdi
	addq	$64, %rdi
	addq	$-128, %rbx
	addq	$-128, %r15
	cmpq	-88(%rsp), %rdx
	je	.LBB0_40
.LBB0_22:
	cmpq	$2, %rdi
	movl	$1, %r12d
	cmovgeq	%rdi, %r12
	movq	%rdx, %r14
	shlq	$6, %r14
	movq	%rdx, %r10
	shlq	$7, %r10
	movdqu	(%r9,%r10), %xmm4
	movdqu	4(%r9,%r10), %xmm5
	paddw	%xmm4, %xmm5
	movdqu	8(%r9,%r10), %xmm4
	movdqu	12(%r13,%r10), %xmm6
	paddw	%xmm4, %xmm6
	paddw	%xmm5, %xmm6
	movdqa	%xmm6, %xmm4
	punpckhwd	%xmm3, %xmm4
	punpcklwd	%xmm3, %xmm6
	movdqa	%xmm6, %xmm5
	pcmpgtd	%xmm0, %xmm5
	movdqa	%xmm0, %xmm7
	pand	%xmm5, %xmm7
	pandn	%xmm6, %xmm5
	por	%xmm7, %xmm5
	movdqa	%xmm4, %xmm6
	pcmpgtd	%xmm0, %xmm6
	movdqa	%xmm0, %xmm7
	pand	%xmm6, %xmm7
	pandn	%xmm4, %xmm6
	por	%xmm7, %xmm6
	pslld	$16, %xmm6
	psrad	$16, %xmm6
	pslld	$16, %xmm5
	psrad	$16, %xmm5
	packssdw	%xmm6, %xmm5
	movdqu	%xmm5, (%rcx)
	movdqu	16(%r9,%r10), %xmm4
	movdqu	20(%r9,%r10), %xmm5
	paddw	%xmm4, %xmm5
	movdqu	24(%r9,%r10), %xmm4
	movdqu	28(%r13,%r10), %xmm6
	paddw	%xmm4, %xmm6
	paddw	%xmm5, %xmm6
	movdqa	%xmm6, %xmm4
	punpckhwd	%xmm3, %xmm4
	punpcklwd	%xmm3, %xmm6
	movdqa	%xmm6, %xmm5
	pcmpgtd	%xmm0, %xmm5
	movdqa	%xmm0, %xmm7
	pand	%xmm5, %xmm7
	pandn	%xmm6, %xmm5
	por	%xmm7, %xmm5
	movdqa	%xmm4, %xmm6
	pcmpgtd	%xmm0, %xmm6
	movdqa	%xmm0, %xmm7
	pand	%xmm6, %xmm7
	pandn	%xmm4, %xmm6
	por	%xmm7, %xmm6
	pslld	$16, %xmm6
	psrad	$16, %xmm6
	pslld	$16, %xmm5
	psrad	$16, %xmm5
	packssdw	%xmm6, %xmm5
	movdqu	%xmm5, 16(%rcx)
	movdqu	32(%r9,%r10), %xmm4
	movdqu	36(%r9,%r10), %xmm5
	paddw	%xmm4, %xmm5
	movdqu	40(%r9,%r10), %xmm4
	movdqu	44(%r13,%r10), %xmm6
	paddw	%xmm4, %xmm6
	paddw	%xmm5, %xmm6
	movdqa	%xmm6, %xmm4
	punpckhwd	%xmm3, %xmm4
	punpcklwd	%xmm3, %xmm6
	movdqa	%xmm6, %xmm5
	pcmpgtd	%xmm0, %xmm5
	movdqa	%xmm0, %xmm7
	pand	%xmm5, %xmm7
	pandn	%xmm6, %xmm5
	por	%xmm7, %xmm5
	movdqa	%xmm4, %xmm6
	pcmpgtd	%xmm0, %xmm6
	movdqa	%xmm0, %xmm7
	pand	%xmm6, %xmm7
	pandn	%xmm4, %xmm6
	por	%xmm7, %xmm6
	pslld	$16, %xmm6
	psrad	$16, %xmm6
	pslld	$16, %xmm5
	psrad	$16, %xmm5
	packssdw	%xmm6, %xmm5
	movdqu	%xmm5, 32(%rcx)
	movdqu	48(%r9,%r10), %xmm4
	movdqu	52(%r9,%r10), %xmm5
	paddw	%xmm4, %xmm5
	movdqu	56(%r9,%r10), %xmm4
	movdqu	60(%r13,%r10), %xmm6
	paddw	%xmm4, %xmm6
	paddw	%xmm5, %xmm6
	movdqa	%xmm6, %xmm4
	punpckhwd	%xmm3, %xmm4
	punpcklwd	%xmm3, %xmm6
	movdqa	%xmm6, %xmm5
	pcmpgtd	%xmm0, %xmm5
	movdqa	%xmm0, %xmm7
	pand	%xmm5, %xmm7
	pandn	%xmm6, %xmm5
	por	%xmm7, %xmm5
	movdqa	%xmm4, %xmm6
	pcmpgtd	%xmm0, %xmm6
	movdqa	%xmm0, %xmm7
	pand	%xmm6, %xmm7
	pandn	%xmm4, %xmm6
	por	%xmm7, %xmm6
	pslld	$16, %xmm6
	psrad	$16, %xmm6
	pslld	$16, %xmm5
	psrad	$16, %xmm5
	packssdw	%xmm6, %xmm5
	movdqu	%xmm5, 48(%rcx)
	movdqu	64(%r9,%r10), %xmm4
	movdqu	68(%r9,%r10), %xmm5
	paddw	%xmm4, %xmm5
	movdqu	72(%r9,%r10), %xmm4
	movdqu	76(%r13,%r10), %xmm6
	paddw	%xmm4, %xmm6
	paddw	%xmm5, %xmm6
	movdqa	%xmm6, %xmm4
	punpckhwd	%xmm3, %xmm4
	punpcklwd	%xmm3, %xmm6
	movdqa	%xmm6, %xmm5
	pcmpgtd	%xmm0, %xmm5
	movdqa	%xmm0, %xmm7
	pand	%xmm5, %xmm7
	pandn	%xmm6, %xmm5
	por	%xmm7, %xmm5
	movdqa	%xmm4, %xmm6
	pcmpgtd	%xmm0, %xmm6
	movdqa	%xmm0, %xmm7
	pand	%xmm6, %xmm7
	pandn	%xmm4, %xmm6
	por	%xmm7, %xmm6
	pslld	$16, %xmm6
	psrad	$16, %xmm6
	pslld	$16, %xmm5
	psrad	$16, %xmm5
	packssdw	%xmm6, %xmm5
	movdqu	%xmm5, 64(%rcx)
	movdqu	80(%r9,%r10), %xmm4
	movdqu	84(%r9,%r10), %xmm5
	paddw	%xmm4, %xmm5
	movdqu	88(%r9,%r10), %xmm4
	movdqu	92(%r13,%r10), %xmm6
	paddw	%xmm4, %xmm6
	paddw	%xmm5, %xmm6
	movdqa	%xmm6, %xmm4
	punpckhwd	%xmm3, %xmm4
	punpcklwd	%xmm3, %xmm6
	movdqa	%xmm6, %xmm5
	pcmpgtd	%xmm0, %xmm5
	movdqa	%xmm0, %xmm7
	pand	%xmm5, %xmm7
	pandn	%xmm6, %xmm5
	por	%xmm7, %xmm5
	movdqa	%xmm4, %xmm6
	pcmpgtd	%xmm0, %xmm6
	movdqa	%xmm0, %xmm7
	pand	%xmm6, %xmm7
	pandn	%xmm4, %xmm6
	por	%xmm7, %xmm6
	pslld	$16, %xmm6
	psrad	$16, %xmm6
	pslld	$16, %xmm5
	psrad	$16, %xmm5
	packssdw	%xmm6, %xmm5
	movdqu	%xmm5, 80(%rcx)
	movdqu	96(%r9,%r10), %xmm4
	movdqu	100(%r9,%r10), %xmm5
	paddw	%xmm4, %xmm5
	movdqu	104(%r9,%r10), %xmm4
	movdqu	108(%r13,%r10), %xmm6
	paddw	%xmm4, %xmm6
	paddw	%xmm5, %xmm6
	movdqa	%xmm6, %xmm4
	punpckhwd	%xmm3, %xmm4
	punpcklwd	%xmm3, %xmm6
	movdqa	%xmm6, %xmm5
	pcmpgtd	%xmm0, %xmm5
	movdqa	%xmm0, %xmm7
	pand	%xmm5, %xmm7
	pandn	%xmm6, %xmm5
	por	%xmm7, %xmm5
	movdqa	%xmm4, %xmm6
	pcmpgtd	%xmm0, %xmm6
	movdqa	%xmm0, %xmm7
	pand	%xmm6, %xmm7
	pandn	%xmm4, %xmm6
	por	%xmm7, %xmm6
	pslld	$16, %xmm6
	psrad	$16, %xmm6
	pslld	$16, %xmm5
	psrad	$16, %xmm5
	packssdw	%xmm6, %xmm5
	movdqu	%xmm5, 96(%rcx)
	movdqu	112(%r9,%r10), %xmm4
	movdqu	116(%r9,%r10), %xmm5
	paddw	%xmm4, %xmm5
	movdqu	120(%r9,%r10), %xmm4
	movdqu	124(%r13,%r10), %xmm6
	paddw	%xmm4, %xmm6
	paddw	%xmm5, %xmm6
	movdqa	%xmm6, %xmm4
	punpckhwd	%xmm3, %xmm4
	punpcklwd	%xmm3, %xmm6
	movdqa	%xmm6, %xmm5
	pcmpgtd	%xmm0, %xmm5
	movdqa	%xmm0, %xmm7
	pand	%xmm5, %xmm7
	pandn	%xmm6, %xmm5
	por	%xmm7, %xmm5
	movdqa	%xmm4, %xmm6
	pcmpgtd	%xmm0, %xmm6
	movdqa	%xmm0, %xmm7
	pand	%xmm6, %xmm7
	pandn	%xmm4, %xmm6
	por	%xmm7, %xmm6
	pslld	$16, %xmm6
	psrad	$16, %xmm6
	pslld	$16, %xmm5
	psrad	$16, %xmm5
	packssdw	%xmm6, %xmm5
	movdqu	%xmm5, 112(%rcx)
	cmpq	16(%rsp), %r14
	movq	%rdi, 24(%rsp)
	jle	.LBB0_35
	cmpq	$4, %rdi
	jge	.LBB0_25
	xorl	%r10d, %r10d
	jmp	.LBB0_34
	.p2align	4
.LBB0_25:
	cmpq	$16, %rdi
	jae	.LBB0_27
	xorl	%r10d, %r10d
	jmp	.LBB0_31
.LBB0_27:
	movq	%r12, %r10
	movabsq	$9223372036854775792, %rdi
	andq	%rdi, %r10
	xorl	%edi, %edi
	.p2align	4
.LBB0_28:
	movdqu	%xmm2, -16(%rbx,%rdi,2)
	movdqu	%xmm2, (%rbx,%rdi,2)
	addq	$16, %rdi
	cmpq	%rdi, %r10
	jne	.LBB0_28
	cmpq	%r10, %r12
	je	.LBB0_35
	testb	$12, %r12b
	je	.LBB0_34
.LBB0_31:
	movq	%r10, %r13
	movq	%r12, %rdi
	movabsq	$9223372036854775804, %r10
	andq	%r10, %rdi
	movabsq	$9223372036854775792, %r10
	addq	$12, %r10
	andq	%r12, %r10
	.p2align	4
.LBB0_32:
	movq	%xmm1, (%r15,%r13,2)
	addq	$4, %r13
	cmpq	%r13, %rdi
	jne	.LBB0_32
	cmpq	%r10, %r12
	movq	152(%rsp), %r13
	je	.LBB0_35
	.p2align	4
.LBB0_34:
	movw	%bp, (%r15,%r10,2)
	incq	%r10
	cmpq	%r10, %r12
	jne	.LBB0_34
.LBB0_35:
	movdqu	(%rcx), %xmm4
	movdqu	16(%rcx), %xmm5
	movdqu	32(%rcx), %xmm6
	movdqu	48(%rcx), %xmm7
	movdqa	%xmm4, %xmm8
	psubusw	%xmm5, %xmm8
	psubw	%xmm8, %xmm4
	movdqa	%xmm4, %xmm5
	psubusw	%xmm6, %xmm5
	psubw	%xmm5, %xmm4
	movdqa	%xmm4, %xmm5
	psubusw	%xmm7, %xmm5
	psubw	%xmm5, %xmm4
	movdqu	64(%rcx), %xmm5
	movdqa	%xmm4, %xmm6
	psubusw	%xmm5, %xmm6
	psubw	%xmm6, %xmm4
	movdqu	80(%rcx), %xmm5
	movdqa	%xmm4, %xmm6
	psubusw	%xmm5, %xmm6
	psubw	%xmm6, %xmm4
	movdqu	96(%rcx), %xmm5
	movdqa	%xmm4, %xmm6
	psubusw	%xmm5, %xmm6
	psubw	%xmm6, %xmm4
	movdqu	112(%rcx), %xmm5
	movdqa	%xmm4, %xmm6
	psubusw	%xmm5, %xmm6
	psubw	%xmm6, %xmm4
	pshufd	$78, %xmm4, %xmm5
	movdqa	%xmm4, %xmm6
	psubusw	%xmm5, %xmm6
	psubw	%xmm6, %xmm4
	pshufd	$57, %xmm4, %xmm5
	movdqa	%xmm4, %xmm6
	psubusw	%xmm5, %xmm6
	psubw	%xmm6, %xmm4
	movdqa	%xmm4, %xmm5
	psrldq	$2, %xmm5
	movdqa	%xmm4, %xmm6
	pslldq	$14, %xmm6
	por	%xmm5, %xmm6
	movdqa	%xmm4, %xmm5
	psubusw	%xmm6, %xmm5
	psubw	%xmm5, %xmm4
	pextrw	$0, %xmm4, %edi
	cmpl	%edi, %ebp
	jle	.LBB0_39
	movl	$3, %edi
	.p2align	4
.LBB0_37:
	movzwl	-6(%rcx,%rdi,2), %r10d
	movl	(%rax,%r10,4), %r10d
	movl	%r10d, -12(%rsi,%rdi,4)
	movzwl	-4(%rcx,%rdi,2), %r10d
	movl	(%rax,%r10,4), %r10d
	movl	%r10d, -8(%rsi,%rdi,4)
	movzwl	-2(%rcx,%rdi,2), %r10d
	movl	(%rax,%r10,4), %r10d
	movl	%r10d, -4(%rsi,%rdi,4)
	movzwl	(%rcx,%rdi,2), %r10d
	movl	(%rax,%r10,4), %r10d
	movl	%r10d, (%rsi,%rdi,4)
	addq	$4, %rdi
	cmpq	$67, %rdi
	jne	.LBB0_37
	movups	(%rsi), %xmm4
	movups	16(%rsi), %xmm5
	movups	(%r11,%r14,4), %xmm6
	addps	%xmm4, %xmm6
	movups	16(%r11,%r14,4), %xmm4
	addps	%xmm5, %xmm4
	movups	32(%r11,%r14,4), %xmm5
	movups	48(%r11,%r14,4), %xmm7
	movups	%xmm6, (%r11,%r14,4)
	movups	%xmm4, 16(%r11,%r14,4)
	movups	32(%rsi), %xmm4
	addps	%xmm5, %xmm4
	movups	48(%rsi), %xmm5
	addps	%xmm7, %xmm5
	movups	%xmm4, 32(%r11,%r14,4)
	movups	%xmm5, 48(%r11,%r14,4)
	movups	64(%r11,%r14,4), %xmm4
	movups	80(%r11,%r14,4), %xmm5
	movups	64(%rsi), %xmm6
	addps	%xmm4, %xmm6
	movups	80(%rsi), %xmm4
	addps	%xmm5, %xmm4
	movups	%xmm6, 64(%r11,%r14,4)
	movups	%xmm4, 80(%r11,%r14,4)
	movups	96(%r11,%r14,4), %xmm4
	movups	112(%r11,%r14,4), %xmm5
	movups	96(%rsi), %xmm6
	addps	%xmm4, %xmm6
	movups	112(%rsi), %xmm4
	addps	%xmm5, %xmm4
	movups	%xmm6, 96(%r11,%r14,4)
	movups	%xmm4, 112(%r11,%r14,4)
	movups	128(%r11,%r14,4), %xmm4
	movups	144(%r11,%r14,4), %xmm5
	movups	128(%rsi), %xmm6
	addps	%xmm4, %xmm6
	movups	144(%rsi), %xmm4
	addps	%xmm5, %xmm4
	movups	%xmm6, 128(%r11,%r14,4)
	movups	%xmm4, 144(%r11,%r14,4)
	movups	160(%r11,%r14,4), %xmm4
	movups	176(%r11,%r14,4), %xmm5
	movups	160(%rsi), %xmm6
	addps	%xmm4, %xmm6
	movups	176(%rsi), %xmm4
	addps	%xmm5, %xmm4
	movups	%xmm6, 160(%r11,%r14,4)
	movups	%xmm4, 176(%r11,%r14,4)
	movups	192(%r11,%r14,4), %xmm4
	movups	208(%r11,%r14,4), %xmm5
	movups	192(%rsi), %xmm6
	addps	%xmm4, %xmm6
	movups	208(%rsi), %xmm4
	addps	%xmm5, %xmm4
	movups	%xmm6, 192(%r11,%r14,4)
	movups	%xmm4, 208(%r11,%r14,4)
	movups	224(%r11,%r14,4), %xmm4
	movups	240(%r11,%r14,4), %xmm5
	movups	224(%rsi), %xmm6
	addps	%xmm4, %xmm6
	movups	240(%rsi), %xmm4
	addps	%xmm5, %xmm4
	movups	%xmm6, 224(%r11,%r14,4)
	movq	8(%rsp), %rdi
	movd	(%rdi,%r14), %xmm5
	punpcklbw	%xmm3, %xmm5
	punpcklwd	%xmm3, %xmm5
	cvtdq2pd	%xmm5, %xmm6
	movups	%xmm4, 240(%r11,%r14,4)
	pshufd	$238, %xmm5, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	cvtps2pd	(%rsi), %xmm5
	cvtps2pd	8(%rsi), %xmm7
	mulpd	%xmm6, %xmm5
	mulpd	%xmm4, %xmm7
	cvtpd2ps	%xmm5, %xmm4
	cvtpd2ps	%xmm7, %xmm5
	unpcklpd	%xmm5, %xmm4
	movups	(%r8,%r14,4), %xmm6
	addps	%xmm4, %xmm6
	movups	16(%r8,%r14,4), %xmm7
	movups	32(%r8,%r14,4), %xmm5
	movd	4(%rdi,%r14), %xmm8
	punpcklbw	%xmm3, %xmm8
	punpcklwd	%xmm3, %xmm8
	cvtdq2pd	%xmm8, %xmm9
	movups	48(%r8,%r14,4), %xmm4
	pshufd	$238, %xmm8, %xmm8
	cvtdq2pd	%xmm8, %xmm8
	movups	%xmm6, (%r8,%r14,4)
	cvtps2pd	16(%rsi), %xmm6
	mulpd	%xmm9, %xmm6
	cvtps2pd	24(%rsi), %xmm9
	cvtpd2ps	%xmm6, %xmm6
	mulpd	%xmm8, %xmm9
	cvtpd2ps	%xmm9, %xmm8
	unpcklpd	%xmm8, %xmm6
	addps	%xmm7, %xmm6
	movups	%xmm6, 16(%r8,%r14,4)
	movd	8(%rdi,%r14), %xmm6
	punpcklbw	%xmm3, %xmm6
	punpcklwd	%xmm3, %xmm6
	cvtdq2pd	%xmm6, %xmm7
	pshufd	$238, %xmm6, %xmm6
	cvtdq2pd	%xmm6, %xmm6
	cvtps2pd	32(%rsi), %xmm8
	mulpd	%xmm7, %xmm8
	cvtps2pd	40(%rsi), %xmm7
	mulpd	%xmm6, %xmm7
	cvtpd2ps	%xmm8, %xmm6
	cvtpd2ps	%xmm7, %xmm7
	unpcklpd	%xmm7, %xmm6
	addps	%xmm5, %xmm6
	movd	12(%rdi,%r14), %xmm5
	punpcklbw	%xmm3, %xmm5
	punpcklwd	%xmm3, %xmm5
	cvtdq2pd	%xmm5, %xmm7
	pshufd	$238, %xmm5, %xmm5
	cvtdq2pd	%xmm5, %xmm5
	cvtps2pd	48(%rsi), %xmm8
	mulpd	%xmm7, %xmm8
	cvtps2pd	56(%rsi), %xmm7
	mulpd	%xmm5, %xmm7
	cvtpd2ps	%xmm8, %xmm5
	cvtpd2ps	%xmm7, %xmm7
	movups	%xmm6, 32(%r8,%r14,4)
	unpcklpd	%xmm7, %xmm5
	addps	%xmm4, %xmm5
	movd	16(%rdi,%r14), %xmm4
	punpcklbw	%xmm3, %xmm4
	punpcklwd	%xmm3, %xmm4
	cvtdq2pd	%xmm4, %xmm6
	movups	%xmm5, 48(%r8,%r14,4)
	pshufd	$238, %xmm4, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	cvtps2pd	64(%rsi), %xmm5
	cvtps2pd	72(%rsi), %xmm7
	mulpd	%xmm6, %xmm5
	mulpd	%xmm4, %xmm7
	cvtpd2ps	%xmm5, %xmm4
	movups	64(%r8,%r14,4), %xmm5
	cvtpd2ps	%xmm7, %xmm6
	unpcklpd	%xmm6, %xmm4
	addps	%xmm5, %xmm4
	movups	%xmm4, 64(%r8,%r14,4)
	movd	20(%rdi,%r14), %xmm4
	punpcklbw	%xmm3, %xmm4
	punpcklwd	%xmm3, %xmm4
	cvtdq2pd	%xmm4, %xmm5
	pshufd	$238, %xmm4, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	cvtps2pd	80(%rsi), %xmm6
	mulpd	%xmm5, %xmm6
	cvtps2pd	88(%rsi), %xmm5
	mulpd	%xmm4, %xmm5
	cvtpd2ps	%xmm6, %xmm4
	cvtpd2ps	%xmm5, %xmm5
	movups	80(%r8,%r14,4), %xmm6
	unpcklpd	%xmm5, %xmm4
	addps	%xmm6, %xmm4
	movd	24(%rdi,%r14), %xmm5
	punpcklbw	%xmm3, %xmm5
	punpcklwd	%xmm3, %xmm5
	cvtdq2pd	%xmm5, %xmm6
	movups	%xmm4, 80(%r8,%r14,4)
	pshufd	$238, %xmm5, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	cvtps2pd	96(%rsi), %xmm5
	cvtps2pd	104(%rsi), %xmm7
	mulpd	%xmm6, %xmm5
	mulpd	%xmm4, %xmm7
	cvtpd2ps	%xmm5, %xmm4
	movups	96(%r8,%r14,4), %xmm5
	cvtpd2ps	%xmm7, %xmm6
	unpcklpd	%xmm6, %xmm4
	addps	%xmm5, %xmm4
	movups	%xmm4, 96(%r8,%r14,4)
	movd	28(%rdi,%r14), %xmm4
	punpcklbw	%xmm3, %xmm4
	punpcklwd	%xmm3, %xmm4
	cvtdq2pd	%xmm4, %xmm5
	pshufd	$238, %xmm4, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	cvtps2pd	112(%rsi), %xmm6
	mulpd	%xmm5, %xmm6
	cvtps2pd	120(%rsi), %xmm5
	mulpd	%xmm4, %xmm5
	cvtpd2ps	%xmm6, %xmm4
	cvtpd2ps	%xmm5, %xmm5
	movups	112(%r8,%r14,4), %xmm6
	unpcklpd	%xmm5, %xmm4
	addps	%xmm6, %xmm4
	movd	32(%rdi,%r14), %xmm5
	punpcklbw	%xmm3, %xmm5
	punpcklwd	%xmm3, %xmm5
	cvtdq2pd	%xmm5, %xmm6
	movups	%xmm4, 112(%r8,%r14,4)
	pshufd	$238, %xmm5, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	cvtps2pd	128(%rsi), %xmm5
	cvtps2pd	136(%rsi), %xmm7
	mulpd	%xmm6, %xmm5
	mulpd	%xmm4, %xmm7
	cvtpd2ps	%xmm5, %xmm4
	movups	128(%r8,%r14,4), %xmm5
	cvtpd2ps	%xmm7, %xmm6
	unpcklpd	%xmm6, %xmm4
	addps	%xmm5, %xmm4
	movups	%xmm4, 128(%r8,%r14,4)
	movd	36(%rdi,%r14), %xmm4
	punpcklbw	%xmm3, %xmm4
	punpcklwd	%xmm3, %xmm4
	cvtdq2pd	%xmm4, %xmm5
	pshufd	$238, %xmm4, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	cvtps2pd	144(%rsi), %xmm6
	mulpd	%xmm5, %xmm6
	cvtps2pd	152(%rsi), %xmm5
	mulpd	%xmm4, %xmm5
	cvtpd2ps	%xmm6, %xmm4
	cvtpd2ps	%xmm5, %xmm5
	movups	144(%r8,%r14,4), %xmm6
	unpcklpd	%xmm5, %xmm4
	addps	%xmm6, %xmm4
	movd	40(%rdi,%r14), %xmm5
	punpcklbw	%xmm3, %xmm5
	punpcklwd	%xmm3, %xmm5
	cvtdq2pd	%xmm5, %xmm6
	movups	%xmm4, 144(%r8,%r14,4)
	pshufd	$238, %xmm5, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	cvtps2pd	160(%rsi), %xmm5
	cvtps2pd	168(%rsi), %xmm7
	mulpd	%xmm6, %xmm5
	mulpd	%xmm4, %xmm7
	cvtpd2ps	%xmm5, %xmm4
	movups	160(%r8,%r14,4), %xmm5
	cvtpd2ps	%xmm7, %xmm6
	unpcklpd	%xmm6, %xmm4
	addps	%xmm5, %xmm4
	movups	%xmm4, 160(%r8,%r14,4)
	movd	44(%rdi,%r14), %xmm4
	punpcklbw	%xmm3, %xmm4
	punpcklwd	%xmm3, %xmm4
	cvtdq2pd	%xmm4, %xmm5
	pshufd	$238, %xmm4, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	cvtps2pd	176(%rsi), %xmm6
	mulpd	%xmm5, %xmm6
	cvtps2pd	184(%rsi), %xmm5
	mulpd	%xmm4, %xmm5
	cvtpd2ps	%xmm6, %xmm4
	cvtpd2ps	%xmm5, %xmm5
	movups	176(%r8,%r14,4), %xmm6
	unpcklpd	%xmm5, %xmm4
	addps	%xmm6, %xmm4
	movd	48(%rdi,%r14), %xmm5
	punpcklbw	%xmm3, %xmm5
	punpcklwd	%xmm3, %xmm5
	cvtdq2pd	%xmm5, %xmm6
	movups	%xmm4, 176(%r8,%r14,4)
	pshufd	$238, %xmm5, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	cvtps2pd	192(%rsi), %xmm5
	cvtps2pd	200(%rsi), %xmm7
	mulpd	%xmm6, %xmm5
	mulpd	%xmm4, %xmm7
	cvtpd2ps	%xmm5, %xmm4
	movups	192(%r8,%r14,4), %xmm5
	cvtpd2ps	%xmm7, %xmm6
	unpcklpd	%xmm6, %xmm4
	addps	%xmm5, %xmm4
	movups	%xmm4, 192(%r8,%r14,4)
	movd	52(%rdi,%r14), %xmm4
	punpcklbw	%xmm3, %xmm4
	punpcklwd	%xmm3, %xmm4
	cvtdq2pd	%xmm4, %xmm5
	pshufd	$238, %xmm4, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	cvtps2pd	208(%rsi), %xmm6
	mulpd	%xmm5, %xmm6
	cvtps2pd	216(%rsi), %xmm5
	mulpd	%xmm4, %xmm5
	cvtpd2ps	%xmm6, %xmm4
	cvtpd2ps	%xmm5, %xmm5
	movups	208(%r8,%r14,4), %xmm6
	unpcklpd	%xmm5, %xmm4
	addps	%xmm6, %xmm4
	movd	56(%rdi,%r14), %xmm5
	punpcklbw	%xmm3, %xmm5
	punpcklwd	%xmm3, %xmm5
	cvtdq2pd	%xmm5, %xmm6
	movups	%xmm4, 208(%r8,%r14,4)
	pshufd	$238, %xmm5, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	cvtps2pd	224(%rsi), %xmm5
	cvtps2pd	232(%rsi), %xmm7
	mulpd	%xmm6, %xmm5
	mulpd	%xmm4, %xmm7
	cvtpd2ps	%xmm5, %xmm4
	movups	224(%r8,%r14,4), %xmm5
	cvtpd2ps	%xmm7, %xmm6
	unpcklpd	%xmm6, %xmm4
	addps	%xmm5, %xmm4
	movups	%xmm4, 224(%r8,%r14,4)
	movd	60(%rdi,%r14), %xmm4
	punpcklbw	%xmm3, %xmm4
	punpcklwd	%xmm3, %xmm4
	cvtdq2pd	%xmm4, %xmm5
	pshufd	$238, %xmm4, %xmm4
	cvtdq2pd	%xmm4, %xmm4
	cvtps2pd	240(%rsi), %xmm6
	mulpd	%xmm5, %xmm6
	cvtps2pd	248(%rsi), %xmm5
	mulpd	%xmm4, %xmm5
	cvtpd2ps	%xmm6, %xmm4
	cvtpd2ps	%xmm5, %xmm5
	movups	240(%r8,%r14,4), %xmm6
	unpcklpd	%xmm5, %xmm4
	addps	%xmm6, %xmm4
	movups	%xmm4, 240(%r8,%r14,4)
	jmp	.LBB0_39
.LBB0_41:
	addq	$32, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_nlbox3_any, .Lfunc_end0-ouro_nlbox3_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
