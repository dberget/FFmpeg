/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.short	55
	.short	55
	.short	55
	.short	55
	.short	55
	.short	55
	.short	55
	.short	55
.LCPI0_1:
	.short	182
	.short	182
	.short	182
	.short	182
	.short	182
	.short	182
	.short	182
	.short	182
.LCPI0_2:
	.short	19
	.short	19
	.short	19
	.short	19
	.short	19
	.short	19
	.short	19
	.short	19
.LCPI0_3:
	.short	55
	.short	55
	.short	55
	.short	55
	.zero	2
	.zero	2
	.zero	2
	.zero	2
.LCPI0_4:
	.short	182
	.short	182
	.short	182
	.short	182
	.zero	2
	.zero	2
	.zero	2
	.zero	2
.LCPI0_5:
	.short	19
	.short	19
	.short	19
	.short	19
	.zero	2
	.zero	2
	.zero	2
	.zero	2
	.text
	.globl	ouro_luma_any
	.p2align	4
	.type	ouro_luma_any,@function
ouro_luma_any:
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
	pxor	%xmm0, %xmm0
	movdqa	.LCPI0_0(%rip), %xmm1
	movdqa	.LCPI0_1(%rip), %xmm2
	movdqa	.LCPI0_2(%rip), %xmm3
	.p2align	4
.LBB0_7:
	movdqu	(%rdi,%r10), %xmm4
	movdqa	%xmm4, %xmm5
	punpckhbw	%xmm0, %xmm5
	punpcklbw	%xmm0, %xmm4
	pmullw	%xmm1, %xmm4
	pmullw	%xmm1, %xmm5
	movdqu	(%rdx,%r10), %xmm6
	movdqa	%xmm6, %xmm7
	punpckhbw	%xmm0, %xmm7
	punpcklbw	%xmm0, %xmm6
	pmullw	%xmm2, %xmm6
	paddw	%xmm4, %xmm6
	pmullw	%xmm2, %xmm7
	paddw	%xmm5, %xmm7
	movdqu	(%r8,%r10), %xmm4
	movdqa	%xmm4, %xmm5
	punpcklbw	%xmm0, %xmm5
	punpckhbw	%xmm0, %xmm4
	pmullw	%xmm3, %xmm4
	paddw	%xmm7, %xmm4
	pmullw	%xmm3, %xmm5
	paddw	%xmm6, %xmm5
	psrlw	$8, %xmm4
	psrlw	$8, %xmm5
	packuswb	%xmm4, %xmm5
	movdqu	%xmm5, (%rax,%r10)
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
	movdqa	.LCPI0_3(%rip), %xmm1
	movdqa	.LCPI0_4(%rip), %xmm2
	movdqa	.LCPI0_5(%rip), %xmm3
	.p2align	4
.LBB0_11:
	movd	(%rdi,%r10), %xmm4
	punpcklbw	%xmm0, %xmm4
	pmullw	%xmm1, %xmm4
	movd	(%rdx,%r10), %xmm5
	punpcklbw	%xmm0, %xmm5
	pmullw	%xmm2, %xmm5
	paddw	%xmm4, %xmm5
	movd	(%r8,%r10), %xmm4
	punpcklbw	%xmm0, %xmm4
	pmullw	%xmm3, %xmm4
	paddw	%xmm5, %xmm4
	psrlw	$8, %xmm4
	packuswb	%xmm4, %xmm4
	movd	%xmm4, (%rax,%r10)
	addq	$4, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzbl	(%rdi,%rcx), %r9d
	imull	$55, %r9d, %r9d
	movzbl	(%rdx,%rcx), %r10d
	imull	$182, %r10d, %r10d
	addl	%r9d, %r10d
	movzbl	(%r8,%rcx), %r9d
	leal	(%r9,%r9,8), %r11d
	leal	(%r9,%r11,2), %ebx
	addl	%r10d, %ebx
	movb	%bh, (%rax,%rcx)
	incq	%rcx
.LBB0_12:
	cmpq	%rcx, %rsi
	jne	.LBB0_3
.LBB0_13:
	popq	%rbx
.LBB0_14:
	retq
.Lfunc_end0:
	.size	ouro_luma_any, .Lfunc_end0-ouro_luma_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
