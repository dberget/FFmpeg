/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.short	4095
	.short	4095
	.short	4095
	.short	4095
	.short	4095
	.short	4095
	.short	4095
	.short	4095
	.short	4095
	.short	4095
	.short	4095
	.short	4095
	.short	4095
	.short	4095
	.short	4095
	.short	4095
.LCPI0_1:
	.byte	0
	.byte	1
	.byte	4
	.byte	5
	.byte	8
	.byte	9
	.byte	12
	.byte	13
	.byte	8
	.byte	9
	.byte	12
	.byte	13
	.byte	12
	.byte	13
	.byte	14
	.byte	15
	.byte	16
	.byte	17
	.byte	20
	.byte	21
	.byte	24
	.byte	25
	.byte	28
	.byte	29
	.byte	24
	.byte	25
	.byte	28
	.byte	29
	.byte	28
	.byte	29
	.byte	30
	.byte	31
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_2:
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
.LCPI0_3:
	.byte	31
	.byte	31
	.byte	31
	.byte	31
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
.LCPI0_4:
	.byte	16
	.byte	16
	.byte	16
	.byte	16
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
.LCPI0_8:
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
	.section	.rodata,"a",@progbits
	.p2align	1, 0x0
.LCPI0_5:
	.byte	255
	.byte	0
.LCPI0_7:
	.short	4095
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_6:
	.long	31
	.text
	.globl	ouro_hqmix1_avx2
	.p2align	4
	.type	ouro_hqmix1_avx2,@function
ouro_hqmix1_avx2:
	cmpq	$32, %rsi
	jb	.LBB0_7
	pushq	%rbp
	pushq	%r14
	pushq	%rbx
	movq	96(%rsp), %rax
	movq	80(%rsp), %rcx
	movq	64(%rsp), %r9
	movq	48(%rsp), %r10
	movq	32(%rsp), %r11
	shrq	$5, %rsi
	movl	$32, %ebx
	vmovdqa	.LCPI0_3(%rip), %xmm4
	jmp	.LBB0_2
	.p2align	4
.LBB0_4:
	vpbroadcastw	.LCPI0_7(%rip), %ymm1
	vpand	-32(%r10,%rbx), %ymm1, %ymm7
	vpextrw	$0, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, (%rax)
	vpextrw	$1, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, 4(%rax)
	vpextrw	$2, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, 8(%rax)
	vpextrw	$3, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, 12(%rax)
	vpextrw	$4, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, 16(%rax)
	vpextrw	$5, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, 20(%rax)
	vpextrw	$6, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, 24(%rax)
	vpextrw	$7, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, 28(%rax)
	vextracti128	$1, %ymm7, %xmm7
	vpextrw	$0, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, 32(%rax)
	vpextrw	$1, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, 36(%rax)
	vpextrw	$2, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, 40(%rax)
	vpextrw	$3, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, 44(%rax)
	vpextrw	$4, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, 48(%rax)
	vpextrw	$5, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, 52(%rax)
	vpextrw	$6, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, 56(%rax)
	vpextrw	$7, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	vpand	(%r10,%rbx), %ymm1, %ymm7
	vpextrw	$0, %xmm7, %r14d
	movl	%ebp, 60(%rax)
	movl	(%r9,%r14,4), %ebp
	vpextrw	$1, %xmm7, %r14d
	movl	%ebp, 64(%rax)
	movl	(%r9,%r14,4), %ebp
	vpextrw	$2, %xmm7, %r14d
	movl	%ebp, 68(%rax)
	movl	(%r9,%r14,4), %ebp
	vpextrw	$3, %xmm7, %r14d
	movl	%ebp, 72(%rax)
	movl	(%r9,%r14,4), %ebp
	vpextrw	$4, %xmm7, %r14d
	movl	%ebp, 76(%rax)
	movl	(%r9,%r14,4), %ebp
	vpextrw	$5, %xmm7, %r14d
	movl	%ebp, 80(%rax)
	movl	(%r9,%r14,4), %ebp
	vpextrw	$6, %xmm7, %r14d
	movl	%ebp, 84(%rax)
	movl	(%r9,%r14,4), %ebp
	vpextrw	$7, %xmm7, %r14d
	movl	%ebp, 88(%rax)
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, 92(%rax)
	vextracti128	$1, %ymm7, %xmm7
	vpextrw	$0, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, 96(%rax)
	vpextrw	$1, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, 100(%rax)
	vpextrw	$2, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, 104(%rax)
	vpextrw	$3, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, 108(%rax)
	vpextrw	$4, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, 112(%rax)
	vpextrw	$5, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, 116(%rax)
	vpextrw	$6, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, 120(%rax)
	vpextrw	$7, %xmm7, %r14d
	movl	(%r9,%r14,4), %ebp
	movl	%ebp, 124(%rax)
	vmovdqu	(%rax), %ymm13
	vmovdqa	.LCPI0_1(%rip), %ymm5
	vpshufb	%ymm5, %ymm13, %ymm7
	vpermq	$232, %ymm7, %ymm7
	vmovdqu	-64(%rdi,%rbx,2), %ymm12
	vmovdqu	-64(%rdx,%rbx,2), %ymm11
	vmovdqu	-64(%r8,%rbx,2), %ymm10
	vmovdqu	-64(%r11,%rbx,2), %ymm9
	vmovdqu	16(%rax), %xmm8
	vmovd	.LCPI0_8(%rip), %xmm0
	vpshufb	%xmm0, %xmm8, %xmm8
	vpshufb	%xmm0, %xmm13, %xmm14
	vpunpckldq	%xmm8, %xmm14, %xmm8
	vpand	%xmm4, %xmm8, %xmm8
	vpsrld	$5, %ymm13, %ymm14
	vextracti128	$1, %ymm14, %xmm15
	vpshufb	%xmm0, %xmm15, %xmm15
	vpshufb	%xmm0, %xmm14, %xmm1
	vpunpckldq	%xmm15, %xmm1, %xmm1
	vpand	%xmm4, %xmm1, %xmm1
	vpaddb	%xmm1, %xmm8, %xmm1
	vpsrlw	$10, %xmm7, %xmm7
	vpackuswb	%xmm7, %xmm7, %xmm7
	vpand	%xmm4, %xmm7, %xmm15
	vpaddb	%xmm1, %xmm15, %xmm1
	vmovdqa	.LCPI0_4(%rip), %xmm5
	vpsubb	%xmm1, %xmm5, %xmm1
	vpmovsxbd	%xmm1, %ymm1
	vpbroadcastw	.LCPI0_5(%rip), %ymm7
	vpand	%ymm7, %ymm12, %ymm8
	vpmulld	%ymm1, %ymm8, %ymm2
	vpbroadcastd	.LCPI0_6(%rip), %ymm8
	vpand	%ymm8, %ymm13, %ymm13
	vpand	%ymm7, %ymm11, %ymm3
	vpmulld	%ymm13, %ymm3, %ymm3
	vpand	%ymm8, %ymm14, %ymm14
	vpand	%ymm7, %ymm10, %ymm6
	vpmulld	%ymm14, %ymm6, %ymm6
	vpaddd	%ymm3, %ymm6, %ymm3
	vpmovzxbd	%xmm15, %ymm6
	vpand	%ymm7, %ymm9, %ymm15
	vpmulld	%ymm6, %ymm15, %ymm15
	vpaddd	%ymm3, %ymm15, %ymm3
	vpaddd	%ymm2, %ymm3, %ymm2
	vpsrld	$4, %ymm2, %ymm2
	vpsrlw	$8, %ymm12, %ymm3
	vpmulld	%ymm1, %ymm3, %ymm1
	vpsrlw	$8, %ymm11, %ymm3
	vpmulld	%ymm13, %ymm3, %ymm3
	vpsrlw	$8, %ymm10, %ymm10
	vpmulld	%ymm14, %ymm10, %ymm10
	vpaddd	%ymm3, %ymm10, %ymm3
	vpsrlw	$8, %ymm9, %ymm9
	vpmulld	%ymm6, %ymm9, %ymm6
	vpaddd	%ymm6, %ymm3, %ymm3
	vpaddd	%ymm1, %ymm3, %ymm1
	vpslld	$4, %ymm1, %ymm1
	vpblendvb	%ymm7, %ymm2, %ymm1, %ymm1
	vmovdqu	%ymm1, -32(%rsp)
	vmovdqu	32(%rax), %ymm1
	vpshufb	.LCPI0_1(%rip), %ymm1, %ymm2
	vpermq	$232, %ymm2, %ymm2
	vmovdqu	-32(%rdi,%rbx,2), %ymm13
	vmovdqu	-32(%rdx,%rbx,2), %ymm12
	vmovdqu	-32(%r8,%rbx,2), %ymm11
	vmovdqu	-32(%r11,%rbx,2), %ymm10
	vmovdqu	48(%rax), %xmm3
	vpshufb	%xmm0, %xmm3, %xmm3
	vpshufb	%xmm0, %xmm1, %xmm6
	vpunpckldq	%xmm3, %xmm6, %xmm3
	vpand	%xmm4, %xmm3, %xmm3
	vpsrld	$5, %ymm1, %ymm6
	vextracti128	$1, %ymm6, %xmm14
	vpshufb	%xmm0, %xmm14, %xmm14
	vpshufb	%xmm0, %xmm6, %xmm15
	vpunpckldq	%xmm14, %xmm15, %xmm14
	vpand	%xmm4, %xmm14, %xmm14
	vpaddb	%xmm3, %xmm14, %xmm3
	vpsrlw	$10, %xmm2, %xmm2
	vpackuswb	%xmm2, %xmm2, %xmm2
	vpand	%xmm4, %xmm2, %xmm2
	vpaddb	%xmm2, %xmm3, %xmm3
	vpsubb	%xmm3, %xmm5, %xmm3
	vpmovsxbd	%xmm3, %ymm3
	vpand	%ymm7, %ymm13, %ymm14
	vpmulld	%ymm3, %ymm14, %ymm14
	vpand	%ymm1, %ymm8, %ymm1
	vpand	%ymm7, %ymm12, %ymm15
	vpmulld	%ymm1, %ymm15, %ymm15
	vpand	%ymm6, %ymm8, %ymm6
	vpand	%ymm7, %ymm11, %ymm9
	vpmulld	%ymm6, %ymm9, %ymm9
	vpaddd	%ymm15, %ymm9, %ymm9
	vpmovzxbd	%xmm2, %ymm2
	vpand	%ymm7, %ymm10, %ymm15
	vpmulld	%ymm2, %ymm15, %ymm15
	vpaddd	%ymm15, %ymm9, %ymm9
	vpaddd	%ymm14, %ymm9, %ymm9
	vpsrld	$4, %ymm9, %ymm9
	vpsrlw	$8, %ymm13, %ymm13
	vpmulld	%ymm3, %ymm13, %ymm3
	vpsrlw	$8, %ymm12, %ymm12
	vpmulld	%ymm1, %ymm12, %ymm1
	vpsrlw	$8, %ymm11, %ymm11
	vpmulld	%ymm6, %ymm11, %ymm6
	vpaddd	%ymm1, %ymm6, %ymm1
	vpsrlw	$8, %ymm10, %ymm6
	vpmulld	%ymm2, %ymm6, %ymm2
	vpaddd	%ymm2, %ymm1, %ymm1
	vpaddd	%ymm3, %ymm1, %ymm1
	vpslld	$4, %ymm1, %ymm1
	vpblendvb	%ymm7, %ymm9, %ymm1, %ymm1
	vmovdqu	%ymm1, -64(%rsp)
	vmovdqu	64(%rax), %ymm1
	vmovdqa	.LCPI0_1(%rip), %ymm5
	vpshufb	%ymm5, %ymm1, %ymm2
	vpermq	$232, %ymm2, %ymm2
	vmovdqu	(%rdi,%rbx,2), %ymm14
	vmovdqu	(%rdx,%rbx,2), %ymm13
	vmovdqu	(%r8,%rbx,2), %ymm12
	vmovdqu	(%r11,%rbx,2), %ymm11
	vmovdqu	80(%rax), %xmm3
	vpshufb	%xmm0, %xmm3, %xmm3
	vpshufb	%xmm0, %xmm1, %xmm6
	vpunpckldq	%xmm3, %xmm6, %xmm3
	vpand	%xmm4, %xmm3, %xmm3
	vpsrld	$5, %ymm1, %ymm6
	vextracti128	$1, %ymm6, %xmm9
	vpshufb	%xmm0, %xmm9, %xmm9
	vpshufb	%xmm0, %xmm6, %xmm15
	vpunpckldq	%xmm9, %xmm15, %xmm9
	vpand	%xmm4, %xmm9, %xmm9
	vpaddb	%xmm3, %xmm9, %xmm3
	vpsrlw	$10, %xmm2, %xmm2
	vpackuswb	%xmm2, %xmm2, %xmm2
	vpand	%xmm4, %xmm2, %xmm2
	vpaddb	%xmm2, %xmm3, %xmm3
	vmovdqa	.LCPI0_4(%rip), %xmm10
	vpsubb	%xmm3, %xmm10, %xmm3
	vpmovsxbd	%xmm3, %ymm3
	vpand	%ymm1, %ymm8, %ymm1
	vpand	%ymm7, %ymm13, %ymm9
	vpmulld	%ymm1, %ymm9, %ymm9
	vpand	%ymm6, %ymm8, %ymm6
	vpand	%ymm7, %ymm12, %ymm15
	vpmulld	%ymm6, %ymm15, %ymm15
	vpaddd	%ymm9, %ymm15, %ymm9
	vpmovzxbd	%xmm2, %ymm2
	vpand	%ymm7, %ymm11, %ymm15
	vpmulld	%ymm2, %ymm15, %ymm15
	vpaddd	%ymm15, %ymm9, %ymm9
	vpand	%ymm7, %ymm14, %ymm15
	vpmulld	%ymm3, %ymm15, %ymm15
	vpaddd	%ymm15, %ymm9, %ymm9
	vpsrld	$4, %ymm9, %ymm9
	vpsrlw	$8, %ymm14, %ymm14
	vpmulld	%ymm3, %ymm14, %ymm3
	vpsrlw	$8, %ymm13, %ymm13
	vpmulld	%ymm1, %ymm13, %ymm1
	vpsrlw	$8, %ymm12, %ymm12
	vpmulld	%ymm6, %ymm12, %ymm6
	vpaddd	%ymm1, %ymm6, %ymm1
	vpsrlw	$8, %ymm11, %ymm6
	vpmulld	%ymm2, %ymm6, %ymm2
	vpaddd	%ymm2, %ymm1, %ymm1
	vpaddd	%ymm3, %ymm1, %ymm1
	vpslld	$4, %ymm1, %ymm1
	vpblendvb	%ymm7, %ymm9, %ymm1, %ymm11
	vmovdqu	96(%rax), %ymm1
	vpshufb	%ymm5, %ymm1, %ymm2
	vpermq	$232, %ymm2, %ymm2
	vmovdqu	32(%rdi,%rbx,2), %ymm14
	vmovdqu	32(%rdx,%rbx,2), %ymm13
	vmovdqu	32(%r8,%rbx,2), %ymm12
	vmovdqu	112(%rax), %xmm3
	vpshufb	%xmm0, %xmm3, %xmm3
	vpshufb	%xmm0, %xmm1, %xmm6
	vpunpckldq	%xmm3, %xmm6, %xmm3
	vpsrld	$5, %ymm1, %ymm6
	vextracti128	$1, %ymm6, %xmm9
	vpshufb	%xmm0, %xmm9, %xmm9
	vpshufb	%xmm0, %xmm6, %xmm15
	vpunpckldq	%xmm9, %xmm15, %xmm9
	vmovdqu	32(%r11,%rbx,2), %ymm15
	vpand	%xmm4, %xmm3, %xmm3
	vpand	%xmm4, %xmm9, %xmm9
	vpaddb	%xmm3, %xmm9, %xmm3
	vpsrlw	$10, %xmm2, %xmm2
	vpackuswb	%xmm2, %xmm2, %xmm2
	vpand	%xmm4, %xmm2, %xmm2
	vpaddb	%xmm2, %xmm3, %xmm3
	vpsubb	%xmm3, %xmm10, %xmm3
	vpmovsxbd	%xmm3, %ymm3
	vpand	%ymm1, %ymm8, %ymm1
	vpand	%ymm7, %ymm13, %ymm9
	vpmulld	%ymm1, %ymm9, %ymm9
	vpand	%ymm6, %ymm8, %ymm6
	vpand	%ymm7, %ymm12, %ymm8
	vpmulld	%ymm6, %ymm8, %ymm8
	vpaddd	%ymm9, %ymm8, %ymm8
	vpmovzxbd	%xmm2, %ymm2
	vpand	%ymm7, %ymm15, %ymm9
	vpmulld	%ymm2, %ymm9, %ymm9
	vpaddd	%ymm9, %ymm8, %ymm8
	vpand	%ymm7, %ymm14, %ymm9
	vpmulld	%ymm3, %ymm9, %ymm9
	vpaddd	%ymm9, %ymm8, %ymm8
	vpsrlw	$8, %ymm14, %ymm9
	vpmulld	%ymm3, %ymm9, %ymm3
	vpsrlw	$8, %ymm13, %ymm9
	vpmulld	%ymm1, %ymm9, %ymm1
	vpsrlw	$8, %ymm12, %ymm9
	vpmulld	%ymm6, %ymm9, %ymm6
	vpaddd	%ymm1, %ymm6, %ymm1
	vpsrlw	$8, %ymm15, %ymm6
	vpmulld	%ymm2, %ymm6, %ymm2
	vpaddd	%ymm2, %ymm1, %ymm1
	vpaddd	%ymm3, %ymm1, %ymm1
	vpsrld	$4, %ymm8, %ymm2
	vpslld	$4, %ymm1, %ymm1
	vpblendvb	%ymm7, %ymm2, %ymm1, %ymm1
	vmovups	-32(%rsp), %ymm0
	vmovups	%ymm0, -64(%rcx,%rbx,2)
	vmovdqu	-64(%rsp), %ymm0
	vmovdqu	%ymm0, -32(%rcx,%rbx,2)
	vmovdqu	%ymm11, (%rcx,%rbx,2)
	vmovdqu	%ymm1, 32(%rcx,%rbx,2)
	addq	$64, %rbx
	decq	%rsi
	je	.LBB0_6
.LBB0_2:
	vmovdqu	-64(%rdi,%rbx,2), %ymm7
	vmovdqu	-32(%rdi,%rbx,2), %ymm8
	vmovdqu	(%rdi,%rbx,2), %ymm9
	vmovdqu	32(%rdi,%rbx,2), %ymm10
	vpcmpeqd	32(%rdx,%rbx,2), %ymm10, %ymm11
	vpcmpeqd	%ymm0, %ymm0, %ymm0
	vpxor	%ymm0, %ymm11, %ymm11
	vpcmpeqd	32(%r8,%rbx,2), %ymm10, %ymm12
	vpxor	%ymm0, %ymm12, %ymm12
	vpor	%ymm12, %ymm11, %ymm11
	vpcmpeqd	32(%r11,%rbx,2), %ymm10, %ymm10
	vpxor	%ymm0, %ymm10, %ymm10
	vpor	%ymm10, %ymm11, %ymm10
	vextracti128	$1, %ymm10, %xmm11
	vpackssdw	%xmm11, %xmm10, %xmm10
	vpsrlw	$15, %xmm10, %xmm10
	vpackuswb	%xmm10, %xmm10, %xmm10
	vpcmpeqd	(%rdx,%rbx,2), %ymm9, %ymm11
	vpxor	%ymm0, %ymm11, %ymm11
	vpcmpeqd	(%r8,%rbx,2), %ymm9, %ymm12
	vpxor	%ymm0, %ymm12, %ymm12
	vpor	%ymm12, %ymm11, %ymm11
	vpcmpeqd	(%r11,%rbx,2), %ymm9, %ymm9
	vpxor	%ymm0, %ymm9, %ymm9
	vpor	%ymm9, %ymm11, %ymm9
	vextracti128	$1, %ymm9, %xmm11
	vpackssdw	%xmm11, %xmm9, %xmm9
	vpsrlw	$15, %xmm9, %xmm9
	vpackuswb	%xmm9, %xmm9, %xmm9
	vpaddb	%xmm10, %xmm9, %xmm9
	vpcmpeqd	-32(%rdx,%rbx,2), %ymm8, %ymm10
	vpxor	%ymm0, %ymm10, %ymm10
	vpcmpeqd	-32(%r8,%rbx,2), %ymm8, %ymm11
	vpxor	%ymm0, %ymm11, %ymm11
	vpor	%ymm11, %ymm10, %ymm10
	vpcmpeqd	-32(%r11,%rbx,2), %ymm8, %ymm8
	vpxor	%ymm0, %ymm8, %ymm8
	vpor	%ymm8, %ymm10, %ymm8
	vextracti128	$1, %ymm8, %xmm10
	vpackssdw	%xmm10, %xmm8, %xmm8
	vpsrlw	$15, %xmm8, %xmm8
	vpackuswb	%xmm8, %xmm8, %xmm8
	vpcmpeqd	-64(%rdx,%rbx,2), %ymm7, %ymm10
	vpcmpeqd	-64(%r8,%rbx,2), %ymm7, %ymm11
	vpxor	%ymm0, %ymm10, %ymm10
	vpxor	%ymm0, %ymm11, %ymm11
	vpcmpeqd	-64(%r11,%rbx,2), %ymm7, %ymm7
	vpor	%ymm11, %ymm10, %ymm10
	vpxor	%ymm0, %ymm7, %ymm7
	vpor	%ymm7, %ymm10, %ymm7
	vextracti128	$1, %ymm7, %xmm10
	vpackssdw	%xmm10, %xmm7, %xmm7
	vpsrlw	$15, %xmm7, %xmm7
	vpackuswb	%xmm7, %xmm7, %xmm7
	vpaddb	%xmm7, %xmm8, %xmm7
	vpaddb	%xmm7, %xmm9, %xmm7
	vpxor	%xmm1, %xmm1, %xmm1
	vpsadbw	%xmm1, %xmm7, %xmm7
	vmovd	%xmm7, %ebp
	testb	%bpl, %bpl
	jne	.LBB0_4
	vmovdqu	-64(%rdi,%rbx,2), %ymm7
	vmovdqu	-32(%rdi,%rbx,2), %ymm8
	vmovdqu	(%rdi,%rbx,2), %ymm9
	vmovdqu	32(%rdi,%rbx,2), %ymm10
	vmovdqu	%ymm10, 32(%rcx,%rbx,2)
	vmovdqu	%ymm9, (%rcx,%rbx,2)
	vmovdqu	%ymm8, -32(%rcx,%rbx,2)
	vmovdqu	%ymm7, -64(%rcx,%rbx,2)
	addq	$64, %rbx
	decq	%rsi
	jne	.LBB0_2
.LBB0_6:
	popq	%rbx
	popq	%r14
	popq	%rbp
.LBB0_7:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_hqmix1_avx2, .Lfunc_end0-ouro_hqmix1_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
