/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	4290772992
.LCPI0_1:
	.long	4194303
.LCPI0_3:
	.long	1081344
.LCPI0_5:
	.long	8421376
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_2:
	.zero	16,128
.LCPI0_6:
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
.LCPI0_7:
	.short	65520
	.short	65520
	.short	65520
	.short	65520
	.zero	2
	.zero	2
	.zero	2
	.zero	2
.LCPI0_8:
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
	.zero	1
	.zero	1
.LCPI0_10:
	.byte	0
	.byte	2
	.byte	4
	.byte	6
	.byte	8
	.byte	10
	.byte	12
	.byte	14
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_11:
	.byte	1
	.byte	3
	.byte	5
	.byte	7
	.byte	9
	.byte	11
	.byte	13
	.byte	15
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_12:
	.byte	0
	.byte	128
	.byte	128
	.byte	128
	.byte	2
	.byte	128
	.byte	128
	.byte	128
	.byte	4
	.byte	128
	.byte	128
	.byte	128
	.byte	6
	.byte	128
	.byte	128
	.byte	128
.LCPI0_13:
	.byte	1
	.byte	128
	.byte	128
	.byte	128
	.byte	3
	.byte	128
	.byte	128
	.byte	128
	.byte	5
	.byte	128
	.byte	128
	.byte	128
	.byte	7
	.byte	128
	.byte	128
	.byte	128
.LCPI0_14:
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
.LCPI0_16:
	.byte	0
	.byte	2
	.byte	4
	.byte	6
	.byte	8
	.byte	10
	.byte	12
	.byte	14
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
.LCPI0_17:
	.byte	1
	.byte	3
	.byte	5
	.byte	7
	.byte	9
	.byte	11
	.byte	13
	.byte	15
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_4:
	.short	65520
	.short	65520
	.short	65520
	.short	65520
	.short	65520
	.short	65520
	.short	65520
	.short	65520
	.short	65520
	.short	65520
	.short	65520
	.short	65520
	.short	65520
	.short	65520
	.short	65520
	.short	65520
.LCPI0_9:
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.section	.rodata,"a",@progbits
	.p2align	1, 0x0
.LCPI0_15:
	.short	255
	.text
	.globl	ouro_colormatrix420_avx2
	.p2align	4
	.type	ouro_colormatrix420_avx2,@function
ouro_colormatrix420_avx2:
	testq	%rsi, %rsi
	je	.LBB0_36
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	movq	136(%rsp), %rax
	movq	120(%rsp), %r9
	movq	104(%rsp), %r10
	movq	56(%rsp), %rcx
	vmovq	(%rcx), %xmm0
	vpbroadcastd	.LCPI0_0(%rip), %xmm2
	vpmaxsd	%xmm2, %xmm0, %xmm0
	vpbroadcastd	.LCPI0_1(%rip), %xmm3
	vpminsd	%xmm3, %xmm0, %xmm5
	vmovq	8(%rcx), %xmm1
	vpmaxsd	%xmm2, %xmm1, %xmm1
	vpminsd	%xmm3, %xmm1, %xmm13
	vmovq	16(%rcx), %xmm4
	vpmaxsd	%xmm2, %xmm4, %xmm2
	vpminsd	%xmm3, %xmm2, %xmm14
	movabsq	$281474976710640, %rcx
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%r11d, %r11d
	jmp	.LBB0_12
.LBB0_3:
	vpshufd	$85, %xmm5, %xmm4
	vpshufd	$85, %xmm13, %xmm15
	vpshufd	$85, %xmm14, %xmm0
	cmpq	$16, %rsi
	vmovdqa	%xmm0, -24(%rsp)
	jae	.LBB0_5
	xorl	%r11d, %r11d
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %r11
	andq	%rcx, %r11
	vmovdqa	%xmm5, -40(%rsp)
	vpbroadcastd	%xmm5, %ymm6
	vmovdqa	%xmm4, -88(%rsp)
	vpbroadcastd	%xmm4, %ymm7
	vmovdqa	%xmm13, -56(%rsp)
	vpbroadcastd	%xmm13, %ymm8
	vmovdqa	%xmm15, -104(%rsp)
	vpbroadcastd	%xmm15, %ymm9
	vmovdqa	%xmm14, -72(%rsp)
	vpbroadcastd	%xmm14, %ymm10
	vpbroadcastd	%xmm0, %ymm11
	xorl	%ebx, %ebx
	vpbroadcastd	.LCPI0_3(%rip), %ymm12
	vmovdqa	.LCPI0_2(%rip), %xmm13
	vpbroadcastd	.LCPI0_5(%rip), %ymm15
	.p2align	4
.LBB0_6:
	vpxor	(%rdi,%rbx), %xmm13, %xmm3
	vpxor	(%rdx,%rbx), %xmm13, %xmm5
	vpmovsxbd	%xmm3, %ymm14
	vpshufd	$238, %xmm3, %xmm3
	vpmovsxbd	%xmm3, %ymm4
	vpmulld	%ymm4, %ymm6, %ymm0
	vpmulld	%ymm14, %ymm6, %ymm1
	vpmovsxbd	%xmm5, %ymm3
	vpshufd	$238, %xmm5, %xmm5
	vpmovsxbd	%xmm5, %ymm5
	vpmulld	%ymm5, %ymm7, %ymm2
	vpaddd	%ymm2, %ymm0, %ymm0
	vpmulld	%ymm3, %ymm7, %ymm2
	vpaddd	%ymm2, %ymm1, %ymm1
	vpaddd	%ymm0, %ymm12, %ymm0
	vpaddd	%ymm1, %ymm12, %ymm1
	vpsrld	$16, %ymm1, %ymm1
	vpsrld	$16, %ymm0, %ymm0
	vpackusdw	%ymm0, %ymm1, %ymm0
	vpermq	$216, %ymm0, %ymm0
	vpaddw	.LCPI0_4(%rip), %ymm0, %ymm0
	vmovdqu	%ymm0, (%rax,%rbx,2)
	vpmulld	%ymm4, %ymm8, %ymm0
	vpmulld	%ymm14, %ymm8, %ymm1
	vpmulld	%ymm5, %ymm9, %ymm2
	vpaddd	%ymm2, %ymm0, %ymm0
	vpmulld	%ymm3, %ymm9, %ymm2
	vpaddd	%ymm2, %ymm1, %ymm1
	vpaddd	%ymm0, %ymm15, %ymm0
	vpaddd	%ymm1, %ymm15, %ymm1
	vpsrld	$16, %ymm1, %ymm1
	vpsrld	$16, %ymm0, %ymm0
	vpackusdw	%ymm0, %ymm1, %ymm0
	vextracti128	$1, %ymm0, %xmm1
	vpackuswb	%xmm1, %xmm0, %xmm0
	vpshufd	$216, %xmm0, %xmm0
	vmovdqu	%xmm0, (%r10,%rbx)
	vpmulld	%ymm4, %ymm10, %ymm0
	vpmulld	%ymm5, %ymm11, %ymm1
	vpaddd	%ymm1, %ymm0, %ymm0
	vpmulld	%ymm14, %ymm10, %ymm1
	vpmulld	%ymm3, %ymm11, %ymm2
	vpaddd	%ymm2, %ymm1, %ymm1
	vpaddd	%ymm0, %ymm15, %ymm0
	vpaddd	%ymm1, %ymm15, %ymm1
	vpsrld	$16, %ymm1, %ymm1
	vpsrld	$16, %ymm0, %ymm0
	vpackusdw	%ymm0, %ymm1, %ymm0
	vextracti128	$1, %ymm0, %xmm1
	vpackuswb	%xmm1, %xmm0, %xmm0
	vpshufd	$216, %xmm0, %xmm0
	vmovdqu	%xmm0, (%r9,%rbx)
	addq	$16, %rbx
	cmpq	%rbx, %r11
	jne	.LBB0_6
	cmpq	%r11, %rsi
	vmovdqa	-40(%rsp), %xmm5
	vmovdqa	-56(%rsp), %xmm13
	vmovdqa	-72(%rsp), %xmm14
	vmovdqa	-88(%rsp), %xmm4
	vmovdqa	-104(%rsp), %xmm15
	je	.LBB0_22
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%r11, %rbx
	leaq	12(%rcx), %r11
	andq	%rsi, %r11
	vpbroadcastd	%xmm5, %xmm6
	vpbroadcastd	%xmm13, %xmm7
	vpbroadcastd	%xmm14, %xmm8
	vpbroadcastd	.LCPI0_3(%rip), %xmm9
	vmovdqa	.LCPI0_6(%rip), %xmm10
	vpbroadcastd	.LCPI0_5(%rip), %xmm12
	vmovdqa	-24(%rsp), %xmm11
	.p2align	4
.LBB0_10:
	vmovd	(%rdi,%rbx), %xmm0
	vpxor	%xmm0, %xmm10, %xmm0
	vmovd	(%rdx,%rbx), %xmm1
	vpxor	%xmm1, %xmm10, %xmm1
	vpmovsxbd	%xmm0, %xmm0
	vpmulld	%xmm0, %xmm6, %xmm2
	vpmovsxbd	%xmm1, %xmm1
	vpmulld	%xmm1, %xmm4, %xmm3
	vpaddd	%xmm3, %xmm2, %xmm2
	vpaddd	%xmm2, %xmm9, %xmm2
	vpsrld	$16, %xmm2, %xmm2
	vpackusdw	%xmm2, %xmm2, %xmm2
	vpaddw	.LCPI0_7(%rip), %xmm2, %xmm2
	vmovq	%xmm2, (%rax,%rbx,2)
	vpmulld	%xmm0, %xmm7, %xmm2
	vpmulld	%xmm1, %xmm15, %xmm3
	vpaddd	%xmm3, %xmm2, %xmm2
	vpaddd	%xmm2, %xmm12, %xmm2
	vpsrld	$16, %xmm2, %xmm2
	vpackusdw	%xmm2, %xmm2, %xmm2
	vpackuswb	%xmm2, %xmm2, %xmm2
	vmovd	%xmm2, (%r10,%rbx)
	vpmulld	%xmm0, %xmm8, %xmm0
	vpmulld	%xmm1, %xmm11, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vpaddd	%xmm0, %xmm12, %xmm0
	vpsrld	$16, %xmm0, %xmm0
	vpackusdw	%xmm0, %xmm0, %xmm0
	vpackuswb	%xmm0, %xmm0, %xmm0
	vmovd	%xmm0, (%r9,%rbx)
	addq	$4, %rbx
	cmpq	%rbx, %r11
	jne	.LBB0_10
	cmpq	%r11, %rsi
	jne	.LBB0_12
.LBB0_22:
	movq	88(%rsp), %rdi
	movq	72(%rsp), %r10
	movq	40(%rsp), %r9
	xorl	%edx, %edx
	cmpq	$4, %rsi
	jae	.LBB0_24
	xorl	%r11d, %r11d
	jmp	.LBB0_33
.LBB0_12:
	vmovdqa	.LCPI0_8(%rip), %xmm3
	jmp	.LBB0_13
	.p2align	4
.LBB0_21:
	movb	%bl, (%r9,%r11)
	incq	%r11
	cmpq	%r11, %rsi
	je	.LBB0_22
.LBB0_13:
	movzbl	(%rdi,%r11), %ebx
	vmovd	%ebx, %xmm0
	vpinsrb	$1, (%rdx,%r11), %xmm0, %xmm0
	vpxor	%xmm3, %xmm0, %xmm0
	vpmovsxbd	%xmm0, %xmm4
	vpmulld	%xmm4, %xmm5, %xmm0
	vpextrd	$1, %xmm0, %ebx
	vmovd	%xmm0, %r14d
	addl	%r14d, %ebx
	addl	$1081344, %ebx
	shrl	$16, %ebx
	addl	$-16, %ebx
	movw	%bx, (%rax,%r11,2)
	vpmulld	%xmm4, %xmm13, %xmm0
	vpextrd	$1, %xmm0, %ebx
	vmovd	%xmm0, %r14d
	addl	%r14d, %ebx
	addl	$8421376, %ebx
	shrl	$16, %ebx
	testw	%bx, %bx
	jg	.LBB0_15
	xorl	%ebx, %ebx
.LBB0_15:
	movswl	%bx, %ebp
	cmpl	$255, %ebp
	jl	.LBB0_17
	movl	$255, %ebx
.LBB0_17:
	movb	%bl, (%r10,%r11)
	vpmulld	%xmm4, %xmm14, %xmm0
	vpextrd	$1, %xmm0, %ebx
	vmovd	%xmm0, %r14d
	addl	%r14d, %ebx
	addl	$8421376, %ebx
	shrl	$16, %ebx
	testw	%bx, %bx
	jle	.LBB0_18
	movswl	%bx, %ebp
	cmpl	$255, %ebp
	jl	.LBB0_21
	jmp	.LBB0_20
	.p2align	4
.LBB0_18:
	xorl	%ebx, %ebx
	movswl	%bx, %ebp
	cmpl	$255, %ebp
	jl	.LBB0_21
.LBB0_20:
	movl	$255, %ebx
	jmp	.LBB0_21
.LBB0_24:
	cmpq	$16, %rsi
	jae	.LBB0_26
	xorl	%r11d, %r11d
	jmp	.LBB0_30
.LBB0_26:
	movq	%rsi, %r11
	andq	%rcx, %r11
	leaq	(%rsi,%rsi), %r14
	movabsq	$562949953421280, %rbx
	andq	%r14, %rbx
	xorl	%r14d, %r14d
	vpbroadcastw	.LCPI0_15(%rip), %ymm0
	vmovq	.LCPI0_16(%rip), %xmm1
	vmovq	.LCPI0_17(%rip), %xmm2
	vpxor	%xmm3, %xmm3, %xmm3
	.p2align	4
.LBB0_27:
	vpmovsxwd	(%rax,%r14), %ymm4
	vpmovsxwd	16(%rax,%r14), %ymm5
	vmovdqu	(%r8,%r14), %xmm6
	vmovdqu	16(%r8,%r14), %xmm7
	vpand	%xmm0, %xmm7, %xmm8
	vpackuswb	%xmm8, %xmm8, %xmm8
	vpshufb	%xmm1, %xmm6, %xmm9
	vpshufb	%xmm2, %xmm6, %xmm6
	vpmovzxbd	%xmm9, %ymm9
	vpmovzxbd	%xmm8, %ymm8
	vpaddd	%ymm5, %ymm8, %ymm8
	vpaddd	%ymm4, %ymm9, %ymm9
	vpmaxsd	%ymm3, %ymm9, %ymm9
	vpmaxsd	%ymm3, %ymm8, %ymm8
	vpackusdw	%ymm8, %ymm9, %ymm8
	vpermq	$216, %ymm8, %ymm8
	vpminuw	%ymm0, %ymm8, %ymm8
	vextracti128	$1, %ymm8, %xmm9
	vpackuswb	%xmm9, %xmm8, %xmm8
	vpshufb	%xmm2, %xmm7, %xmm7
	vpmovzxbd	%xmm7, %ymm7
	vpmovzxbd	%xmm6, %ymm6
	vpaddd	%ymm4, %ymm6, %ymm6
	vpaddd	%ymm5, %ymm7, %ymm7
	vpmaxsd	%ymm3, %ymm7, %ymm7
	vpmaxsd	%ymm3, %ymm6, %ymm6
	vpackusdw	%ymm7, %ymm6, %ymm6
	vpermq	$216, %ymm6, %ymm6
	vpminuw	%ymm0, %ymm6, %ymm6
	vextracti128	$1, %ymm6, %xmm7
	vpackuswb	%xmm7, %xmm6, %xmm6
	vpunpcklbw	%xmm6, %xmm8, %xmm7
	vpunpckhbw	%xmm6, %xmm8, %xmm6
	vmovdqu	%xmm6, 16(%r10,%r14)
	vmovdqu	%xmm7, (%r10,%r14)
	vmovdqu	(%r9,%r14), %xmm6
	vmovdqu	16(%r9,%r14), %xmm7
	vpand	%xmm0, %xmm7, %xmm8
	vpackuswb	%xmm8, %xmm8, %xmm8
	vpshufb	%xmm1, %xmm6, %xmm9
	vpshufb	%xmm2, %xmm6, %xmm6
	vpmovzxbd	%xmm9, %ymm9
	vpmovzxbd	%xmm8, %ymm8
	vpaddd	%ymm5, %ymm8, %ymm8
	vpaddd	%ymm4, %ymm9, %ymm9
	vpmaxsd	%ymm3, %ymm9, %ymm9
	vpmaxsd	%ymm3, %ymm8, %ymm8
	vpackusdw	%ymm8, %ymm9, %ymm8
	vpermq	$216, %ymm8, %ymm8
	vpminuw	%ymm0, %ymm8, %ymm8
	vextracti128	$1, %ymm8, %xmm9
	vpackuswb	%xmm9, %xmm8, %xmm8
	vpshufb	%xmm2, %xmm7, %xmm7
	vpmovzxbd	%xmm7, %ymm7
	vpmovzxbd	%xmm6, %ymm6
	vpaddd	%ymm4, %ymm6, %ymm4
	vpaddd	%ymm5, %ymm7, %ymm5
	vpmaxsd	%ymm3, %ymm5, %ymm5
	vpmaxsd	%ymm3, %ymm4, %ymm4
	vpackusdw	%ymm5, %ymm4, %ymm4
	vpermq	$216, %ymm4, %ymm4
	vpminuw	%ymm0, %ymm4, %ymm4
	vextracti128	$1, %ymm4, %xmm5
	vpackuswb	%xmm5, %xmm4, %xmm4
	vpunpcklbw	%xmm4, %xmm8, %xmm5
	vpunpckhbw	%xmm4, %xmm8, %xmm4
	vmovdqu	%xmm4, 16(%rdi,%r14)
	vmovdqu	%xmm5, (%rdi,%r14)
	addq	$32, %r14
	cmpq	%r14, %rbx
	jne	.LBB0_27
	cmpq	%r11, %rsi
	je	.LBB0_35
	testb	$12, %sil
	je	.LBB0_33
.LBB0_30:
	movq	%r11, %rbx
	addq	$12, %rcx
	movq	%rcx, %r11
	andq	%rsi, %r11
	vmovdqa	.LCPI0_12(%rip), %xmm0
	vpxor	%xmm1, %xmm1, %xmm1
	vmovdqa	.LCPI0_13(%rip), %xmm2
	vmovdqa	.LCPI0_14(%rip), %xmm3
	.p2align	4
.LBB0_31:
	vpmovsxwd	(%rax,%rbx,2), %xmm4
	vmovq	(%r8,%rbx,2), %xmm5
	vpshufb	%xmm0, %xmm5, %xmm6
	vpaddd	%xmm4, %xmm6, %xmm6
	vpmaxsd	%xmm1, %xmm6, %xmm6
	vpackusdw	%xmm6, %xmm6, %xmm6
	vpshufb	%xmm2, %xmm5, %xmm5
	vpaddd	%xmm4, %xmm5, %xmm5
	vpmaxsd	%xmm1, %xmm5, %xmm5
	vpackusdw	%xmm5, %xmm5, %xmm5
	vpunpcklwd	%xmm5, %xmm6, %xmm5
	vpminuw	%xmm3, %xmm5, %xmm5
	vpackuswb	%xmm5, %xmm5, %xmm5
	vmovq	%xmm5, (%r10,%rbx,2)
	vmovq	(%r9,%rbx,2), %xmm5
	vpshufb	%xmm0, %xmm5, %xmm6
	vpaddd	%xmm4, %xmm6, %xmm6
	vpmaxsd	%xmm1, %xmm6, %xmm6
	vpackusdw	%xmm6, %xmm6, %xmm6
	vpshufb	%xmm2, %xmm5, %xmm5
	vpaddd	%xmm4, %xmm5, %xmm4
	vpmaxsd	%xmm1, %xmm4, %xmm4
	vpackusdw	%xmm4, %xmm4, %xmm4
	vpunpcklwd	%xmm4, %xmm6, %xmm4
	vpminuw	%xmm3, %xmm4, %xmm4
	vpackuswb	%xmm4, %xmm4, %xmm4
	vmovq	%xmm4, (%rdi,%rbx,2)
	addq	$4, %rbx
	cmpq	%rbx, %r11
	jne	.LBB0_31
	cmpq	%r11, %rsi
	je	.LBB0_35
.LBB0_33:
	subq	%r11, %rsi
	leaq	(%rax,%r11,2), %rax
	leaq	(%r10,%r11,2), %rcx
	incq	%rcx
	leaq	1(%r8,%r11,2), %r8
	leaq	(%rdi,%r11,2), %rdi
	incq	%rdi
	leaq	(%r9,%r11,2), %r9
	incq	%r9
	movl	$255, %r10d
	xorl	%r11d, %r11d
	.p2align	4
.LBB0_34:
	movswl	(%rax,%r11,2), %ebx
	movzbl	-1(%r8,%r11,2), %ebp
	addl	%ebx, %ebp
	testl	%ebp, %ebp
	cmovlel	%edx, %ebp
	cmpl	$255, %ebp
	cmovael	%r10d, %ebp
	movb	%bpl, -1(%rcx,%r11,2)
	movzbl	(%r8,%r11,2), %ebp
	addl	%ebx, %ebp
	testl	%ebp, %ebp
	cmovlel	%edx, %ebp
	cmpl	$255, %ebp
	cmovael	%r10d, %ebp
	movzbl	-1(%r9,%r11,2), %r14d
	addl	%ebx, %r14d
	testl	%r14d, %r14d
	cmovlel	%edx, %r14d
	cmpl	$255, %r14d
	cmovael	%r10d, %r14d
	movzbl	(%r9,%r11,2), %r15d
	addl	%ebx, %r15d
	testl	%r15d, %r15d
	cmovlel	%edx, %r15d
	movb	%bpl, (%rcx,%r11,2)
	cmpl	$255, %r15d
	cmovael	%r10d, %r15d
	movb	%r14b, -1(%rdi,%r11,2)
	movb	%r15b, (%rdi,%r11,2)
	incq	%r11
	cmpq	%r11, %rsi
	jne	.LBB0_34
.LBB0_35:
	popq	%rbx
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_36:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_colormatrix420_avx2, .Lfunc_end0-ouro_colormatrix420_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
