/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI0_1:
	.short	27146
	.short	27146
	.short	27146
	.short	27146
	.short	27146
	.short	27146
	.short	27146
	.short	27146
.LCPI0_2:
	.long	158218
	.long	158218
	.long	158218
	.long	158218
.LCPI0_3:
	.long	2147483648
	.long	2147483648
	.long	2147483648
	.long	2147483648
.LCPI0_4:
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_5:
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_6:
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.text
	.globl	ouro_edsobel_any
	.p2align	4
	.type	ouro_edsobel_any,@function
ouro_edsobel_any:
	testq	%rsi, %rsi
	je	.LBB0_15
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rsi, %rbx
	movq	88(%rsp), %r14
	movq	72(%rsp), %rcx
	movq	56(%rsp), %r11
	movzwl	(%rdx), %eax
	movd	%eax, %xmm12
	movzwl	(%r11), %eax
	movd	%eax, %xmm13
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%r9d, %r9d
	punpcklbw	%xmm13, %xmm12
	jmp	.LBB0_7
.LBB0_3:
	movabsq	$281474976710648, %r9
	andq	%rbx, %r9
	movdqa	%xmm13, %xmm11
	psllq	$48, %xmm11
	psllq	$56, %xmm13
	movdqa	%xmm12, %xmm0
	psllq	$48, %xmm0
	psllq	$56, %xmm12
	xorl	%r10d, %r10d
	pxor	%xmm2, %xmm2
	movdqa	.LCPI0_2(%rip), %xmm5
	movdqa	.LCPI0_3(%rip), %xmm6
	.p2align	4
.LBB0_4:
	movq	%xmm0, %xmm10
	movq	2(%rdx,%r10), %xmm0
	movdqa	%xmm0, %xmm4
	psllq	$8, %xmm4
	movdqa	%xmm0, %xmm7
	movdqa	.LCPI0_0(%rip), %xmm1
	pand	%xmm1, %xmm7
	por	%xmm7, %xmm10
	psrlq	$56, %xmm10
	por	%xmm4, %xmm10
	movdqa	%xmm10, %xmm15
	movdqa	%xmm10, %xmm7
	movdqa	%xmm10, %xmm4
	psllq	$8, %xmm4
	pand	%xmm1, %xmm15
	por	%xmm12, %xmm15
	psrlq	$56, %xmm15
	por	%xmm4, %xmm15
	movq	(%r8,%r10), %xmm9
	movq	2(%r8,%r10), %xmm4
	movq	%xmm11, %xmm3
	movq	2(%r11,%r10), %xmm11
	movdqa	%xmm11, %xmm12
	psllq	$8, %xmm12
	movdqa	%xmm11, %xmm14
	pand	%xmm1, %xmm14
	por	%xmm14, %xmm3
	psrlq	$56, %xmm3
	por	%xmm12, %xmm3
	movdqa	%xmm3, %xmm12
	movdqa	%xmm3, %xmm14
	movdqa	%xmm3, %xmm8
	psllq	$8, %xmm8
	pand	%xmm1, %xmm12
	por	%xmm13, %xmm12
	psrlq	$56, %xmm12
	por	%xmm8, %xmm12
	movdqa	%xmm0, %xmm8
	punpcklbw	%xmm2, %xmm8
	punpcklbw	%xmm2, %xmm4
	movdqa	%xmm11, %xmm13
	punpcklbw	%xmm2, %xmm13
	punpcklbw	%xmm2, %xmm15
	punpcklbw	%xmm2, %xmm9
	psubw	%xmm9, %xmm4
	punpcklbw	%xmm2, %xmm12
	paddw	%xmm4, %xmm4
	movdqa	%xmm15, %xmm9
	paddw	%xmm12, %xmm9
	paddw	%xmm8, %xmm15
	psubw	%xmm9, %xmm8
	paddw	%xmm13, %xmm4
	paddw	%xmm8, %xmm4
	punpcklbw	%xmm2, %xmm14
	punpcklbw	%xmm2, %xmm7
	psubw	%xmm7, %xmm14
	paddw	%xmm14, %xmm14
	psubw	%xmm15, %xmm12
	paddw	%xmm13, %xmm14
	paddw	%xmm12, %xmm14
	pxor	%xmm13, %xmm13
	psubw	%xmm4, %xmm13
	pmaxsw	%xmm4, %xmm13
	pxor	%xmm8, %xmm8
	psubw	%xmm14, %xmm8
	pmaxsw	%xmm14, %xmm8
	pxor	%xmm15, %xmm15
	punpcklwd	%xmm8, %xmm15
	pxor	%xmm7, %xmm7
	punpckhwd	%xmm8, %xmm7
	paddw	%xmm13, %xmm8
	movdqu	%xmm8, (%rcx,%r10,2)
	movdqa	%xmm13, %xmm12
	movdqa	%xmm13, %xmm8
	movdqa	%xmm13, %xmm1
	movdqa	.LCPI0_1(%rip), %xmm9
	pmulhuw	%xmm9, %xmm1
	pmullw	%xmm9, %xmm13
	movdqa	%xmm13, %xmm9
	punpcklwd	%xmm1, %xmm9
	punpckhwd	%xmm1, %xmm13
	pcmpgtd	%xmm7, %xmm13
	pcmpgtd	%xmm15, %xmm9
	packssdw	%xmm13, %xmm9
	punpckhwd	%xmm2, %xmm12
	punpcklwd	%xmm2, %xmm8
	pxor	%xmm4, %xmm14
	pshufd	$245, %xmm8, %xmm1
	pmuludq	%xmm5, %xmm8
	pshufd	$232, %xmm8, %xmm4
	pmuludq	%xmm5, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm4
	pshufd	$245, %xmm12, %xmm1
	pmuludq	%xmm5, %xmm12
	pshufd	$232, %xmm12, %xmm8
	pmuludq	%xmm5, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm8
	pxor	%xmm6, %xmm8
	pxor	%xmm6, %xmm7
	pcmpgtd	%xmm7, %xmm8
	pxor	%xmm6, %xmm4
	pxor	%xmm6, %xmm15
	pcmpgtd	%xmm15, %xmm4
	packssdw	%xmm8, %xmm4
	packsswb	%xmm9, %xmm9
	pcmpeqd	%xmm1, %xmm1
	pcmpgtw	%xmm1, %xmm14
	packsswb	%xmm14, %xmm14
	packsswb	%xmm4, %xmm4
	pand	%xmm4, %xmm14
	pand	.LCPI0_5(%rip), %xmm14
	pandn	.LCPI0_4(%rip), %xmm4
	por	%xmm14, %xmm4
	movdqa	%xmm9, %xmm1
	pandn	%xmm4, %xmm1
	pand	.LCPI0_6(%rip), %xmm9
	por	%xmm1, %xmm9
	movq	%xmm9, (%r14,%r10)
	movdqa	%xmm3, %xmm13
	movdqa	%xmm10, %xmm12
	addq	$8, %r10
	cmpq	%r10, %r9
	jne	.LBB0_4
	cmpq	%r9, %rbx
	jne	.LBB0_6
.LBB0_14:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_15:
	retq
.LBB0_6:
	punpcklbw	%xmm11, %xmm0
	pshufd	$255, %xmm0, %xmm12
.LBB0_7:
	movq	%rdx, -8(%rsp)
	movq	%rbx, -16(%rsp)
	jmp	.LBB0_8
	.p2align	4
.LBB0_13:
	movb	%r14b, (%rcx,%r9)
	movq	%rcx, %r14
	incq	%r9
	shll	$8, %ebx
	orl	%ebx, %ebp
	shll	$16, %r10d
	orl	%ebp, %r10d
	shll	$24, %r11d
	orl	%r10d, %r11d
	movd	%r11d, %xmm12
	movq	-16(%rsp), %rbx
	cmpq	%r9, %rbx
	movq	%rdi, %r11
	movq	-8(%rsp), %rdx
	movq	%rsi, %r8
	je	.LBB0_14
.LBB0_8:
	movq	%r14, %rcx
	movzbl	2(%rdx,%r9), %r10d
	movzbl	(%r8,%r9), %eax
	movq	%r8, %rsi
	movzbl	2(%r8,%r9), %r14d
	subl	%eax, %r14d
	movq	%r11, %rdi
	movzbl	2(%r11,%r9), %r11d
	movd	%xmm12, %ebx
	movzbl	%bl, %r15d
	movzbl	%bh, %eax
	movl	%r10d, %r13d
	subl	%r15d, %r13d
	subl	%eax, %r13d
	leal	(%r13,%r14,2), %r14d
	addl	%r11d, %r14d
	movl	%ebx, %ebp
	shrl	$16, %ebp
	shrl	$24, %ebx
	movzbl	%bpl, %ebp
	movl	%ebx, %r13d
	subl	%ebp, %r13d
	addl	%r10d, %r15d
	subl	%r15d, %eax
	addl	%r11d, %eax
	leal	(%rax,%r13,2), %r12d
	movl	%r14d, %eax
	negw	%ax
	cmovsw	%r14w, %ax
	movl	%r12d, %r15d
	negw	%r15w
	cmovsw	%r12w, %r15w
	leal	(%r15,%rax), %r13d
	movq	72(%rsp), %rdx
	movw	%r13w, (%rdx,%r9,2)
	shll	$16, %r15d
	movzwl	%ax, %r13d
	xorl	%eax, %eax
	xorw	%r14w, %r12w
	setns	%r14b
	imull	$158218, %r13d, %r12d
	cmpl	%r12d, %r15d
	jb	.LBB0_9
	movl	$3, %eax
	imull	$27146, %r13d, %r12d
	movl	$2, %r14d
	cmpl	%r12d, %r15d
	jb	.LBB0_13
	jmp	.LBB0_12
	.p2align	4
.LBB0_9:
	movb	%r14b, %al
	imull	$27146, %r13d, %r12d
	movl	$2, %r14d
	cmpl	%r12d, %r15d
	jb	.LBB0_13
.LBB0_12:
	movl	%eax, %r14d
	jmp	.LBB0_13
.Lfunc_end0:
	.size	ouro_edsobel_any, .Lfunc_end0-ouro_edsobel_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
