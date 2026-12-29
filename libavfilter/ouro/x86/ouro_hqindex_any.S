/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.zero	16,252
.LCPI0_1:
	.zero	16,248
	.text
	.globl	ouro_hqindex_any
	.p2align	4
	.type	ouro_hqindex_any,@function
ouro_hqindex_any:
	testq	%rsi, %rsi
	je	.LBB0_9
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	200(%rsp), %rax
	movq	184(%rsp), %r9
	movq	168(%rsp), %rcx
	movq	152(%rsp), %rbx
	movq	136(%rsp), %r14
	movq	120(%rsp), %r15
	movq	104(%rsp), %r12
	movq	88(%rsp), %rbp
	movq	72(%rsp), %r10
	movq	56(%rsp), %r11
	cmpq	$8, %rsi
	movq	%r9, -24(%rsp)
	movq	%rbp, -32(%rsp)
	jae	.LBB0_3
	xorl	%r13d, %r13d
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %r13
	andq	%rsi, %r13
	movq	%rbp, %r9
	xorl	%ebp, %ebp
	pxor	%xmm0, %xmm0
	movdqa	.LCPI0_0(%rip), %xmm1
	movdqa	.LCPI0_1(%rip), %xmm2
	.p2align	4
.LBB0_4:
	movq	(%rdi,%rbp), %xmm3
	punpcklbw	%xmm0, %xmm3
	movq	(%rdx,%rbp), %xmm4
	punpcklbw	%xmm0, %xmm4
	paddw	%xmm4, %xmm4
	paddw	%xmm3, %xmm4
	movq	(%r8,%rbp), %xmm3
	punpcklbw	%xmm0, %xmm3
	psllw	$2, %xmm3
	movq	(%r11,%rbp), %xmm5
	punpcklbw	%xmm0, %xmm5
	psllw	$3, %xmm5
	paddw	%xmm3, %xmm5
	paddw	%xmm4, %xmm5
	movq	(%r10,%rbp), %xmm3
	punpcklbw	%xmm0, %xmm3
	psllw	$4, %xmm3
	movq	(%r9,%rbp), %xmm4
	punpcklbw	%xmm0, %xmm4
	psllw	$5, %xmm4
	paddw	%xmm3, %xmm4
	movq	(%r12,%rbp), %xmm3
	punpcklbw	%xmm0, %xmm3
	psllw	$6, %xmm3
	paddw	%xmm4, %xmm3
	paddw	%xmm5, %xmm3
	movq	(%r15,%rbp), %xmm4
	punpcklbw	%xmm0, %xmm4
	psllw	$7, %xmm4
	paddw	%xmm3, %xmm4
	movq	(%r14,%rbp), %xmm3
	movq	(%rbx,%rbp), %xmm5
	paddb	%xmm5, %xmm5
	paddb	%xmm3, %xmm5
	movq	(%rcx,%rbp), %xmm3
	psllw	$2, %xmm3
	pand	%xmm1, %xmm3
	paddb	%xmm5, %xmm3
	movq	184(%rsp), %rax
	movq	(%rax,%rbp), %xmm5
	psllw	$3, %xmm5
	pand	%xmm2, %xmm5
	paddb	%xmm3, %xmm5
	pxor	%xmm3, %xmm3
	punpcklbw	%xmm5, %xmm3
	paddw	%xmm4, %xmm3
	movq	200(%rsp), %rax
	movdqu	%xmm3, (%rax,%rbp,2)
	addq	$8, %rbp
	cmpq	%rbp, %r13
	jne	.LBB0_4
	cmpq	%r13, %rsi
	je	.LBB0_8
.LBB0_6:
	subq	%r13, %rsi
	leaq	(%rax,%r13,2), %rax
	movq	%rax, -16(%rsp)
	addq	%r13, -24(%rsp)
	addq	%r13, %rcx
	addq	%r13, %rbx
	addq	%r13, %r14
	addq	%r13, %r15
	addq	%r13, %r12
	addq	%r13, -32(%rsp)
	addq	%r13, %r10
	addq	%r13, %r11
	addq	%r13, %r8
	addq	%r13, %rdx
	addq	%r13, %rdi
	xorl	%r13d, %r13d
	movq	%rsi, -8(%rsp)
	.p2align	4
.LBB0_7:
	movzbl	(%rdi,%r13), %eax
	movzbl	(%rdx,%r13), %esi
	leal	(%rax,%rsi,2), %eax
	movzbl	(%r8,%r13), %esi
	leal	(%rax,%rsi,4), %eax
	movzbl	(%r11,%r13), %esi
	leal	(%rax,%rsi,8), %eax
	movzbl	(%r10,%r13), %esi
	shll	$4, %esi
	movq	%r11, %r9
	movq	%r10, %r11
	movq	%rdi, %r10
	movq	%r8, %rdi
	movq	-32(%rsp), %r8
	movzbl	(%r8,%r13), %r8d
	shll	$5, %r8d
	addl	%esi, %r8d
	movzbl	(%r12,%r13), %esi
	shll	$6, %esi
	addl	%r8d, %esi
	addl	%eax, %esi
	movzbl	(%r15,%r13), %eax
	shll	$7, %eax
	addl	%esi, %eax
	movzbl	(%rbx,%r13), %esi
	addb	%sil, %sil
	addb	(%r14,%r13), %sil
	movzbl	(%rcx,%r13), %r8d
	shlb	$2, %r8b
	movq	%r12, %rbp
	movq	%r15, %r12
	movq	%r14, %r15
	movq	%rbx, %r14
	movq	%rcx, %rbx
	movq	%rdx, %rcx
	movq	-24(%rsp), %rdx
	movzbl	(%rdx,%r13), %edx
	shlb	$3, %dl
	addb	%r8b, %dl
	movq	%rdi, %r8
	movq	%r10, %rdi
	movq	%r11, %r10
	movq	%r9, %r11
	addb	%sil, %dl
	movq	-8(%rsp), %rsi
	movzbl	%dl, %edx
	shll	$8, %edx
	addl	%eax, %edx
	movq	-16(%rsp), %rax
	movw	%dx, (%rax,%r13,2)
	movq	%rcx, %rdx
	movq	%rbx, %rcx
	movq	%r14, %rbx
	movq	%r15, %r14
	movq	%r12, %r15
	movq	%rbp, %r12
	incq	%r13
	cmpq	%r13, %rsi
	jne	.LBB0_7
.LBB0_8:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_9:
	retq
.Lfunc_end0:
	.size	ouro_hqindex_any, .Lfunc_end0-ouro_hqindex_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
