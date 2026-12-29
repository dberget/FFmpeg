/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
.LCPI0_1:
	.short	127
	.short	127
	.short	127
	.short	127
	.short	127
	.short	127
	.short	127
	.short	127
.LCPI0_2:
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.zero	2
	.zero	2
	.zero	2
	.zero	2
.LCPI0_3:
	.short	127
	.short	127
	.short	127
	.short	127
	.zero	2
	.zero	2
	.zero	2
	.zero	2
	.text
	.globl	ouro_keyhold_any
	.p2align	4
	.type	ouro_keyhold_any,@function
ouro_keyhold_any:
	testq	%rsi, %rsi
	je	.LBB0_14
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	56(%rsp), %r13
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
	pxor	%xmm0, %xmm0
	movdqa	.LCPI0_1(%rip), %xmm2
	.p2align	4
.LBB0_7:
	movdqu	(%rdi,%r10), %xmm1
	movdqu	(%rdx,%r10), %xmm6
	movdqu	(%r8,%r10), %xmm5
	movdqu	(%r13,%r10), %xmm4
	movdqa	%xmm1, %xmm12
	punpcklbw	%xmm0, %xmm12
	movdqa	%xmm1, %xmm3
	punpckhbw	%xmm0, %xmm3
	movdqa	%xmm6, %xmm7
	punpcklbw	%xmm0, %xmm7
	movdqa	%xmm6, %xmm10
	punpckhbw	%xmm0, %xmm10
	movdqa	%xmm10, %xmm13
	paddw	%xmm3, %xmm13
	movdqa	%xmm7, %xmm14
	paddw	%xmm12, %xmm14
	movdqa	%xmm5, %xmm8
	punpckhbw	%xmm0, %xmm8
	movdqa	%xmm5, %xmm9
	punpcklbw	%xmm0, %xmm9
	paddw	%xmm9, %xmm14
	paddw	%xmm8, %xmm13
	movdqa	.LCPI0_0(%rip), %xmm11
	pmulhw	%xmm11, %xmm13
	pmulhw	%xmm11, %xmm14
	movdqa	%xmm4, %xmm11
	punpckhbw	%xmm0, %xmm11
	pmullw	%xmm13, %xmm11
	movdqa	%xmm4, %xmm13
	punpcklbw	%xmm0, %xmm13
	pmullw	%xmm14, %xmm13
	paddw	%xmm2, %xmm11
	paddw	%xmm2, %xmm13
	movdqa	%xmm4, %xmm14
	pcmpeqd	%xmm15, %xmm15
	pxor	%xmm15, %xmm14
	pcmpeqb	%xmm0, %xmm4
	movdqa	%xmm14, %xmm15
	punpcklbw	%xmm0, %xmm15
	punpckhbw	%xmm0, %xmm14
	pmullw	%xmm14, %xmm3
	pmullw	%xmm15, %xmm12
	paddw	%xmm13, %xmm12
	paddw	%xmm11, %xmm3
	psrlw	$8, %xmm3
	psrlw	$8, %xmm12
	packuswb	%xmm3, %xmm12
	movdqa	%xmm4, %xmm3
	pandn	%xmm12, %xmm3
	pand	%xmm4, %xmm1
	por	%xmm3, %xmm1
	movdqu	%xmm1, (%rdi,%r10)
	pmullw	%xmm14, %xmm10
	pmullw	%xmm15, %xmm7
	paddw	%xmm13, %xmm7
	paddw	%xmm11, %xmm10
	psrlw	$8, %xmm10
	psrlw	$8, %xmm7
	packuswb	%xmm10, %xmm7
	movdqa	%xmm4, %xmm1
	pandn	%xmm7, %xmm1
	pand	%xmm4, %xmm6
	por	%xmm1, %xmm6
	movdqu	%xmm6, (%rdx,%r10)
	pmullw	%xmm8, %xmm14
	pmullw	%xmm9, %xmm15
	paddw	%xmm13, %xmm15
	paddw	%xmm11, %xmm14
	psrlw	$8, %xmm14
	psrlw	$8, %xmm15
	packuswb	%xmm14, %xmm15
	pand	%xmm4, %xmm5
	pandn	%xmm15, %xmm4
	por	%xmm5, %xmm4
	movdqu	%xmm4, (%r8,%r10)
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
	pxor	%xmm0, %xmm0
	movdqa	.LCPI0_2(%rip), %xmm1
	movdqa	.LCPI0_3(%rip), %xmm2
	pcmpeqd	%xmm3, %xmm3
	.p2align	4
.LBB0_11:
	movd	(%rdi,%r10), %xmm11
	movd	(%rdx,%r10), %xmm6
	movd	(%r8,%r10), %xmm5
	movd	(%r13,%r10), %xmm4
	movdqa	%xmm11, %xmm12
	punpcklbw	%xmm0, %xmm12
	movdqa	%xmm6, %xmm9
	punpcklbw	%xmm0, %xmm9
	movdqa	%xmm9, %xmm8
	paddw	%xmm12, %xmm8
	movdqa	%xmm5, %xmm7
	punpcklbw	%xmm0, %xmm7
	paddw	%xmm7, %xmm8
	pmulhw	%xmm1, %xmm8
	movdqa	%xmm4, %xmm10
	punpcklbw	%xmm0, %xmm10
	pmullw	%xmm8, %xmm10
	paddw	%xmm2, %xmm10
	movdqa	%xmm4, %xmm8
	pxor	%xmm3, %xmm8
	pcmpeqb	%xmm0, %xmm4
	punpcklbw	%xmm0, %xmm8
	pmullw	%xmm8, %xmm12
	paddw	%xmm10, %xmm12
	psrlw	$8, %xmm12
	packuswb	%xmm12, %xmm12
	movdqa	%xmm4, %xmm13
	pandn	%xmm12, %xmm13
	pand	%xmm4, %xmm11
	por	%xmm13, %xmm11
	movd	%xmm11, (%rdi,%r10)
	pmullw	%xmm8, %xmm9
	paddw	%xmm10, %xmm9
	psrlw	$8, %xmm9
	packuswb	%xmm9, %xmm9
	movdqa	%xmm4, %xmm11
	pandn	%xmm9, %xmm11
	pand	%xmm4, %xmm6
	por	%xmm11, %xmm6
	movd	%xmm6, (%rdx,%r10)
	pmullw	%xmm7, %xmm8
	paddw	%xmm10, %xmm8
	psrlw	$8, %xmm8
	packuswb	%xmm8, %xmm8
	pand	%xmm4, %xmm5
	pandn	%xmm8, %xmm4
	por	%xmm5, %xmm4
	movd	%xmm4, (%r8,%r10)
	addq	$4, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzbl	(%rdi,%rcx), %ebx
	movzbl	(%rdx,%rcx), %r10d
	movzbl	(%r8,%rcx), %r9d
	movzbl	(%r13,%rcx), %ebp
	leal	(%r10,%rbx), %r11d
	addl	%r9d, %r11d
	imull	$21846, %r11d, %r11d
	shrl	$16, %r11d
	imull	%ebp, %r11d
	movl	%ebp, %r14d
	xorl	$255, %r14d
	movl	%ebx, %r15d
	imull	%r14d, %r15d
	movl	%r10d, %r12d
	imull	%r14d, %r12d
	imull	%r9d, %r14d
	testw	%bp, %bp
	leal	127(%r11,%r15), %eax
	movzbl	%ah, %eax
	cmovew	%bx, %ax
	movb	%al, (%rdi,%rcx)
	leal	127(%r11,%r12), %eax
	movzbl	%ah, %eax
	cmovew	%r10w, %ax
	leal	127(%r11,%r14), %ebx
	movzbl	%bh, %ebx
	cmovew	%r9w, %bx
	movb	%al, (%rdx,%rcx)
	movb	%bl, (%r8,%rcx)
	incq	%rcx
.LBB0_12:
	cmpq	%rcx, %rsi
	jne	.LBB0_3
.LBB0_13:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_14:
	retq
.Lfunc_end0:
	.size	ouro_keyhold_any, .Lfunc_end0-ouro_keyhold_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
