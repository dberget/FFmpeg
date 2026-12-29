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
	.byte	15
	.byte	15
	.byte	15
	.byte	15
	.byte	15
	.byte	15
	.byte	15
	.byte	15
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_13:
	.byte	8
	.byte	8
	.byte	8
	.byte	8
	.byte	8
	.byte	8
	.byte	8
	.byte	8
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_14:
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
.LCPI0_21:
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
.LCPI0_22:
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
.LCPI0_23:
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
.LCPI0_24:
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
	.long	8947520
.LCPI0_15:
	.long	8355711
.LCPI0_16:
	.long	15
.LCPI0_17:
	.long	6447360
.LCPI0_18:
	.long	7
.LCPI0_19:
	.long	2105344
.LCPI0_20:
	.long	401664
	.text
	.globl	ouro_xbmix3_avx2
	.p2align	4
	.type	ouro_xbmix3_avx2,@function
ouro_xbmix3_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rsi, -80(%rsp)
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
	movq	%r8, %r14
	movq	%rdx, %r8
	movq	120(%rsp), %r11
	movq	104(%rsp), %rcx
	movq	88(%rsp), %rax
	movq	72(%rsp), %r10
	movq	56(%rsp), %rbx
	shrq	$5, -80(%rsp)
	xorl	%edx, %edx
	vmovq	.LCPI0_23(%rip), %xmm1
	vmovq	.LCPI0_6(%rip), %xmm3
	vpbroadcastw	.LCPI0_8(%rip), %ymm7
	vpbroadcastd	.LCPI0_9(%rip), %ymm8
	vpbroadcastd	.LCPI0_10(%rip), %ymm4
	vmovdqa	.LCPI0_7(%rip), %xmm9
	vmovd	.LCPI0_24(%rip), %xmm11
	movq	%rax, -72(%rsp)
	xorl	%eax, %eax
	vmovdqu	%ymm4, -40(%rsp)
	jmp	.LBB0_2
	.p2align	4
.LBB0_5:
	movq	-64(%rsp), %rax
	incq	%rax
	subq	$-128, %rdx
	subq	$-128, %r10
	subq	$-128, %rbx
	subq	$-128, %r14
	subq	$-128, %r8
	subq	$-128, %rdi
	addq	$64, -72(%rsp)
	cmpq	-80(%rsp), %rax
	je	.LBB0_6
.LBB0_2:
	movq	%rax, -64(%rsp)
	shlq	$6, %rax
	movq	88(%rsp), %rsi
	vpbroadcastw	.LCPI0_8(%rip), %ymm0
	vpand	(%rsi,%rax), %ymm0, %ymm0
	vextracti128	$1, %ymm0, %xmm2
	vpackuswb	%xmm2, %xmm0, %xmm0
	vpand	.LCPI0_1(%rip), %xmm0, %xmm0
	vmovdqu	32(%rsi,%rax), %xmm2
	vpshufb	%xmm1, %xmm2, %xmm2
	vpand	.LCPI0_3(%rip), %xmm2, %xmm2
	vmovq	48(%rsi,%rax), %xmm5
	vpshufb	.LCPI0_4(%rip), %xmm5, %xmm5
	vpand	.LCPI0_5(%rip), %xmm5, %xmm5
	movzbl	56(%rsi,%rax), %r9d
	andb	$7, %r9b
	movzbl	58(%rsi,%rax), %ebp
	andb	$7, %bpl
	movzbl	60(%rsi,%rax), %r12d
	andb	$7, %r12b
	addb	%bpl, %r12b
	addb	%r9b, %r12b
	vpaddb	%xmm2, %xmm0, %xmm2
	vpblendd	$12, %xmm0, %xmm2, %xmm6
	vpaddb	%xmm5, %xmm2, %xmm2
	vpblendd	$1, %xmm2, %xmm6, %xmm2
	vpshufd	$238, %xmm0, %xmm0
	vpaddb	%xmm0, %xmm2, %xmm0
	vpshufd	$85, %xmm0, %xmm2
	vpaddb	%xmm2, %xmm0, %xmm0
	vpsrld	$16, %xmm0, %xmm2
	vpaddb	%xmm2, %xmm0, %xmm0
	vpsrlw	$8, %xmm0, %xmm2
	vpaddb	%xmm2, %xmm0, %xmm0
	vmovd	%xmm0, %r9d
	addb	%r12b, %r9b
	movzbl	62(%rsi,%rax), %eax
	andb	$7, %al
	orb	%r9b, %al
	je	.LBB0_5
	xorl	%r12d, %r12d
	movq	%r14, -48(%rsp)
	movq	%r8, -56(%rsp)
	.p2align	4
.LBB0_4:
	movq	-72(%rsp), %rax
	vmovdqu	(%rax,%r12), %xmm5
	vpmaxuw	%xmm9, %xmm5, %xmm0
	vpcmpeqw	%xmm0, %xmm5, %xmm0
	vpacksswb	%xmm0, %xmm0, %xmm0
	vpmovmskb	%xmm0, %r15d
	testb	$1, %r15b
	movq	%r11, %r13
	cmovneq	%rcx, %r13
	testb	$2, %r15b
	movq	%r11, %rbp
	cmovneq	%rcx, %rbp
	testb	$4, %r15b
	movq	%r11, %rax
	cmovneq	%rcx, %rax
	testb	$8, %r15b
	movq	%r11, %r9
	cmovneq	%rcx, %r9
	testb	$16, %r15b
	movq	%r11, %rsi
	cmovneq	%rcx, %rsi
	testb	$32, %r15b
	movq	%r11, %r14
	cmovneq	%rcx, %r14
	testb	$64, %r15b
	movq	%rdi, %r8
	movq	%r10, %rdi
	movq	%r11, %r10
	cmovneq	%rcx, %r10
	testb	$-128, %r15b
	movq	%r11, %r15
	cmovneq	%rcx, %r15
	addq	%rdx, %rsi
	vmovd	16(%rsi,%r12,2), %xmm0
	addq	%rdx, %r14
	vpinsrd	$1, 20(%r14,%r12,2), %xmm0, %xmm0
	addq	%rdx, %r10
	vpinsrd	$2, 24(%r10,%r12,2), %xmm0, %xmm0
	movq	%rdi, %r10
	movq	%r8, %rdi
	movq	-56(%rsp), %r8
	movq	-48(%rsp), %r14
	addq	%rdx, %r15
	vpinsrd	$3, 28(%r15,%r12,2), %xmm0, %xmm0
	addq	%rdx, %r13
	vmovd	(%r13,%r12,2), %xmm2
	addq	%rdx, %rbp
	vpinsrd	$1, 4(%rbp,%r12,2), %xmm2, %xmm2
	addq	%rdx, %rax
	vpinsrd	$2, 8(%rax,%r12,2), %xmm2, %xmm2
	addq	%rdx, %r9
	vpinsrd	$3, 12(%r9,%r12,2), %xmm2, %xmm2
	vpshufb	%xmm1, %xmm5, %xmm5
	vpsllw	$2, %xmm5, %xmm5
	vpand	%xmm3, %xmm5, %xmm5
	vinserti128	$1, %xmm0, %ymm2, %ymm2
	vpand	%ymm7, %ymm2, %ymm10
	vpand	%ymm2, %ymm8, %ymm6
	vmovdqu	(%rdi,%r12,2), %ymm13
	vpmovzxbd	%xmm5, %ymm12
	vpsrlvd	%ymm12, %ymm4, %ymm0
	vextracti128	$1, %ymm0, %xmm14
	vpshufb	%xmm11, %xmm14, %xmm14
	vpshufb	%xmm11, %xmm0, %xmm15
	vpunpckldq	%xmm14, %xmm15, %xmm14
	vpand	.LCPI0_12(%rip), %xmm14, %xmm14
	vpcmpeqb	.LCPI0_13(%rip), %xmm14, %xmm15
	vpmovsxbw	%xmm15, %xmm15
	vpcmpeqb	.LCPI0_14(%rip), %xmm14, %xmm3
	vpmovsxbw	%xmm3, %xmm4
	vpor	%xmm4, %xmm15, %xmm4
	vpxor	%xmm1, %xmm1, %xmm1
	vpcmpeqb	%xmm1, %xmm14, %xmm14
	vpmovsxbw	%xmm14, %xmm15
	vpor	%xmm4, %xmm15, %xmm4
	vpsrld	$1, %ymm2, %ymm15
	vpbroadcastd	.LCPI0_15(%rip), %ymm9
	vpand	%ymm9, %ymm15, %ymm15
	vpsrld	$1, %ymm13, %ymm11
	vpand	%ymm9, %ymm11, %ymm9
	vpaddd	%ymm15, %ymm9, %ymm9
	vpand	%ymm8, %ymm13, %ymm11
	vpand	%ymm7, %ymm13, %ymm15
	vpbroadcastd	.LCPI0_16(%rip), %ymm1
	vpand	%ymm1, %ymm0, %ymm0
	vpsubd	%ymm15, %ymm10, %ymm1
	vpmulld	%ymm1, %ymm0, %ymm1
	vpsrld	$3, %ymm1, %ymm1
	vpaddd	%ymm1, %ymm15, %ymm1
	vpsubd	%ymm11, %ymm6, %ymm15
	vpmulld	%ymm15, %ymm0, %ymm0
	vpmovsxbd	%xmm3, %ymm3
	vpmovsxbd	%xmm14, %ymm15
	vpsrld	$3, %ymm0, %ymm0
	vpaddd	%ymm0, %ymm11, %ymm0
	vpmovsxwd	%xmm4, %ymm11
	vpand	%ymm7, %ymm1, %ymm1
	vpand	%ymm0, %ymm8, %ymm0
	vpor	%ymm0, %ymm1, %ymm0
	vpcmpeqd	%xmm1, %xmm1, %xmm1
	vpxor	%xmm1, %xmm4, %xmm1
	vpor	%xmm1, %xmm4, %xmm14
	vblendvps	%ymm3, %ymm9, %ymm2, %ymm1
	vblendvps	%ymm11, %ymm1, %ymm0, %ymm0
	vblendvps	%ymm15, %ymm13, %ymm0, %ymm13
	vpbroadcastd	.LCPI0_17(%rip), %ymm0
	vmovdqu	(%r8,%r12,2), %ymm1
	vpsrlvd	%ymm12, %ymm0, %ymm2
	vpbroadcastd	.LCPI0_18(%rip), %ymm0
	vpand	%ymm0, %ymm2, %ymm2
	vpxor	%xmm3, %xmm3, %xmm3
	vpcmpgtd	%ymm3, %ymm2, %ymm3
	vextracti128	$1, %ymm3, %xmm4
	vpackssdw	%xmm4, %xmm3, %xmm3
	vpand	%xmm3, %xmm14, %xmm3
	vpmovzxwd	%xmm3, %ymm3
	vpslld	$31, %ymm3, %ymm3
	vpand	%ymm1, %ymm8, %ymm4
	vpand	%ymm7, %ymm1, %ymm9
	vpsubd	%ymm9, %ymm10, %ymm11
	vpmulld	%ymm2, %ymm11, %ymm11
	vpsrld	$3, %ymm11, %ymm11
	vpaddd	%ymm9, %ymm11, %ymm9
	vpand	%ymm7, %ymm9, %ymm9
	vpsubd	%ymm4, %ymm6, %ymm11
	vpmulld	%ymm2, %ymm11, %ymm2
	vpsrld	$3, %ymm2, %ymm2
	vpaddd	%ymm4, %ymm2, %ymm2
	vpand	%ymm2, %ymm8, %ymm2
	vpor	%ymm2, %ymm9, %ymm2
	vblendvps	%ymm3, %ymm2, %ymm1, %ymm15
	vpbroadcastd	.LCPI0_19(%rip), %ymm1
	vmovdqu	(%r14,%r12,2), %ymm2
	vpsrlvd	%ymm12, %ymm1, %ymm1
	vpslld	$30, %ymm1, %ymm1
	vpsrad	$31, %ymm1, %ymm1
	vextracti128	$1, %ymm1, %xmm3
	vpackssdw	%xmm3, %xmm1, %xmm1
	vpand	%xmm1, %xmm14, %xmm1
	vpmovzxwd	%xmm1, %ymm1
	vpslld	$31, %ymm1, %ymm1
	vpand	%ymm2, %ymm8, %ymm3
	vpand	%ymm7, %ymm2, %ymm4
	vpsubd	%ymm4, %ymm10, %ymm9
	vpsrld	$2, %ymm9, %ymm9
	vpaddd	%ymm4, %ymm9, %ymm4
	vpand	%ymm7, %ymm4, %ymm4
	vpsubd	%ymm3, %ymm6, %ymm9
	vpsrld	$2, %ymm9, %ymm9
	vpaddd	%ymm3, %ymm9, %ymm3
	vpand	%ymm3, %ymm8, %ymm3
	vpor	%ymm3, %ymm4, %ymm3
	vblendvps	%ymm1, %ymm3, %ymm2, %ymm2
	vpbroadcastd	.LCPI0_20(%rip), %ymm1
	vmovdqu	(%rbx,%r12,2), %ymm3
	vpsrlvd	%ymm12, %ymm1, %ymm1
	vmovdqa	.LCPI0_21(%rip), %xmm12
	vpxor	%xmm4, %xmm4, %xmm4
	vpand	%ymm0, %ymm1, %ymm0
	vpcmpgtd	%ymm4, %ymm0, %ymm1
	vextracti128	$1, %ymm1, %xmm4
	vpackssdw	%xmm4, %xmm1, %xmm1
	vpand	%ymm3, %ymm8, %ymm4
	vpand	%ymm7, %ymm3, %ymm9
	vpsubd	%ymm9, %ymm10, %ymm11
	vpmulld	%ymm0, %ymm11, %ymm11
	vpsrld	$3, %ymm11, %ymm11
	vpaddd	%ymm9, %ymm11, %ymm9
	vpsubd	%ymm4, %ymm6, %ymm11
	vpmulld	%ymm0, %ymm11, %ymm0
	vmovd	.LCPI0_24(%rip), %xmm11
	vpsrld	$3, %ymm0, %ymm0
	vpaddd	%ymm4, %ymm0, %ymm0
	vpand	%ymm7, %ymm9, %ymm4
	vpand	%ymm0, %ymm8, %ymm0
	vpor	%ymm0, %ymm4, %ymm0
	vpand	%xmm1, %xmm14, %xmm1
	vpmovzxwd	%xmm1, %ymm1
	vpslld	$31, %ymm1, %ymm1
	vblendvps	%ymm1, %ymm0, %ymm3, %ymm0
	vmovdqu	(%r10,%r12,2), %ymm1
	vpcmpeqb	%xmm5, %xmm12, %xmm3
	vpmovzxbw	%xmm3, %xmm3
	vpand	%xmm3, %xmm14, %xmm3
	vpand	%ymm7, %ymm1, %ymm4
	vpsubd	%ymm4, %ymm10, %ymm9
	vmovdqa	.LCPI0_22(%rip), %xmm10
	vpsrld	$2, %ymm9, %ymm9
	vpaddd	%ymm4, %ymm9, %ymm4
	vpand	%ymm1, %ymm8, %ymm9
	vpsubd	%ymm9, %ymm6, %ymm6
	vpsrld	$2, %ymm6, %ymm6
	vpaddd	%ymm6, %ymm9, %ymm6
	vmovdqa	.LCPI0_7(%rip), %xmm9
	vpand	%ymm7, %ymm4, %ymm4
	vpand	%ymm6, %ymm8, %ymm6
	vpor	%ymm6, %ymm4, %ymm4
	vpmovzxwd	%xmm3, %ymm3
	vpslld	$31, %ymm3, %ymm3
	vblendvps	%ymm3, %ymm4, %ymm1, %ymm1
	vmovdqu	-40(%rsp), %ymm4
	vmovups	%ymm13, (%rdi,%r12,2)
	vpcmpeqb	%xmm5, %xmm10, %xmm3
	vpmovsxbd	%xmm3, %ymm3
	vblendvps	%ymm3, %ymm15, %ymm0, %ymm0
	vmovups	%ymm15, (%r8,%r12,2)
	vblendvps	%ymm3, %ymm2, %ymm1, %ymm1
	vmovq	.LCPI0_6(%rip), %xmm3
	vmovups	%ymm2, (%r14,%r12,2)
	vmovups	%ymm0, (%rbx,%r12,2)
	vmovups	%ymm1, (%r10,%r12,2)
	vmovq	.LCPI0_23(%rip), %xmm1
	addq	$16, %r12
	cmpq	$64, %r12
	jne	.LBB0_4
	jmp	.LBB0_5
.Lfunc_end0:
	.size	ouro_xbmix3_avx2, .Lfunc_end0-ouro_xbmix3_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
