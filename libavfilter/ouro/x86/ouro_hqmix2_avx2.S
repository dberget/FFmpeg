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
.LCPI0_3:
	.byte	0
	.byte	1
	.byte	4
	.byte	5
	.byte	8
	.byte	9
	.byte	12
	.byte	13
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.byte	16
	.byte	17
	.byte	20
	.byte	21
	.byte	24
	.byte	25
	.byte	28
	.byte	29
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_1:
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
.LCPI0_9:
	.short	4095
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_6:
	.long	31
.LCPI0_7:
	.long	268435456
	.text
	.globl	ouro_hqmix2_avx2
	.p2align	4
	.type	ouro_hqmix2_avx2,@function
ouro_hqmix2_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%r8, -56(%rsp)
	movq	%rsi, -48(%rsp)
	cmpq	$32, %rsi
	jae	.LBB0_1
.LBB0_7:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.LBB0_1:
	movq	136(%rsp), %rax
	movq	120(%rsp), %rcx
	movq	104(%rsp), %r9
	movq	88(%rsp), %r10
	movq	56(%rsp), %rbp
	shrq	$5, -48(%rsp)
	xorl	%r14d, %r14d
	vmovd	.LCPI0_8(%rip), %xmm3
	vmovdqa	.LCPI0_2(%rip), %xmm4
	vmovdqa	.LCPI0_3(%rip), %ymm5
	vmovdqa	.LCPI0_4(%rip), %xmm6
	movq	%rdi, %r15
	movq	%rdx, %r12
	movq	-56(%rsp), %r13
	jmp	.LBB0_2
	.p2align	4
.LBB0_3:
	vmovups	(%rdi,%r11), %ymm1
	vmovups	32(%rdi,%r11), %ymm2
	vmovups	64(%rdi,%r11), %ymm7
	vmovups	96(%rdi,%r11), %ymm8
	movq	104(%rsp), %rsi
	vmovups	%ymm8, 96(%rsi,%r11)
	vmovups	%ymm7, 64(%rsi,%r11)
	vmovups	%ymm2, 32(%rsi,%r11)
	vmovups	%ymm1, (%rsi,%r11)
	vmovdqu	(%rdi,%r11), %ymm1
	vmovdqu	32(%rdi,%r11), %ymm2
	vmovdqu	64(%rdi,%r11), %ymm7
	vmovdqu	96(%rdi,%r11), %ymm8
	movq	120(%rsp), %rsi
	vmovdqu	%ymm8, 96(%rsi,%r11)
	vmovdqu	%ymm7, 64(%rsi,%r11)
	vmovdqu	%ymm2, 32(%rsi,%r11)
	vmovdqu	%ymm1, (%rsi,%r11)
.LBB0_6:
	incq	%r14
	subq	$-128, %rcx
	subq	$-128, %r9
	subq	$-128, %rbp
	subq	$-128, %r13
	subq	$-128, %r12
	subq	$-128, %r15
	cmpq	-48(%rsp), %r14
	je	.LBB0_7
.LBB0_2:
	movq	%r14, %r11
	shlq	$7, %r11
	vmovdqu	(%rdi,%r11), %ymm7
	vmovdqu	32(%rdi,%r11), %ymm1
	vmovdqu	64(%rdi,%r11), %ymm2
	vmovdqu	96(%rdi,%r11), %ymm8
	vpcmpeqd	96(%rdx,%r11), %ymm8, %ymm9
	vpcmpeqd	%ymm0, %ymm0, %ymm0
	vpxor	%ymm0, %ymm9, %ymm9
	movq	-56(%rsp), %rsi
	vpcmpeqd	96(%rsi,%r11), %ymm8, %ymm10
	vpxor	%ymm0, %ymm10, %ymm10
	vpor	%ymm10, %ymm9, %ymm9
	movq	56(%rsp), %r8
	vpcmpeqd	96(%r8,%r11), %ymm8, %ymm8
	vpxor	%ymm0, %ymm8, %ymm8
	vpor	%ymm8, %ymm9, %ymm8
	vextracti128	$1, %ymm8, %xmm9
	vpackssdw	%xmm9, %xmm8, %xmm8
	vpsrlw	$15, %xmm8, %xmm8
	vpackuswb	%xmm8, %xmm8, %xmm8
	vpcmpeqd	64(%rdx,%r11), %ymm2, %ymm9
	vpxor	%ymm0, %ymm9, %ymm9
	vpcmpeqd	64(%rsi,%r11), %ymm2, %ymm10
	vpxor	%ymm0, %ymm10, %ymm10
	vpor	%ymm10, %ymm9, %ymm9
	vpcmpeqd	64(%r8,%r11), %ymm2, %ymm2
	vpxor	%ymm0, %ymm2, %ymm2
	vpor	%ymm2, %ymm9, %ymm2
	vextracti128	$1, %ymm2, %xmm9
	vpackssdw	%xmm9, %xmm2, %xmm2
	vpsrlw	$15, %xmm2, %xmm2
	vpackuswb	%xmm2, %xmm2, %xmm2
	vpaddb	%xmm2, %xmm8, %xmm2
	vpcmpeqd	32(%rdx,%r11), %ymm1, %ymm8
	vpxor	%ymm0, %ymm8, %ymm8
	vpcmpeqd	32(%rsi,%r11), %ymm1, %ymm9
	vpxor	%ymm0, %ymm9, %ymm9
	vpor	%ymm9, %ymm8, %ymm8
	vpcmpeqd	32(%r8,%r11), %ymm1, %ymm1
	vpxor	%ymm0, %ymm1, %ymm1
	vpor	%ymm1, %ymm8, %ymm1
	vextracti128	$1, %ymm1, %xmm8
	vpackssdw	%xmm8, %xmm1, %xmm1
	vpsrlw	$15, %xmm1, %xmm1
	vpackuswb	%xmm1, %xmm1, %xmm1
	vpcmpeqd	(%rdx,%r11), %ymm7, %ymm8
	vpcmpeqd	(%rsi,%r11), %ymm7, %ymm9
	vpxor	%ymm0, %ymm8, %ymm8
	vpxor	%ymm0, %ymm9, %ymm9
	vpcmpeqd	(%r8,%r11), %ymm7, %ymm7
	vpor	%ymm9, %ymm8, %ymm8
	vpxor	%ymm0, %ymm7, %ymm7
	vpor	%ymm7, %ymm8, %ymm7
	vextracti128	$1, %ymm7, %xmm8
	vpackssdw	%xmm8, %xmm7, %xmm7
	vpsrlw	$15, %xmm7, %xmm7
	vpackuswb	%xmm7, %xmm7, %xmm7
	vpaddb	%xmm7, %xmm1, %xmm1
	vpaddb	%xmm2, %xmm1, %xmm1
	vpxor	%xmm0, %xmm0, %xmm0
	vpsadbw	%xmm0, %xmm1, %xmm1
	vmovd	%xmm1, %ebx
	testb	%bl, %bl
	je	.LBB0_3
	movq	%r14, %r11
	shlq	$5, %r11
	movq	72(%rsp), %r8
	vpbroadcastw	.LCPI0_9(%rip), %ymm0
	vpand	(%r8,%r11,2), %ymm0, %ymm7
	vpextrw	$0, %xmm7, %ebx
	movl	(%r10,%rbx,4), %ebx
	vpextrw	$1, %xmm7, %esi
	movl	%ebx, (%rax)
	movl	(%r10,%rsi,4), %esi
	vpextrw	$2, %xmm7, %ebx
	movl	%esi, 4(%rax)
	movl	(%r10,%rbx,4), %esi
	vpextrw	$3, %xmm7, %ebx
	movl	%esi, 8(%rax)
	movl	(%r10,%rbx,4), %esi
	vpextrw	$4, %xmm7, %ebx
	movl	%esi, 12(%rax)
	movl	(%r10,%rbx,4), %esi
	vpextrw	$5, %xmm7, %ebx
	movl	%esi, 16(%rax)
	movl	(%r10,%rbx,4), %esi
	vpextrw	$6, %xmm7, %ebx
	movl	%esi, 20(%rax)
	movl	(%r10,%rbx,4), %esi
	vpextrw	$7, %xmm7, %ebx
	movl	%esi, 24(%rax)
	movl	(%r10,%rbx,4), %esi
	movl	%esi, 28(%rax)
	vextracti128	$1, %ymm7, %xmm1
	vpextrw	$0, %xmm1, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 32(%rax)
	vpextrw	$1, %xmm1, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 36(%rax)
	vpextrw	$2, %xmm1, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 40(%rax)
	vpextrw	$3, %xmm1, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 44(%rax)
	vpextrw	$4, %xmm1, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 48(%rax)
	vpextrw	$5, %xmm1, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 52(%rax)
	vpextrw	$6, %xmm1, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 56(%rax)
	vpextrw	$7, %xmm1, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 60(%rax)
	vpand	32(%r8,%r11,2), %ymm0, %ymm1
	vpextrw	$0, %xmm1, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 64(%rax)
	vpextrw	$1, %xmm1, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 68(%rax)
	vpextrw	$2, %xmm1, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 72(%rax)
	vpextrw	$3, %xmm1, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 76(%rax)
	vpextrw	$4, %xmm1, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 80(%rax)
	vpextrw	$5, %xmm1, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 84(%rax)
	vpextrw	$6, %xmm1, %esi
	movl	(%r10,%rsi,4), %esi
	movl	%esi, 88(%rax)
	vpextrw	$7, %xmm1, %esi
	movl	(%r10,%rsi,4), %esi
	vextracti128	$1, %ymm1, %xmm1
	vpextrw	$0, %xmm1, %r11d
	movl	%esi, 92(%rax)
	movl	(%r10,%r11,4), %esi
	vpextrw	$1, %xmm1, %r11d
	movl	%esi, 96(%rax)
	movl	(%r10,%r11,4), %esi
	vpextrw	$2, %xmm1, %r11d
	movl	%esi, 100(%rax)
	movl	(%r10,%r11,4), %esi
	vpextrw	$3, %xmm1, %r11d
	movl	%esi, 104(%rax)
	movl	(%r10,%r11,4), %esi
	vpextrw	$4, %xmm1, %r11d
	movl	%esi, 108(%rax)
	movl	(%r10,%r11,4), %esi
	vpextrw	$5, %xmm1, %r11d
	movl	%esi, 112(%rax)
	movl	(%r10,%r11,4), %esi
	vpextrw	$6, %xmm1, %r11d
	movl	%esi, 116(%rax)
	movl	(%r10,%r11,4), %esi
	vpextrw	$7, %xmm1, %r11d
	movl	%esi, 120(%rax)
	movl	(%r10,%r11,4), %esi
	movl	%esi, 124(%rax)
	xorl	%r11d, %r11d
	.p2align	4
.LBB0_5:
	vmovdqu	(%rax,%r11), %ymm7
	vmovdqu	(%r15,%r11), %ymm9
	vmovdqu	(%r12,%r11), %ymm12
	vmovdqu	(%r13,%r11), %ymm11
	vmovdqu	(%rbp,%r11), %ymm10
	vmovdqu	16(%rax,%r11), %xmm1
	vpshufb	%xmm3, %xmm1, %xmm1
	vpshufb	%xmm3, %xmm7, %xmm2
	vpunpckldq	%xmm1, %xmm2, %xmm1
	vpand	%xmm4, %xmm1, %xmm1
	vpshufb	%ymm5, %ymm7, %ymm2
	vpermq	$232, %ymm2, %ymm2
	vpsrld	$5, %ymm7, %ymm14
	vextracti128	$1, %ymm14, %xmm8
	vpshufb	%xmm3, %xmm8, %xmm8
	vpshufb	%xmm3, %xmm14, %xmm13
	vpunpckldq	%xmm8, %xmm13, %xmm8
	vpand	%xmm4, %xmm8, %xmm8
	vpaddb	%xmm1, %xmm8, %xmm1
	vpsrlw	$10, %xmm2, %xmm2
	vpackuswb	%xmm2, %xmm2, %xmm2
	vpand	%xmm4, %xmm2, %xmm15
	vpaddb	%xmm1, %xmm15, %xmm1
	vpsubb	%xmm1, %xmm6, %xmm1
	vpbroadcastw	.LCPI0_5(%rip), %ymm8
	vpmovsxbd	%xmm1, %ymm0
	vpbroadcastd	.LCPI0_6(%rip), %ymm2
	vpand	%ymm2, %ymm7, %ymm5
	vpand	%ymm8, %ymm12, %ymm1
	vmovdqu	%ymm1, -40(%rsp)
	vpmulld	%ymm5, %ymm1, %ymm1
	vpand	%ymm2, %ymm14, %ymm6
	vpand	%ymm8, %ymm11, %ymm14
	vpmulld	%ymm6, %ymm14, %ymm4
	vpaddd	%ymm1, %ymm4, %ymm4
	vpmovzxbd	%xmm15, %ymm3
	vpand	%ymm8, %ymm10, %ymm13
	vpmulld	%ymm3, %ymm13, %ymm15
	vpaddd	%ymm4, %ymm15, %ymm4
	vpand	%ymm8, %ymm9, %ymm15
	vmovdqa	%ymm9, %ymm1
	vpmulld	%ymm0, %ymm15, %ymm9
	vpaddd	%ymm4, %ymm9, %ymm4
	vpsrlw	$8, %ymm12, %ymm12
	vpmulld	%ymm5, %ymm12, %ymm5
	vpsrlw	$8, %ymm11, %ymm11
	vpmulld	%ymm6, %ymm11, %ymm6
	vpaddd	%ymm5, %ymm6, %ymm5
	vpsrld	$4, %ymm4, %ymm4
	vpsrlw	$8, %ymm1, %ymm6
	vpmulld	%ymm0, %ymm6, %ymm0
	vpsrlw	$8, %ymm10, %ymm10
	vpmulld	%ymm3, %ymm10, %ymm3
	vpaddd	%ymm3, %ymm5, %ymm3
	vpaddd	%ymm0, %ymm3, %ymm0
	vpslld	$4, %ymm0, %ymm0
	vpblendvb	%ymm8, %ymm4, %ymm0, %ymm9
	vpsrld	$15, %ymm7, %ymm0
	vpand	%ymm2, %ymm0, %ymm0
	vpsrld	$20, %ymm7, %ymm3
	vpand	%ymm2, %ymm3, %ymm3
	vpsrld	$25, %ymm7, %ymm4
	vpand	%ymm2, %ymm4, %ymm2
	vpaddd	%ymm3, %ymm0, %ymm4
	vpaddd	%ymm2, %ymm4, %ymm4
	vpslld	$24, %ymm4, %ymm4
	vpbroadcastd	.LCPI0_7(%rip), %ymm5
	vpsubd	%ymm4, %ymm5, %ymm4
	vpmulld	-40(%rsp), %ymm0, %ymm5
	vpmulld	%ymm3, %ymm14, %ymm7
	vpaddd	%ymm5, %ymm7, %ymm5
	vpmulld	%ymm2, %ymm13, %ymm1
	vpaddd	%ymm1, %ymm5, %ymm1
	vpsrad	$24, %ymm4, %ymm4
	vpmulld	%ymm15, %ymm4, %ymm5
	vpaddd	%ymm5, %ymm1, %ymm1
	vmovdqa	.LCPI0_3(%rip), %ymm5
	vpmulld	%ymm6, %ymm4, %ymm4
	vmovdqa	.LCPI0_4(%rip), %xmm6
	vpmulld	%ymm0, %ymm12, %ymm0
	vpmulld	%ymm3, %ymm11, %ymm3
	vpaddd	%ymm0, %ymm3, %ymm0
	vmovd	.LCPI0_8(%rip), %xmm3
	vpmulld	%ymm2, %ymm10, %ymm2
	vpaddd	%ymm2, %ymm0, %ymm0
	vpaddd	%ymm4, %ymm0, %ymm0
	vmovdqa	.LCPI0_2(%rip), %xmm4
	vpsrld	$4, %ymm1, %ymm1
	vpslld	$4, %ymm0, %ymm0
	vpblendvb	%ymm8, %ymm1, %ymm0, %ymm0
	vmovdqu	%ymm9, (%r9,%r11)
	vmovdqu	%ymm0, (%rcx,%r11)
	addq	$32, %r11
	cmpq	$128, %r11
	jne	.LBB0_5
	jmp	.LBB0_6
.Lfunc_end0:
	.size	ouro_hqmix2_avx2, .Lfunc_end0-ouro_hqmix2_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
