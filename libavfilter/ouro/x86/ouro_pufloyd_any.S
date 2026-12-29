/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
.LCPI0_1:
	.zero	16,128
.LCPI0_2:
	.short	5
	.short	5
	.short	5
	.short	5
	.zero	2
	.zero	2
	.zero	2
	.zero	2
.LCPI0_3:
	.short	3
	.short	3
	.short	3
	.short	3
	.zero	2
	.zero	2
	.zero	2
	.zero	2
.LCPI0_4:
	.short	255
	.short	255
	.short	255
	.short	255
	.zero	2
	.zero	2
	.zero	2
	.zero	2
.LCPI0_5:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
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
	.globl	ouro_pufloyd_any
	.p2align	4
	.type	ouro_pufloyd_any,@function
ouro_pufloyd_any:
	testq	%rsi, %rsi
	je	.LBB0_25
	movq	8(%rsp), %rax
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %r9
	cmpq	$16, %rsi
	jae	.LBB0_5
	xorl	%ecx, %ecx
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %rcx
	andq	%r9, %rcx
	xorl	%r10d, %r10d
	pxor	%xmm0, %xmm0
	movdqa	.LCPI0_0(%rip), %xmm1
	movdqa	.LCPI0_1(%rip), %xmm2
	.p2align	4
.LBB0_6:
	movdqu	(%rdx,%r10), %xmm8
	movdqu	4(%rdx,%r10), %xmm4
	movdqu	8(%rdx,%r10), %xmm3
	movdqa	%xmm8, %xmm7
	punpcklbw	%xmm0, %xmm7
	punpckhbw	%xmm0, %xmm8
	movdqu	(%r8,%r10), %xmm5
	movdqu	4(%r8,%r10), %xmm6
	movdqu	8(%r8,%r10), %xmm9
	movdqa	%xmm5, %xmm10
	punpcklbw	%xmm0, %xmm10
	psubw	%xmm10, %xmm7
	punpckhbw	%xmm0, %xmm5
	psubw	%xmm5, %xmm8
	movdqa	%xmm4, %xmm5
	punpckhbw	%xmm0, %xmm5
	punpcklbw	%xmm0, %xmm4
	movdqa	%xmm6, %xmm10
	punpckhbw	%xmm0, %xmm10
	psubw	%xmm10, %xmm5
	punpcklbw	%xmm0, %xmm6
	psubw	%xmm6, %xmm4
	movdqa	%xmm3, %xmm6
	punpcklbw	%xmm0, %xmm6
	punpckhbw	%xmm0, %xmm3
	movdqa	%xmm9, %xmm10
	punpcklbw	%xmm0, %xmm10
	psubw	%xmm10, %xmm6
	punpckhbw	%xmm0, %xmm9
	psubw	%xmm9, %xmm3
	movdqu	(%rdi,%r10), %xmm10
	movdqa	%xmm8, %xmm9
	psraw	$15, %xmm9
	psrlw	$12, %xmm9
	paddw	%xmm8, %xmm9
	movdqa	%xmm7, %xmm8
	psraw	$15, %xmm8
	psrlw	$12, %xmm8
	paddw	%xmm7, %xmm8
	movdqa	%xmm10, %xmm7
	punpcklbw	%xmm0, %xmm7
	psraw	$4, %xmm8
	paddw	%xmm7, %xmm8
	punpckhbw	%xmm0, %xmm10
	psraw	$4, %xmm9
	paddw	%xmm10, %xmm9
	movdqa	%xmm5, %xmm7
	psllw	$2, %xmm7
	paddw	%xmm5, %xmm7
	psraw	$15, %xmm5
	psrlw	$12, %xmm5
	paddw	%xmm7, %xmm5
	movdqa	%xmm4, %xmm7
	psllw	$2, %xmm7
	paddw	%xmm4, %xmm7
	psraw	$15, %xmm4
	psrlw	$12, %xmm4
	paddw	%xmm7, %xmm4
	pmaxsw	%xmm0, %xmm9
	pminsw	%xmm1, %xmm9
	psraw	$4, %xmm5
	paddw	%xmm9, %xmm5
	pmaxsw	%xmm0, %xmm8
	pminsw	%xmm1, %xmm8
	psraw	$4, %xmm4
	paddw	%xmm8, %xmm4
	movdqa	%xmm6, %xmm7
	paddw	%xmm6, %xmm7
	paddw	%xmm6, %xmm7
	psraw	$15, %xmm6
	psrlw	$12, %xmm6
	paddw	%xmm7, %xmm6
	movdqa	%xmm3, %xmm7
	paddw	%xmm3, %xmm7
	paddw	%xmm3, %xmm7
	psraw	$15, %xmm3
	psrlw	$12, %xmm3
	paddw	%xmm7, %xmm3
	pmaxsw	%xmm0, %xmm4
	pminsw	%xmm1, %xmm4
	psraw	$4, %xmm6
	paddw	%xmm4, %xmm6
	pmaxsw	%xmm0, %xmm5
	pminsw	%xmm1, %xmm5
	psraw	$4, %xmm3
	paddw	%xmm5, %xmm3
	packuswb	%xmm3, %xmm6
	pxor	%xmm2, %xmm6
	movdqu	%xmm6, (%rax,%r10)
	addq	$16, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_6
	cmpq	%rcx, %rsi
	je	.LBB0_25
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%rcx, %r10
	addq	$12, %r9
	movq	%r9, %rcx
	andq	%rsi, %rcx
	pxor	%xmm0, %xmm0
	movdqa	.LCPI0_2(%rip), %xmm1
	movdqa	.LCPI0_3(%rip), %xmm2
	movdqa	.LCPI0_4(%rip), %xmm3
	movdqa	.LCPI0_5(%rip), %xmm4
	.p2align	4
.LBB0_10:
	movd	(%rdx,%r10), %xmm8
	punpcklbw	%xmm0, %xmm8
	movd	(%r8,%r10), %xmm5
	punpcklbw	%xmm0, %xmm5
	psubw	%xmm5, %xmm8
	movd	4(%rdx,%r10), %xmm5
	punpcklbw	%xmm0, %xmm5
	movd	4(%r8,%r10), %xmm6
	punpcklbw	%xmm0, %xmm6
	psubw	%xmm6, %xmm5
	movd	8(%rdx,%r10), %xmm6
	punpcklbw	%xmm0, %xmm6
	movd	8(%r8,%r10), %xmm7
	punpcklbw	%xmm0, %xmm7
	psubw	%xmm7, %xmm6
	movdqa	%xmm5, %xmm9
	pmullw	%xmm1, %xmm9
	movdqa	%xmm6, %xmm7
	pmullw	%xmm2, %xmm7
	movd	(%rdi,%r10), %xmm10
	punpcklbw	%xmm0, %xmm10
	movdqa	%xmm8, %xmm11
	psraw	$15, %xmm11
	psrlw	$12, %xmm11
	paddw	%xmm8, %xmm11
	psraw	$4, %xmm11
	paddw	%xmm10, %xmm11
	pmaxsw	%xmm0, %xmm11
	pminsw	%xmm3, %xmm11
	psraw	$15, %xmm5
	psrlw	$12, %xmm5
	paddw	%xmm9, %xmm5
	psraw	$4, %xmm5
	paddw	%xmm11, %xmm5
	pmaxsw	%xmm0, %xmm5
	pminsw	%xmm3, %xmm5
	psraw	$15, %xmm6
	psrlw	$12, %xmm6
	paddw	%xmm7, %xmm6
	psraw	$4, %xmm6
	paddw	%xmm5, %xmm6
	packuswb	%xmm6, %xmm6
	pxor	%xmm4, %xmm6
	movd	%xmm6, (%rax,%r10)
	addq	$4, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_10
.LBB0_11:
	cmpq	%rcx, %rsi
	je	.LBB0_25
.LBB0_12:
	movzbl	(%rdx,%rcx), %r9d
	movzbl	(%r8,%rcx), %r10d
	subl	%r10d, %r9d
	movzbl	(%rdi,%rcx), %r10d
	movl	%r9d, %r11d
	shrl	$15, %r11d
	andl	$15, %r11d
	addl	%r9d, %r11d
	movswl	%r11w, %r9d
	sarl	$4, %r9d
	addl	%r10d, %r9d
	testw	%r9w, %r9w
	jg	.LBB0_14
	xorl	%r9d, %r9d
.LBB0_14:
	movswl	%r9w, %r10d
	cmpl	$255, %r10d
	jl	.LBB0_16
	movl	$255, %r9d
.LBB0_16:
	movzbl	4(%rdx,%rcx), %r10d
	movzbl	4(%r8,%rcx), %r11d
	subl	%r11d, %r10d
	leal	(%r10,%r10,4), %r11d
	shrl	$15, %r10d
	andl	$15, %r10d
	addl	%r11d, %r10d
	movswl	%r10w, %r10d
	sarl	$4, %r10d
	addl	%r9d, %r10d
	testw	%r10w, %r10w
	jg	.LBB0_18
	xorl	%r10d, %r10d
.LBB0_18:
	movswl	%r10w, %r9d
	cmpl	$255, %r9d
	jl	.LBB0_20
	movl	$255, %r10d
.LBB0_20:
	movzbl	8(%rdx,%rcx), %r9d
	movzbl	8(%r8,%rcx), %r11d
	subl	%r11d, %r9d
	leal	(%r9,%r9,2), %r11d
	shrl	$15, %r9d
	andl	$15, %r9d
	addl	%r11d, %r9d
	movswl	%r9w, %r9d
	sarl	$4, %r9d
	addl	%r10d, %r9d
	testw	%r9w, %r9w
	jg	.LBB0_22
	xorl	%r9d, %r9d
.LBB0_22:
	movswl	%r9w, %r10d
	cmpl	$255, %r10d
	jl	.LBB0_24
	movl	$255, %r9d
.LBB0_24:
	addb	$-128, %r9b
	movb	%r9b, (%rax,%rcx)
	incq	%rcx
	jmp	.LBB0_11
.LBB0_25:
	retq
.Lfunc_end0:
	.size	ouro_pufloyd_any, .Lfunc_end0-ouro_pufloyd_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
