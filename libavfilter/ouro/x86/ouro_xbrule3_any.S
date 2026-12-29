/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.short	1024
	.short	1024
	.short	1024
	.short	1024
	.short	1024
	.short	1024
	.short	1024
	.short	1024
.LCPI0_1:
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
	.short	1
.LCPI0_2:
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
.LCPI0_3:
	.short	154
	.short	154
	.short	154
	.short	154
	.short	154
	.short	154
	.short	154
	.short	154
.LCPI0_4:
	.short	155
	.short	155
	.short	155
	.short	155
	.short	155
	.short	155
	.short	155
	.short	155
	.text
	.globl	ouro_xbrule3_any
	.p2align	4
	.type	ouro_xbrule3_any,@function
ouro_xbrule3_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%r8, -56(%rsp)
	movq	%rdx, -64(%rsp)
	movq	%rsi, -72(%rsp)
	cmpq	$32, %rsi
	jae	.LBB0_1
.LBB0_9:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.LBB0_1:
	movq	296(%rsp), %rbx
	movq	216(%rsp), %rax
	movq	%rax, -24(%rsp)
	movq	200(%rsp), %rax
	movq	%rax, -32(%rsp)
	movq	184(%rsp), %rax
	movq	%rax, -40(%rsp)
	movq	168(%rsp), %rax
	movq	%rax, -48(%rsp)
	movq	152(%rsp), %rbp
	movq	136(%rsp), %rcx
	shrq	$5, -72(%rsp)
	movdqa	.LCPI0_0(%rip), %xmm0
	pxor	%xmm1, %xmm1
	movdqa	.LCPI0_2(%rip), %xmm3
	movdqa	.LCPI0_3(%rip), %xmm4
	xorl	%esi, %esi
	movq	-64(%rsp), %rdx
	movq	-56(%rsp), %r8
	movq	%rdi, %r13
	movq	%rdi, -16(%rsp)
	jmp	.LBB0_2
	.p2align	4
.LBB0_10:
	addq	296(%rsp), %r9
	movdqu	%xmm1, 48(%r9)
	movdqu	%xmm1, 32(%r9)
	movdqu	%xmm1, 16(%r9)
	movdqu	%xmm1, (%r9)
.LBB0_8:
	movq	-8(%rsp), %rsi
	incq	%rsi
	addq	$64, %rbx
	addq	$64, %r13
	addq	$64, %r8
	addq	$64, %rdx
	addq	$64, -40(%rsp)
	addq	$64, %rbp
	addq	$64, -48(%rsp)
	addq	$64, %rcx
	addq	$64, -32(%rsp)
	addq	$64, -24(%rsp)
	cmpq	-72(%rsp), %rsi
	movq	-16(%rsp), %rdi
	je	.LBB0_9
.LBB0_2:
	movq	%rsi, %r9
	shlq	$6, %r9
	movq	-64(%rsp), %rax
	movdqu	(%rax,%r9), %xmm7
	movdqu	16(%rax,%r9), %xmm9
	movdqu	32(%rax,%r9), %xmm8
	movdqu	48(%rax,%r9), %xmm6
	movdqa	%xmm0, %xmm10
	psubusw	%xmm7, %xmm10
	pcmpeqw	%xmm1, %xmm10
	movdqa	%xmm0, %xmm12
	psubusw	%xmm9, %xmm12
	pcmpeqw	%xmm1, %xmm12
	movq	-56(%rsp), %rax
	movdqu	(%rax,%r9), %xmm9
	movdqu	16(%rax,%r9), %xmm13
	movdqu	32(%rax,%r9), %xmm11
	movdqu	48(%rax,%r9), %xmm7
	movdqa	%xmm0, %xmm14
	psubusw	%xmm9, %xmm14
	pcmpeqw	%xmm1, %xmm14
	pand	%xmm10, %xmm14
	movdqa	%xmm0, %xmm15
	psubusw	%xmm13, %xmm15
	pcmpeqw	%xmm1, %xmm15
	pand	%xmm12, %xmm15
	movdqu	(%rdi,%r9), %xmm10
	movdqu	16(%rdi,%r9), %xmm2
	movdqu	32(%rdi,%r9), %xmm13
	movdqu	48(%rdi,%r9), %xmm12
	movdqa	.LCPI0_1(%rip), %xmm5
	movdqa	%xmm5, %xmm9
	pcmpgtw	%xmm10, %xmm9
	pand	%xmm14, %xmm9
	movdqa	%xmm5, %xmm10
	pcmpgtw	%xmm2, %xmm10
	pand	%xmm15, %xmm10
	psrlw	$15, %xmm9
	psrlw	$15, %xmm10
	movdqa	%xmm0, %xmm2
	psubusw	%xmm8, %xmm2
	pcmpeqw	%xmm1, %xmm2
	movdqa	%xmm0, %xmm8
	psubusw	%xmm6, %xmm8
	pcmpeqw	%xmm1, %xmm8
	movdqa	%xmm0, %xmm6
	psubusw	%xmm11, %xmm6
	pcmpeqw	%xmm1, %xmm6
	pand	%xmm2, %xmm6
	movdqa	%xmm0, %xmm2
	psubusw	%xmm7, %xmm2
	pcmpeqw	%xmm1, %xmm2
	pand	%xmm8, %xmm2
	movdqa	%xmm5, %xmm7
	pcmpgtw	%xmm13, %xmm7
	pand	%xmm6, %xmm7
	pcmpgtw	%xmm12, %xmm5
	pand	%xmm2, %xmm5
	psrlw	$15, %xmm7
	paddb	%xmm9, %xmm7
	psrlw	$15, %xmm5
	paddb	%xmm10, %xmm5
	paddb	%xmm7, %xmm5
	packuswb	%xmm5, %xmm5
	psadbw	%xmm1, %xmm5
	movd	%xmm5, %eax
	testb	%al, %al
	movq	%rsi, -8(%rsp)
	je	.LBB0_10
	movq	%rsi, %r9
	shlq	$5, %r9
	movq	56(%rsp), %r15
	movdqu	(%r15,%r9,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movq	232(%rsp), %r10
	movdqu	(%r10,%r9,2), %xmm6
	pand	%xmm3, %xmm6
	pcmpgtw	%xmm4, %xmm6
	pand	%xmm2, %xmm6
	movq	72(%rsp), %r14
	movdqu	(%r14,%r9,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movq	248(%rsp), %rsi
	movdqu	(%rsi,%r9,2), %xmm7
	pand	%xmm3, %xmm7
	pcmpgtw	%xmm4, %xmm7
	pand	%xmm2, %xmm7
	por	%xmm6, %xmm7
	movq	136(%rsp), %r11
	movdqu	(%r11,%r9,2), %xmm2
	pand	%xmm3, %xmm2
	movdqa	.LCPI0_4(%rip), %xmm5
	movdqa	%xmm5, %xmm6
	pcmpgtw	%xmm2, %xmm6
	por	%xmm7, %xmm6
	psrlw	$15, %xmm7
	movq	312(%rsp), %rax
	movdqu	%xmm7, (%rax)
	movdqu	16(%r15,%r9,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movdqu	16(%r10,%r9,2), %xmm7
	pand	%xmm3, %xmm7
	pcmpgtw	%xmm4, %xmm7
	pand	%xmm2, %xmm7
	movdqu	16(%r14,%r9,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movdqu	16(%rsi,%r9,2), %xmm8
	pand	%xmm3, %xmm8
	pcmpgtw	%xmm4, %xmm8
	pand	%xmm2, %xmm8
	por	%xmm7, %xmm8
	movdqu	16(%r11,%r9,2), %xmm2
	pand	%xmm3, %xmm2
	movdqa	%xmm5, %xmm7
	pcmpgtw	%xmm2, %xmm7
	por	%xmm8, %xmm7
	psrlw	$15, %xmm8
	movdqu	%xmm8, 16(%rax)
	movdqu	32(%r15,%r9,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movdqu	32(%r10,%r9,2), %xmm8
	pand	%xmm3, %xmm8
	pcmpgtw	%xmm4, %xmm8
	pand	%xmm2, %xmm8
	movdqu	32(%r14,%r9,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movdqu	32(%rsi,%r9,2), %xmm9
	pand	%xmm3, %xmm9
	pcmpgtw	%xmm4, %xmm9
	pand	%xmm2, %xmm9
	por	%xmm8, %xmm9
	movdqu	32(%r11,%r9,2), %xmm2
	pand	%xmm3, %xmm2
	movdqa	%xmm5, %xmm8
	pcmpgtw	%xmm2, %xmm8
	por	%xmm9, %xmm8
	psrlw	$15, %xmm9
	movdqu	%xmm9, 32(%rax)
	movdqu	48(%r15,%r9,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movdqu	48(%r10,%r9,2), %xmm9
	pand	%xmm3, %xmm9
	pcmpgtw	%xmm4, %xmm9
	pand	%xmm2, %xmm9
	movdqu	48(%r14,%r9,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movdqu	48(%rsi,%r9,2), %xmm10
	pand	%xmm3, %xmm10
	pcmpgtw	%xmm4, %xmm10
	pand	%xmm2, %xmm10
	por	%xmm9, %xmm10
	movdqu	48(%r11,%r9,2), %xmm2
	pand	%xmm3, %xmm2
	movdqa	%xmm5, %xmm9
	pcmpgtw	%xmm2, %xmm9
	por	%xmm10, %xmm9
	psrlw	$15, %xmm10
	movdqu	%xmm10, 48(%rax)
	movq	264(%rsp), %r10
	movdqu	(%r10,%r9,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movq	104(%rsp), %r15
	movdqu	(%r15,%r9,2), %xmm10
	pand	%xmm3, %xmm10
	pcmpgtw	%xmm4, %xmm10
	pand	%xmm2, %xmm10
	movq	280(%rsp), %rsi
	movdqu	(%rsi,%r9,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movq	120(%rsp), %r14
	movdqu	(%r14,%r9,2), %xmm11
	pand	%xmm3, %xmm11
	pcmpgtw	%xmm4, %xmm11
	pand	%xmm2, %xmm11
	por	%xmm10, %xmm11
	movdqu	(%rdi,%r9,2), %xmm2
	psrlw	$15, %xmm2
	movq	88(%rsp), %r12
	movdqu	(%r12,%r9,2), %xmm10
	pand	%xmm3, %xmm10
	movdqa	%xmm5, %xmm12
	pcmpgtw	%xmm10, %xmm12
	pand	%xmm11, %xmm12
	por	%xmm12, %xmm6
	movq	152(%rsp), %r11
	movdqu	(%r11,%r9,2), %xmm10
	pand	%xmm3, %xmm10
	movdqa	%xmm5, %xmm11
	pcmpgtw	%xmm10, %xmm11
	por	%xmm6, %xmm11
	pand	%xmm2, %xmm11
	movdqu	%xmm11, (%rax)
	movdqu	16(%r10,%r9,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movdqu	16(%r15,%r9,2), %xmm6
	pand	%xmm3, %xmm6
	pcmpgtw	%xmm4, %xmm6
	pand	%xmm2, %xmm6
	movdqu	16(%rsi,%r9,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movdqu	16(%r14,%r9,2), %xmm10
	pand	%xmm3, %xmm10
	pcmpgtw	%xmm4, %xmm10
	pand	%xmm2, %xmm10
	por	%xmm6, %xmm10
	movdqu	16(%rdi,%r9,2), %xmm2
	psrlw	$15, %xmm2
	movdqu	16(%r12,%r9,2), %xmm6
	pand	%xmm3, %xmm6
	movdqa	%xmm5, %xmm11
	pcmpgtw	%xmm6, %xmm11
	pand	%xmm10, %xmm11
	por	%xmm11, %xmm7
	movdqu	16(%r11,%r9,2), %xmm6
	pand	%xmm3, %xmm6
	movdqa	%xmm5, %xmm10
	pcmpgtw	%xmm6, %xmm10
	por	%xmm7, %xmm10
	pand	%xmm2, %xmm10
	movdqu	%xmm10, 16(%rax)
	movdqu	32(%r10,%r9,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movdqu	32(%r15,%r9,2), %xmm6
	pand	%xmm3, %xmm6
	pcmpgtw	%xmm4, %xmm6
	pand	%xmm2, %xmm6
	movdqu	32(%rsi,%r9,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movdqu	32(%r14,%r9,2), %xmm7
	pand	%xmm3, %xmm7
	pcmpgtw	%xmm4, %xmm7
	pand	%xmm2, %xmm7
	por	%xmm6, %xmm7
	movdqu	32(%rdi,%r9,2), %xmm2
	psrlw	$15, %xmm2
	movdqu	32(%r12,%r9,2), %xmm6
	pand	%xmm3, %xmm6
	movdqa	%xmm5, %xmm10
	pcmpgtw	%xmm6, %xmm10
	pand	%xmm7, %xmm10
	por	%xmm10, %xmm8
	movdqu	32(%r11,%r9,2), %xmm6
	pand	%xmm3, %xmm6
	movdqa	%xmm5, %xmm7
	pcmpgtw	%xmm6, %xmm7
	por	%xmm8, %xmm7
	pand	%xmm2, %xmm7
	movdqu	%xmm7, 32(%rax)
	movdqu	48(%r10,%r9,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movdqu	48(%r15,%r9,2), %xmm6
	pand	%xmm3, %xmm6
	pcmpgtw	%xmm4, %xmm6
	pand	%xmm2, %xmm6
	movdqu	48(%rsi,%r9,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movdqu	48(%r14,%r9,2), %xmm7
	pand	%xmm3, %xmm7
	pcmpgtw	%xmm4, %xmm7
	pand	%xmm2, %xmm7
	por	%xmm6, %xmm7
	movdqu	48(%rdi,%r9,2), %xmm2
	movq	%rax, %rdi
	psrlw	$15, %xmm2
	movdqu	48(%r12,%r9,2), %xmm6
	pand	%xmm3, %xmm6
	movdqa	%xmm5, %xmm8
	pcmpgtw	%xmm6, %xmm8
	pand	%xmm7, %xmm8
	por	%xmm8, %xmm9
	movdqu	48(%r11,%r9,2), %xmm6
	pand	%xmm3, %xmm6
	movdqa	%xmm5, %xmm7
	pcmpgtw	%xmm6, %xmm7
	por	%xmm9, %xmm7
	pand	%xmm2, %xmm7
	movdqu	%xmm7, 48(%rax)
	xorl	%r9d, %r9d
	jmp	.LBB0_4
	.p2align	4
.LBB0_6:
	movq	-40(%rsp), %rax
	cmpw	$1024, (%rax,%r9)
	setae	%al
	movq	-32(%rsp), %r11
	movzwl	(%r11,%r9), %r11d
	andl	$1023, %r11d
	movq	-24(%rsp), %r14
	movzwl	(%r14,%r9), %r15d
	andl	$1023, %r15d
	movl	%r15d, %r14d
	addl	%r15d, %r14d
	cmpw	%r14w, %r11w
	setae	%r14b
	cmpw	$1024, (%rbp,%r9)
	setae	%r12b
	andb	%al, %r12b
	andb	%r14b, %r12b
	movq	-48(%rsp), %rax
	cmpw	$1024, (%rax,%r9)
	setae	%al
	addl	%r11d, %r11d
	cmpw	%r15w, %r11w
	setbe	%r11b
	cmpw	$1024, (%rcx,%r9)
	setae	%r14b
	andb	%al, %r14b
	andb	%r11b, %r14b
	cmpw	$0, (%rdi,%r9)
	movzbl	%r14b, %eax
	movzbl	%r12b, %r11d
	leal	2(%rax,%r11,2), %eax
	movl	$1, %r11d
	cmovel	%r11d, %eax
.LBB0_7:
	andl	$1023, %esi
	andl	$1023, %r10d
	xorl	%r11d, %r11d
	cmpw	%r10w, %si
	setbe	%r11b
	movzwl	%ax, %eax
	leal	(%rax,%r11,8), %eax
	movw	%ax, (%rbx,%r9)
	addq	$2, %r9
	cmpq	$64, %r9
	je	.LBB0_8
.LBB0_4:
	movzwl	(%rdx,%r9), %esi
	cmpl	$1024, %esi
	setb	%al
	movzwl	(%r8,%r9), %r10d
	cmpl	$1024, %r10d
	setb	%r11b
	orb	%al, %r11b
	cmpw	$0, (%r13,%r9)
	setg	%al
	orb	%r11b, %al
	je	.LBB0_6
	xorl	%eax, %eax
	jmp	.LBB0_7
.Lfunc_end0:
	.size	ouro_xbrule3_any, .Lfunc_end0-ouro_xbrule3_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
