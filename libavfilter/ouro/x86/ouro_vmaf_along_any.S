/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.long	1785
	.long	1785
	.long	1785
	.long	1785
.LCPI0_1:
	.long	8002
	.long	8002
	.long	8002
	.long	8002
.LCPI0_2:
	.short	13193
	.short	13193
	.short	13193
	.short	13193
	.short	13193
	.short	13193
	.short	13193
	.short	13193
	.text
	.globl	ouro_vmaf_along_any
	.p2align	4
	.type	ouro_vmaf_along_any,@function
ouro_vmaf_along_any:
	cmpq	$5, %rsi
	jb	.LBB0_8
	movzwl	(%rdi), %ecx
	addq	$-4, %rsi
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%eax, %eax
	jmp	.LBB0_7
.LBB0_3:
	movq	%rsi, %rax
	andq	$-8, %rax
	movd	%ecx, %xmm0
	pslldq	$14, %xmm0
	xorl	%ecx, %ecx
	pxor	%xmm1, %xmm1
	movdqa	.LCPI0_0(%rip), %xmm2
	movdqa	.LCPI0_1(%rip), %xmm3
	movdqa	.LCPI0_2(%rip), %xmm4
	.p2align	4
.LBB0_4:
	movdqa	%xmm0, %xmm7
	movdqu	2(%rdi,%rcx,2), %xmm0
	movdqu	4(%rdi,%rcx,2), %xmm5
	movdqu	6(%rdi,%rcx,2), %xmm6
	movdqu	8(%rdi,%rcx,2), %xmm8
	movdqa	%xmm8, %xmm9
	punpcklwd	%xmm1, %xmm9
	punpckhwd	%xmm1, %xmm8
	movdqa	%xmm0, %xmm10
	pslldq	$2, %xmm10
	psrldq	$14, %xmm7
	por	%xmm10, %xmm7
	punpcklwd	%xmm1, %xmm7
	paddd	%xmm9, %xmm7
	punpckhwd	%xmm1, %xmm10
	paddd	%xmm8, %xmm10
	pshufd	$245, %xmm7, %xmm8
	pmuludq	%xmm2, %xmm7
	pshufd	$232, %xmm7, %xmm7
	pmuludq	%xmm2, %xmm8
	pshufd	$232, %xmm8, %xmm8
	punpckldq	%xmm8, %xmm7
	pshufd	$245, %xmm10, %xmm9
	pmuludq	%xmm2, %xmm10
	pshufd	$232, %xmm10, %xmm8
	pmuludq	%xmm2, %xmm9
	pshufd	$232, %xmm9, %xmm9
	punpckldq	%xmm9, %xmm8
	movdqa	%xmm0, %xmm9
	punpcklwd	%xmm1, %xmm9
	movdqa	%xmm0, %xmm10
	punpckhwd	%xmm1, %xmm10
	movdqa	%xmm6, %xmm11
	punpcklwd	%xmm1, %xmm11
	paddd	%xmm9, %xmm11
	punpckhwd	%xmm1, %xmm6
	paddd	%xmm10, %xmm6
	pshufd	$245, %xmm11, %xmm9
	pmuludq	%xmm3, %xmm11
	pshufd	$232, %xmm11, %xmm10
	pmuludq	%xmm3, %xmm9
	pshufd	$232, %xmm9, %xmm9
	punpckldq	%xmm9, %xmm10
	pshufd	$245, %xmm6, %xmm9
	pmuludq	%xmm3, %xmm6
	pshufd	$232, %xmm6, %xmm6
	pmuludq	%xmm3, %xmm9
	pshufd	$232, %xmm9, %xmm9
	punpckldq	%xmm9, %xmm6
	movdqa	%xmm5, %xmm9
	pmulhuw	%xmm4, %xmm9
	pmullw	%xmm4, %xmm5
	movdqa	%xmm5, %xmm11
	punpckhwd	%xmm9, %xmm11
	paddd	%xmm6, %xmm11
	paddd	%xmm8, %xmm11
	punpcklwd	%xmm9, %xmm5
	paddd	%xmm10, %xmm5
	paddd	%xmm7, %xmm5
	pslld	$1, %xmm11
	psrad	$16, %xmm11
	pslld	$1, %xmm5
	psrad	$16, %xmm5
	packssdw	%xmm11, %xmm5
	movdqu	%xmm5, (%rdx,%rcx,2)
	addq	$8, %rcx
	cmpq	%rcx, %rax
	jne	.LBB0_4
	cmpq	%rax, %rsi
	je	.LBB0_8
	pextrw	$7, %xmm0, %ecx
	.p2align	4
.LBB0_7:
	movzwl	%cx, %ecx
	movzwl	8(%rdi,%rax,2), %r8d
	addl	%ecx, %r8d
	imull	$1785, %r8d, %r8d
	movzwl	2(%rdi,%rax,2), %ecx
	movzwl	6(%rdi,%rax,2), %r9d
	addl	%ecx, %r9d
	imull	$8002, %r9d, %r9d
	addl	%r8d, %r9d
	movzwl	4(%rdi,%rax,2), %r8d
	imull	$13193, %r8d, %r8d
	addl	%r9d, %r8d
	shrl	$15, %r8d
	movw	%r8w, (%rdx,%rax,2)
	incq	%rax
	cmpq	%rax, %rsi
	jne	.LBB0_7
.LBB0_8:
	retq
.Lfunc_end0:
	.size	ouro_vmaf_along_any, .Lfunc_end0-ouro_vmaf_along_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
