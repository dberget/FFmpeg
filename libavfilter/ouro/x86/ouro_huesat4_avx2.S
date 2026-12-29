/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.byte	0
	.byte	4
	.byte	8
	.byte	12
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
	.byte	0
	.byte	4
	.byte	8
	.byte	12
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
.LCPI0_2:
	.byte	1
	.byte	5
	.byte	9
	.byte	13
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
	.byte	1
	.byte	5
	.byte	9
	.byte	13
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
.LCPI0_3:
	.byte	2
	.byte	6
	.byte	10
	.byte	14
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
	.byte	2
	.byte	6
	.byte	10
	.byte	14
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
	.byte	3
	.byte	7
	.byte	11
	.byte	15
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
	.byte	3
	.byte	7
	.byte	11
	.byte	15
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
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	0
	.byte	0
	.byte	0
.LCPI0_6:
	.byte	1
	.byte	128
	.byte	128
	.byte	128
	.byte	5
	.byte	128
	.byte	128
	.byte	128
	.byte	9
	.byte	128
	.byte	128
	.byte	128
	.byte	13
	.byte	128
	.byte	128
	.byte	128
	.byte	17
	.byte	128
	.byte	128
	.byte	128
	.byte	21
	.byte	128
	.byte	128
	.byte	128
	.byte	25
	.byte	128
	.byte	128
	.byte	128
	.byte	29
	.byte	128
	.byte	128
	.byte	128
.LCPI0_7:
	.byte	2
	.byte	128
	.byte	128
	.byte	128
	.byte	6
	.byte	128
	.byte	128
	.byte	128
	.byte	10
	.byte	128
	.byte	128
	.byte	128
	.byte	14
	.byte	128
	.byte	128
	.byte	128
	.byte	18
	.byte	128
	.byte	128
	.byte	128
	.byte	22
	.byte	128
	.byte	128
	.byte	128
	.byte	26
	.byte	128
	.byte	128
	.byte	128
	.byte	30
	.byte	128
	.byte	128
	.byte	128
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_1:
	.zero	4
	.zero	4
	.long	0
	.long	4
.LCPI0_10:
	.byte	0
	.byte	4
	.byte	8
	.byte	12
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
.LCPI0_11:
	.byte	1
	.byte	5
	.byte	9
	.byte	13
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
.LCPI0_12:
	.byte	2
	.byte	6
	.byte	10
	.byte	14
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
.LCPI0_13:
	.short	257
	.short	0
	.short	257
	.short	0
	.short	257
	.short	0
	.short	257
	.short	0
.LCPI0_14:
	.short	255
	.short	255
	.short	255
	.short	255
	.zero	2
	.zero	2
	.zero	2
	.zero	2
.LCPI0_15:
	.byte	0
	.byte	8
	.byte	1
	.byte	9
	.byte	2
	.byte	10
	.byte	3
	.byte	11
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_16:
	.byte	3
	.byte	7
	.byte	11
	.byte	15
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
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_8:
	.short	257
	.short	0
.LCPI0_9:
	.long	32896
.LCPI0_17:
	.byte	0
	.byte	4
	.byte	8
	.byte	12
.LCPI0_18:
	.byte	1
	.byte	5
	.byte	9
	.byte	13
.LCPI0_19:
	.byte	2
	.byte	6
	.byte	10
	.byte	14
.LCPI0_20:
	.byte	3
	.byte	7
	.byte	11
	.byte	15
	.text
	.globl	ouro_huesat4_avx2
	.p2align	4
	.type	ouro_huesat4_avx2,@function
ouro_huesat4_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$456, %rsp
	movl	(%rdx), %r9d
	cmpl	$-1999999, %r9d
	movl	$-2000000, %ecx
	cmovll	%ecx, %r9d
	cmpl	$2000000, %r9d
	movl	$2000000, %eax
	cmovgel	%eax, %r9d
	movl	%r9d, -100(%rsp)
	movl	4(%rdx), %r9d
	cmpl	$-1999999, %r9d
	cmovll	%ecx, %r9d
	cmpl	$2000000, %r9d
	cmovgel	%eax, %r9d
	movl	%r9d, -104(%rsp)
	movl	8(%rdx), %r9d
	cmpl	$-1999999, %r9d
	cmovll	%ecx, %r9d
	cmpl	$2000000, %r9d
	cmovgel	%eax, %r9d
	movl	%r9d, -108(%rsp)
	movl	12(%rdx), %r9d
	cmpl	$-1999999, %r9d
	cmovll	%ecx, %r9d
	cmpl	$2000000, %r9d
	cmovgel	%eax, %r9d
	movl	%r9d, -112(%rsp)
	movl	16(%rdx), %ebx
	cmpl	$-1999999, %ebx
	cmovll	%ecx, %ebx
	cmpl	$2000000, %ebx
	cmovgel	%eax, %ebx
	movl	20(%rdx), %ebp
	cmpl	$-1999999, %ebp
	cmovll	%ecx, %ebp
	cmpl	$2000000, %ebp
	cmovgel	%eax, %ebp
	movl	24(%rdx), %r14d
	cmpl	$-1999999, %r14d
	cmovll	%ecx, %r14d
	cmpl	$2000000, %r14d
	cmovgel	%eax, %r14d
	movl	28(%rdx), %r15d
	cmpl	$-1999999, %r15d
	cmovll	%ecx, %r15d
	cmpl	$2000000, %r15d
	cmovgel	%eax, %r15d
	movl	32(%rdx), %edx
	cmpl	$-1999999, %edx
	cmovgel	%edx, %ecx
	cmpl	$2000000, %ecx
	cmovgel	%eax, %ecx
	cmpq	$4, %rsi
	jb	.LBB0_25
	movq	%rsi, %rax
	shrq	$2, %rax
	movq	%rax, -120(%rsp)
	cmpq	$16, %rsi
	jae	.LBB0_3
	xorl	%r12d, %r12d
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$70368744177648, %r9
	vmovd	-100(%rsp), %xmm0
	vmovd	-104(%rsp), %xmm1
	vmovd	-108(%rsp), %xmm2
	vmovd	-112(%rsp), %xmm3
	vmovd	%ebx, %xmm4
	vmovd	%ebp, %xmm5
	vmovd	%r14d, %xmm6
	vmovd	%r15d, %xmm7
	vmovd	%ecx, %xmm8
	cmpq	$64, %rsi
	jae	.LBB0_5
	xorl	%r12d, %r12d
	jmp	.LBB0_9
.LBB0_5:
	movq	-120(%rsp), %r12
	andq	%r9, %r12
	vmovdqa	%xmm0, 48(%rsp)
	vpbroadcastd	%xmm0, %ymm0
	vmovdqu	%ymm0, 160(%rsp)
	vmovdqa	%xmm1, 32(%rsp)
	vpbroadcastd	%xmm1, %ymm0
	vmovdqu	%ymm0, 128(%rsp)
	vmovdqa	%xmm2, 16(%rsp)
	vpbroadcastd	%xmm2, %ymm0
	vmovdqu	%ymm0, 96(%rsp)
	vmovdqa	%xmm3, (%rsp)
	vpbroadcastd	%xmm3, %ymm0
	vmovdqu	%ymm0, 64(%rsp)
	vmovdqa	%xmm4, -16(%rsp)
	vpbroadcastd	%xmm4, %ymm0
	vmovdqu	%ymm0, 416(%rsp)
	vmovdqa	%xmm5, -32(%rsp)
	vpbroadcastd	%xmm5, %ymm0
	vmovdqu	%ymm0, 384(%rsp)
	vmovdqa	%xmm6, -48(%rsp)
	vpbroadcastd	%xmm6, %ymm0
	vmovdqu	%ymm0, 352(%rsp)
	vmovdqa	%xmm7, -64(%rsp)
	vpbroadcastd	%xmm7, %ymm0
	vmovdqu	%ymm0, 320(%rsp)
	vmovdqa	%xmm8, -80(%rsp)
	vpbroadcastd	%xmm8, %ymm0
	vmovdqu	%ymm0, 288(%rsp)
	movq	%rsi, %rdx
	movabsq	$281474976710592, %rsi
	movq	%rdx, %rax
	andq	%rdx, %rsi
	xorl	%r13d, %r13d
	vbroadcastss	.LCPI0_8(%rip), %ymm0
	vmovups	%ymm0, 256(%rsp)
	vpbroadcastd	.LCPI0_9(%rip), %ymm0
	vmovdqu	%ymm0, 224(%rsp)
	.p2align	4
.LBB0_6:
	vmovdqu	(%rdi,%r13), %ymm4
	vmovdqu	32(%rdi,%r13), %ymm2
	vpbroadcastd	.LCPI0_17(%rip), %ymm1
	vpshufb	%ymm1, %ymm4, %ymm0
	vextracti128	$1, %ymm0, %xmm5
	vpunpckldq	%xmm5, %xmm0, %xmm9
	vpshufb	%ymm1, %ymm2, %ymm0
	vmovdqa	.LCPI0_1(%rip), %xmm1
	vmovdqa	%ymm1, %ymm3
	vpermd	%ymm0, %ymm1, %ymm0
	vpblendd	$12, %xmm0, %xmm9, %xmm0
	vpbroadcastd	.LCPI0_18(%rip), %ymm1
	vpshufb	%ymm1, %ymm4, %ymm5
	vextracti128	$1, %ymm5, %xmm6
	vpunpckldq	%xmm6, %xmm5, %xmm11
	vpshufb	%ymm1, %ymm2, %ymm5
	vpermd	%ymm5, %ymm3, %ymm5
	vpblendd	$12, %xmm5, %xmm11, %xmm6
	vpbroadcastd	.LCPI0_19(%rip), %ymm1
	vpshufb	%ymm1, %ymm4, %ymm5
	vextracti128	$1, %ymm5, %xmm10
	vpunpckldq	%xmm10, %xmm5, %xmm13
	vpshufb	%ymm1, %ymm2, %ymm5
	vpermd	%ymm5, %ymm3, %ymm5
	vpblendd	$12, %xmm5, %xmm13, %xmm5
	vpbroadcastd	.LCPI0_20(%rip), %ymm1
	vpshufb	%ymm1, %ymm4, %ymm4
	vextracti128	$1, %ymm4, %xmm10
	vpunpckldq	%xmm10, %xmm4, %xmm1
	vmovdqa	%xmm1, -96(%rsp)
	vpminub	%xmm5, %xmm6, %xmm10
	vpminub	%xmm0, %xmm10, %xmm10
	vpmaxub	%xmm5, %xmm6, %xmm12
	vpmaxub	%xmm0, %xmm12, %xmm12
	vpminub	%xmm6, %xmm0, %xmm14
	vpmaxub	%xmm6, %xmm0, %xmm15
	vpminub	%xmm5, %xmm15, %xmm15
	vpmaxub	%xmm15, %xmm14, %xmm14
	vpmovzxbw	%xmm12, %ymm12
	vpmovzxbw	%xmm14, %ymm14
	vpsubw	%ymm14, %ymm12, %ymm12
	vpmovzxbw	%xmm10, %ymm10
	vpsubw	%ymm10, %ymm14, %ymm10
	vpmaxsw	%ymm10, %ymm12, %ymm15
	vpmovzxbd	%xmm9, %ymm10
	vpand	.LCPI0_5(%rip), %ymm2, %ymm9
	vmovdqu	160(%rsp), %ymm1
	vpmulld	%ymm10, %ymm1, %ymm14
	vpmulld	%ymm9, %ymm1, %ymm1
	vpmovzxbd	%xmm11, %ymm12
	vpshufb	.LCPI0_6(%rip), %ymm2, %ymm11
	vmovdqu	%ymm2, 192(%rsp)
	vmovdqu	128(%rsp), %ymm4
	vpmulld	%ymm12, %ymm4, %ymm3
	vpaddd	%ymm3, %ymm14, %ymm3
	vpmulld	%ymm11, %ymm4, %ymm14
	vpaddd	%ymm1, %ymm14, %ymm1
	vpmovzxbd	%xmm13, %ymm14
	vpshufb	.LCPI0_7(%rip), %ymm2, %ymm13
	vmovdqu	96(%rsp), %ymm4
	vpmulld	%ymm14, %ymm4, %ymm8
	vpaddd	%ymm3, %ymm8, %ymm3
	vpmulld	%ymm13, %ymm4, %ymm8
	vpaddd	%ymm1, %ymm8, %ymm1
	vpsrld	$16, %ymm3, %ymm3
	vpsrld	$16, %ymm1, %ymm1
	vpackusdw	%ymm1, %ymm3, %ymm1
	vpermq	$216, %ymm1, %ymm1
	vpmovzxbw	%xmm0, %ymm3
	vpsubw	%ymm3, %ymm1, %ymm0
	vpmovsxwd	%xmm0, %ymm1
	vextracti128	$1, %ymm0, %xmm0
	vpmovsxwd	%xmm0, %ymm8
	vextracti128	$1, %ymm15, %xmm0
	vpmovzxwd	%xmm0, %ymm0
	vpmovzxwd	%xmm15, %ymm15
	vmovdqu	256(%rsp), %ymm4
	vpmaddwd	%ymm4, %ymm15, %ymm15
	vpmaddwd	%ymm4, %ymm0, %ymm2
	vpmulld	%ymm8, %ymm2, %ymm8
	vpmulld	%ymm1, %ymm15, %ymm1
	vmovdqu	224(%rsp), %ymm0
	vpaddd	%ymm0, %ymm1, %ymm1
	vpaddd	%ymm0, %ymm8, %ymm8
	vpsrld	$16, %ymm8, %ymm8
	vpsrld	$16, %ymm1, %ymm1
	vpackusdw	%ymm8, %ymm1, %ymm1
	vpermq	$216, %ymm1, %ymm1
	vpaddw	%ymm3, %ymm1, %ymm1
	vmovdqu	64(%rsp), %ymm4
	vpmulld	%ymm10, %ymm4, %ymm3
	vpmulld	%ymm9, %ymm4, %ymm8
	vmovdqu	416(%rsp), %ymm7
	vpmulld	%ymm12, %ymm7, %ymm4
	vpaddd	%ymm3, %ymm4, %ymm3
	vpmulld	%ymm11, %ymm7, %ymm4
	vpaddd	%ymm4, %ymm8, %ymm4
	vmovdqu	384(%rsp), %ymm7
	vpmulld	%ymm14, %ymm7, %ymm8
	vpaddd	%ymm3, %ymm8, %ymm3
	vpmulld	%ymm13, %ymm7, %ymm8
	vpaddd	%ymm4, %ymm8, %ymm4
	vpsrld	$16, %ymm3, %ymm3
	vpsrld	$16, %ymm4, %ymm4
	vpackusdw	%ymm4, %ymm3, %ymm3
	vpermq	$216, %ymm3, %ymm3
	vpmovzxbw	%xmm6, %ymm4
	vpsubw	%ymm4, %ymm3, %ymm3
	vpmovsxwd	%xmm3, %ymm6
	vextracti128	$1, %ymm3, %xmm3
	vpmovsxwd	%xmm3, %ymm3
	vpmulld	%ymm3, %ymm2, %ymm3
	vpmulld	%ymm6, %ymm15, %ymm6
	vpaddd	%ymm0, %ymm6, %ymm6
	vpaddd	%ymm0, %ymm3, %ymm3
	vpsrld	$16, %ymm3, %ymm3
	vpsrld	$16, %ymm6, %ymm6
	vpackusdw	%ymm3, %ymm6, %ymm3
	vpermq	$216, %ymm3, %ymm3
	vpaddw	%ymm4, %ymm3, %ymm3
	vpackuswb	%ymm3, %ymm1, %ymm6
	vmovdqu	352(%rsp), %ymm4
	vpmulld	%ymm10, %ymm4, %ymm1
	vmovdqu	320(%rsp), %ymm7
	vpmulld	%ymm12, %ymm7, %ymm3
	vpaddd	%ymm1, %ymm3, %ymm1
	vpmulld	%ymm9, %ymm4, %ymm3
	vpmulld	%ymm11, %ymm7, %ymm4
	vpaddd	%ymm3, %ymm4, %ymm3
	vmovdqu	288(%rsp), %ymm7
	vpmulld	%ymm14, %ymm7, %ymm4
	vpaddd	%ymm4, %ymm1, %ymm1
	vpmulld	%ymm13, %ymm7, %ymm4
	vpaddd	%ymm4, %ymm3, %ymm3
	vpsrld	$16, %ymm1, %ymm1
	vpsrld	$16, %ymm3, %ymm3
	vpackusdw	%ymm3, %ymm1, %ymm1
	vpermq	$216, %ymm1, %ymm1
	vpmovzxbw	%xmm5, %ymm3
	vpsubw	%ymm3, %ymm1, %ymm1
	vextracti128	$1, %ymm1, %xmm4
	vpmovsxwd	%xmm4, %ymm4
	vpmulld	%ymm4, %ymm2, %ymm2
	vpmovsxwd	%xmm1, %ymm1
	vpmulld	%ymm1, %ymm15, %ymm1
	vpaddd	%ymm0, %ymm1, %ymm1
	vpaddd	%ymm0, %ymm2, %ymm0
	vpsrld	$16, %ymm0, %ymm0
	vpsrld	$16, %ymm1, %ymm1
	vpackusdw	%ymm0, %ymm1, %ymm0
	vpermq	$216, %ymm0, %ymm0
	vpaddw	%ymm3, %ymm0, %ymm0
	vextracti128	$1, %ymm0, %xmm1
	vpackuswb	%xmm1, %xmm0, %xmm0
	vpermq	$216, %ymm6, %ymm1
	vextracti128	$1, %ymm1, %xmm3
	vpunpcklbw	%xmm3, %xmm1, %xmm4
	vpunpckhbw	%xmm3, %xmm1, %xmm1
	vmovdqu	192(%rsp), %ymm2
	vpshufb	.LCPI0_4(%rip), %ymm2, %ymm2
	vmovdqa	.LCPI0_1(%rip), %xmm3
	vpermd	%ymm2, %ymm3, %ymm2
	vpunpcklbw	-96(%rsp), %xmm0, %xmm3
	vpunpckhbw	%xmm2, %xmm0, %xmm0
	vpunpcklwd	%xmm3, %xmm4, %xmm2
	vpunpckhwd	%xmm3, %xmm4, %xmm3
	vpunpcklwd	%xmm0, %xmm1, %xmm4
	vpunpckhwd	%xmm0, %xmm1, %xmm0
	vmovdqu	%xmm0, 48(%r8,%r13)
	vmovdqu	%xmm4, 32(%r8,%r13)
	vmovdqu	%xmm3, 16(%r8,%r13)
	vmovdqu	%xmm2, (%r8,%r13)
	addq	$64, %r13
	cmpq	%r13, %rsi
	jne	.LBB0_6
	cmpq	%r12, -120(%rsp)
	vmovdqa	48(%rsp), %xmm0
	vmovdqa	32(%rsp), %xmm1
	vmovdqa	16(%rsp), %xmm2
	vmovdqa	(%rsp), %xmm3
	vmovdqa	-16(%rsp), %xmm4
	vmovdqa	-32(%rsp), %xmm5
	vmovdqa	-48(%rsp), %xmm6
	vmovdqa	-64(%rsp), %xmm7
	vmovdqa	-80(%rsp), %xmm8
	je	.LBB0_25
	testb	$48, %al
	je	.LBB0_12
.LBB0_9:
	movq	%r12, %rax
	addq	$12, %r9
	movq	%r9, %r12
	andq	-120(%rsp), %r12
	vpbroadcastd	%xmm0, %xmm0
	vmovdqa	%xmm0, -96(%rsp)
	vpbroadcastd	%xmm1, %xmm0
	vmovdqa	%xmm0, 192(%rsp)
	vpbroadcastd	%xmm2, %xmm0
	vmovdqa	%xmm0, 160(%rsp)
	vpbroadcastd	%xmm3, %xmm0
	vmovdqa	%xmm0, 128(%rsp)
	vpbroadcastd	%xmm4, %xmm0
	vmovdqa	%xmm0, 96(%rsp)
	vpbroadcastd	%xmm5, %xmm0
	vmovdqa	%xmm0, 64(%rsp)
	vpbroadcastd	%xmm6, %xmm6
	vpbroadcastd	%xmm7, %xmm7
	vpbroadcastd	%xmm8, %xmm8
	vpbroadcastd	.LCPI0_9(%rip), %xmm13
	vpxor	%xmm14, %xmm14, %xmm14
	vmovdqa	.LCPI0_14(%rip), %xmm15
	.p2align	4
.LBB0_10:
	vmovdqu	(%rdi,%rax,4), %xmm11
	vpshufb	.LCPI0_10(%rip), %xmm11, %xmm2
	vpshufb	.LCPI0_11(%rip), %xmm11, %xmm9
	vpshufb	.LCPI0_12(%rip), %xmm11, %xmm12
	vpminub	%xmm12, %xmm9, %xmm0
	vpminub	%xmm0, %xmm2, %xmm0
	vpmaxub	%xmm12, %xmm9, %xmm1
	vpmaxub	%xmm1, %xmm2, %xmm1
	vpminub	%xmm2, %xmm9, %xmm10
	vpmaxub	%xmm2, %xmm9, %xmm3
	vpminub	%xmm3, %xmm12, %xmm3
	vpmaxub	%xmm3, %xmm10, %xmm3
	vpmovzxbw	%xmm1, %xmm1
	vpmovzxbw	%xmm3, %xmm3
	vpsubw	%xmm3, %xmm1, %xmm1
	vpmovzxbw	%xmm0, %xmm0
	vpsubw	%xmm0, %xmm3, %xmm0
	vpmaxsw	%xmm0, %xmm1, %xmm3
	vpmovzxbd	%xmm2, %xmm10
	vpmulld	-96(%rsp), %xmm10, %xmm1
	vpmovzxbd	%xmm9, %xmm0
	vpmulld	192(%rsp), %xmm0, %xmm4
	vpaddd	%xmm1, %xmm4, %xmm4
	vpmovzxbd	%xmm12, %xmm1
	vpmulld	160(%rsp), %xmm1, %xmm5
	vpaddd	%xmm5, %xmm4, %xmm4
	vpsrld	$16, %xmm4, %xmm4
	vpackusdw	%xmm4, %xmm4, %xmm4
	vpmovzxbw	%xmm2, %xmm5
	vpsubw	%xmm5, %xmm4, %xmm2
	vpmovsxwd	%xmm2, %xmm4
	vpmovzxwd	%xmm3, %xmm2
	vpmaddwd	.LCPI0_13(%rip), %xmm2, %xmm2
	vpmulld	%xmm4, %xmm2, %xmm3
	vpaddd	%xmm3, %xmm13, %xmm3
	vpsrld	$16, %xmm3, %xmm3
	vpackusdw	%xmm3, %xmm3, %xmm3
	vpaddw	%xmm5, %xmm3, %xmm3
	vpmulld	128(%rsp), %xmm10, %xmm4
	vpmulld	96(%rsp), %xmm0, %xmm5
	vpaddd	%xmm4, %xmm5, %xmm4
	vpmulld	64(%rsp), %xmm1, %xmm5
	vpaddd	%xmm5, %xmm4, %xmm4
	vpsrld	$16, %xmm4, %xmm4
	vpackusdw	%xmm4, %xmm4, %xmm4
	vpmovzxbw	%xmm9, %xmm5
	vpsubw	%xmm5, %xmm4, %xmm4
	vpmovsxwd	%xmm4, %xmm4
	vpmulld	%xmm4, %xmm2, %xmm4
	vpaddd	%xmm4, %xmm13, %xmm4
	vpsrld	$16, %xmm4, %xmm4
	vpackusdw	%xmm4, %xmm4, %xmm4
	vpaddw	%xmm5, %xmm4, %xmm4
	vpmaxsw	%xmm3, %xmm14, %xmm3
	vpminsw	%xmm3, %xmm15, %xmm3
	vpmaxsw	%xmm4, %xmm14, %xmm4
	vpminsw	%xmm4, %xmm15, %xmm4
	vpackuswb	%xmm4, %xmm3, %xmm3
	vpmulld	%xmm10, %xmm6, %xmm4
	vpmulld	%xmm0, %xmm7, %xmm0
	vpaddd	%xmm4, %xmm0, %xmm0
	vpmulld	%xmm1, %xmm8, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vpsrld	$16, %xmm0, %xmm0
	vpackusdw	%xmm0, %xmm0, %xmm0
	vpmovzxbw	%xmm12, %xmm1
	vpsubw	%xmm1, %xmm0, %xmm0
	vpmovsxwd	%xmm0, %xmm0
	vpmulld	%xmm0, %xmm2, %xmm0
	vpaddd	%xmm0, %xmm13, %xmm0
	vpsrld	$16, %xmm0, %xmm0
	vpackusdw	%xmm0, %xmm0, %xmm0
	vpaddw	%xmm1, %xmm0, %xmm0
	vpackuswb	%xmm0, %xmm0, %xmm0
	vpshufb	.LCPI0_16(%rip), %xmm11, %xmm1
	vpunpcklbw	%xmm1, %xmm0, %xmm0
	vpshufb	.LCPI0_15(%rip), %xmm3, %xmm1
	vpunpcklwd	%xmm0, %xmm1, %xmm0
	vmovdqu	%xmm0, (%r8,%rax,4)
	addq	$4, %rax
	cmpq	%rax, %r12
	jne	.LBB0_10
.LBB0_11:
	cmpq	%r12, -120(%rsp)
	je	.LBB0_25
.LBB0_12:
	movzbl	1(%rdi,%r12,4), %r11d
	movzbl	2(%rdi,%r12,4), %esi
	cmpb	%sil, %r11b
	movl	%esi, %eax
	cmovbw	%r11w, %ax
	movl	%esi, %r9d
	cmovaw	%r11w, %r9w
	movzbl	(%rdi,%r12,4), %edx
	cmpb	%al, %dl
	cmovbl	%edx, %eax
	cmpb	%r9b, %dl
	cmoval	%edx, %r9d
	cmpb	%r11b, %dl
	movl	%r11d, %r13d
	cmovbw	%dx, %r13w
	movl	%r11d, %r10d
	cmovaw	%dx, %r10w
	cmpb	%sil, %r10b
	cmovael	%esi, %r10d
	cmpb	%r10b, %r13b
	cmovbel	%r10d, %r13d
	movzwl	%r9w, %r9d
	movzwl	%r13w, %r10d
	subl	%r10d, %r9d
	movzwl	%ax, %eax
	subl	%eax, %r10d
	cmpw	%r10w, %r9w
	cmovgl	%r9d, %r10d
	movl	-100(%rsp), %eax
	imull	%edx, %eax
	movl	-104(%rsp), %r9d
	imull	%r11d, %r9d
	addl	%eax, %r9d
	movl	-108(%rsp), %eax
	imull	%esi, %eax
	addl	%r9d, %eax
	shrl	$16, %eax
	subl	%edx, %eax
	movswl	%ax, %r9d
	movswl	%r10w, %r10d
	movl	%r10d, %eax
	shll	$8, %eax
	addl	%r10d, %eax
	imull	%eax, %r9d
	addl	$32896, %r9d
	shrl	$16, %r9d
	addl	%edx, %r9d
	testw	%r9w, %r9w
	jg	.LBB0_14
	xorl	%r9d, %r9d
.LBB0_14:
	movswl	%r9w, %r10d
	cmpl	$255, %r10d
	jl	.LBB0_16
	movl	$255, %r9d
.LBB0_16:
	movb	%r9b, (%r8,%r12,4)
	movl	-112(%rsp), %r9d
	imull	%edx, %r9d
	movl	%ebx, %r10d
	imull	%r11d, %r10d
	addl	%r9d, %r10d
	movl	%ebp, %r9d
	imull	%esi, %r9d
	addl	%r10d, %r9d
	shrl	$16, %r9d
	subl	%r11d, %r9d
	movswl	%r9w, %r9d
	imull	%eax, %r9d
	addl	$32896, %r9d
	shrl	$16, %r9d
	addl	%r11d, %r9d
	testw	%r9w, %r9w
	jg	.LBB0_18
	xorl	%r9d, %r9d
.LBB0_18:
	movswl	%r9w, %r10d
	cmpl	$255, %r10d
	jl	.LBB0_20
	movl	$255, %r9d
.LBB0_20:
	movb	%r9b, 1(%r8,%r12,4)
	imull	%r14d, %edx
	imull	%r15d, %r11d
	addl	%edx, %r11d
	movl	%ecx, %edx
	imull	%esi, %edx
	addl	%r11d, %edx
	shrl	$16, %edx
	subl	%esi, %edx
	movswl	%dx, %edx
	imull	%edx, %eax
	addl	$32896, %eax
	shrl	$16, %eax
	addl	%esi, %eax
	testw	%ax, %ax
	jg	.LBB0_22
	xorl	%eax, %eax
.LBB0_22:
	movswl	%ax, %edx
	cmpl	$255, %edx
	jl	.LBB0_24
	movl	$255, %eax
.LBB0_24:
	movb	%al, 2(%r8,%r12,4)
	movzbl	3(%rdi,%r12,4), %eax
	movb	%al, 3(%r8,%r12,4)
	incq	%r12
	jmp	.LBB0_11
.LBB0_25:
	addq	$456, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_huesat4_avx2, .Lfunc_end0-ouro_huesat4_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
