/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.long	1
	.long	1
	.long	1
	.long	1
.LCPI0_1:
	.short	255
	.short	0
	.short	255
	.short	0
	.short	255
	.short	0
	.short	255
	.short	0
.LCPI0_2:
	.short	4095
	.short	4095
	.short	4095
	.short	4095
	.short	4095
	.short	4095
	.short	4095
	.short	4095
.LCPI0_3:
	.byte	31
	.byte	31
	.byte	31
	.byte	31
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
.LCPI0_4:
	.byte	16
	.byte	16
	.byte	16
	.byte	16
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
.LCPI0_5:
	.byte	255
	.byte	0
	.byte	255
	.byte	0
	.byte	255
	.byte	0
	.byte	255
	.byte	0
	.byte	255
	.byte	0
	.byte	255
	.byte	0
	.byte	255
	.byte	0
	.byte	255
	.byte	0
.LCPI0_6:
	.long	31
	.long	31
	.long	31
	.long	31
	.text
	.globl	ouro_hqmix1_any
	.p2align	4
	.type	ouro_hqmix1_any,@function
ouro_hqmix1_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rsi, -32(%rsp)
	cmpq	$32, %rsi
	jae	.LBB0_1
.LBB0_7:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.LBB0_1:
	movq	120(%rsp), %rax
	movq	104(%rsp), %rbp
	movq	88(%rsp), %r9
	movq	56(%rsp), %r13
	shrq	$5, -32(%rsp)
	xorl	%ecx, %ecx
	movdqa	.LCPI0_1(%rip), %xmm6
	pxor	%xmm13, %xmm13
	movdqa	.LCPI0_3(%rip), %xmm15
	movq	%rdi, %r14
	movq	%rdx, %r15
	movq	%r8, %r12
	jmp	.LBB0_2
	.p2align	4
.LBB0_3:
	movq	104(%rsp), %rsi
	leaq	(%rsi,%rbx), %r10
	addq	%rdi, %rbx
	movups	112(%rbx), %xmm0
	movups	%xmm0, 112(%r10)
	movups	96(%rbx), %xmm0
	movups	%xmm0, 96(%r10)
	movups	80(%rbx), %xmm0
	movups	%xmm0, 80(%r10)
	movups	64(%rbx), %xmm0
	movups	%xmm0, 64(%r10)
	movdqu	(%rbx), %xmm0
	movdqu	16(%rbx), %xmm1
	movdqu	32(%rbx), %xmm2
	movdqu	48(%rbx), %xmm3
	movdqu	%xmm3, 48(%r10)
	movdqu	%xmm2, 32(%r10)
	movdqu	%xmm1, 16(%r10)
	movdqu	%xmm0, (%r10)
.LBB0_6:
	incq	%rcx
	subq	$-128, %rbp
	subq	$-128, %r13
	subq	$-128, %r12
	subq	$-128, %r15
	subq	$-128, %r14
	cmpq	-32(%rsp), %rcx
	pxor	%xmm13, %xmm13
	je	.LBB0_7
.LBB0_2:
	movq	%rcx, %rbx
	shlq	$7, %rbx
	movdqu	(%rdi,%rbx), %xmm7
	movdqu	16(%rdi,%rbx), %xmm8
	movdqu	32(%rdi,%rbx), %xmm3
	movdqu	48(%rdi,%rbx), %xmm0
	movdqu	(%rdx,%rbx), %xmm2
	movdqu	16(%rdx,%rbx), %xmm9
	movdqu	32(%rdx,%rbx), %xmm5
	movdqu	48(%rdx,%rbx), %xmm1
	pcmpeqd	%xmm7, %xmm2
	pcmpeqd	%xmm8, %xmm9
	movdqu	(%r8,%rbx), %xmm11
	pcmpeqd	%xmm7, %xmm11
	pand	%xmm2, %xmm11
	movdqu	16(%r8,%rbx), %xmm12
	pcmpeqd	%xmm8, %xmm12
	pand	%xmm9, %xmm12
	movq	56(%rsp), %rsi
	movdqu	(%rsi,%rbx), %xmm2
	pcmpeqd	%xmm7, %xmm2
	movdqu	32(%r8,%rbx), %xmm10
	pand	%xmm11, %xmm2
	movdqu	16(%rsi,%rbx), %xmm7
	pcmpeqd	%xmm8, %xmm7
	movdqu	48(%r8,%rbx), %xmm11
	pand	%xmm12, %xmm7
	movdqu	32(%rsi,%rbx), %xmm8
	pcmpeqd	%xmm3, %xmm5
	pcmpeqd	%xmm3, %xmm10
	pand	%xmm5, %xmm10
	movdqu	48(%rsi,%rbx), %xmm9
	movdqa	.LCPI0_0(%rip), %xmm4
	pandn	%xmm4, %xmm2
	pandn	%xmm4, %xmm7
	pcmpeqd	%xmm0, %xmm1
	pcmpeqd	%xmm0, %xmm11
	pand	%xmm1, %xmm11
	pcmpeqd	%xmm3, %xmm8
	pand	%xmm10, %xmm8
	pcmpeqd	%xmm0, %xmm9
	pand	%xmm11, %xmm9
	pandn	%xmm4, %xmm8
	paddb	%xmm2, %xmm8
	pandn	%xmm4, %xmm9
	paddb	%xmm7, %xmm9
	movdqu	64(%rdi,%rbx), %xmm2
	movdqu	80(%rdi,%rbx), %xmm3
	movdqu	64(%rdx,%rbx), %xmm0
	movdqu	80(%rdx,%rbx), %xmm1
	pcmpeqd	%xmm2, %xmm0
	pcmpeqd	%xmm3, %xmm1
	movdqu	64(%r8,%rbx), %xmm5
	movdqu	80(%r8,%rbx), %xmm7
	pcmpeqd	%xmm2, %xmm5
	pand	%xmm0, %xmm5
	pcmpeqd	%xmm3, %xmm7
	pand	%xmm1, %xmm7
	movdqu	64(%rsi,%rbx), %xmm1
	movdqu	80(%rsi,%rbx), %xmm0
	pcmpeqd	%xmm2, %xmm1
	pand	%xmm5, %xmm1
	pcmpeqd	%xmm3, %xmm0
	pand	%xmm7, %xmm0
	movdqu	96(%rdi,%rbx), %xmm2
	movdqu	112(%rdi,%rbx), %xmm3
	movdqu	96(%rdx,%rbx), %xmm5
	movdqu	112(%rdx,%rbx), %xmm7
	pcmpeqd	%xmm2, %xmm5
	pcmpeqd	%xmm3, %xmm7
	movdqu	96(%r8,%rbx), %xmm10
	pcmpeqd	%xmm2, %xmm10
	pand	%xmm5, %xmm10
	movdqu	112(%r8,%rbx), %xmm5
	pcmpeqd	%xmm3, %xmm5
	pand	%xmm7, %xmm5
	movdqu	96(%rsi,%rbx), %xmm7
	pcmpeqd	%xmm2, %xmm7
	pand	%xmm10, %xmm7
	movdqu	112(%rsi,%rbx), %xmm2
	pcmpeqd	%xmm3, %xmm2
	pand	%xmm5, %xmm2
	pandn	%xmm4, %xmm1
	pandn	%xmm4, %xmm7
	paddb	%xmm1, %xmm7
	paddb	%xmm8, %xmm7
	pandn	%xmm4, %xmm0
	pandn	%xmm4, %xmm2
	paddb	%xmm0, %xmm2
	paddb	%xmm9, %xmm2
	paddb	%xmm7, %xmm2
	pand	%xmm6, %xmm2
	packuswb	%xmm2, %xmm2
	packuswb	%xmm2, %xmm2
	punpckldq	%xmm13, %xmm2
	psadbw	%xmm13, %xmm2
	movd	%xmm2, %r10d
	testb	%r10b, %r10b
	je	.LBB0_3
	movq	%rcx, %rbx
	shlq	$5, %rbx
	movq	72(%rsp), %r11
	movdqu	(%r11,%rbx,2), %xmm0
	movdqa	.LCPI0_2(%rip), %xmm1
	pand	%xmm1, %xmm0
	pextrw	$0, %xmm0, %r10d
	movl	(%r9,%r10,4), %r10d
	movl	%r10d, (%rax)
	pextrw	$1, %xmm0, %r10d
	movl	(%r9,%r10,4), %r10d
	movl	%r10d, 4(%rax)
	pextrw	$2, %xmm0, %r10d
	movl	(%r9,%r10,4), %r10d
	movl	%r10d, 8(%rax)
	pextrw	$3, %xmm0, %r10d
	movl	(%r9,%r10,4), %r10d
	movl	%r10d, 12(%rax)
	pextrw	$4, %xmm0, %r10d
	movl	(%r9,%r10,4), %r10d
	movl	%r10d, 16(%rax)
	pextrw	$5, %xmm0, %r10d
	movl	(%r9,%r10,4), %r10d
	movl	%r10d, 20(%rax)
	pextrw	$6, %xmm0, %r10d
	movl	(%r9,%r10,4), %r10d
	movl	%r10d, 24(%rax)
	pextrw	$7, %xmm0, %r10d
	movl	(%r9,%r10,4), %r10d
	movdqu	16(%r11,%rbx,2), %xmm0
	pand	%xmm1, %xmm0
	pextrw	$0, %xmm0, %esi
	movl	%r10d, 28(%rax)
	movl	(%r9,%rsi,4), %esi
	pextrw	$1, %xmm0, %r10d
	movl	%esi, 32(%rax)
	movl	(%r9,%r10,4), %esi
	pextrw	$2, %xmm0, %r10d
	movl	%esi, 36(%rax)
	movl	(%r9,%r10,4), %esi
	pextrw	$3, %xmm0, %r10d
	movl	%esi, 40(%rax)
	movl	(%r9,%r10,4), %esi
	pextrw	$4, %xmm0, %r10d
	movl	%esi, 44(%rax)
	movl	(%r9,%r10,4), %esi
	pextrw	$5, %xmm0, %r10d
	movl	%esi, 48(%rax)
	movl	(%r9,%r10,4), %esi
	pextrw	$6, %xmm0, %r10d
	movl	%esi, 52(%rax)
	movl	(%r9,%r10,4), %esi
	pextrw	$7, %xmm0, %r10d
	movl	%esi, 56(%rax)
	movl	(%r9,%r10,4), %esi
	movl	%esi, 60(%rax)
	movdqu	32(%r11,%rbx,2), %xmm0
	pand	%xmm1, %xmm0
	pextrw	$0, %xmm0, %esi
	movl	(%r9,%rsi,4), %esi
	movl	%esi, 64(%rax)
	pextrw	$1, %xmm0, %esi
	movl	(%r9,%rsi,4), %esi
	movl	%esi, 68(%rax)
	pextrw	$2, %xmm0, %esi
	movl	(%r9,%rsi,4), %esi
	movl	%esi, 72(%rax)
	pextrw	$3, %xmm0, %esi
	movl	(%r9,%rsi,4), %esi
	movl	%esi, 76(%rax)
	pextrw	$4, %xmm0, %esi
	movl	(%r9,%rsi,4), %esi
	movl	%esi, 80(%rax)
	pextrw	$5, %xmm0, %esi
	movl	(%r9,%rsi,4), %esi
	movl	%esi, 84(%rax)
	pextrw	$6, %xmm0, %esi
	movl	(%r9,%rsi,4), %esi
	movl	%esi, 88(%rax)
	pextrw	$7, %xmm0, %esi
	movl	(%r9,%rsi,4), %esi
	movdqu	48(%r11,%rbx,2), %xmm0
	pand	%xmm1, %xmm0
	pextrw	$0, %xmm0, %r10d
	movl	%esi, 92(%rax)
	movl	(%r9,%r10,4), %esi
	pextrw	$1, %xmm0, %r10d
	movl	%esi, 96(%rax)
	movl	(%r9,%r10,4), %esi
	pextrw	$2, %xmm0, %r10d
	movl	%esi, 100(%rax)
	movl	(%r9,%r10,4), %esi
	pextrw	$3, %xmm0, %r10d
	movl	%esi, 104(%rax)
	movl	(%r9,%r10,4), %esi
	pextrw	$4, %xmm0, %r10d
	movl	%esi, 108(%rax)
	movl	(%r9,%r10,4), %esi
	pextrw	$5, %xmm0, %r10d
	movl	%esi, 112(%rax)
	movl	(%r9,%r10,4), %esi
	pextrw	$6, %xmm0, %r10d
	movl	%esi, 116(%rax)
	movl	(%r9,%r10,4), %esi
	pextrw	$7, %xmm0, %r10d
	movl	%esi, 120(%rax)
	movl	(%r9,%r10,4), %esi
	movl	%esi, 124(%rax)
	xorl	%ebx, %ebx
	movdqa	.LCPI0_5(%rip), %xmm2
	.p2align	4
.LBB0_5:
	movdqu	(%rax,%rbx), %xmm11
	pshuflw	$232, %xmm11, %xmm0
	pshufhw	$232, %xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm8
	movdqu	(%r14,%rbx), %xmm14
	movdqu	(%r15,%rbx), %xmm13
	movdqu	(%r12,%rbx), %xmm10
	movdqu	(%r13,%rbx), %xmm9
	movdqa	%xmm11, %xmm0
	pand	%xmm6, %xmm0
	packuswb	%xmm0, %xmm0
	packuswb	%xmm0, %xmm0
	pand	%xmm15, %xmm0
	movdqa	%xmm11, %xmm12
	psrld	$5, %xmm12
	movdqa	%xmm12, %xmm1
	pand	%xmm6, %xmm1
	packuswb	%xmm1, %xmm1
	packuswb	%xmm1, %xmm1
	pand	%xmm15, %xmm1
	paddb	%xmm0, %xmm1
	psrlw	$10, %xmm8
	packuswb	%xmm8, %xmm8
	pand	%xmm15, %xmm8
	paddb	%xmm8, %xmm1
	movdqa	.LCPI0_4(%rip), %xmm0
	psubb	%xmm1, %xmm0
	punpcklbw	%xmm0, %xmm0
	punpcklwd	%xmm0, %xmm3
	psrad	$24, %xmm3
	movdqa	%xmm14, %xmm0
	pand	%xmm2, %xmm0
	pshufd	$245, %xmm0, %xmm1
	pmuludq	%xmm3, %xmm0
	pshufd	$232, %xmm0, %xmm2
	pshufd	$245, %xmm3, %xmm0
	movdqa	%xmm0, -24(%rsp)
	pmuludq	%xmm0, %xmm1
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm2
	movdqa	.LCPI0_6(%rip), %xmm0
	pand	%xmm0, %xmm11
	movdqa	%xmm13, %xmm1
	pand	.LCPI0_5(%rip), %xmm1
	pshufd	$245, %xmm1, %xmm7
	pmuludq	%xmm11, %xmm1
	pshufd	$232, %xmm1, %xmm1
	pshufd	$245, %xmm11, %xmm5
	pmuludq	%xmm5, %xmm7
	pshufd	$232, %xmm7, %xmm7
	punpckldq	%xmm7, %xmm1
	pand	%xmm0, %xmm12
	movdqa	%xmm10, %xmm7
	pand	.LCPI0_5(%rip), %xmm7
	pshufd	$245, %xmm7, %xmm15
	pmuludq	%xmm12, %xmm7
	pshufd	$232, %xmm7, %xmm4
	pshufd	$245, %xmm12, %xmm7
	pmuludq	%xmm7, %xmm15
	pshufd	$232, %xmm15, %xmm15
	punpckldq	%xmm15, %xmm4
	paddd	%xmm1, %xmm4
	pxor	%xmm0, %xmm0
	punpcklbw	%xmm0, %xmm8
	punpcklwd	%xmm0, %xmm8
	movdqa	%xmm9, %xmm1
	pand	.LCPI0_5(%rip), %xmm1
	movdqa	%xmm6, %xmm0
	pshufd	$245, %xmm1, %xmm6
	pmuludq	%xmm8, %xmm1
	pshufd	$232, %xmm1, %xmm15
	pshufd	$245, %xmm8, %xmm1
	pmuludq	%xmm1, %xmm6
	pshufd	$232, %xmm6, %xmm6
	punpckldq	%xmm6, %xmm15
	movdqa	%xmm0, %xmm6
	paddd	%xmm4, %xmm15
	paddd	%xmm2, %xmm15
	psrlw	$8, %xmm14
	pmuludq	%xmm14, %xmm3
	pshufd	$245, %xmm14, %xmm2
	pmuludq	-24(%rsp), %xmm2
	pshufd	$232, %xmm3, %xmm0
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm0
	psrlw	$8, %xmm13
	pmuludq	%xmm13, %xmm11
	pshufd	$245, %xmm13, %xmm2
	pmuludq	%xmm5, %xmm2
	pshufd	$232, %xmm11, %xmm3
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm3
	psrlw	$8, %xmm10
	pmuludq	%xmm10, %xmm12
	pshufd	$245, %xmm10, %xmm2
	pmuludq	%xmm7, %xmm2
	pshufd	$232, %xmm12, %xmm4
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm4
	paddd	%xmm3, %xmm4
	psrlw	$8, %xmm9
	pmuludq	%xmm9, %xmm8
	pshufd	$245, %xmm9, %xmm2
	pmuludq	%xmm1, %xmm2
	pshufd	$232, %xmm8, %xmm1
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm1
	movdqa	.LCPI0_5(%rip), %xmm2
	paddd	%xmm4, %xmm1
	paddd	%xmm0, %xmm1
	pslld	$4, %xmm1
	movdqa	%xmm2, %xmm0
	pandn	%xmm1, %xmm0
	psrld	$4, %xmm15
	pand	%xmm2, %xmm15
	por	%xmm0, %xmm15
	movdqu	%xmm15, (%rbp,%rbx)
	movdqa	.LCPI0_3(%rip), %xmm15
	addq	$16, %rbx
	cmpq	$128, %rbx
	jne	.LBB0_5
	jmp	.LBB0_6
.Lfunc_end0:
	.size	ouro_hqmix1_any, .Lfunc_end0-ouro_hqmix1_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
