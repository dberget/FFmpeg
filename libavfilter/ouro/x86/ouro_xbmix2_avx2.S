/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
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
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_1:
	.zero	16,7
.LCPI0_2:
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
.LCPI0_3:
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.byte	7
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_4:
	.byte	0
	.byte	2
	.byte	4
	.byte	6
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
	.byte	7
	.byte	7
	.byte	7
	.byte	7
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
.LCPI0_6:
	.byte	28
	.byte	28
	.byte	28
	.byte	28
	.byte	28
	.byte	28
	.byte	28
	.byte	28
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
.LCPI0_7:
	.short	8
	.short	8
	.short	8
	.short	8
	.short	8
	.short	8
	.short	8
	.short	8
.LCPI0_11:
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
.LCPI0_12:
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.byte	4
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_16:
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
.LCPI0_17:
	.byte	20
	.byte	20
	.byte	20
	.byte	20
	.byte	20
	.byte	20
	.byte	20
	.byte	20
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_18:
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
.LCPI0_19:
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
.LCPI0_8:
	.byte	255
	.byte	0
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_9:
	.byte	0
	.byte	255
	.byte	0
	.byte	0
.LCPI0_10:
	.long	7758912
.LCPI0_13:
	.long	8355711
.LCPI0_14:
	.long	7
.LCPI0_15:
	.long	2105344
	.text
	.globl	ouro_xbmix2_avx2
	.p2align	4
	.type	ouro_xbmix2_avx2,@function
ouro_xbmix2_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rsi, -96(%rsp)
	cmpq	$32, %rsi
	jae	.LBB0_1
.LBB0_6:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.LBB0_1:
	movq	%rdx, %r10
	movq	88(%rsp), %r11
	movq	72(%rsp), %rcx
	movq	56(%rsp), %rsi
	shrq	$5, -96(%rsp)
	xorl	%edx, %edx
	vmovq	.LCPI0_18(%rip), %xmm2
	vmovdqa	.LCPI0_3(%rip), %xmm13
	vmovq	.LCPI0_6(%rip), %xmm3
	vpbroadcastw	.LCPI0_8(%rip), %ymm7
	vpbroadcastd	.LCPI0_9(%rip), %ymm8
	vmovdqa	.LCPI0_7(%rip), %xmm9
	vpbroadcastd	.LCPI0_10(%rip), %ymm15
	vmovd	.LCPI0_19(%rip), %xmm14
	vmovdqa	.LCPI0_12(%rip), %xmm11
	vpbroadcastd	.LCPI0_13(%rip), %ymm0
	vmovdqu	%ymm0, -72(%rsp)
	xorl	%r14d, %r14d
	vmovdqu	%ymm15, -40(%rsp)
	jmp	.LBB0_2
	.p2align	4
.LBB0_5:
	movq	-88(%rsp), %r14
	incq	%r14
	subq	$-128, %rdx
	subq	$-128, %r8
	subq	$-128, %r10
	subq	$-128, %rdi
	addq	$64, %rsi
	cmpq	-96(%rsp), %r14
	je	.LBB0_6
.LBB0_2:
	movq	%r14, -88(%rsp)
	shlq	$6, %r14
	movq	56(%rsp), %rax
	vpbroadcastw	.LCPI0_8(%rip), %ymm0
	vpand	(%rax,%r14), %ymm0, %ymm1
	vextracti128	$1, %ymm1, %xmm4
	vpackuswb	%xmm4, %xmm1, %xmm1
	vpand	.LCPI0_1(%rip), %xmm1, %xmm1
	vmovdqu	32(%rax,%r14), %xmm4
	vpshufb	%xmm2, %xmm4, %xmm4
	vpand	%xmm4, %xmm13, %xmm4
	vmovq	48(%rax,%r14), %xmm5
	vpshufb	.LCPI0_4(%rip), %xmm5, %xmm5
	vpand	.LCPI0_5(%rip), %xmm5, %xmm5
	movzbl	56(%rax,%r14), %ebp
	andb	$7, %bpl
	movzbl	58(%rax,%r14), %r15d
	andb	$7, %r15b
	movzbl	60(%rax,%r14), %r12d
	andb	$7, %r12b
	addb	%r15b, %r12b
	addb	%bpl, %r12b
	vpaddb	%xmm4, %xmm1, %xmm4
	vpblendd	$12, %xmm1, %xmm4, %xmm6
	vpaddb	%xmm5, %xmm4, %xmm4
	vpblendd	$1, %xmm4, %xmm6, %xmm4
	vpshufd	$238, %xmm1, %xmm1
	vpaddb	%xmm1, %xmm4, %xmm1
	vpshufd	$85, %xmm1, %xmm4
	vpaddb	%xmm4, %xmm1, %xmm1
	vpsrld	$16, %xmm1, %xmm4
	vpaddb	%xmm4, %xmm1, %xmm1
	vpsrlw	$8, %xmm1, %xmm4
	vpaddb	%xmm4, %xmm1, %xmm1
	vmovd	%xmm1, %ebp
	addb	%r12b, %bpl
	movzbl	62(%rax,%r14), %r14d
	andb	$7, %r14b
	orb	%bpl, %r14b
	vmovdqu	-72(%rsp), %ymm0
	je	.LBB0_5
	xorl	%r14d, %r14d
	movq	%r8, -80(%rsp)
	.p2align	4
.LBB0_4:
	vmovdqu	(%rsi,%r14), %xmm1
	vpmaxuw	%xmm9, %xmm1, %xmm4
	vpcmpeqw	%xmm4, %xmm1, %xmm4
	vpacksswb	%xmm4, %xmm4, %xmm4
	vpmovmskb	%xmm4, %r9d
	testb	$1, %r9b
	movq	%r11, %r15
	cmovneq	%rcx, %r15
	testb	$2, %r9b
	movq	%r11, %r12
	cmovneq	%rcx, %r12
	testb	$4, %r9b
	movq	%r11, %r13
	cmovneq	%rcx, %r13
	testb	$8, %r9b
	movq	%r11, %rbp
	cmovneq	%rcx, %rbp
	testb	$16, %r9b
	movq	%r11, %rax
	cmovneq	%rcx, %rax
	testb	$32, %r9b
	movq	%r10, %r8
	movq	%rsi, %r10
	movq	%r11, %rsi
	cmovneq	%rcx, %rsi
	testb	$64, %r9b
	movq	%r11, %rbx
	cmovneq	%rcx, %rbx
	testb	$-128, %r9b
	movq	%r11, %r9
	cmovneq	%rcx, %r9
	addq	%rdx, %rax
	vmovd	16(%rax,%r14,2), %xmm4
	addq	%rdx, %rsi
	vpinsrd	$1, 20(%rsi,%r14,2), %xmm4, %xmm4
	movq	%r10, %rsi
	movq	%r8, %r10
	movq	-80(%rsp), %r8
	addq	%rdx, %rbx
	vpinsrd	$2, 24(%rbx,%r14,2), %xmm4, %xmm4
	addq	%rdx, %r9
	vpinsrd	$3, 28(%r9,%r14,2), %xmm4, %xmm4
	addq	%rdx, %r15
	vmovd	(%r15,%r14,2), %xmm5
	addq	%rdx, %r12
	vpinsrd	$1, 4(%r12,%r14,2), %xmm5, %xmm5
	addq	%rdx, %r13
	vpinsrd	$2, 8(%r13,%r14,2), %xmm5, %xmm5
	addq	%rdx, %rbp
	vpinsrd	$3, 12(%rbp,%r14,2), %xmm5, %xmm5
	vpshufb	%xmm2, %xmm1, %xmm1
	vpsllw	$2, %xmm1, %xmm1
	vpand	%xmm3, %xmm1, %xmm10
	vinserti128	$1, %xmm4, %ymm5, %ymm12
	vpand	%ymm7, %ymm12, %ymm5
	vpand	%ymm8, %ymm12, %ymm4
	vmovdqu	(%rdi,%r14,2), %ymm9
	vpmovzxbd	%xmm10, %ymm6
	vmovdqa	%xmm11, %xmm1
	vmovdqa	%xmm13, %xmm11
	vpsrlvd	%ymm6, %ymm15, %ymm13
	vextracti128	$1, %ymm13, %xmm2
	vpshufb	%xmm14, %xmm2, %xmm2
	vpshufb	%xmm14, %xmm13, %xmm15
	vpunpckldq	%xmm2, %xmm15, %xmm2
	vpsrld	$1, %ymm12, %ymm12
	vpand	%ymm0, %ymm12, %ymm12
	vpsrld	$1, %ymm9, %ymm15
	vpand	%ymm0, %ymm15, %ymm15
	vpaddd	%ymm12, %ymm15, %ymm12
	vpand	%ymm8, %ymm9, %ymm15
	vmovdqa	%xmm3, %xmm14
	vpand	%ymm7, %ymm9, %ymm3
	vpbroadcastd	.LCPI0_14(%rip), %ymm0
	vpand	%ymm0, %ymm13, %ymm0
	vpsubd	%ymm3, %ymm5, %ymm13
	vpmulld	%ymm13, %ymm0, %ymm13
	vpsrld	$3, %ymm13, %ymm13
	vpaddd	%ymm3, %ymm13, %ymm3
	vpsubd	%ymm15, %ymm4, %ymm13
	vpmulld	%ymm13, %ymm0, %ymm0
	vmovdqa	%xmm11, %xmm13
	vmovdqa	%xmm1, %xmm11
	vpsrld	$3, %ymm0, %ymm0
	vpaddd	%ymm0, %ymm15, %ymm0
	vpand	%xmm2, %xmm13, %xmm2
	vpand	%ymm7, %ymm3, %ymm3
	vpand	%ymm0, %ymm8, %ymm0
	vpor	%ymm0, %ymm3, %ymm0
	vpcmpeqb	%xmm1, %xmm2, %xmm3
	vpmovsxbd	%xmm3, %ymm3
	vpxor	%xmm1, %xmm1, %xmm1
	vpcmpeqb	%xmm1, %xmm2, %xmm2
	vpmovsxbd	%xmm2, %ymm2
	vblendvps	%ymm2, %ymm9, %ymm0, %ymm0
	vblendvps	%ymm3, %ymm12, %ymm0, %ymm9
	vmovdqu	(%r10,%r14,2), %ymm0
	vpbroadcastd	.LCPI0_15(%rip), %ymm2
	vpsrlvd	%ymm6, %ymm2, %ymm2
	vpand	%ymm0, %ymm8, %ymm3
	vpand	%ymm7, %ymm0, %ymm6
	vpsubd	%ymm6, %ymm5, %ymm12
	vpsrld	$2, %ymm12, %ymm12
	vpaddd	%ymm6, %ymm12, %ymm6
	vpsubd	%ymm3, %ymm4, %ymm12
	vpsrld	$2, %ymm12, %ymm12
	vpaddd	%ymm3, %ymm12, %ymm3
	vmovdqa	.LCPI0_16(%rip), %xmm1
	vpand	%ymm7, %ymm6, %ymm6
	vpand	%ymm3, %ymm8, %ymm3
	vpor	%ymm3, %ymm6, %ymm3
	vpslld	$30, %ymm2, %ymm2
	vblendvps	%ymm2, %ymm3, %ymm0, %ymm0
	vmovdqu	(%r8,%r14,2), %ymm2
	vpand	%ymm7, %ymm2, %ymm3
	vpsubd	%ymm3, %ymm5, %ymm5
	vpsrld	$2, %ymm5, %ymm5
	vpaddd	%ymm3, %ymm5, %ymm3
	vpand	%ymm2, %ymm8, %ymm5
	vpsubd	%ymm5, %ymm4, %ymm4
	vpsrld	$2, %ymm4, %ymm4
	vpaddd	%ymm5, %ymm4, %ymm4
	vpand	%ymm7, %ymm3, %ymm3
	vpand	%ymm4, %ymm8, %ymm4
	vpor	%ymm4, %ymm3, %ymm3
	vpcmpeqb	%xmm1, %xmm10, %xmm4
	vpmovsxbd	%xmm4, %ymm4
	vblendvps	%ymm4, %ymm3, %ymm2, %ymm2
	vmovdqa	%xmm14, %xmm3
	vmovd	.LCPI0_19(%rip), %xmm14
	vmovups	%ymm9, (%rdi,%r14,2)
	vmovdqa	.LCPI0_7(%rip), %xmm9
	vpcmpeqb	.LCPI0_17(%rip), %xmm10, %xmm1
	vpmovsxbd	%xmm1, %ymm1
	vblendvps	%ymm1, %ymm0, %ymm2, %ymm1
	vmovq	.LCPI0_18(%rip), %xmm2
	vmovdqu	-40(%rsp), %ymm15
	vmovups	%ymm0, (%r10,%r14,2)
	vmovdqu	-72(%rsp), %ymm0
	vmovups	%ymm1, (%r8,%r14,2)
	addq	$16, %r14
	cmpq	$64, %r14
	jne	.LBB0_4
	jmp	.LBB0_5
.Lfunc_end0:
	.size	ouro_xbmix2_avx2, .Lfunc_end0-ouro_xbmix2_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
