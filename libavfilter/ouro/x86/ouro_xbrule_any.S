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
	.globl	ouro_xbrule_any
	.p2align	4
	.type	ouro_xbrule_any,@function
ouro_xbrule_any:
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
	movq	232(%rsp), %rcx
	movq	216(%rsp), %rax
	movq	%rax, -24(%rsp)
	movq	200(%rsp), %rax
	movq	%rax, -32(%rsp)
	movq	184(%rsp), %rax
	movq	%rax, -40(%rsp)
	movq	168(%rsp), %rax
	movq	%rax, -48(%rsp)
	movq	152(%rsp), %r14
	movq	136(%rsp), %r15
	shrq	$5, -72(%rsp)
	xorl	%r9d, %r9d
	movdqa	.LCPI0_0(%rip), %xmm0
	pxor	%xmm1, %xmm1
	movdqa	.LCPI0_2(%rip), %xmm3
	movdqa	.LCPI0_3(%rip), %xmm4
	movq	-64(%rsp), %rdx
	movq	-56(%rsp), %r8
	movq	%rdi, %rbx
	movq	%rdi, -16(%rsp)
	jmp	.LBB0_2
	.p2align	4
.LBB0_10:
	addq	232(%rsp), %rsi
	movdqu	%xmm1, 48(%rsi)
	movdqu	%xmm1, 32(%rsi)
	movdqu	%xmm1, 16(%rsi)
	movdqu	%xmm1, (%rsi)
.LBB0_8:
	movq	-8(%rsp), %r9
	incq	%r9
	addq	$64, %rcx
	addq	$64, %rbx
	addq	$64, %r8
	addq	$64, %rdx
	addq	$64, -40(%rsp)
	addq	$64, %r14
	addq	$64, -48(%rsp)
	addq	$64, %r15
	addq	$64, -32(%rsp)
	addq	$64, -24(%rsp)
	cmpq	-72(%rsp), %r9
	movq	-16(%rsp), %rdi
	je	.LBB0_9
.LBB0_2:
	movq	%r9, %rsi
	shlq	$6, %rsi
	movq	-64(%rsp), %rax
	movdqu	(%rax,%rsi), %xmm7
	movdqu	16(%rax,%rsi), %xmm9
	movdqu	32(%rax,%rsi), %xmm8
	movdqu	48(%rax,%rsi), %xmm6
	movdqa	%xmm0, %xmm10
	psubusw	%xmm7, %xmm10
	pcmpeqw	%xmm1, %xmm10
	movdqa	%xmm0, %xmm12
	psubusw	%xmm9, %xmm12
	pcmpeqw	%xmm1, %xmm12
	movq	-56(%rsp), %rax
	movdqu	(%rax,%rsi), %xmm9
	movdqu	16(%rax,%rsi), %xmm13
	movdqu	32(%rax,%rsi), %xmm11
	movdqu	48(%rax,%rsi), %xmm7
	movdqa	%xmm0, %xmm14
	psubusw	%xmm9, %xmm14
	pcmpeqw	%xmm1, %xmm14
	pand	%xmm10, %xmm14
	movdqa	%xmm0, %xmm15
	psubusw	%xmm13, %xmm15
	pcmpeqw	%xmm1, %xmm15
	pand	%xmm12, %xmm15
	movdqu	(%rdi,%rsi), %xmm10
	movdqu	16(%rdi,%rsi), %xmm2
	movdqu	32(%rdi,%rsi), %xmm13
	movdqu	48(%rdi,%rsi), %xmm12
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
	movq	%r9, -8(%rsp)
	je	.LBB0_10
	movq	%r9, %rsi
	shlq	$5, %rsi
	movq	56(%rsp), %rax
	movdqu	(%rax,%rsi,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movq	72(%rsp), %rbp
	movdqu	(%rbp,%rsi,2), %xmm6
	pand	%xmm3, %xmm6
	pcmpgtw	%xmm4, %xmm6
	pand	%xmm2, %xmm6
	movq	88(%rsp), %r13
	movdqu	(%r13,%rsi,2), %xmm2
	pand	%xmm3, %xmm2
	movdqa	.LCPI0_4(%rip), %xmm5
	movdqa	%xmm5, %xmm7
	pcmpgtw	%xmm2, %xmm7
	movq	104(%rsp), %r12
	movdqu	(%r12,%rsi,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movq	120(%rsp), %r11
	movdqu	(%r11,%rsi,2), %xmm8
	pand	%xmm3, %xmm8
	pcmpgtw	%xmm4, %xmm8
	pand	%xmm2, %xmm8
	pand	%xmm7, %xmm8
	movdqu	(%rdi,%rsi,2), %xmm2
	psrlw	$15, %xmm2
	movq	136(%rsp), %r10
	movdqu	(%r10,%rsi,2), %xmm7
	pand	%xmm3, %xmm7
	movdqa	%xmm5, %xmm9
	pcmpgtw	%xmm7, %xmm9
	por	%xmm6, %xmm9
	por	%xmm8, %xmm9
	movq	152(%rsp), %rbp
	movdqu	(%rbp,%rsi,2), %xmm6
	pand	%xmm3, %xmm6
	movdqa	%xmm5, %xmm7
	pcmpgtw	%xmm6, %xmm7
	por	%xmm9, %xmm7
	pand	%xmm2, %xmm7
	movq	248(%rsp), %rax
	movdqu	%xmm7, (%rax)
	movq	56(%rsp), %rax
	movdqu	16(%rax,%rsi,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movq	72(%rsp), %r13
	movdqu	16(%r13,%rsi,2), %xmm6
	pand	%xmm3, %xmm6
	pcmpgtw	%xmm4, %xmm6
	pand	%xmm2, %xmm6
	movq	88(%rsp), %r12
	movdqu	16(%r12,%rsi,2), %xmm2
	pand	%xmm3, %xmm2
	movdqa	%xmm5, %xmm7
	pcmpgtw	%xmm2, %xmm7
	movq	104(%rsp), %r11
	movdqu	16(%r11,%rsi,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movq	120(%rsp), %r10
	movdqu	16(%r10,%rsi,2), %xmm8
	pand	%xmm3, %xmm8
	pcmpgtw	%xmm4, %xmm8
	pand	%xmm2, %xmm8
	pand	%xmm7, %xmm8
	movdqu	16(%rdi,%rsi,2), %xmm2
	psrlw	$15, %xmm2
	movq	136(%rsp), %r9
	movdqu	16(%r9,%rsi,2), %xmm7
	pand	%xmm3, %xmm7
	movdqa	%xmm5, %xmm9
	pcmpgtw	%xmm7, %xmm9
	por	%xmm6, %xmm9
	por	%xmm8, %xmm9
	movdqu	16(%rbp,%rsi,2), %xmm6
	pand	%xmm3, %xmm6
	movdqa	%xmm5, %xmm7
	pcmpgtw	%xmm6, %xmm7
	por	%xmm9, %xmm7
	pand	%xmm2, %xmm7
	movq	248(%rsp), %rbp
	movdqu	%xmm7, 16(%rbp)
	movdqu	32(%rax,%rsi,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movdqu	32(%r13,%rsi,2), %xmm6
	pand	%xmm3, %xmm6
	pcmpgtw	%xmm4, %xmm6
	pand	%xmm2, %xmm6
	movdqu	32(%r12,%rsi,2), %xmm2
	pand	%xmm3, %xmm2
	movdqa	%xmm5, %xmm7
	pcmpgtw	%xmm2, %xmm7
	movdqu	32(%r11,%rsi,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movdqu	32(%r10,%rsi,2), %xmm8
	pand	%xmm3, %xmm8
	pcmpgtw	%xmm4, %xmm8
	pand	%xmm2, %xmm8
	pand	%xmm7, %xmm8
	movdqu	32(%rdi,%rsi,2), %xmm2
	psrlw	$15, %xmm2
	movdqu	32(%r9,%rsi,2), %xmm7
	pand	%xmm3, %xmm7
	movdqa	%xmm5, %xmm9
	pcmpgtw	%xmm7, %xmm9
	por	%xmm6, %xmm9
	por	%xmm8, %xmm9
	movq	152(%rsp), %rax
	movdqu	32(%rax,%rsi,2), %xmm6
	pand	%xmm3, %xmm6
	movdqa	%xmm5, %xmm7
	pcmpgtw	%xmm6, %xmm7
	por	%xmm9, %xmm7
	pand	%xmm2, %xmm7
	movdqu	%xmm7, 32(%rbp)
	movq	%rbp, %rax
	movq	56(%rsp), %rbp
	movdqu	48(%rbp,%rsi,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movdqu	48(%r13,%rsi,2), %xmm6
	pand	%xmm3, %xmm6
	pcmpgtw	%xmm4, %xmm6
	pand	%xmm2, %xmm6
	movdqu	48(%r12,%rsi,2), %xmm2
	pand	%xmm3, %xmm2
	movdqa	%xmm5, %xmm7
	pcmpgtw	%xmm2, %xmm7
	movdqu	48(%r11,%rsi,2), %xmm2
	pand	%xmm3, %xmm2
	pcmpgtw	%xmm4, %xmm2
	movdqu	48(%r10,%rsi,2), %xmm8
	pand	%xmm3, %xmm8
	pcmpgtw	%xmm4, %xmm8
	pand	%xmm2, %xmm8
	pand	%xmm7, %xmm8
	movdqu	48(%rdi,%rsi,2), %xmm2
	movq	%rax, %rdi
	psrlw	$15, %xmm2
	movdqu	48(%r9,%rsi,2), %xmm7
	pand	%xmm3, %xmm7
	movdqa	%xmm5, %xmm9
	pcmpgtw	%xmm7, %xmm9
	por	%xmm6, %xmm9
	por	%xmm8, %xmm9
	movq	152(%rsp), %rax
	movdqu	48(%rax,%rsi,2), %xmm6
	pand	%xmm3, %xmm6
	movdqa	%xmm5, %xmm7
	pcmpgtw	%xmm6, %xmm7
	por	%xmm9, %xmm7
	pand	%xmm2, %xmm7
	movdqu	%xmm7, 48(%rdi)
	xorl	%esi, %esi
	jmp	.LBB0_4
	.p2align	4
.LBB0_6:
	movq	-40(%rsp), %r9
	cmpw	$1024, (%r9,%rsi)
	setae	%bpl
	movq	-32(%rsp), %r9
	movzwl	(%r9,%rsi), %r12d
	andl	$1023, %r12d
	movq	-24(%rsp), %r9
	movzwl	(%r9,%rsi), %r10d
	andl	$1023, %r10d
	movl	%r10d, %r9d
	addl	%r10d, %r9d
	cmpw	%r9w, %r12w
	setae	%r9b
	cmpw	$1024, (%r14,%rsi)
	setae	%r11b
	andb	%bpl, %r11b
	andb	%r9b, %r11b
	movq	-48(%rsp), %r9
	cmpw	$1024, (%r9,%rsi)
	setae	%r9b
	addl	%r12d, %r12d
	cmpw	%r10w, %r12w
	setbe	%r10b
	cmpw	$1024, (%r15,%rsi)
	setae	%bpl
	andb	%r9b, %bpl
	andb	%r10b, %bpl
	cmpw	$0, (%rdi,%rsi)
	movzbl	%bpl, %r9d
	movzbl	%r11b, %r10d
	leal	2(%r9,%r10,2), %ebp
	movl	$1, %r9d
	cmovel	%r9d, %ebp
.LBB0_7:
	andl	$1023, %r13d
	andl	$1023, %eax
	xorl	%r9d, %r9d
	cmpw	%ax, %r13w
	setbe	%r9b
	movzwl	%bp, %eax
	leal	(%rax,%r9,8), %eax
	movw	%ax, (%rcx,%rsi)
	addq	$2, %rsi
	cmpq	$64, %rsi
	je	.LBB0_8
.LBB0_4:
	movzwl	(%rdx,%rsi), %r13d
	cmpl	$1024, %r13d
	setb	%bpl
	movzwl	(%r8,%rsi), %eax
	cmpl	$1024, %eax
	setb	%r12b
	orb	%bpl, %r12b
	cmpw	$0, (%rbx,%rsi)
	setg	%bpl
	orb	%r12b, %bpl
	je	.LBB0_6
	xorl	%ebp, %ebp
	jmp	.LBB0_7
.Lfunc_end0:
	.size	ouro_xbrule_any, .Lfunc_end0-ouro_xbrule_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
