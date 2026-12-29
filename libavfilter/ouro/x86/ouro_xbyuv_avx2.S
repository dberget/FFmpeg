/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.byte	0
	.byte	1
	.byte	2
	.byte	3
	.byte	4
	.byte	5
	.byte	6
	.byte	7
	.byte	8
	.byte	9
	.byte	10
	.byte	11
	.byte	12
	.byte	13
	.byte	14
	.byte	15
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
.LCPI0_1:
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
.LCPI0_3:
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
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_2:
	.short	299
	.short	0
.LCPI0_4:
	.short	587
	.short	0
.LCPI0_5:
	.byte	255
	.byte	0
	.byte	0
	.byte	0
.LCPI0_6:
	.short	114
	.short	0
.LCPI0_7:
	.long	67109
.LCPI0_8:
	.short	169
	.short	0
.LCPI0_9:
	.short	500
	.short	0
.LCPI0_12:
	.short	81
	.short	0
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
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
	.byte	128
	.byte	128
	.byte	128
	.byte	128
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
.LCPI0_13:
	.byte	0
	.byte	4
	.byte	8
	.byte	12
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.text
	.globl	ouro_xbyuv_avx2
	.p2align	4
	.type	ouro_xbyuv_avx2,@function
ouro_xbyuv_avx2:
	cmpq	$32, %rsi
	jb	.LBB0_7
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$56, %rsp
	movq	128(%rsp), %rax
	movq	112(%rsp), %rcx
	shrq	$5, %rsi
	movslq	(%rcx), %rcx
	leaq	(%rax,%rcx), %r9
	leaq	(%rax,%rcx,2), %r10
	leaq	(%r8,%rcx,2), %r11
	addq	%r8, %rcx
	xorl	%ebx, %ebx
	vbroadcastss	.LCPI0_2(%rip), %ymm0
	vmovups	%ymm0, -16(%rsp)
	vbroadcastss	.LCPI0_4(%rip), %ymm0
	vmovups	%ymm0, -48(%rsp)
	vpbroadcastd	.LCPI0_5(%rip), %ymm6
	vbroadcastss	.LCPI0_6(%rip), %ymm0
	vmovups	%ymm0, -80(%rsp)
	vpbroadcastd	.LCPI0_7(%rip), %ymm8
	vpbroadcastd	.LCPI0_8(%rip), %ymm0
	vmovdqu	%ymm0, 16(%rsp)
	vpbroadcastd	.LCPI0_9(%rip), %ymm10
	vmovdqa	.LCPI0_1(%rip), %ymm12
	vmovdqa	.LCPI0_3(%rip), %ymm9
	jmp	.LBB0_2
	.p2align	4
.LBB0_4:
	vmovups	(%r8,%rbx), %ymm0
	vmovups	%ymm0, (%rax,%rbx)
	vmovups	(%rcx,%rbx), %ymm0
	vmovups	%ymm0, (%r9,%rbx)
	vmovdqu	(%r11,%rbx), %ymm0
	vmovdqu	%ymm0, (%r10,%rbx)
	addq	$32, %rbx
	decq	%rsi
	je	.LBB0_6
.LBB0_2:
	vmovdqu	(%rdi,%rbx,4), %ymm0
	vmovdqu	32(%rdi,%rbx,4), %ymm1
	vmovdqu	64(%rdi,%rbx,4), %ymm2
	vpcmpeqd	32(%rdx,%rbx,4), %ymm1, %ymm1
	vpcmpeqd	(%rdx,%rbx,4), %ymm0, %ymm0
	vpackssdw	%ymm1, %ymm0, %ymm0
	vpcmpeqd	%ymm4, %ymm4, %ymm4
	vpxor	%ymm4, %ymm0, %ymm0
	vextracti128	$1, %ymm0, %xmm1
	vpacksswb	%xmm1, %xmm0, %xmm0
	vpcmpeqd	64(%rdx,%rbx,4), %ymm2, %ymm1
	vpshufd	$216, %xmm0, %xmm0
	vpxor	%ymm4, %ymm1, %ymm1
	vextracti128	$1, %ymm1, %xmm2
	vpackssdw	%xmm2, %xmm1, %xmm1
	vmovdqu	96(%rdi,%rbx,4), %xmm2
	vpcmpeqd	96(%rdx,%rbx,4), %xmm2, %xmm2
	vpackssdw	%xmm2, %xmm2, %xmm2
	vpcmpeqd	%xmm4, %xmm4, %xmm4
	vpxor	%xmm4, %xmm2, %xmm2
	vpacksswb	%xmm2, %xmm2, %xmm2
	vinserti128	$1, %xmm1, %ymm0, %ymm0
	vpshufb	.LCPI0_0(%rip), %ymm0, %ymm0
	vinserti128	$1, %xmm2, %ymm0, %ymm1
	vpblendd	$192, %ymm1, %ymm0, %ymm0
	vpsllw	$7, %ymm0, %ymm0
	vpmovmskb	%ymm0, %ebp
	andl	$268435455, %ebp
	vmovdqu	112(%rdi,%rbx,4), %xmm0
	vpcmpeqd	112(%rdx,%rbx,4), %xmm0, %xmm0
	popcntl	%ebp, %ebp
	vmovmskps	%xmm0, %r14d
	xorl	$15, %r14d
	movl	%r14d, %r15d
	shrb	$3, %r15b
	movl	%r14d, %r12d
	andb	$4, %r12b
	shrb	$2, %r12b
	movl	%r14d, %r13d
	andb	$2, %r13b
	shrb	%r13b
	addb	%r12b, %r13b
	andb	$1, %r14b
	addb	%r13b, %r14b
	addb	%bpl, %r14b
	orb	%r15b, %r14b
	je	.LBB0_4
	vmovdqu	(%rdi,%rbx,4), %ymm0
	vpshufb	%ymm12, %ymm0, %ymm1
	vmovdqu	-16(%rsp), %ymm3
	vpmaddwd	%ymm3, %ymm1, %ymm1
	vpsrlw	$8, %ymm0, %ymm2
	vmovdqu	-48(%rsp), %ymm5
	vpmaddwd	%ymm5, %ymm2, %ymm2
	vpand	%ymm6, %ymm0, %ymm0
	vmovdqu	-80(%rsp), %ymm4
	vpmaddwd	%ymm4, %ymm0, %ymm0
	vpaddd	%ymm0, %ymm2, %ymm0
	vpaddd	%ymm1, %ymm0, %ymm0
	vpsrld	$3, %ymm0, %ymm0
	vpmulld	%ymm8, %ymm0, %ymm0
	vpsrld	$23, %ymm0, %ymm0
	vextracti128	$1, %ymm0, %xmm1
	vpackusdw	%xmm1, %xmm0, %xmm0
	vpackuswb	%xmm0, %xmm0, %xmm0
	vmovq	%xmm0, (%rax,%rbx)
	vmovdqu	32(%rdi,%rbx,4), %ymm0
	vpshufb	%ymm12, %ymm0, %ymm1
	vpmaddwd	%ymm3, %ymm1, %ymm1
	vpsrlw	$8, %ymm0, %ymm2
	vpmaddwd	%ymm5, %ymm2, %ymm2
	vpand	%ymm6, %ymm0, %ymm0
	vpmaddwd	%ymm4, %ymm0, %ymm0
	vpaddd	%ymm0, %ymm2, %ymm0
	vpaddd	%ymm1, %ymm0, %ymm0
	vpsrld	$3, %ymm0, %ymm0
	vpmulld	%ymm8, %ymm0, %ymm0
	vpsrld	$23, %ymm0, %ymm0
	vextracti128	$1, %ymm0, %xmm1
	vpackusdw	%xmm1, %xmm0, %xmm0
	vpackuswb	%xmm0, %xmm0, %xmm0
	vmovq	%xmm0, 8(%rax,%rbx)
	vmovdqu	64(%rdi,%rbx,4), %ymm0
	vpshufb	%ymm12, %ymm0, %ymm1
	vpmaddwd	%ymm3, %ymm1, %ymm1
	vpsrlw	$8, %ymm0, %ymm2
	vpmaddwd	%ymm5, %ymm2, %ymm2
	vpand	%ymm6, %ymm0, %ymm0
	vpmaddwd	%ymm4, %ymm0, %ymm0
	vpaddd	%ymm0, %ymm2, %ymm0
	vpaddd	%ymm1, %ymm0, %ymm0
	vpsrld	$3, %ymm0, %ymm0
	vpmulld	%ymm8, %ymm0, %ymm0
	vmovdqu	(%rdi,%rbx,4), %ymm1
	vpshufb	%ymm9, %ymm1, %ymm2
	vmovdqu	16(%rsp), %ymm11
	vpmaddwd	%ymm2, %ymm11, %ymm4
	vpand	%ymm6, %ymm1, %ymm5
	vpmaddwd	%ymm5, %ymm10, %ymm5
	vpaddd	%ymm5, %ymm4, %ymm4
	vpshufb	%ymm12, %ymm1, %ymm1
	vpmaddwd	%ymm1, %ymm11, %ymm1
	vpmaddwd	%ymm2, %ymm10, %ymm2
	vpaddd	%ymm2, %ymm1, %ymm1
	vpminud	%ymm1, %ymm4, %ymm2
	vpmaxud	%ymm1, %ymm4, %ymm5
	vpsubd	%ymm2, %ymm5, %ymm2
	vpsrld	$3, %ymm2, %ymm2
	vpmulld	%ymm8, %ymm2, %ymm2
	vpsrld	$23, %ymm2, %ymm2
	vextracti128	$1, %ymm2, %xmm5
	vmovd	.LCPI0_13(%rip), %xmm3
	vpshufb	%xmm3, %xmm5, %xmm5
	vpshufb	%xmm3, %xmm2, %xmm2
	vpunpckldq	%xmm5, %xmm2, %xmm2
	vpcmpgtd	%ymm4, %ymm1, %ymm1
	vextracti128	$1, %ymm1, %xmm4
	vpackssdw	%xmm4, %xmm1, %xmm1
	vpacksswb	%xmm1, %xmm1, %xmm1
	vpxor	%xmm4, %xmm4, %xmm4
	vpsubb	%xmm2, %xmm4, %xmm4
	vpxor	%xmm7, %xmm7, %xmm7
	vpblendvb	%xmm1, %xmm4, %xmm2, %xmm1
	vmovdqa	%xmm1, -96(%rsp)
	vpsrld	$23, %ymm0, %ymm4
	vmovdqu	32(%rdi,%rbx,4), %ymm0
	vpshufb	%ymm9, %ymm0, %ymm1
	vpmaddwd	%ymm1, %ymm11, %ymm2
	vpand	%ymm6, %ymm0, %ymm5
	vpmaddwd	%ymm5, %ymm10, %ymm5
	vpaddd	%ymm5, %ymm2, %ymm2
	vpshufb	%ymm12, %ymm0, %ymm0
	vpmaddwd	%ymm0, %ymm11, %ymm0
	vpmaddwd	%ymm1, %ymm10, %ymm1
	vpaddd	%ymm1, %ymm0, %ymm0
	vpminud	%ymm0, %ymm2, %ymm1
	vpmaxud	%ymm0, %ymm2, %ymm5
	vpsubd	%ymm1, %ymm5, %ymm1
	vpsrld	$3, %ymm1, %ymm1
	vpmulld	%ymm8, %ymm1, %ymm1
	vpsrld	$23, %ymm1, %ymm1
	vextracti128	$1, %ymm1, %xmm5
	vpshufb	%xmm3, %xmm5, %xmm5
	vpshufb	%xmm3, %xmm1, %xmm1
	vpunpckldq	%xmm5, %xmm1, %xmm1
	vpcmpgtd	%ymm2, %ymm0, %ymm0
	vextracti128	$1, %ymm0, %xmm2
	vpackssdw	%xmm2, %xmm0, %xmm0
	vpacksswb	%xmm0, %xmm0, %xmm0
	vpsubb	%xmm1, %xmm7, %xmm2
	vpblendvb	%xmm0, %xmm2, %xmm1, %xmm0
	vmovdqa	%xmm0, -112(%rsp)
	vextracti128	$1, %ymm4, %xmm1
	vmovdqu	64(%rdi,%rbx,4), %ymm0
	vpshufb	%ymm9, %ymm0, %ymm2
	vpmaddwd	%ymm2, %ymm11, %ymm5
	vpand	%ymm6, %ymm0, %ymm15
	vpmaddwd	%ymm10, %ymm15, %ymm15
	vpaddd	%ymm5, %ymm15, %ymm5
	vpshufb	%ymm12, %ymm0, %ymm0
	vpmaddwd	%ymm0, %ymm11, %ymm0
	vpmaddwd	%ymm2, %ymm10, %ymm2
	vpaddd	%ymm2, %ymm0, %ymm0
	vpminud	%ymm0, %ymm5, %ymm2
	vpmaxud	%ymm0, %ymm5, %ymm15
	vpsubd	%ymm2, %ymm15, %ymm2
	vpsrld	$3, %ymm2, %ymm2
	vpmulld	%ymm8, %ymm2, %ymm2
	vpsrld	$23, %ymm2, %ymm2
	vextracti128	$1, %ymm2, %xmm15
	vpshufb	%xmm3, %xmm15, %xmm15
	vpshufb	%xmm3, %xmm2, %xmm2
	vpunpckldq	%xmm15, %xmm2, %xmm2
	vpcmpgtd	%ymm5, %ymm0, %ymm0
	vextracti128	$1, %ymm0, %xmm5
	vpackssdw	%xmm5, %xmm0, %xmm0
	vpacksswb	%xmm0, %xmm0, %xmm0
	vpsubb	%xmm2, %xmm7, %xmm5
	vpblendvb	%xmm0, %xmm5, %xmm2, %xmm2
	vmovdqu	96(%rdi,%rbx,4), %ymm0
	vpshufb	%ymm9, %ymm0, %ymm5
	vpmaddwd	%ymm5, %ymm11, %ymm15
	vpand	%ymm6, %ymm0, %ymm7
	vpmaddwd	%ymm7, %ymm10, %ymm7
	vpaddd	%ymm7, %ymm15, %ymm7
	vpshufb	%ymm12, %ymm0, %ymm0
	vpmaddwd	%ymm0, %ymm11, %ymm0
	vpmaddwd	%ymm5, %ymm10, %ymm5
	vpaddd	%ymm5, %ymm0, %ymm0
	vpminud	%ymm0, %ymm7, %ymm5
	vpmaxud	%ymm0, %ymm7, %ymm15
	vpsubd	%ymm5, %ymm15, %ymm5
	vpsrld	$3, %ymm5, %ymm5
	vpmulld	%ymm8, %ymm5, %ymm5
	vpsrld	$23, %ymm5, %ymm5
	vextracti128	$1, %ymm5, %xmm15
	vpshufb	%xmm3, %xmm15, %xmm15
	vpshufb	%xmm3, %xmm5, %xmm5
	vpunpckldq	%xmm15, %xmm5, %xmm5
	vpcmpgtd	%ymm7, %ymm0, %ymm0
	vextracti128	$1, %ymm0, %xmm7
	vpackssdw	%xmm7, %xmm0, %xmm0
	vpacksswb	%xmm0, %xmm0, %xmm0
	vpxor	%xmm14, %xmm14, %xmm14
	vpsubb	%xmm5, %xmm14, %xmm7
	vpblendvb	%xmm0, %xmm7, %xmm5, %xmm0
	vmovdqa	%xmm0, -128(%rsp)
	vmovdqu	(%rdi,%rbx,4), %ymm7
	vpshufb	%ymm12, %ymm7, %ymm5
	vpmaddwd	%ymm5, %ymm10, %ymm15
	vpbroadcastd	.LCPI0_12(%rip), %ymm5
	vpshufb	%ymm9, %ymm7, %ymm11
	vpmaddwd	%ymm5, %ymm11, %ymm13
	vpaddd	%ymm13, %ymm15, %ymm13
	vpmaddwd	%ymm10, %ymm11, %ymm11
	vpand	%ymm6, %ymm7, %ymm7
	vpmaddwd	%ymm5, %ymm7, %ymm7
	vpaddd	%ymm7, %ymm11, %ymm7
	vpminud	%ymm7, %ymm13, %ymm11
	vpmaxud	%ymm7, %ymm13, %ymm15
	vpsubd	%ymm11, %ymm15, %ymm11
	vpsrld	$3, %ymm11, %ymm11
	vpmulld	%ymm8, %ymm11, %ymm11
	vpsrld	$23, %ymm11, %ymm11
	vextracti128	$1, %ymm11, %xmm15
	vpshufb	%xmm3, %xmm15, %xmm15
	vpshufb	%xmm3, %xmm11, %xmm11
	vpunpckldq	%xmm15, %xmm11, %xmm11
	vpcmpgtd	%ymm13, %ymm7, %ymm7
	vextracti128	$1, %ymm7, %xmm13
	vpackssdw	%xmm13, %xmm7, %xmm7
	vpacksswb	%xmm7, %xmm7, %xmm7
	vpsubb	%xmm11, %xmm14, %xmm13
	vpxor	%xmm0, %xmm0, %xmm0
	vpblendvb	%xmm7, %xmm13, %xmm11, %xmm15
	vpackusdw	%xmm1, %xmm4, %xmm4
	vmovdqu	32(%rdi,%rbx,4), %ymm1
	vpshufb	%ymm12, %ymm1, %ymm7
	vpmaddwd	%ymm7, %ymm10, %ymm7
	vpshufb	%ymm9, %ymm1, %ymm11
	vpmaddwd	%ymm5, %ymm11, %ymm13
	vpaddd	%ymm7, %ymm13, %ymm7
	vpmaddwd	%ymm10, %ymm11, %ymm11
	vpand	%ymm6, %ymm1, %ymm1
	vpmaddwd	%ymm5, %ymm1, %ymm1
	vpaddd	%ymm1, %ymm11, %ymm1
	vpminud	%ymm1, %ymm7, %ymm11
	vpmaxud	%ymm1, %ymm7, %ymm13
	vpsubd	%ymm11, %ymm13, %ymm11
	vpsrld	$3, %ymm11, %ymm11
	vpmulld	%ymm8, %ymm11, %ymm11
	vpsrld	$23, %ymm11, %ymm11
	vextracti128	$1, %ymm11, %xmm13
	vpshufb	%xmm3, %xmm13, %xmm13
	vpshufb	%xmm3, %xmm11, %xmm11
	vpunpckldq	%xmm13, %xmm11, %xmm11
	vpcmpgtd	%ymm7, %ymm1, %ymm1
	vextracti128	$1, %ymm1, %xmm7
	vpackssdw	%xmm7, %xmm1, %xmm1
	vpacksswb	%xmm1, %xmm1, %xmm1
	vpsubb	%xmm11, %xmm0, %xmm7
	vpblendvb	%xmm1, %xmm7, %xmm11, %xmm1
	vpackuswb	%xmm4, %xmm4, %xmm7
	vmovdqu	64(%rdi,%rbx,4), %ymm4
	vpshufb	%ymm12, %ymm4, %ymm11
	vpmaddwd	%ymm10, %ymm11, %ymm11
	vpshufb	%ymm9, %ymm4, %ymm13
	vpmaddwd	%ymm5, %ymm13, %ymm14
	vpaddd	%ymm14, %ymm11, %ymm11
	vpmaddwd	%ymm10, %ymm13, %ymm13
	vpand	%ymm6, %ymm4, %ymm4
	vpmaddwd	%ymm5, %ymm4, %ymm4
	vpaddd	%ymm4, %ymm13, %ymm4
	vpminud	%ymm4, %ymm11, %ymm13
	vpmaxud	%ymm4, %ymm11, %ymm14
	vpsubd	%ymm13, %ymm14, %ymm13
	vpsrld	$3, %ymm13, %ymm13
	vpmulld	%ymm8, %ymm13, %ymm13
	vpsrld	$23, %ymm13, %ymm13
	vextracti128	$1, %ymm13, %xmm14
	vpshufb	%xmm3, %xmm14, %xmm14
	vpshufb	%xmm3, %xmm13, %xmm13
	vpunpckldq	%xmm14, %xmm13, %xmm13
	vpcmpgtd	%ymm11, %ymm4, %ymm4
	vextracti128	$1, %ymm4, %xmm11
	vpackssdw	%xmm11, %xmm4, %xmm4
	vpacksswb	%xmm4, %xmm4, %xmm4
	vpsubb	%xmm13, %xmm0, %xmm11
	vpblendvb	%xmm4, %xmm11, %xmm13, %xmm4
	vmovq	%xmm7, 16(%rax,%rbx)
	vmovdqu	96(%rdi,%rbx,4), %ymm7
	vpshufb	%ymm12, %ymm7, %ymm11
	vpmaddwd	%ymm10, %ymm11, %ymm11
	vpshufb	%ymm9, %ymm7, %ymm13
	vpmaddwd	%ymm5, %ymm13, %ymm14
	vpaddd	%ymm14, %ymm11, %ymm11
	vpmaddwd	%ymm10, %ymm13, %ymm13
	vpand	%ymm6, %ymm7, %ymm7
	vpmaddwd	%ymm5, %ymm7, %ymm5
	vpaddd	%ymm5, %ymm13, %ymm5
	vpminud	%ymm5, %ymm11, %ymm7
	vpmaxud	%ymm5, %ymm11, %ymm13
	vpsubd	%ymm7, %ymm13, %ymm7
	vpsrld	$3, %ymm7, %ymm7
	vpmulld	%ymm8, %ymm7, %ymm7
	vpsrld	$23, %ymm7, %ymm7
	vextracti128	$1, %ymm7, %xmm13
	vpshufb	%xmm3, %xmm13, %xmm13
	vpshufb	%xmm3, %xmm7, %xmm7
	vpunpckldq	%xmm13, %xmm7, %xmm7
	vpcmpgtd	%ymm11, %ymm5, %ymm5
	vextracti128	$1, %ymm5, %xmm11
	vpackssdw	%xmm11, %xmm5, %xmm5
	vpacksswb	%xmm5, %xmm5, %xmm5
	vpsubb	%xmm7, %xmm0, %xmm11
	vpblendvb	%xmm5, %xmm11, %xmm7, %xmm5
	vmovdqu	96(%rdi,%rbx,4), %ymm7
	vpsrlw	$8, %ymm7, %ymm11
	vpmaddwd	-48(%rsp), %ymm11, %ymm11
	vpand	%ymm6, %ymm7, %ymm13
	vpmaddwd	-80(%rsp), %ymm13, %ymm13
	vpaddd	%ymm13, %ymm11, %ymm11
	vpshufb	%ymm12, %ymm7, %ymm7
	vpmaddwd	-16(%rsp), %ymm7, %ymm7
	vpaddd	%ymm7, %ymm11, %ymm7
	vpsrld	$3, %ymm7, %ymm7
	vpmulld	%ymm8, %ymm7, %ymm7
	vpsrld	$23, %ymm7, %ymm7
	vextracti128	$1, %ymm7, %xmm11
	vpackusdw	%xmm11, %xmm7, %xmm7
	vpackuswb	%xmm7, %xmm7, %xmm7
	vmovq	%xmm7, 24(%rax,%rbx)
	vmovdqa	.LCPI0_11(%rip), %xmm3
	vpxor	-96(%rsp), %xmm3, %xmm7
	vmovq	%xmm7, (%r9,%rbx)
	vpxor	-112(%rsp), %xmm3, %xmm7
	vmovq	%xmm7, 8(%r9,%rbx)
	vpxor	%xmm3, %xmm2, %xmm2
	vmovq	%xmm2, 16(%r9,%rbx)
	vpxor	-128(%rsp), %xmm3, %xmm0
	vmovq	%xmm0, 24(%r9,%rbx)
	vpxor	%xmm3, %xmm15, %xmm0
	vmovq	%xmm0, (%r10,%rbx)
	vpxor	%xmm3, %xmm1, %xmm0
	vmovq	%xmm0, 8(%r10,%rbx)
	vpxor	%xmm3, %xmm4, %xmm0
	vmovq	%xmm0, 16(%r10,%rbx)
	vpxor	%xmm3, %xmm5, %xmm0
	vmovq	%xmm0, 24(%r10,%rbx)
	addq	$32, %rbx
	decq	%rsi
	jne	.LBB0_2
.LBB0_6:
	addq	$56, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_7:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_xbyuv_avx2, .Lfunc_end0-ouro_xbyuv_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
