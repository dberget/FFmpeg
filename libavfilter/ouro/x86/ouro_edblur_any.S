/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.short	0
	.short	65535
	.short	0
	.short	0
	.short	0
	.short	0
	.short	0
	.short	0
.LCPI0_1:
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
.LCPI0_2:
	.short	12
	.short	12
	.short	12
	.short	12
	.short	12
	.short	12
	.short	12
	.short	12
.LCPI0_3:
	.short	52759
	.short	52759
	.short	52759
	.short	52759
	.short	52759
	.short	52759
	.short	52759
	.short	52759
.LCPI0_4:
	.short	65535
	.short	0
	.short	65535
	.short	65535
	.short	65535
	.short	65535
	.short	65535
	.short	65535
.LCPI0_5:
	.short	9
	.short	5
	.short	15
	.short	12
	.zero	2
	.zero	2
	.zero	2
	.zero	2
.LCPI0_6:
	.short	9
	.short	5
	.short	15
	.short	12
	.short	0
	.short	0
	.short	0
	.short	0
	.text
	.globl	ouro_edblur_any
	.p2align	4
	.type	ouro_edblur_any,@function
ouro_edblur_any:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$248, %rsp
	movq	%rsi, -120(%rsp)
	testq	%rsi, %rsi
	je	.LBB0_9
	movq	%rdx, %r15
	movq	352(%rsp), %rbp
	movq	336(%rsp), %rbx
	movq	320(%rsp), %r10
	movq	304(%rsp), %rsi
	movzbl	2(%rdx), %r11d
	movzbl	2(%rbx), %eax
	movb	%al, -96(%rsp)
	movzbl	(%r8), %edx
	movzbl	1(%r8), %r14d
	movq	%r8, %r12
	movzbl	3(%r8), %ecx
	movzbl	3(%r10), %r8d
	movzwl	(%r15), %eax
	movd	%eax, %xmm7
	movzwl	(%rbx), %eax
	movd	%eax, %xmm2
	movzwl	(%r10), %eax
	movd	%eax, %xmm0
	movzwl	(%rsi), %eax
	movd	%eax, %xmm8
	movzbl	3(%rsi), %eax
	cmpq	$16, -120(%rsp)
	jae	.LBB0_3
	movl	%eax, -112(%rsp)
	movl	%ecx, -80(%rsp)
	movq	$0, -56(%rsp)
	movdqa	%xmm8, %xmm1
	psrlw	$8, %xmm1
	movdqa	%xmm0, %xmm3
	psrlw	$8, %xmm3
	punpcklbw	%xmm1, %xmm3
	movdqa	%xmm7, %xmm1
	pslld	$8, %xmm1
	pand	.LCPI0_0(%rip), %xmm1
	por	%xmm3, %xmm1
	movdqa	%xmm2, %xmm4
	pslld	$16, %xmm4
	movdqa	.LCPI0_1(%rip), %xmm3
	movdqa	%xmm3, %xmm5
	pandn	%xmm4, %xmm5
	pand	%xmm3, %xmm1
	por	%xmm5, %xmm1
	punpcklbw	%xmm8, %xmm0
	punpcklwd	%xmm7, %xmm0
	pslld	$24, %xmm2
	pand	%xmm3, %xmm0
	pandn	%xmm2, %xmm3
	jmp	.LBB0_7
.LBB0_3:
	movabsq	$281474976710640, %r13
	andq	-120(%rsp), %r13
	movq	%r13, -56(%rsp)
	movzbl	%al, %eax
	movd	%eax, %xmm12
	pslldq	$15, %xmm12
	movdqa	%xmm8, %xmm1
	pslldq	$14, %xmm1
	movdqa	%xmm1, -48(%rsp)
	pslldq	$15, %xmm8
	movzbl	%r8b, %eax
	movd	%eax, %xmm1
	pslldq	$15, %xmm1
	movdqa	%xmm1, -16(%rsp)
	movzbl	%cl, %eax
	movd	%eax, %xmm1
	pslldq	$15, %xmm1
	movdqa	%xmm1, 16(%rsp)
	movdqa	%xmm0, %xmm1
	pslldq	$14, %xmm1
	movdqa	%xmm1, -32(%rsp)
	movzbl	%r14b, %eax
	movd	%eax, %xmm1
	pslldq	$15, %xmm1
	movdqa	%xmm1, (%rsp)
	pslldq	$15, %xmm0
	movzbl	%dl, %eax
	movd	%eax, %xmm3
	pslldq	$15, %xmm3
	movzbl	-96(%rsp), %eax
	movd	%eax, %xmm14
	pslldq	$15, %xmm14
	movzbl	%r11b, %eax
	movd	%eax, %xmm10
	pslldq	$15, %xmm10
	movdqa	%xmm2, %xmm6
	pslldq	$14, %xmm6
	movdqa	%xmm7, %xmm4
	pslldq	$14, %xmm4
	pslldq	$15, %xmm2
	pslldq	$15, %xmm7
	xorl	%r11d, %r11d
	movq	%r12, %rax
	.p2align	4
.LBB0_4:
	movdqa	%xmm12, 160(%rsp)
	movdqa	%xmm8, 48(%rsp)
	movdqu	4(%r15,%r11), %xmm1
	movdqa	%xmm1, %xmm5
	pxor	%xmm8, %xmm8
	punpckhbw	%xmm8, %xmm1
	movdqu	4(%rbx,%r11), %xmm9
	movdqa	%xmm9, %xmm11
	punpckhbw	%xmm8, %xmm11
	paddw	%xmm1, %xmm11
	punpcklbw	%xmm8, %xmm5
	punpcklbw	%xmm8, %xmm9
	paddw	%xmm5, %xmm9
	movdqa	%xmm14, %xmm5
	movdqu	3(%r15,%r11), %xmm1
	movdqa	%xmm1, 32(%rsp)
	pslldq	$1, %xmm1
	psrldq	$15, %xmm10
	por	%xmm1, %xmm10
	movdqa	%xmm10, -96(%rsp)
	movdqa	%xmm10, %xmm14
	pslldq	$1, %xmm14
	psrldq	$15, %xmm4
	por	%xmm14, %xmm4
	movdqa	%xmm4, -80(%rsp)
	pslldq	$1, %xmm4
	psrldq	$15, %xmm7
	por	%xmm4, %xmm7
	punpckhbw	%xmm8, %xmm4
	movdqu	3(%rbx,%r11), %xmm13
	movdqa	%xmm13, %xmm15
	pslldq	$1, %xmm15
	movdqa	%xmm5, %xmm10
	psrldq	$15, %xmm10
	por	%xmm15, %xmm10
	movdqa	%xmm10, %xmm5
	movdqa	%xmm10, 176(%rsp)
	pslldq	$1, %xmm5
	psrldq	$15, %xmm6
	movdqa	%xmm6, %xmm12
	por	%xmm5, %xmm12
	movdqa	%xmm12, %xmm6
	movdqa	%xmm12, 64(%rsp)
	pslldq	$1, %xmm6
	psrldq	$15, %xmm2
	por	%xmm6, %xmm2
	punpckhbw	%xmm8, %xmm6
	paddw	%xmm4, %xmm6
	paddw	%xmm11, %xmm6
	movdqa	%xmm6, 192(%rsp)
	punpcklbw	%xmm8, %xmm7
	punpcklbw	%xmm8, %xmm2
	paddw	%xmm7, %xmm2
	paddw	%xmm9, %xmm2
	punpckhbw	%xmm8, %xmm14
	punpckhbw	%xmm8, %xmm5
	paddw	%xmm14, %xmm5
	movdqa	-80(%rsp), %xmm4
	punpcklbw	%xmm8, %xmm4
	punpcklbw	%xmm8, %xmm12
	paddw	%xmm4, %xmm12
	movdqa	32(%rsp), %xmm9
	movdqa	%xmm9, %xmm7
	punpckhbw	%xmm8, %xmm7
	movdqa	%xmm13, 144(%rsp)
	movdqa	%xmm13, %xmm4
	punpckhbw	%xmm8, %xmm4
	paddw	%xmm7, %xmm4
	movdqa	%xmm9, %xmm7
	punpcklbw	%xmm8, %xmm7
	movdqa	%xmm13, %xmm14
	punpcklbw	%xmm8, %xmm14
	paddw	%xmm7, %xmm14
	punpckhbw	%xmm8, %xmm1
	punpckhbw	%xmm8, %xmm15
	paddw	%xmm1, %xmm15
	movdqa	%xmm15, 112(%rsp)
	movdqa	-96(%rsp), %xmm1
	punpcklbw	%xmm8, %xmm1
	punpcklbw	%xmm8, %xmm10
	paddw	%xmm1, %xmm10
	movdqa	%xmm10, 96(%rsp)
	movdqa	16(%rsp), %xmm11
	movdqa	-16(%rsp), %xmm9
	movdqu	4(%rax,%r11), %xmm13
	movdqa	%xmm13, %xmm7
	pslldq	$1, %xmm7
	psrldq	$15, %xmm11
	por	%xmm7, %xmm11
	movdqu	4(%r10,%r11), %xmm10
	movdqa	%xmm10, %xmm1
	pslldq	$1, %xmm1
	psrldq	$15, %xmm9
	por	%xmm1, %xmm9
	punpcklbw	%xmm8, %xmm11
	punpcklbw	%xmm8, %xmm9
	paddw	%xmm11, %xmm9
	punpckhbw	%xmm8, %xmm7
	punpckhbw	%xmm8, %xmm1
	paddw	%xmm7, %xmm1
	movdqa	(%rsp), %xmm7
	movdqu	2(%rax,%r11), %xmm15
	movdqa	%xmm15, %xmm11
	pslldq	$1, %xmm11
	psrldq	$15, %xmm7
	por	%xmm11, %xmm7
	movdqa	%xmm7, -112(%rsp)
	pslldq	$1, %xmm7
	psrldq	$15, %xmm3
	por	%xmm7, %xmm3
	punpcklbw	%xmm8, %xmm3
	paddw	%xmm14, %xmm3
	paddw	%xmm12, %xmm3
	punpckhbw	%xmm8, %xmm7
	paddw	%xmm4, %xmm7
	paddw	%xmm5, %xmm7
	movdqa	-32(%rsp), %xmm5
	movdqa	%xmm13, %xmm12
	punpckhbw	%xmm8, %xmm12
	movdqu	2(%r10,%r11), %xmm14
	movdqa	%xmm14, -32(%rsp)
	movdqa	%xmm14, %xmm4
	pslldq	$1, %xmm4
	psrldq	$15, %xmm5
	por	%xmm4, %xmm5
	movdqa	%xmm5, %xmm6
	movdqa	%xmm5, 128(%rsp)
	pslldq	$1, %xmm6
	psrldq	$15, %xmm0
	por	%xmm6, %xmm0
	punpckhbw	%xmm8, %xmm6
	paddw	%xmm12, %xmm6
	movdqa	%xmm10, %xmm12
	punpckhbw	%xmm8, %xmm12
	paddw	%xmm12, %xmm6
	paddw	%xmm7, %xmm6
	movdqa	%xmm13, 16(%rsp)
	movdqa	%xmm13, %xmm7
	punpcklbw	%xmm8, %xmm7
	punpcklbw	%xmm8, %xmm0
	paddw	%xmm7, %xmm0
	movdqa	%xmm10, -16(%rsp)
	punpcklbw	%xmm8, %xmm10
	paddw	%xmm10, %xmm0
	paddw	%xmm3, %xmm0
	movdqa	-112(%rsp), %xmm3
	punpcklbw	%xmm8, %xmm3
	movdqa	%xmm5, %xmm7
	punpcklbw	%xmm8, %xmm7
	paddw	%xmm3, %xmm7
	paddw	%xmm9, %xmm7
	punpckhbw	%xmm8, %xmm11
	punpckhbw	%xmm8, %xmm4
	paddw	%xmm11, %xmm4
	paddw	%xmm1, %xmm4
	movdqa	%xmm7, %xmm1
	psllw	$3, %xmm1
	paddw	%xmm7, %xmm1
	movdqa	%xmm1, 80(%rsp)
	movdqa	%xmm4, %xmm9
	psllw	$3, %xmm9
	paddw	%xmm4, %xmm9
	movdqa	%xmm15, %xmm4
	punpckhbw	%xmm8, %xmm4
	movdqa	%xmm14, %xmm5
	punpckhbw	%xmm8, %xmm5
	paddw	%xmm4, %xmm5
	movdqa	%xmm15, (%rsp)
	punpcklbw	%xmm8, %xmm15
	movdqa	%xmm14, %xmm1
	punpcklbw	%xmm8, %xmm1
	paddw	%xmm15, %xmm1
	movdqa	160(%rsp), %xmm11
	movdqu	4(%rsi,%r11), %xmm3
	movdqa	%xmm3, %xmm12
	punpckhbw	%xmm8, %xmm12
	paddw	112(%rsp), %xmm12
	movdqa	%xmm3, %xmm13
	punpcklbw	%xmm8, %xmm13
	paddw	96(%rsp), %xmm13
	movdqa	-48(%rsp), %xmm10
	movdqu	2(%rsi,%r11), %xmm15
	movdqa	%xmm15, %xmm4
	pslldq	$1, %xmm4
	psrldq	$15, %xmm10
	por	%xmm4, %xmm10
	movdqa	%xmm10, %xmm14
	pslldq	$1, %xmm14
	movdqa	48(%rsp), %xmm7
	psrldq	$15, %xmm7
	por	%xmm14, %xmm7
	punpcklbw	%xmm8, %xmm7
	paddw	%xmm13, %xmm7
	movdqa	%xmm7, %xmm13
	movdqa	%xmm3, %xmm7
	punpckhbw	%xmm8, %xmm14
	paddw	%xmm12, %xmm14
	movdqa	%xmm15, %xmm3
	movdqa	%xmm10, %xmm15
	punpcklbw	%xmm8, %xmm15
	paddw	%xmm1, %xmm15
	movdqa	%xmm7, %xmm12
	pslldq	$1, %xmm7
	psrldq	$15, %xmm11
	por	%xmm7, %xmm11
	punpcklbw	%xmm8, %xmm11
	paddw	%xmm11, %xmm15
	punpckhbw	%xmm8, %xmm4
	paddw	%xmm5, %xmm4
	punpckhbw	%xmm8, %xmm7
	paddw	%xmm7, %xmm4
	movdqa	%xmm3, %xmm1
	punpcklbw	%xmm8, %xmm1
	movdqa	%xmm1, %xmm7
	psllw	$4, %xmm7
	psubw	%xmm1, %xmm7
	movdqa	%xmm3, -48(%rsp)
	movdqa	%xmm3, %xmm1
	punpckhbw	%xmm8, %xmm1
	movdqa	%xmm1, %xmm11
	psllw	$4, %xmm11
	psubw	%xmm1, %xmm11
	movdqa	%xmm14, %xmm1
	psllw	$2, %xmm1
	paddw	%xmm14, %xmm1
	movdqa	144(%rsp), %xmm14
	paddw	%xmm11, %xmm1
	movdqa	.LCPI0_2(%rip), %xmm3
	pmullw	%xmm3, %xmm4
	paddw	%xmm4, %xmm1
	movdqa	%xmm13, %xmm4
	psllw	$2, %xmm4
	paddw	%xmm13, %xmm4
	paddw	%xmm7, %xmm4
	pmullw	%xmm3, %xmm15
	paddw	%xmm15, %xmm4
	psllw	$2, %xmm6
	paddw	%xmm9, %xmm6
	movdqa	192(%rsp), %xmm3
	paddw	%xmm3, %xmm3
	paddw	%xmm3, %xmm6
	paddw	%xmm1, %xmm6
	psllw	$2, %xmm0
	paddw	80(%rsp), %xmm0
	paddw	%xmm2, %xmm2
	paddw	%xmm2, %xmm0
	paddw	%xmm4, %xmm0
	movdqa	.LCPI0_3(%rip), %xmm1
	pmulhuw	%xmm1, %xmm6
	psrlw	$7, %xmm6
	pmulhuw	%xmm1, %xmm0
	psrlw	$7, %xmm0
	packuswb	%xmm6, %xmm0
	movdqu	%xmm0, (%rbp,%r11)
	movdqa	%xmm10, %xmm8
	movdqa	32(%rsp), %xmm10
	movdqa	-112(%rsp), %xmm3
	movdqa	176(%rsp), %xmm6
	movdqa	-96(%rsp), %xmm4
	movdqa	-80(%rsp), %xmm7
	addq	$16, %r11
	movdqa	128(%rsp), %xmm0
	movdqa	64(%rsp), %xmm2
	cmpq	%r11, -56(%rsp)
	jne	.LBB0_4
	movdqa	-16(%rsp), %xmm2
	movdqa	(%rsp), %xmm1
	movdqa	16(%rsp), %xmm0
	movdqa	%xmm14, 208(%rsp)
	movzbl	223(%rsp), %eax
	movb	%al, -96(%rsp)
	movdqa	%xmm10, 224(%rsp)
	movq	-56(%rsp), %rax
	cmpq	%rax, -120(%rsp)
	je	.LBB0_9
	pextrw	$7, %xmm12, %eax
	shrl	$8, %eax
	movl	%eax, -112(%rsp)
	pextrw	$7, %xmm2, %r8d
	shrl	$8, %r8d
	pextrw	$7, %xmm0, %eax
	shrl	$8, %eax
	movl	%eax, -80(%rsp)
	pextrw	$7, %xmm1, %edx
	movl	%edx, %r14d
	shrl	$8, %r14d
	movzbl	239(%rsp), %r11d
	pshufd	$255, -48(%rsp), %xmm0
	pshufd	$255, -32(%rsp), %xmm2
	punpcklbw	%xmm0, %xmm2
	pshufd	$85, %xmm2, %xmm0
	psrlq	$48, %xmm2
	punpckhbw	%xmm14, %xmm10
	pshufd	$238, %xmm10, %xmm4
	psrldq	$10, %xmm10
	movdqa	.LCPI0_4(%rip), %xmm3
	movdqa	%xmm3, %xmm1
	pandn	%xmm10, %xmm1
	por	%xmm2, %xmm1
	pand	%xmm3, %xmm0
	pandn	%xmm4, %xmm3
.LBB0_7:
	por	%xmm0, %xmm3
	addq	$4, %rsi
	movq	%rsi, 32(%rsp)
	addq	$4, %r10
	movq	%r10, %rsi
	addq	$4, %r12
	addq	$4, %rbx
	addq	$4, %r15
	movq	.LCPI0_6(%rip), %xmm0
	movl	-80(%rsp), %r10d
	movl	-112(%rsp), %eax
	movq	-56(%rsp), %rdi
	.p2align	4
.LBB0_8:
	movl	%eax, -112(%rsp)
	movq	%rbx, -80(%rsp)
	movq	%rbp, (%rsp)
	movq	%r15, 16(%rsp)
	movzbl	%dl, %ebp
	movl	%r14d, %r9d
	movb	%r14b, -16(%rsp)
	movd	%xmm3, %edx
	movl	%edx, %eax
	movl	%r8d, %r13d
	movzbl	%dl, %r14d
	movzbl	%dh, %ebx
	shrl	$16, %edx
	movzbl	%dl, %edx
	shrl	$24, %eax
	addl	%edx, %eax
	movzbl	(%r15,%rdi), %edx
	addl	%eax, %edx
	movq	-80(%rsp), %rax
	movzbl	(%rax,%rdi), %eax
	addl	%edx, %eax
	movq	%rax, 48(%rsp)
	movzbl	%r11b, %r11d
	movzbl	-1(%r15,%rdi), %r15d
	movl	%r15d, 64(%rsp)
	movzbl	-96(%rsp), %r8d
	movzbl	%r9b, %edx
	movd	%xmm1, %eax
	movzbl	%al, %r9d
	movzbl	%r10b, %r10d
	addl	%edx, %r10d
	movzbl	%r13b, %edx
	addl	%r10d, %edx
	addl	%r9d, %edx
	movzbl	-2(%r12,%rdi), %r13d
	movl	%r13d, -48(%rsp)
	movq	%rsi, %r10
	movzbl	-2(%rsi,%rdi), %ecx
	movl	%ecx, -96(%rsp)
	movzbl	%ah, %esi
	movzbl	-112(%rsp), %r9d
	addl	%esi, %r9d
	addl	%r13d, %ecx
	addl	%ecx, %r9d
	addl	%r8d, %ebx
	addl	%r11d, %ebx
	movq	32(%rsp), %rsi
	movzbl	(%rsi,%rdi), %r13d
	movl	%r13d, -112(%rsp)
	movd	%edx, %xmm2
	movzbl	-2(%rsi,%rdi), %edx
	addl	%r13d, %ebx
	pinsrw	$1, %ebx, %xmm2
	pinsrw	$2, %edx, %xmm2
	pinsrw	$3, %r9d, %xmm2
	movq	-80(%rsp), %rcx
	movzbl	-1(%rcx,%rdi), %r9d
	movl	%eax, %ecx
	shrl	$16, %ecx
	movzbl	%cl, %ecx
	shrl	$24, %eax
	addl	%ecx, %eax
	movzbl	(%r12,%rdi), %ecx
	movl	%ecx, -32(%rsp)
	addl	%r15d, %eax
	addl	%r9d, %ebp
	movl	%r9d, %r15d
	addl	%eax, %ebp
	movzbl	(%r10,%rdi), %r9d
	pmullw	%xmm0, %xmm2
	addl	%ecx, %r14d
	addl	%r9d, %r14d
	addl	%ebp, %r14d
	movq	(%rsp), %rbp
	movq	-120(%rsp), %r13
	pshufd	$85, %xmm2, %xmm3
	paddw	%xmm2, %xmm3
	movdqa	%xmm3, %xmm2
	psrld	$16, %xmm2
	paddw	%xmm3, %xmm2
	movd	%xmm2, %eax
	leal	(%rax,%r14,4), %eax
	movq	48(%rsp), %rcx
	leal	(%rax,%rcx,2), %eax
	movq	-80(%rsp), %rbx
	movzwl	%ax, %eax
	imull	$52759, %eax, %eax
	shrl	$23, %eax
	movb	%al, (%rbp,%rdi)
	movzwl	-96(%rsp), %eax
	movzwl	%dx, %ecx
	shll	$8, %ecx
	orl	%eax, %ecx
	shll	$16, %r11d
	orl	%ecx, %r11d
	shll	$24, %r8d
	orl	%r11d, %r8d
	movl	-48(%rsp), %r14d
	movd	%r8d, %xmm2
	movb	%r15b, -96(%rsp)
	movq	16(%rsp), %r15
	movl	64(%rsp), %eax
	movl	%eax, %r11d
	movzbl	-16(%rsp), %eax
	movl	%eax, %edx
	movdqa	%xmm1, %xmm3
	incq	%rbp
	incq	%rsi
	movq	%rsi, 32(%rsp)
	incq	%r10
	movq	%r10, %rsi
	incq	%r12
	incq	%rbx
	incq	%r15
	decq	%r13
	movl	-112(%rsp), %eax
	movl	%r9d, %r8d
	movl	-32(%rsp), %r10d
	movdqa	%xmm2, %xmm1
	movq	%r13, -120(%rsp)
	cmpq	%r13, %rdi
	jne	.LBB0_8
.LBB0_9:
	addq	$248, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
.Lfunc_end0:
	.size	ouro_edblur_any, .Lfunc_end0-ouro_edblur_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
