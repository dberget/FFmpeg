/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.short	8002
	.short	1785
	.short	8002
	.short	1785
	.short	8002
	.short	1785
	.short	8002
	.short	1785
.LCPI0_1:
	.short	13193
	.short	0
	.short	13193
	.short	0
	.short	13193
	.short	0
	.short	13193
	.short	0
	.text
	.globl	ouro_vmaf_down_any
	.p2align	4
	.type	ouro_vmaf_down_any,@function
ouro_vmaf_down_any:
	testq	%rsi, %rsi
	je	.LBB0_8
	pushq	%rbp
	pushq	%rbx
	movq	56(%rsp), %rax
	movq	40(%rsp), %rcx
	movq	24(%rsp), %r9
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%r10d, %r10d
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710648, %r10
	andq	%rsi, %r10
	xorl	%r11d, %r11d
	pxor	%xmm0, %xmm0
	movdqa	.LCPI0_0(%rip), %xmm1
	movdqa	.LCPI0_1(%rip), %xmm2
	.p2align	4
.LBB0_5:
	movq	(%rdi,%r11), %xmm4
	punpcklbw	%xmm0, %xmm4
	movdqa	%xmm4, %xmm5
	punpckhwd	%xmm0, %xmm5
	punpcklwd	%xmm0, %xmm4
	movq	(%rcx,%r11), %xmm3
	punpcklbw	%xmm0, %xmm3
	movdqa	%xmm3, %xmm6
	punpckhwd	%xmm0, %xmm6
	paddd	%xmm5, %xmm6
	punpcklwd	%xmm0, %xmm3
	paddd	%xmm4, %xmm3
	movq	(%rdx,%r11), %xmm4
	punpcklbw	%xmm0, %xmm4
	movdqa	%xmm4, %xmm5
	punpckhwd	%xmm0, %xmm5
	punpcklwd	%xmm0, %xmm4
	movq	(%r9,%r11), %xmm7
	punpcklbw	%xmm0, %xmm7
	movdqa	%xmm7, %xmm8
	punpckhwd	%xmm0, %xmm8
	paddd	%xmm5, %xmm8
	punpcklwd	%xmm0, %xmm7
	paddd	%xmm4, %xmm7
	pshuflw	$232, %xmm6, %xmm4
	pshufhw	$232, %xmm4, %xmm4
	pshufd	$232, %xmm4, %xmm4
	pshuflw	$232, %xmm8, %xmm5
	pshufhw	$232, %xmm5, %xmm5
	pshufd	$232, %xmm5, %xmm5
	punpcklwd	%xmm4, %xmm5
	pmaddwd	%xmm1, %xmm5
	pshuflw	$232, %xmm3, %xmm3
	pshufhw	$232, %xmm3, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshuflw	$232, %xmm7, %xmm4
	pshufhw	$232, %xmm4, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpcklwd	%xmm3, %xmm4
	pmaddwd	%xmm1, %xmm4
	movq	(%r8,%r11), %xmm3
	punpcklbw	%xmm0, %xmm3
	movdqa	%xmm3, %xmm6
	punpcklwd	%xmm0, %xmm6
	punpckhwd	%xmm0, %xmm3
	pmaddwd	%xmm2, %xmm3
	paddd	%xmm5, %xmm3
	pmaddwd	%xmm2, %xmm6
	paddd	%xmm4, %xmm6
	psrld	$8, %xmm3
	psrld	$8, %xmm6
	packssdw	%xmm3, %xmm6
	movdqu	%xmm6, (%rax,%r11,2)
	addq	$8, %r11
	cmpq	%r11, %r10
	jne	.LBB0_5
	jmp	.LBB0_6
.LBB0_3:
	movzbl	(%rdi,%r10), %r11d
	movzbl	(%rcx,%r10), %ebx
	addl	%r11d, %ebx
	imull	$1785, %ebx, %r11d
	movzbl	(%rdx,%r10), %ebx
	movzbl	(%r9,%r10), %ebp
	addl	%ebx, %ebp
	imull	$8002, %ebp, %ebx
	addl	%r11d, %ebx
	movzbl	(%r8,%r10), %r11d
	imull	$13193, %r11d, %r11d
	addl	%ebx, %r11d
	shrl	$8, %r11d
	movw	%r11w, (%rax,%r10,2)
	incq	%r10
.LBB0_6:
	cmpq	%r10, %rsi
	jne	.LBB0_3
	popq	%rbx
	popq	%rbp
.LBB0_8:
	retq
.Lfunc_end0:
	.size	ouro_vmaf_down_any, .Lfunc_end0-ouro_vmaf_down_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
