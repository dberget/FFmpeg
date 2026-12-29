/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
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
.LCPI0_1:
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
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.text
	.globl	ouro_fmcols_any
	.p2align	4
	.type	ouro_fmcols_any,@function
ouro_fmcols_any:
	testq	%rsi, %rsi
	je	.LBB0_14
	pushq	%rbx
	movq	16(%rsp), %rax
	cmpq	$4, %rsi
	jae	.LBB0_4
	xorl	%ecx, %ecx
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710640, %r9
	cmpq	$16, %rsi
	jae	.LBB0_6
	xorl	%ecx, %ecx
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %rcx
	andq	%r9, %rcx
	xorl	%r10d, %r10d
	movdqa	.LCPI0_0(%rip), %xmm0
	pxor	%xmm1, %xmm1
	.p2align	4
.LBB0_7:
	movdqu	(%rax,%r10,2), %xmm2
	movdqu	16(%rax,%r10,2), %xmm3
	movq	(%rdi,%r10), %r11
	movq	8(%rdi,%r10), %rbx
	andq	(%rdx,%r10), %r11
	andq	8(%rdx,%r10), %rbx
	andq	(%r8,%r10), %r11
	andq	8(%r8,%r10), %rbx
	movq	%r11, %xmm4
	movq	%rbx, %xmm5
	pand	%xmm0, %xmm4
	pand	%xmm0, %xmm5
	punpcklbw	%xmm1, %xmm4
	paddw	%xmm2, %xmm4
	punpcklbw	%xmm1, %xmm5
	paddw	%xmm3, %xmm5
	movdqu	%xmm4, (%rax,%r10,2)
	movdqu	%xmm5, 16(%rax,%r10,2)
	addq	$16, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_7
	cmpq	%rcx, %rsi
	je	.LBB0_13
	testb	$12, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%rcx, %r10
	addq	$12, %r9
	movq	%r9, %rcx
	andq	%rsi, %rcx
	movdqa	.LCPI0_1(%rip), %xmm0
	pxor	%xmm1, %xmm1
	.p2align	4
.LBB0_11:
	movl	(%rdi,%r10), %r9d
	andl	(%rdx,%r10), %r9d
	andl	(%r8,%r10), %r9d
	movq	(%rax,%r10,2), %xmm2
	movd	%r9d, %xmm3
	pand	%xmm0, %xmm3
	punpcklbw	%xmm1, %xmm3
	paddw	%xmm2, %xmm3
	movq	%xmm3, (%rax,%r10,2)
	addq	$4, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzbl	(%rdi,%rcx), %r9d
	movzbl	(%r8,%rcx), %r10d
	movzbl	(%rdx,%rcx), %r11d
	andl	%r9d, %r11d
	andl	%r10d, %r11d
	andl	$1, %r11d
	addw	%r11w, (%rax,%rcx,2)
	incq	%rcx
.LBB0_12:
	cmpq	%rcx, %rsi
	jne	.LBB0_3
.LBB0_13:
	popq	%rbx
.LBB0_14:
	retq
.Lfunc_end0:
	.size	ouro_fmcols_any, .Lfunc_end0-ouro_fmcols_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
