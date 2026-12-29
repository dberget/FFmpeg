/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.zero	16,4
.LCPI0_1:
	.zero	16,20
.LCPI0_2:
	.zero	16,16
.LCPI0_3:
	.zero	16,32
.LCPI0_4:
	.zero	16,64
	.text
	.globl	ouro_fmnear_any
	.p2align	4
	.type	ouro_fmnear_any,@function
ouro_fmnear_any:
	testq	%rsi, %rsi
	je	.LBB0_9
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	movzbl	(%rdx), %ecx
	cmpq	$16, %rsi
	jae	.LBB0_3
	xorl	%eax, %eax
	jmp	.LBB0_7
.LBB0_3:
	movabsq	$281474976710640, %rax
	andq	%rsi, %rax
	movzbl	%cl, %ecx
	movd	%ecx, %xmm0
	pslldq	$15, %xmm0
	xorl	%ecx, %ecx
	movdqa	.LCPI0_0(%rip), %xmm1
	movdqa	.LCPI0_1(%rip), %xmm2
	movdqa	.LCPI0_2(%rip), %xmm3
	movdqa	.LCPI0_3(%rip), %xmm4
	movdqa	.LCPI0_4(%rip), %xmm5
	.p2align	4
.LBB0_4:
	movdqa	%xmm0, %xmm8
	movdqu	1(%rdx,%rcx), %xmm0
	movdqu	2(%rdx,%rcx), %xmm9
	movdqu	3(%rdx,%rcx), %xmm7
	movdqu	4(%rdx,%rcx), %xmm10
	movdqu	5(%rdx,%rcx), %xmm6
	movdqa	%xmm0, %xmm11
	pslldq	$1, %xmm11
	psrldq	$15, %xmm8
	por	%xmm11, %xmm8
	pmaxub	%xmm7, %xmm9
	pmaxub	%xmm0, %xmm9
	pmaxub	%xmm8, %xmm9
	movdqa	%xmm10, %xmm8
	pmaxub	%xmm1, %xmm8
	pcmpeqb	%xmm10, %xmm8
	movdqa	%xmm10, %xmm11
	pmaxub	%xmm2, %xmm11
	pcmpeqb	%xmm10, %xmm11
	pmaxub	%xmm6, %xmm10
	movdqu	6(%rdx,%rcx), %xmm12
	movdqu	7(%rdx,%rcx), %xmm13
	pmaxub	%xmm12, %xmm13
	movdqu	8(%rdx,%rcx), %xmm12
	pmaxub	%xmm13, %xmm12
	pmaxub	%xmm10, %xmm12
	pmaxub	%xmm9, %xmm12
	movdqa	%xmm7, %xmm13
	pmaxub	%xmm1, %xmm13
	pcmpeqb	%xmm7, %xmm13
	movdqa	%xmm6, %xmm10
	pmaxub	%xmm1, %xmm10
	pcmpeqb	%xmm6, %xmm10
	movdqa	%xmm7, %xmm9
	pmaxub	%xmm2, %xmm9
	pcmpeqb	%xmm7, %xmm9
	pand	%xmm1, %xmm9
	psubb	%xmm13, %xmm9
	movdqa	%xmm11, %xmm7
	pand	%xmm1, %xmm7
	movdqa	%xmm6, %xmm13
	pmaxub	%xmm2, %xmm13
	pcmpeqb	%xmm6, %xmm13
	pand	%xmm1, %xmm13
	movdqa	%xmm12, %xmm6
	pmaxub	%xmm2, %xmm6
	pcmpeqb	%xmm12, %xmm6
	pand	%xmm3, %xmm6
	pand	%xmm5, %xmm11
	psubb	%xmm8, %xmm9
	pand	%xmm4, %xmm8
	paddb	%xmm7, %xmm9
	por	%xmm8, %xmm9
	por	%xmm11, %xmm9
	psubb	%xmm10, %xmm9
	paddb	%xmm13, %xmm9
	paddb	%xmm6, %xmm9
	movdqu	%xmm9, (%r8,%rcx)
	addq	$16, %rcx
	cmpq	%rcx, %rax
	jne	.LBB0_4
	cmpq	%rax, %rsi
	je	.LBB0_8
	pextrw	$7, %xmm0, %ecx
	shrl	$8, %ecx
	.p2align	4
.LBB0_7:
	movq	1(%rdx,%rax), %xmm0
	pshufd	$85, %xmm0, %xmm1
	pmaxub	%xmm0, %xmm1
	movdqa	%xmm1, %xmm2
	psrld	$16, %xmm2
	pmaxub	%xmm1, %xmm2
	movdqa	%xmm2, %xmm1
	psrlw	$8, %xmm1
	pmaxub	%xmm2, %xmm1
	movd	%xmm1, %edi
	movzbl	%cl, %r11d
	cmpb	%r11b, %dil
	cmoval	%edi, %r11d
	movzbl	1(%rdx,%rax), %ecx
	movzbl	3(%rdx,%rax), %r10d
	cmpb	$4, %r10b
	setae	%r9b
	movdqa	%xmm0, -24(%rsp)
	movzbl	-21(%rsp), %ebx
	movzbl	-20(%rsp), %edi
	cmpb	$4, %bl
	setae	%bpl
	cmpb	$20, %r10b
	setae	%r14b
	shlb	$2, %r14b
	cmpb	$20, %bl
	setae	%bl
	leal	(,%rbx,4), %r10d
	cmpb	$20, %dil
	setae	%r15b
	shlb	$2, %r15b
	cmpb	$20, %r11b
	setae	%r11b
	shlb	$4, %r11b
	addb	%bpl, %r10b
	shlb	$5, %bpl
	shlb	$6, %bl
	orb	%r9b, %r14b
	addb	%r14b, %r10b
	orb	%bpl, %r10b
	orb	%bl, %r10b
	cmpb	$4, %dil
	sbbb	$-1, %r10b
	addb	%r15b, %r10b
	addb	%r11b, %r10b
	movb	%r10b, (%r8,%rax)
	incq	%rax
	cmpq	%rax, %rsi
	jne	.LBB0_7
.LBB0_8:
	popq	%rbx
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_9:
	retq
.Lfunc_end0:
	.size	ouro_fmnear_any, .Lfunc_end0-ouro_fmnear_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
