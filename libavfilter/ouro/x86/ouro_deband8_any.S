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
	.long	4294901760
	.long	4294901760
	.long	4294901760
	.long	4294901760
.LCPI0_3:
	.long	65536
	.long	65536
	.long	65536
	.long	65536
.LCPI0_4:
	.long	2147483648
	.long	2147483648
	.long	2147483648
	.long	2147483648
.LCPI0_5:
	.long	4
	.long	4
	.long	4
	.long	4
.LCPI0_6:
	.short	32768
	.short	32768
	.short	32768
	.short	32768
	.short	32768
	.short	32768
	.short	32768
	.short	32768
.LCPI0_7:
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.text
	.globl	ouro_deband8_any
	.p2align	4
	.type	ouro_deband8_any,@function
ouro_deband8_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	56(%rsp), %rax
	movl	(%rax), %ebx
	xorl	%r11d, %r11d
	testl	%ebx, %ebx
	cmovlel	%r11d, %ebx
	cmpl	$65535, %ebx
	movl	$65535, %esi
	cmovgel	%esi, %ebx
	movl	4(%rax), %r10d
	testl	%r10d, %r10d
	cmovlel	%r11d, %r10d
	cmpl	$32767, %r10d
	movl	$32767, %ecx
	cmovgel	%ecx, %r10d
	movl	8(%rax), %ebp
	testl	%ebp, %ebp
	cmovlel	%r11d, %ebp
	cmpl	$32767, %ebp
	cmovgel	%ecx, %ebp
	movl	12(%rax), %r9d
	testl	%r9d, %r9d
	cmovlel	%r11d, %r9d
	cmpl	$32767, %r9d
	cmovgel	%ecx, %r9d
	movq	%r9, -104(%rsp)
	movl	16(%rax), %r14d
	testl	%r14d, %r14d
	cmovlel	%r11d, %r14d
	cmpl	$65535, %r14d
	cmovgel	%esi, %r14d
	movl	20(%rax), %r15d
	testl	%r15d, %r15d
	movl	$0, %esi
	cmovgl	%r15d, %esi
	cmpl	$1024, %esi
	movl	$1024, %r9d
	cmovll	%esi, %r9d
	movl	24(%rax), %eax
	testl	%eax, %eax
	cmovgl	%eax, %r11d
	cmpl	$32767, %r11d
	cmovgel	%ecx, %r11d
	testl	%r15d, %r15d
	jle	.LBB0_41
	movq	136(%rsp), %rcx
	movq	120(%rsp), %r12
	movq	104(%rsp), %r13
	cmpl	$4, %r15d
	movl	%r14d, -92(%rsp)
	movq	%r9, -88(%rsp)
	movl	%r11d, -108(%rsp)
	movl	%r15d, -96(%rsp)
	movq	%rdi, -64(%rsp)
	movq	%rdx, -72(%rsp)
	movq	%r8, -80(%rsp)
	jae	.LBB0_3
	xorl	%r14d, %r14d
	jmp	.LBB0_6
.LBB0_3:
	movl	%r9d, %eax
	andl	$2044, %eax
	movq	%rax, %r14
	movd	%r11d, %xmm0
	pshufd	$0, %xmm0, %xmm0
	movdqa	%xmm0, -24(%rsp)
	movd	%r10d, %xmm1
	pshufd	$0, %xmm1, %xmm1
	movd	-104(%rsp), %xmm2
	pshufd	$0, %xmm2, %xmm0
	movdqa	%xmm0, -56(%rsp)
	movd	%ebp, %xmm3
	pshufd	$0, %xmm3, %xmm3
	movd	%ebx, %xmm4
	pshufd	$0, %xmm4, %xmm4
	leaq	(,%r9,4), %rsi
	andq	$-16, %rsi
	movdqa	.LCPI0_0(%rip), %xmm5
	xorl	%eax, %eax
	movdqa	.LCPI0_2(%rip), %xmm7
	movdqa	.LCPI0_3(%rip), %xmm8
	pxor	%xmm9, %xmm9
	movdqa	.LCPI0_4(%rip), %xmm10
	movdqa	%xmm1, -40(%rsp)
	pxor	%xmm10, %xmm1
	movdqa	%xmm3, %xmm12
	pxor	%xmm10, %xmm12
	pshufd	$245, %xmm4, %xmm13
	movq	88(%rsp), %rdi
	.p2align	4
.LBB0_4:
	movdqa	-24(%rsp), %xmm15
	paddd	%xmm5, %xmm15
	pand	.LCPI0_1(%rip), %xmm15
	movdqu	(%rdx,%rax), %xmm14
	movdqa	%xmm14, %xmm6
	pcmpgtd	%xmm7, %xmm6
	pand	%xmm6, %xmm14
	pandn	%xmm7, %xmm6
	por	%xmm14, %xmm6
	movdqa	%xmm8, %xmm14
	pcmpgtd	%xmm6, %xmm14
	pand	%xmm14, %xmm6
	pandn	%xmm8, %xmm14
	por	%xmm6, %xmm14
	movdqa	%xmm14, %xmm0
	paddd	%xmm15, %xmm0
	movdqa	%xmm0, %xmm6
	pcmpgtd	%xmm9, %xmm6
	pand	%xmm0, %xmm6
	movdqa	%xmm6, %xmm0
	pxor	%xmm10, %xmm0
	movdqa	%xmm1, %xmm11
	pcmpgtd	%xmm0, %xmm11
	pand	%xmm11, %xmm6
	movdqa	-40(%rsp), %xmm2
	pandn	%xmm2, %xmm11
	por	%xmm6, %xmm11
	movdqu	%xmm11, (%rdi,%rax)
	psubd	%xmm14, %xmm15
	movdqa	%xmm15, %xmm0
	pcmpgtd	%xmm9, %xmm0
	pand	%xmm15, %xmm0
	movdqa	%xmm0, %xmm6
	pxor	%xmm10, %xmm6
	movdqa	%xmm1, %xmm11
	pcmpgtd	%xmm6, %xmm11
	pand	%xmm11, %xmm0
	pandn	%xmm2, %xmm11
	por	%xmm0, %xmm11
	movdqu	%xmm11, (%r13,%rax)
	movdqu	(%r8,%rax), %xmm0
	movdqa	%xmm0, %xmm6
	pcmpgtd	%xmm7, %xmm6
	pand	%xmm6, %xmm0
	pandn	%xmm7, %xmm6
	por	%xmm0, %xmm6
	movdqa	%xmm8, %xmm15
	pcmpgtd	%xmm6, %xmm15
	pand	%xmm15, %xmm6
	pandn	%xmm8, %xmm15
	por	%xmm6, %xmm15
	movdqa	-56(%rsp), %xmm2
	movdqa	%xmm2, %xmm0
	psubd	%xmm15, %xmm0
	paddd	%xmm2, %xmm15
	movdqa	%xmm15, %xmm6
	pcmpgtd	%xmm9, %xmm6
	pand	%xmm15, %xmm6
	movdqa	%xmm6, %xmm11
	pxor	%xmm10, %xmm11
	movdqa	%xmm12, %xmm14
	pcmpgtd	%xmm11, %xmm14
	pand	%xmm14, %xmm6
	pandn	%xmm3, %xmm14
	por	%xmm6, %xmm14
	pshufd	$245, %xmm14, %xmm6
	pmuludq	%xmm4, %xmm14
	pshufd	$232, %xmm14, %xmm11
	pmuludq	%xmm13, %xmm6
	pshufd	$232, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm11
	movdqu	%xmm11, (%r12,%rax)
	movdqa	%xmm0, %xmm6
	pcmpgtd	%xmm9, %xmm6
	pand	%xmm0, %xmm6
	movdqa	%xmm6, %xmm0
	pxor	%xmm10, %xmm0
	movdqa	%xmm12, %xmm11
	pcmpgtd	%xmm0, %xmm11
	pand	%xmm11, %xmm6
	pandn	%xmm3, %xmm11
	por	%xmm6, %xmm11
	pshufd	$245, %xmm11, %xmm0
	pmuludq	%xmm4, %xmm11
	pshufd	$232, %xmm11, %xmm6
	pmuludq	%xmm13, %xmm0
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm6
	movdqu	%xmm6, (%rcx,%rax)
	paddd	.LCPI0_5(%rip), %xmm5
	addq	$16, %rax
	cmpq	%rax, %rsi
	jne	.LBB0_4
	cmpl	%r9d, %r14d
	jne	.LBB0_6
.LBB0_24:
	movq	152(%rsp), %rdx
	movq	72(%rsp), %r11
	xorl	%eax, %eax
	movq	-88(%rsp), %r14
	movq	-64(%rsp), %rdi
	movq	136(%rsp), %r15
	movq	120(%rsp), %r12
	movq	104(%rsp), %r13
	movq	88(%rsp), %rbp
	.p2align	4
.LBB0_25:
	movslq	(%rbp,%rax,4), %rcx
	movslq	(%r13,%rax,4), %rsi
	movslq	(%r12,%rax,4), %r8
	movslq	(%r15,%rax,4), %r9
	addq	%rdi, %r8
	movzbl	(%rcx,%r8), %r10d
	addq	%rdi, %r9
	movzbl	(%rcx,%r9), %ecx
	addl	%r10d, %ecx
	movzbl	(%rsi,%r9), %r9d
	movzbl	(%rsi,%r8), %esi
	addl	%r9d, %esi
	addl	%ecx, %esi
	movw	%si, (%rdx,%rax,2)
	incq	%rax
	cmpq	%rax, %r14
	jne	.LBB0_25
	movq	-104(%rsp), %rcx
	imull	%ebx, %ecx
	movl	-108(%rsp), %eax
	addl	%ecx, %eax
	movl	%eax, %r9d
	movl	-96(%rsp), %eax
	cmpl	$4, %eax
	movl	-92(%rsp), %ebx
	jae	.LBB0_28
	xorl	%esi, %esi
	jmp	.LBB0_37
.LBB0_6:
	movq	-88(%rsp), %rax
	movq	%r14, %rdi
	subq	%r14, %rax
	leal	(,%r14,4), %ecx
	movq	136(%rsp), %rdx
	addq	%rcx, %rdx
	movq	120(%rsp), %rsi
	leaq	(%rsi,%rcx), %r14
	addq	%rcx, -80(%rsp)
	movq	104(%rsp), %rsi
	leaq	(%rsi,%rcx), %r15
	movq	88(%rsp), %rsi
	leaq	(%rsi,%rcx), %r12
	addq	%rcx, -72(%rsp)
	addl	-108(%rsp), %edi
	xorl	%r13d, %r13d
	movl	$-65536, %r11d
	movl	$65536, %ecx
	jmp	.LBB0_7
	.p2align	4
.LBB0_23:
	imull	%ebx, %r8d
	movl	%r8d, (%rdx,%r13,4)
	incq	%r13
	cmpq	%r13, %rax
	je	.LBB0_24
.LBB0_7:
	movl	%ebx, %esi
	leal	(%rdi,%r13), %r8d
	movzwl	%r8w, %r9d
	movq	-72(%rsp), %r8
	movl	(%r8,%r13,4), %r8d
	cmpl	$-65535, %r8d
	cmovll	%r11d, %r8d
	cmpl	$65536, %r8d
	cmovgel	%ecx, %r8d
	leal	(%r8,%r9), %ebx
	testl	%ebx, %ebx
	jle	.LBB0_8
	cmpl	%r10d, %ebx
	jae	.LBB0_10
.LBB0_11:
	movl	%ebx, (%r12,%r13,4)
	subl	%r8d, %r9d
	testl	%r9d, %r9d
	jle	.LBB0_12
.LBB0_13:
	cmpl	%r10d, %r9d
	movl	%esi, %ebx
	jb	.LBB0_15
.LBB0_14:
	movl	%r10d, %r9d
.LBB0_15:
	movl	%r9d, (%r15,%r13,4)
	movq	-80(%rsp), %rsi
	movl	(%rsi,%r13,4), %r9d
	cmpl	$-65535, %r9d
	cmovll	%r11d, %r9d
	cmpl	$65536, %r9d
	cmovgel	%ecx, %r9d
	movq	-104(%rsp), %rsi
	leal	(%r9,%rsi), %r8d
	testl	%r8d, %r8d
	jg	.LBB0_17
	xorl	%r8d, %r8d
.LBB0_17:
	cmpl	%ebp, %r8d
	jb	.LBB0_19
	movl	%ebp, %r8d
.LBB0_19:
	imull	%ebx, %r8d
	movl	%r8d, (%r14,%r13,4)
	movq	-104(%rsp), %rsi
	movl	%esi, %r8d
	subl	%r9d, %r8d
	testl	%r8d, %r8d
	jg	.LBB0_21
	xorl	%r8d, %r8d
.LBB0_21:
	cmpl	%ebp, %r8d
	jb	.LBB0_23
	movl	%ebp, %r8d
	jmp	.LBB0_23
	.p2align	4
.LBB0_8:
	xorl	%ebx, %ebx
	cmpl	%r10d, %ebx
	jb	.LBB0_11
.LBB0_10:
	movl	%r10d, %ebx
	movl	%ebx, (%r12,%r13,4)
	subl	%r8d, %r9d
	testl	%r9d, %r9d
	jg	.LBB0_13
.LBB0_12:
	xorl	%r9d, %r9d
	cmpl	%r10d, %r9d
	movl	%esi, %ebx
	jae	.LBB0_14
	jmp	.LBB0_15
.LBB0_28:
	cmpl	$16, %eax
	jae	.LBB0_30
	xorl	%esi, %esi
	jmp	.LBB0_34
.LBB0_30:
	movl	%r14d, %esi
	andl	$2032, %esi
	movd	%ebx, %xmm0
	pshuflw	$0, %xmm0, %xmm0
	pshufd	$68, %xmm0, %xmm0
	leaq	(%r9,%rdi), %rax
	addq	$8, %rax
	xorl	%ecx, %ecx
	pxor	%xmm1, %xmm1
	movdqa	.LCPI0_6(%rip), %xmm2
	pxor	%xmm2, %xmm0
	movdqa	.LCPI0_7(%rip), %xmm3
	.p2align	4
.LBB0_31:
	movq	-8(%rax,%rcx), %xmm6
	movq	(%rax,%rcx), %xmm4
	movdqu	(%rdx,%rcx,2), %xmm7
	movdqu	16(%rdx,%rcx,2), %xmm5
	psrlw	$2, %xmm7
	psrlw	$2, %xmm5
	movdqa	%xmm6, %xmm8
	punpcklbw	%xmm1, %xmm8
	movdqa	%xmm4, %xmm9
	punpcklbw	%xmm1, %xmm9
	movdqa	%xmm7, %xmm10
	psubusw	%xmm8, %xmm10
	psubusw	%xmm7, %xmm8
	por	%xmm10, %xmm8
	movdqa	%xmm5, %xmm10
	psubusw	%xmm9, %xmm10
	psubusw	%xmm5, %xmm9
	por	%xmm10, %xmm9
	pxor	%xmm2, %xmm8
	movdqa	%xmm0, %xmm10
	pcmpgtw	%xmm8, %xmm10
	packsswb	%xmm10, %xmm10
	pxor	%xmm2, %xmm9
	movdqa	%xmm0, %xmm8
	pcmpgtw	%xmm9, %xmm8
	packsswb	%xmm8, %xmm8
	pand	%xmm3, %xmm7
	packuswb	%xmm7, %xmm7
	pand	%xmm3, %xmm5
	packuswb	%xmm5, %xmm5
	pand	%xmm10, %xmm7
	pandn	%xmm6, %xmm10
	por	%xmm7, %xmm10
	pand	%xmm8, %xmm5
	pandn	%xmm4, %xmm8
	por	%xmm5, %xmm8
	punpcklqdq	%xmm8, %xmm10
	movdqu	%xmm10, (%r11,%rcx)
	addq	$16, %rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_31
	cmpl	%r14d, %esi
	je	.LBB0_41
	testb	$12, %r14b
	je	.LBB0_37
.LBB0_34:
	movq	%rsi, %rax
	movl	%r14d, %esi
	andl	$2044, %esi
	movd	%ebx, %xmm0
	pshuflw	$0, %xmm0, %xmm0
	leaq	(%rdi,%r9), %rcx
	pxor	%xmm1, %xmm1
	movdqa	.LCPI0_6(%rip), %xmm2
	pxor	%xmm2, %xmm0
	movdqa	.LCPI0_7(%rip), %xmm3
	.p2align	4
.LBB0_35:
	movd	(%rcx,%rax), %xmm4
	movq	(%rdx,%rax,2), %xmm5
	psrlw	$2, %xmm5
	movdqa	%xmm4, %xmm6
	punpcklbw	%xmm1, %xmm6
	psubw	%xmm5, %xmm6
	pxor	%xmm7, %xmm7
	psubw	%xmm6, %xmm7
	pmaxsw	%xmm6, %xmm7
	pxor	%xmm2, %xmm7
	movdqa	%xmm0, %xmm6
	pcmpgtw	%xmm7, %xmm6
	packsswb	%xmm6, %xmm6
	pand	%xmm3, %xmm5
	packuswb	%xmm5, %xmm5
	pand	%xmm6, %xmm5
	pandn	%xmm4, %xmm6
	por	%xmm5, %xmm6
	movd	%xmm6, (%r11,%rax)
	addq	$4, %rax
	cmpq	%rax, %rsi
	jne	.LBB0_35
	cmpl	%r14d, %esi
	jne	.LBB0_37
.LBB0_41:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.LBB0_37:
	addq	%r9, %rdi
	jmp	.LBB0_38
	.p2align	4
.LBB0_40:
	movb	%al, (%r11,%rsi)
	incq	%rsi
	cmpq	%rsi, %r14
	je	.LBB0_41
.LBB0_38:
	movzbl	(%rdi,%rsi), %ecx
	movzwl	(%rdx,%rsi,2), %eax
	shrl	$2, %eax
	movzwl	%cx, %r8d
	movl	%r8d, %r9d
	subl	%eax, %r9d
	movl	%eax, %r10d
	subl	%r8d, %r10d
	cmovbl	%r9d, %r10d
	cmpw	%bx, %r10w
	jb	.LBB0_40
	movl	%ecx, %eax
	jmp	.LBB0_40
.Lfunc_end0:
	.size	ouro_deband8_any, .Lfunc_end0-ouro_deband8_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
