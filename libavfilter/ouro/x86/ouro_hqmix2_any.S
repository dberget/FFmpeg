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
.LCPI0_7:
	.long	268435456
	.long	268435456
	.long	268435456
	.long	268435456
	.text
	.globl	ouro_hqmix2_any
	.p2align	4
	.type	ouro_hqmix2_any,@function
ouro_hqmix2_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$88, %rsp
	movq	%r8, -128(%rsp)
	movq	%rsi, -120(%rsp)
	cmpq	$32, %rsi
	jae	.LBB0_1
.LBB0_7:
	addq	$88, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.LBB0_1:
	movq	224(%rsp), %rax
	movq	208(%rsp), %rcx
	movq	192(%rsp), %r9
	movq	176(%rsp), %r10
	movq	144(%rsp), %rbp
	shrq	$5, -120(%rsp)
	xorl	%r14d, %r14d
	movdqa	.LCPI0_1(%rip), %xmm10
	movdqa	.LCPI0_3(%rip), %xmm11
	movdqa	.LCPI0_4(%rip), %xmm12
	movdqa	.LCPI0_5(%rip), %xmm14
	movdqa	.LCPI0_6(%rip), %xmm15
	movq	%rdi, %r15
	movq	%rdx, %r12
	movq	-128(%rsp), %r13
	jmp	.LBB0_2
	.p2align	4
.LBB0_3:
	movq	208(%rsp), %rsi
	addq	%r11, %rsi
	leaq	(%rdi,%r11), %rbx
	addq	192(%rsp), %r11
	movups	112(%rbx), %xmm0
	movups	%xmm0, 112(%r11)
	movups	96(%rbx), %xmm0
	movups	%xmm0, 96(%r11)
	movups	80(%rbx), %xmm0
	movups	%xmm0, 80(%r11)
	movups	64(%rbx), %xmm0
	movups	%xmm0, 64(%r11)
	movups	(%rbx), %xmm0
	movups	16(%rbx), %xmm1
	movups	32(%rbx), %xmm2
	movups	48(%rbx), %xmm3
	movups	%xmm3, 48(%r11)
	movups	%xmm2, 32(%r11)
	movups	%xmm1, 16(%r11)
	movups	%xmm0, (%r11)
	movups	112(%rbx), %xmm0
	movups	%xmm0, 112(%rsi)
	movups	96(%rbx), %xmm0
	movups	%xmm0, 96(%rsi)
	movups	80(%rbx), %xmm0
	movups	%xmm0, 80(%rsi)
	movups	64(%rbx), %xmm0
	movups	%xmm0, 64(%rsi)
	movdqu	(%rbx), %xmm0
	movdqu	16(%rbx), %xmm1
	movdqu	32(%rbx), %xmm2
	movdqu	48(%rbx), %xmm3
	movdqu	%xmm3, 48(%rsi)
	movdqu	%xmm2, 32(%rsi)
	movdqu	%xmm1, 16(%rsi)
	movdqu	%xmm0, (%rsi)
.LBB0_6:
	incq	%r14
	subq	$-128, %rcx
	subq	$-128, %r9
	subq	$-128, %rbp
	subq	$-128, %r13
	subq	$-128, %r12
	subq	$-128, %r15
	cmpq	-120(%rsp), %r14
	je	.LBB0_7
.LBB0_2:
	movq	%r14, %r11
	shlq	$7, %r11
	movdqu	(%rdi,%r11), %xmm6
	movdqu	16(%rdi,%r11), %xmm0
	movdqu	32(%rdi,%r11), %xmm3
	movdqu	48(%rdi,%r11), %xmm2
	movdqu	(%rdx,%r11), %xmm5
	movdqu	16(%rdx,%r11), %xmm7
	movdqu	32(%rdx,%r11), %xmm1
	movdqu	48(%rdx,%r11), %xmm4
	pcmpeqd	%xmm6, %xmm5
	pcmpeqd	%xmm0, %xmm7
	movq	-128(%rsp), %rsi
	movdqu	(%rsi,%r11), %xmm8
	pcmpeqd	%xmm6, %xmm8
	pand	%xmm5, %xmm8
	movdqu	16(%rsi,%r11), %xmm9
	pcmpeqd	%xmm0, %xmm9
	pand	%xmm7, %xmm9
	movq	144(%rsp), %r8
	movdqu	(%r8,%r11), %xmm5
	pcmpeqd	%xmm6, %xmm5
	movdqu	32(%rsi,%r11), %xmm7
	pand	%xmm8, %xmm5
	movdqu	16(%r8,%r11), %xmm6
	pcmpeqd	%xmm0, %xmm6
	movdqu	48(%rsi,%r11), %xmm8
	pand	%xmm9, %xmm6
	movdqu	32(%r8,%r11), %xmm0
	pcmpeqd	%xmm3, %xmm1
	pcmpeqd	%xmm3, %xmm7
	pand	%xmm1, %xmm7
	movdqu	48(%r8,%r11), %xmm1
	movdqa	.LCPI0_0(%rip), %xmm9
	pandn	%xmm9, %xmm5
	pandn	%xmm9, %xmm6
	pcmpeqd	%xmm2, %xmm4
	pcmpeqd	%xmm2, %xmm8
	pand	%xmm4, %xmm8
	pcmpeqd	%xmm3, %xmm0
	pand	%xmm7, %xmm0
	pcmpeqd	%xmm2, %xmm1
	pand	%xmm8, %xmm1
	pandn	%xmm9, %xmm0
	paddb	%xmm5, %xmm0
	pandn	%xmm9, %xmm1
	paddb	%xmm6, %xmm1
	movdqu	64(%rdi,%r11), %xmm4
	movdqu	80(%rdi,%r11), %xmm5
	movdqu	64(%rdx,%r11), %xmm2
	movdqu	80(%rdx,%r11), %xmm3
	pcmpeqd	%xmm4, %xmm2
	pcmpeqd	%xmm5, %xmm3
	movdqu	64(%rsi,%r11), %xmm6
	movdqu	80(%rsi,%r11), %xmm7
	pcmpeqd	%xmm4, %xmm6
	pand	%xmm2, %xmm6
	pcmpeqd	%xmm5, %xmm7
	pand	%xmm3, %xmm7
	movdqu	64(%r8,%r11), %xmm3
	movdqu	80(%r8,%r11), %xmm2
	pcmpeqd	%xmm4, %xmm3
	pand	%xmm6, %xmm3
	pcmpeqd	%xmm5, %xmm2
	pand	%xmm7, %xmm2
	movdqu	96(%rdi,%r11), %xmm4
	movdqu	112(%rdi,%r11), %xmm5
	movdqu	96(%rdx,%r11), %xmm6
	movdqu	112(%rdx,%r11), %xmm7
	pcmpeqd	%xmm4, %xmm6
	pcmpeqd	%xmm5, %xmm7
	movdqu	96(%rsi,%r11), %xmm8
	pcmpeqd	%xmm4, %xmm8
	pand	%xmm6, %xmm8
	movdqu	112(%rsi,%r11), %xmm6
	pcmpeqd	%xmm5, %xmm6
	pand	%xmm7, %xmm6
	movdqu	96(%r8,%r11), %xmm7
	pcmpeqd	%xmm4, %xmm7
	pand	%xmm8, %xmm7
	movdqu	112(%r8,%r11), %xmm4
	pcmpeqd	%xmm5, %xmm4
	pand	%xmm6, %xmm4
	pandn	%xmm9, %xmm3
	pandn	%xmm9, %xmm7
	paddb	%xmm3, %xmm7
	paddb	%xmm0, %xmm7
	pandn	%xmm9, %xmm2
	pandn	%xmm9, %xmm4
	paddb	%xmm2, %xmm4
	paddb	%xmm1, %xmm4
	paddb	%xmm7, %xmm4
	pand	%xmm10, %xmm4
	packuswb	%xmm4, %xmm4
	packuswb	%xmm4, %xmm4
	pxor	%xmm0, %xmm0
	punpckldq	%xmm0, %xmm4
	psadbw	%xmm0, %xmm4
	movd	%xmm4, %esi
	testb	%sil, %sil
	je	.LBB0_3
	movq	%r14, %r11
	shlq	$5, %r11
	movq	160(%rsp), %r8
	movdqu	(%r8,%r11,2), %xmm0
	movdqa	.LCPI0_2(%rip), %xmm1
	pand	%xmm1, %xmm0
	pextrw	$0, %xmm0, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, (%rax)
	pextrw	$1, %xmm0, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 4(%rax)
	pextrw	$2, %xmm0, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 8(%rax)
	pextrw	$3, %xmm0, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 12(%rax)
	pextrw	$4, %xmm0, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 16(%rax)
	pextrw	$5, %xmm0, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 20(%rax)
	pextrw	$6, %xmm0, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 24(%rax)
	pextrw	$7, %xmm0, %esi
	movl	(%r10,%rsi,4), %esi
	movdqu	16(%r8,%r11,2), %xmm0
	pand	%xmm1, %xmm0
	pextrw	$0, %xmm0, %ebx
	movl	%esi, 28(%rax)
	movl	(%r10,%rbx,4), %esi
	pextrw	$1, %xmm0, %ebx
	movl	%esi, 32(%rax)
	movl	(%r10,%rbx,4), %esi
	pextrw	$2, %xmm0, %ebx
	movl	%esi, 36(%rax)
	movl	(%r10,%rbx,4), %esi
	pextrw	$3, %xmm0, %ebx
	movl	%esi, 40(%rax)
	movl	(%r10,%rbx,4), %esi
	pextrw	$4, %xmm0, %ebx
	movl	%esi, 44(%rax)
	movl	(%r10,%rbx,4), %esi
	pextrw	$5, %xmm0, %ebx
	movl	%esi, 48(%rax)
	movl	(%r10,%rbx,4), %esi
	pextrw	$6, %xmm0, %ebx
	movl	%esi, 52(%rax)
	movl	(%r10,%rbx,4), %esi
	pextrw	$7, %xmm0, %ebx
	movl	%esi, 56(%rax)
	movl	(%r10,%rbx,4), %esi
	movl	%esi, 60(%rax)
	movdqu	32(%r8,%r11,2), %xmm0
	pand	%xmm1, %xmm0
	pextrw	$0, %xmm0, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 64(%rax)
	pextrw	$1, %xmm0, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 68(%rax)
	pextrw	$2, %xmm0, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 72(%rax)
	pextrw	$3, %xmm0, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 76(%rax)
	pextrw	$4, %xmm0, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 80(%rax)
	pextrw	$5, %xmm0, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 84(%rax)
	pextrw	$6, %xmm0, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 88(%rax)
	pextrw	$7, %xmm0, %esi
	movl	(%r10,%rsi,4), %esi
	movdqu	48(%r8,%r11,2), %xmm0
	pand	%xmm1, %xmm0
	pextrw	$0, %xmm0, %r11d
	movl	%esi, 92(%rax)
	movl	(%r10,%r11,4), %esi
	pextrw	$1, %xmm0, %r11d
	movl	%esi, 96(%rax)
	movl	(%r10,%r11,4), %esi
	pextrw	$2, %xmm0, %r11d
	movl	%esi, 100(%rax)
	movl	(%r10,%r11,4), %esi
	pextrw	$3, %xmm0, %r11d
	movl	%esi, 104(%rax)
	movl	(%r10,%r11,4), %esi
	pextrw	$4, %xmm0, %r11d
	movl	%esi, 108(%rax)
	movl	(%r10,%r11,4), %esi
	pextrw	$5, %xmm0, %r11d
	movl	%esi, 112(%rax)
	movl	(%r10,%r11,4), %esi
	pextrw	$6, %xmm0, %r11d
	movl	%esi, 116(%rax)
	movl	(%r10,%r11,4), %esi
	pextrw	$7, %xmm0, %r11d
	movl	%esi, 120(%rax)
	movl	(%r10,%r11,4), %esi
	movl	%esi, 124(%rax)
	xorl	%r11d, %r11d
	.p2align	4
.LBB0_5:
	movdqu	(%rax,%r11), %xmm1
	movdqu	(%r15,%r11), %xmm7
	movdqa	%xmm7, -80(%rsp)
	movdqu	(%r12,%r11), %xmm4
	movdqa	%xmm4, -96(%rsp)
	movdqa	%xmm1, %xmm2
	pand	%xmm10, %xmm2
	packuswb	%xmm2, %xmm2
	packuswb	%xmm2, %xmm2
	pand	%xmm11, %xmm2
	pshuflw	$232, %xmm1, %xmm0
	pshufhw	$232, %xmm0, %xmm0
	pshufd	$232, %xmm0, %xmm6
	movdqa	%xmm1, %xmm8
	movdqa	%xmm1, -48(%rsp)
	psrld	$5, %xmm8
	movdqa	%xmm8, %xmm3
	pand	%xmm10, %xmm3
	packuswb	%xmm3, %xmm3
	packuswb	%xmm3, %xmm3
	pand	%xmm11, %xmm3
	paddb	%xmm2, %xmm3
	psrlw	$10, %xmm6
	packuswb	%xmm6, %xmm6
	pand	%xmm11, %xmm6
	paddb	%xmm6, %xmm3
	movdqa	%xmm12, %xmm2
	psubb	%xmm3, %xmm2
	punpcklbw	%xmm2, %xmm2
	punpcklwd	%xmm2, %xmm5
	psrad	$24, %xmm5
	movdqa	%xmm7, %xmm0
	pand	%xmm14, %xmm0
	movdqa	%xmm0, 48(%rsp)
	movdqa	%xmm0, %xmm2
	pmuludq	%xmm5, %xmm2
	pshufd	$232, %xmm2, %xmm10
	pshufd	$245, %xmm5, %xmm11
	pshufd	$245, %xmm0, %xmm2
	movdqa	%xmm2, 64(%rsp)
	pmuludq	%xmm11, %xmm2
	pshufd	$232, %xmm2, %xmm2
	punpckldq	%xmm2, %xmm10
	movdqa	%xmm1, %xmm3
	pand	%xmm15, %xmm3
	movdqa	%xmm4, %xmm15
	pand	%xmm14, %xmm15
	movdqa	%xmm15, %xmm2
	pmuludq	%xmm3, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm3, %xmm9
	pshufd	$245, %xmm15, %xmm4
	movdqa	%xmm4, 32(%rsp)
	pmuludq	%xmm9, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm2
	movdqu	(%r13,%r11), %xmm12
	movdqa	%xmm12, -64(%rsp)
	pand	.LCPI0_6(%rip), %xmm8
	pand	%xmm14, %xmm12
	movdqa	%xmm12, %xmm4
	pmuludq	%xmm8, %xmm4
	pshufd	$232, %xmm4, %xmm1
	pshufd	$245, %xmm12, %xmm4
	movdqa	%xmm4, 16(%rsp)
	pshufd	$245, %xmm8, %xmm7
	pmuludq	%xmm7, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm1
	paddd	%xmm2, %xmm1
	pxor	%xmm2, %xmm2
	punpcklbw	%xmm2, %xmm6
	punpcklwd	%xmm2, %xmm6
	movdqu	(%rbp,%r11), %xmm13
	movdqa	%xmm13, -112(%rsp)
	pand	%xmm14, %xmm13
	movdqa	%xmm13, %xmm2
	pmuludq	%xmm6, %xmm2
	pshufd	$232, %xmm2, %xmm2
	pshufd	$245, %xmm6, %xmm4
	pshufd	$245, %xmm13, %xmm14
	movdqa	%xmm14, (%rsp)
	pmuludq	%xmm4, %xmm14
	pshufd	$232, %xmm14, %xmm14
	punpckldq	%xmm14, %xmm2
	paddd	%xmm1, %xmm2
	paddd	%xmm10, %xmm2
	movdqa	-80(%rsp), %xmm0
	psrlw	$8, %xmm0
	movdqa	%xmm0, -80(%rsp)
	pmuludq	%xmm0, %xmm5
	pshufd	$232, %xmm5, %xmm10
	pshufd	$245, %xmm0, %xmm1
	movdqa	%xmm1, -16(%rsp)
	pmuludq	%xmm1, %xmm11
	pshufd	$232, %xmm11, %xmm0
	punpckldq	%xmm0, %xmm10
	movdqa	-96(%rsp), %xmm0
	psrlw	$8, %xmm0
	movdqa	%xmm0, -96(%rsp)
	pmuludq	%xmm0, %xmm3
	pshufd	$232, %xmm3, %xmm3
	pshufd	$245, %xmm0, %xmm1
	movdqa	%xmm1, -32(%rsp)
	pmuludq	%xmm1, %xmm9
	pshufd	$232, %xmm9, %xmm0
	punpckldq	%xmm0, %xmm3
	movdqa	-64(%rsp), %xmm9
	psrlw	$8, %xmm9
	pmuludq	%xmm9, %xmm8
	pshufd	$232, %xmm8, %xmm5
	pshufd	$245, %xmm9, %xmm0
	movdqa	%xmm9, %xmm8
	pmuludq	%xmm0, %xmm7
	pshufd	$232, %xmm7, %xmm7
	punpckldq	%xmm7, %xmm5
	paddd	%xmm3, %xmm5
	movdqa	-112(%rsp), %xmm1
	psrlw	$8, %xmm1
	movdqa	%xmm1, -112(%rsp)
	pmuludq	%xmm1, %xmm6
	pshufd	$232, %xmm6, %xmm3
	pshufd	$245, %xmm1, %xmm1
	pmuludq	%xmm1, %xmm4
	pshufd	$232, %xmm4, %xmm4
	punpckldq	%xmm4, %xmm3
	paddd	%xmm5, %xmm3
	paddd	%xmm10, %xmm3
	pslld	$4, %xmm3
	movdqa	.LCPI0_5(%rip), %xmm4
	pandn	%xmm3, %xmm4
	psrld	$4, %xmm2
	pand	.LCPI0_5(%rip), %xmm2
	por	%xmm4, %xmm2
	movdqu	%xmm2, (%r9,%r11)
	movdqa	-48(%rsp), %xmm4
	movdqa	%xmm4, %xmm2
	psrld	$15, %xmm2
	pand	.LCPI0_6(%rip), %xmm2
	movdqa	%xmm4, %xmm9
	psrld	$20, %xmm9
	pand	.LCPI0_6(%rip), %xmm9
	psrld	$25, %xmm4
	pand	.LCPI0_6(%rip), %xmm4
	movdqa	%xmm2, %xmm3
	paddd	%xmm9, %xmm3
	paddd	%xmm4, %xmm3
	movdqa	%xmm4, %xmm6
	pslld	$24, %xmm3
	movdqa	.LCPI0_7(%rip), %xmm4
	psubd	%xmm3, %xmm4
	psrad	$24, %xmm4
	movdqa	48(%rsp), %xmm3
	pmuludq	%xmm4, %xmm3
	pshufd	$232, %xmm3, %xmm14
	pshufd	$245, %xmm4, %xmm7
	movdqa	64(%rsp), %xmm3
	pmuludq	%xmm7, %xmm3
	pshufd	$232, %xmm3, %xmm3
	punpckldq	%xmm3, %xmm14
	pmuludq	%xmm2, %xmm15
	pshufd	$232, %xmm15, %xmm3
	movdqa	.LCPI0_6(%rip), %xmm15
	pshufd	$245, %xmm2, %xmm5
	movdqa	32(%rsp), %xmm10
	pmuludq	%xmm5, %xmm10
	pshufd	$232, %xmm10, %xmm10
	punpckldq	%xmm10, %xmm3
	pmuludq	%xmm9, %xmm12
	pshufd	$232, %xmm12, %xmm12
	pshufd	$245, %xmm9, %xmm10
	movdqa	16(%rsp), %xmm11
	pmuludq	%xmm10, %xmm11
	pshufd	$232, %xmm11, %xmm11
	punpckldq	%xmm11, %xmm12
	paddd	%xmm3, %xmm12
	pmuludq	%xmm6, %xmm13
	pshufd	$232, %xmm13, %xmm3
	pshufd	$245, %xmm6, %xmm11
	movdqa	(%rsp), %xmm13
	pmuludq	%xmm11, %xmm13
	pshufd	$232, %xmm13, %xmm13
	punpckldq	%xmm13, %xmm3
	paddd	%xmm12, %xmm3
	movdqa	.LCPI0_4(%rip), %xmm12
	paddd	%xmm14, %xmm3
	movdqa	.LCPI0_5(%rip), %xmm14
	pmuludq	-80(%rsp), %xmm4
	pmuludq	-16(%rsp), %xmm7
	pshufd	$232, %xmm4, %xmm4
	pshufd	$232, %xmm7, %xmm7
	punpckldq	%xmm7, %xmm4
	pmuludq	-96(%rsp), %xmm2
	movdqa	-32(%rsp), %xmm7
	pmuludq	%xmm5, %xmm7
	pshufd	$232, %xmm2, %xmm2
	pshufd	$232, %xmm7, %xmm5
	punpckldq	%xmm5, %xmm2
	pmuludq	%xmm8, %xmm9
	pmuludq	%xmm10, %xmm0
	movdqa	.LCPI0_1(%rip), %xmm10
	pshufd	$232, %xmm9, %xmm5
	pshufd	$232, %xmm0, %xmm0
	punpckldq	%xmm0, %xmm5
	paddd	%xmm2, %xmm5
	pmuludq	-112(%rsp), %xmm6
	pmuludq	%xmm11, %xmm1
	movdqa	.LCPI0_3(%rip), %xmm11
	pshufd	$232, %xmm6, %xmm0
	pshufd	$232, %xmm1, %xmm1
	punpckldq	%xmm1, %xmm0
	paddd	%xmm5, %xmm0
	paddd	%xmm4, %xmm0
	pslld	$4, %xmm0
	movdqa	%xmm14, %xmm1
	pandn	%xmm0, %xmm1
	psrld	$4, %xmm3
	pand	%xmm14, %xmm3
	por	%xmm1, %xmm3
	movdqu	%xmm3, (%rcx,%r11)
	addq	$16, %r11
	cmpq	$128, %r11
	jne	.LBB0_5
	jmp	.LBB0_6
.Lfunc_end0:
	.size	ouro_hqmix2_any, .Lfunc_end0-ouro_hqmix2_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
