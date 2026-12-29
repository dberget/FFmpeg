/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.quad	12
	.quad	13
	.quad	14
	.quad	15
.LCPI0_1:
	.quad	8
	.quad	9
	.quad	10
	.quad	11
.LCPI0_2:
	.quad	4
	.quad	5
	.quad	6
	.quad	7
.LCPI0_3:
	.quad	0
	.quad	1
	.quad	2
	.quad	3
.LCPI0_4:
	.quad	5
	.quad	6
	.quad	7
	.quad	8
.LCPI0_5:
	.quad	1
	.quad	2
	.quad	3
	.quad	4
.LCPI0_8:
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
.LCPI0_6:
	.zero	16,2
.LCPI0_7:
	.zero	16,3
.LCPI0_10:
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.byte	2
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_11:
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_9:
	.quad	16
.LCPI0_12:
	.quad	8
	.text
	.globl	ouro_non_maximum_avx2
	.p2align	4
	.type	ouro_non_maximum_avx2,@function
ouro_non_maximum_avx2:
	cmpq	$3, %rsi
	jb	.LBB0_24
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$728, %rsp
	movq	800(%rsp), %r9
	movq	784(%rsp), %r12
	leaq	4(%rdx), %r13
	leaq	4(%r12), %rax
	leaq	4(%r8), %rcx
	leaq	-2(%rsi), %r10
	cmpq	$8, %r10
	movq	%rax, -16(%rsp)
	movq	%rcx, -32(%rsp)
	jae	.LBB0_3
	xorl	%r11d, %r11d
	jmp	.LBB0_12
.LBB0_3:
	vmovq	%rdx, %xmm2
	vmovq	%r13, %xmm3
	vmovq	%rax, %xmm4
	vmovq	%r12, %xmm5
	vmovq	%r8, %xmm6
	cmpq	$16, %r10
	movq	%rdi, -24(%rsp)
	movq	%rsi, -56(%rsp)
	movq	%r13, -64(%rsp)
	movq	%rdx, -40(%rsp)
	movq	%r10, -72(%rsp)
	jae	.LBB0_5
	xorl	%r11d, %r11d
.LBB0_9:
	movq	%r11, %r15
	movq	%r10, %rcx
	andq	$-8, %rcx
	vmovq	%r11, %xmm0
	vpbroadcastq	%xmm0, %ymm1
	vpor	.LCPI0_2(%rip), %ymm1, %ymm8
	vpor	.LCPI0_3(%rip), %ymm1, %ymm1
	movq	%r12, %rax
	movq	%rcx, -120(%rsp)
	movq	%rcx, %r12
	negq	%r12
	leaq	8(%r11), %r13
	addq	%r11, %r15
	leaq	2(%rdx), %rbp
	vpbroadcastq	%xmm2, %ymm2
	vmovdqu	%ymm2, 208(%rsp)
	vpbroadcastq	%xmm3, %ymm2
	vmovdqu	%ymm2, 176(%rsp)
	vpbroadcastq	%xmm4, %ymm0
	vmovdqu	%ymm0, 144(%rsp)
	vpbroadcastq	%xmm5, %ymm0
	vmovdqu	%ymm0, 112(%rsp)
	vpbroadcastq	%xmm6, %ymm0
	vmovdqu	%ymm0, 80(%rsp)
	vpbroadcastq	.LCPI0_12(%rip), %ymm0
	vmovdqu	%ymm0, 48(%rsp)
	movq	%r8, %r14
	vmovdqu	112(%rsp), %ymm13
	vmovdqu	208(%rsp), %ymm9
	vmovdqu	176(%rsp), %ymm11
	vmovdqu	80(%rsp), %ymm14
	.p2align	4
.LBB0_10:
	leaq	-7(%r13), %rcx
	leaq	-6(%r13), %rdx
	leaq	-5(%r13), %rsi
	leaq	-4(%r13), %rbx
	leaq	-3(%r13), %r9
	leaq	-2(%r13), %r10
	leaq	-1(%r13), %r11
	vmovq	%r13, %xmm2
	vmovq	%r11, %xmm3
	vpunpcklqdq	%xmm2, %xmm3, %xmm2
	vmovq	%r10, %xmm3
	vmovq	%r9, %xmm4
	vpunpcklqdq	%xmm3, %xmm4, %xmm3
	vinserti128	$1, %xmm2, %ymm3, %ymm0
	vmovdqu	%ymm0, -112(%rsp)
	vmovq	%rbx, %xmm2
	vmovq	%rsi, %xmm3
	vpunpcklqdq	%xmm2, %xmm3, %xmm2
	vmovq	%rdx, %xmm3
	vmovq	%rcx, %xmm4
	vpunpcklqdq	%xmm3, %xmm4, %xmm3
	vinserti128	$1, %xmm2, %ymm3, %ymm2
	vmovq	-7(%rdi,%r13), %xmm12
	vmovdqa	.LCPI0_10(%rip), %xmm5
	vpcmpeqb	%xmm5, %xmm12, %xmm3
	vpshufd	$85, %xmm3, %xmm4
	vpmovsxbq	%xmm4, %ymm0
	vmovdqu	%ymm0, 272(%rsp)
	vpmovsxbq	%xmm3, %ymm10
	vpminub	%xmm5, %xmm12, %xmm3
	vpcmpeqb	%xmm3, %xmm12, %xmm3
	vpcmpeqd	%xmm4, %xmm4, %xmm4
	vpxor	%xmm4, %xmm3, %xmm3
	vpshufd	$85, %xmm3, %xmm4
	vpmovsxbq	%xmm4, %ymm4
	vpmovsxbq	%xmm3, %ymm3
	vpaddq	%ymm1, %ymm1, %ymm5
	leaq	(%rax,%r15), %rcx
	leaq	2(%rax,%r15), %rdx
	leaq	4(%rax,%r15), %rsi
	leaq	6(%rax,%r15), %rdi
	vmovq	%rdi, %xmm6
	vmovq	%rsi, %xmm15
	vpunpcklqdq	%xmm6, %xmm15, %xmm15
	vmovq	%rdx, %xmm6
	vmovq	%rcx, %xmm7
	vpunpcklqdq	%xmm6, %xmm7, %xmm7
	vmovdqu	144(%rsp), %ymm0
	vpaddq	%ymm5, %ymm0, %ymm6
	vinserti128	$1, %xmm15, %ymm7, %ymm7
	vmovdqu	%ymm7, 240(%rsp)
	vpaddq	%ymm2, %ymm2, %ymm7
	vpaddq	%ymm7, %ymm13, %ymm7
	vblendvpd	%ymm3, %ymm7, %ymm6, %ymm7
	vpaddq	%ymm8, %ymm8, %ymm6
	vblendvpd	%ymm3, %ymm2, %ymm1, %ymm2
	vpaddq	%ymm5, %ymm9, %ymm3
	vpaddq	%ymm5, %ymm11, %ymm5
	leaq	8(%rax,%r15), %rcx
	leaq	10(%rax,%r15), %rdx
	leaq	12(%rax,%r15), %rsi
	leaq	14(%rax,%r15), %rdi
	vpaddq	%ymm2, %ymm2, %ymm2
	vpaddq	%ymm2, %ymm14, %ymm2
	vblendvpd	%ymm10, %ymm3, %ymm2, %ymm15
	vmovdqa	%ymm1, %ymm2
	vmovdqa	%ymm8, %ymm1
	vmovq	%rdi, %xmm8
	vblendvpd	%ymm10, %ymm5, %ymm7, %ymm3
	vmovq	%rsi, %xmm5
	vpunpcklqdq	%xmm8, %xmm5, %xmm5
	vmovq	%rdx, %xmm7
	vmovq	%rcx, %xmm8
	vpunpcklqdq	%xmm7, %xmm8, %xmm7
	vpaddq	%ymm6, %ymm0, %ymm8
	vinserti128	$1, %xmm5, %ymm7, %ymm5
	leaq	16(%r14,%r15), %rcx
	leaq	18(%r14,%r15), %rdx
	vmovdqu	-112(%rsp), %ymm0
	vpaddq	%ymm0, %ymm0, %ymm7
	vpaddq	%ymm7, %ymm13, %ymm7
	vblendvpd	%ymm4, %ymm7, %ymm8, %ymm7
	vmovq	%rdx, %xmm8
	vblendvpd	%ymm4, %ymm0, %ymm1, %ymm4
	vmovq	%rcx, %xmm10
	vpunpcklqdq	%xmm8, %xmm10, %xmm8
	vpaddq	%ymm6, %ymm9, %ymm10
	vpaddq	%ymm4, %ymm4, %ymm4
	vpaddq	%ymm4, %ymm14, %ymm4
	vmovupd	272(%rsp), %ymm0
	vblendvpd	%ymm0, %ymm10, %ymm4, %ymm4
	vpaddq	%ymm6, %ymm11, %ymm6
	leaq	12(%r14,%r15), %rcx
	leaq	14(%r14,%r15), %rdx
	vblendvpd	%ymm0, %ymm6, %ymm7, %ymm6
	vmovq	%rdx, %xmm7
	vmovq	%rcx, %xmm10
	vpunpcklqdq	%xmm7, %xmm10, %xmm7
	vxorpd	%xmm0, %xmm0, %xmm0
	vpcmpeqb	%xmm0, %xmm12, %xmm10
	vinserti128	$1, %xmm8, %ymm7, %ymm7
	vpshufd	$85, %xmm10, %xmm8
	vpmovsxbq	%xmm8, %ymm8
	leaq	4(%r14,%r15), %rcx
	leaq	6(%r14,%r15), %rdx
	leaq	8(%r14,%r15), %rsi
	leaq	10(%r14,%r15), %rdi
	vblendvpd	%ymm8, %ymm5, %ymm4, %ymm5
	vmovq	%rdi, %xmm12
	vblendvpd	%ymm8, %ymm7, %ymm6, %ymm4
	vmovq	%rsi, %xmm6
	vpunpcklqdq	%xmm12, %xmm6, %xmm6
	vmovq	%rdx, %xmm7
	vmovq	%rcx, %xmm8
	vpunpcklqdq	%xmm7, %xmm8, %xmm7
	vmovdqa	%ymm1, %ymm8
	vmovdqa	%ymm2, %ymm1
	vinserti128	$1, %xmm6, %ymm7, %ymm6
	vpmovsxbq	%xmm10, %ymm7
	vblendvpd	%ymm7, 240(%rsp), %ymm15, %ymm2
	vblendvpd	%ymm7, %ymm6, %ymm3, %ymm3
	vpextrq	$1, %xmm2, %rcx
	vmovq	%xmm2, %rdx
	vextracti128	$1, %ymm2, %xmm2
	vpextrq	$1, %xmm2, %rsi
	vmovq	%xmm2, %rdi
	vmovq	%xmm5, %r9
	vpextrq	$1, %xmm5, %r10
	vextracti128	$1, %ymm5, %xmm2
	vmovq	%xmm2, %r11
	vpextrq	$1, %xmm2, %rbx
	movzwl	(%rdx), %edx
	vmovd	%edx, %xmm2
	vpinsrw	$1, (%rcx), %xmm2, %xmm2
	vpinsrw	$2, (%rdi), %xmm2, %xmm2
	vpinsrw	$3, (%rsi), %xmm2, %xmm2
	vpinsrw	$4, (%r9), %xmm2, %xmm2
	vpinsrw	$5, (%r10), %xmm2, %xmm2
	vpinsrw	$6, (%r11), %xmm2, %xmm2
	vpextrq	$1, %xmm3, %rcx
	vmovq	%xmm3, %rdx
	vextracti128	$1, %ymm3, %xmm3
	vpextrq	$1, %xmm3, %rsi
	vmovq	%xmm3, %rdi
	vpinsrw	$7, (%rbx), %xmm2, %xmm2
	vmovq	%xmm4, %r9
	vpextrq	$1, %xmm4, %r10
	vextracti128	$1, %ymm4, %xmm3
	vmovq	%xmm3, %r11
	vpextrq	$1, %xmm3, %rbx
	movzwl	(%rdx), %edx
	vmovd	%edx, %xmm3
	vpinsrw	$1, (%rcx), %xmm3, %xmm3
	vpinsrw	$2, (%rdi), %xmm3, %xmm3
	vpinsrw	$3, (%rsi), %xmm3, %xmm3
	vpinsrw	$4, (%r9), %xmm3, %xmm3
	movq	800(%rsp), %r9
	vpinsrw	$5, (%r10), %xmm3, %xmm3
	vpinsrw	$6, (%r11), %xmm3, %xmm3
	vpinsrw	$7, (%rbx), %xmm3, %xmm3
	movq	-24(%rsp), %rdi
	vpmaxuw	%xmm3, %xmm2, %xmm2
	vmovdqu	(%rbp,%r15), %xmm3
	vpminuw	%xmm2, %xmm3, %xmm2
	vpcmpeqw	%xmm2, %xmm3, %xmm2
	vpacksswb	%xmm2, %xmm2, %xmm2
	vpminuw	.LCPI0_11(%rip), %xmm3, %xmm3
	vpackuswb	%xmm3, %xmm3, %xmm3
	vpblendvb	%xmm2, %xmm0, %xmm3, %xmm2
	vmovq	%xmm2, -7(%r9,%r13)
	vmovdqu	48(%rsp), %ymm0
	vpaddq	%ymm0, %ymm1, %ymm1
	vpaddq	%ymm0, %ymm8, %ymm8
	leaq	(%r12,%r13), %rcx
	addq	$8, %rcx
	addq	$8, %r13
	addq	$16, %rax
	addq	$16, %r14
	addq	$16, %rbp
	cmpq	$8, %rcx
	jne	.LBB0_10
	movq	-120(%rsp), %r11
	cmpq	%r11, -72(%rsp)
	movq	-56(%rsp), %rsi
	movq	784(%rsp), %r12
	movq	-64(%rsp), %r13
	movq	-40(%rsp), %rdx
	je	.LBB0_23
	jmp	.LBB0_12
.LBB0_5:
	movq	%r10, %r11
	andq	$-16, %r11
	vmovaps	.LCPI0_0(%rip), %ymm0
	vmovups	%ymm0, 144(%rsp)
	vmovdqa	.LCPI0_1(%rip), %ymm8
	vmovdqa	.LCPI0_2(%rip), %ymm9
	vmovdqa	.LCPI0_3(%rip), %ymm11
	xorl	%r15d, %r15d
	vmovdqa	%xmm2, 368(%rsp)
	vpbroadcastq	%xmm2, %ymm0
	vmovdqu	%ymm0, 208(%rsp)
	vmovdqa	%xmm3, 352(%rsp)
	vpbroadcastq	%xmm3, %ymm0
	vmovdqu	%ymm0, 176(%rsp)
	vmovdqa	%xmm4, 336(%rsp)
	vpbroadcastq	%xmm4, %ymm0
	vmovdqu	%ymm0, 560(%rsp)
	vmovdqa	%xmm5, 320(%rsp)
	vpbroadcastq	%xmm5, %ymm0
	vmovdqu	%ymm0, 528(%rsp)
	vmovdqa	%xmm6, 304(%rsp)
	vpbroadcastq	%xmm6, %ymm0
	vmovdqu	%ymm0, 496(%rsp)
	vpbroadcastq	.LCPI0_9(%rip), %ymm0
	vmovdqu	%ymm0, 464(%rsp)
	xorl	%eax, %eax
	movq	%r8, -48(%rsp)
	movq	%r11, -120(%rsp)
	.p2align	4
.LBB0_6:
	movq	%rax, -112(%rsp)
	vmovdqu	%ymm11, 240(%rsp)
	vmovdqu	%ymm9, 272(%rsp)
	vmovq	%rax, %xmm0
	vpbroadcastq	%xmm0, %ymm0
	movq	-112(%rsp), %rax
	addq	$9, %rax
	movq	-112(%rsp), %rcx
	leaq	10(%rcx), %rcx
	movq	-112(%rsp), %rdx
	leaq	11(%rdx), %rdx
	vpor	.LCPI0_4(%rip), %ymm0, %ymm10
	movq	-112(%rsp), %rsi
	leaq	12(%rsi), %rsi
	vmovq	%rsi, %xmm1
	vmovq	%rdx, %xmm2
	vpor	.LCPI0_5(%rip), %ymm0, %ymm3
	vmovq	%rcx, %xmm0
	vmovq	%rax, %xmm4
	movq	-112(%rsp), %rax
	addq	$13, %rax
	vpunpcklqdq	%xmm1, %xmm2, %xmm1
	movq	-112(%rsp), %rcx
	addq	$14, %rcx
	movq	-112(%rsp), %rdx
	addq	$15, %rdx
	addq	$16, -112(%rsp)
	vpunpcklqdq	%xmm0, %xmm4, %xmm0
	vmovq	-112(%rsp), %xmm2
	vmovq	%rdx, %xmm4
	vpunpcklqdq	%xmm2, %xmm4, %xmm2
	vinserti128	$1, %xmm1, %ymm0, %ymm13
	vmovq	%rcx, %xmm0
	vmovq	%rax, %xmm1
	vpunpcklqdq	%xmm0, %xmm1, %xmm0
	vinserti128	$1, %xmm2, %ymm0, %ymm0
	vmovdqu	%ymm0, 112(%rsp)
	vpaddq	%ymm9, %ymm9, %ymm12
	vpaddq	%ymm11, %ymm11, %ymm0
	vmovdqu	208(%rsp), %ymm1
	vpaddq	%ymm0, %ymm1, %ymm2
	vmovdqu	%ymm2, 400(%rsp)
	vmovq	%xmm3, %rbx
	vmovdqa	%ymm8, %ymm9
	vpaddq	%ymm8, %ymm8, %ymm2
	vmovdqu	%ymm8, 624(%rsp)
	vpaddq	%ymm2, %ymm1, %ymm1
	vmovdqu	%ymm1, 16(%rsp)
	vmovdqu	176(%rsp), %ymm1
	vpaddq	%ymm0, %ymm1, %ymm15
	vmovdqu	(%rdi,%rbx), %xmm6
	vpaddq	%ymm2, %ymm1, %ymm4
	vmovdqu	%ymm4, 432(%rsp)
	vmovdqu	560(%rsp), %ymm8
	vpaddq	%ymm0, %ymm8, %ymm1
	vpaddq	%ymm2, %ymm8, %ymm2
	vpcmpeqb	.LCPI0_6(%rip), %xmm6, %xmm4
	vextracti128	$1, %ymm3, %xmm0
	vpextrq	$1, %xmm0, %rcx
	movq	%rcx, (%rsp)
	vpmaxub	.LCPI0_7(%rip), %xmm6, %xmm5
	vmovdqa	%xmm6, 48(%rsp)
	vmovq	%xmm0, %rbp
	vextracti128	$1, %ymm10, %xmm14
	vmovq	%xmm14, 8(%rsp)
	vpcmpeqb	%xmm5, %xmm6, %xmm0
	vpextrq	$1, %xmm14, 80(%rsp)
	vpaddq	%ymm3, %ymm3, %ymm5
	vpmovsxbq	%xmm0, %ymm14
	vmovdqu	528(%rsp), %ymm7
	vpaddq	%ymm5, %ymm7, %ymm5
	vblendvpd	%ymm14, %ymm5, %ymm1, %ymm6
	vpmovsxbw	%xmm4, %ymm5
	leaq	(%r12,%r15), %rdi
	vpextrq	$1, %xmm3, %r9
	vpmovsxbq	%xmm4, %ymm4
	leaq	(%r12,%rbx,2), %r10
	movq	%rbx, -8(%rsp)
	vmovupd	240(%rsp), %ymm1
	vblendvpd	%ymm14, %ymm3, %ymm1, %ymm3
	vextracti128	$1, %ymm5, %xmm11
	vmovdqa	%xmm11, 384(%rsp)
	leaq	(%r12,%r9,2), %r11
	leaq	(%r12,%rbp,2), %r14
	leaq	(%r12,%rcx,2), %rsi
	vpmovsxbw	%xmm0, %ymm14
	vmovq	%xmm10, %r13
	vpextrq	$1, %xmm10, %r8
	vpaddq	%ymm3, %ymm3, %ymm0
	vmovdqu	496(%rsp), %ymm1
	vpaddq	%ymm0, %ymm1, %ymm0
	vblendvpd	%ymm4, 400(%rsp), %ymm0, %ymm0
	vmovupd	%ymm0, 400(%rsp)
	vextracti128	$1, %ymm14, %xmm0
	vblendvpd	%ymm4, %ymm15, %ymm6, %ymm3
	vmovupd	%ymm3, 688(%rsp)
	vpaddq	%ymm13, %ymm13, %ymm3
	vpmovsxwq	%xmm0, %ymm4
	vpaddq	%ymm3, %ymm7, %ymm3
	vblendvpd	%ymm4, %ymm3, %ymm2, %ymm2
	vpmovsxwq	%xmm11, %ymm3
	leaq	(%r12,%r13,2), %rcx
	leaq	(%r12,%r8,2), %rax
	vblendvpd	%ymm4, %ymm13, %ymm9, %ymm4
	vmovq	%r14, %xmm6
	movq	8(%rsp), %rdx
	leaq	(%r12,%rdx,2), %r14
	vpaddq	%ymm4, %ymm4, %ymm4
	vpaddq	%ymm4, %ymm1, %ymm9
	vmovdqa	%ymm1, %ymm11
	vblendvpd	%ymm3, 432(%rsp), %ymm2, %ymm2
	vmovupd	%ymm2, 432(%rsp)
	vblendvpd	%ymm3, 16(%rsp), %ymm9, %ymm1
	vmovupd	%ymm1, 592(%rsp)
	vmovq	%r11, %xmm2
	vmovq	%rdi, %xmm3
	vmovq	%r10, %xmm13
	vpunpcklqdq	%xmm6, %xmm2, %xmm2
	vpunpcklqdq	%xmm13, %xmm3, %xmm3
	vmovq	%r14, %xmm6
	vmovq	%rax, %xmm13
	vinserti128	$1, %xmm2, %ymm3, %ymm2
	vmovdqu	%ymm2, 16(%rsp)
	vpunpcklqdq	%xmm6, %xmm13, %xmm2
	vmovq	%rcx, %xmm6
	vmovq	%rsi, %xmm13
	vpunpcklqdq	%xmm6, %xmm13, %xmm6
	vmovdqa	%ymm8, %ymm1
	vpaddq	%ymm12, %ymm8, %ymm15
	leaq	20(%r12,%r15), %rax
	leaq	22(%r12,%r15), %rsi
	vpshufd	$238, %xmm14, %xmm14
	vinserti128	$1, %xmm2, %ymm6, %ymm2
	vmovdqu	%ymm2, 656(%rsp)
	vpaddq	%ymm10, %ymm10, %ymm2
	vpaddq	%ymm2, %ymm7, %ymm2
	vpmovsxwq	%xmm14, %ymm6
	vblendvpd	%ymm6, %ymm2, %ymm15, %ymm2
	vmovq	%rsi, %xmm14
	vmovq	%rax, %xmm15
	vpunpcklqdq	%xmm14, %xmm15, %xmm15
	vpshufd	$238, %xmm5, %xmm5
	vmovupd	272(%rsp), %ymm3
	vblendvpd	%ymm6, %ymm10, %ymm3, %ymm6
	vmovdqu	176(%rsp), %ymm8
	vpaddq	%ymm12, %ymm8, %ymm10
	leaq	28(%r12,%r15), %rax
	leaq	30(%r12,%r15), %rsi
	vpmovsxwq	%xmm5, %ymm5
	vblendvpd	%ymm5, %ymm10, %ymm2, %ymm13
	vmovq	%rsi, %xmm2
	vmovq	%rax, %xmm14
	vpunpcklqdq	%xmm2, %xmm14, %xmm3
	leaq	24(%r12,%r15), %rax
	leaq	26(%r12,%r15), %rsi
	vmovdqu	208(%rsp), %ymm4
	vpaddq	%ymm4, %ymm12, %ymm12
	vpaddq	%ymm6, %ymm6, %ymm6
	vmovdqa	%ymm11, %ymm2
	vpaddq	%ymm6, %ymm11, %ymm6
	vblendvpd	%ymm5, %ymm12, %ymm6, %ymm12
	vmovq	%rsi, %xmm5
	vmovq	%rax, %xmm6
	vpunpcklqdq	%xmm5, %xmm6, %xmm5
	vpshufd	$238, %xmm0, %xmm0
	vmovdqu	144(%rsp), %ymm10
	vpaddq	%ymm10, %ymm10, %ymm6
	vinserti128	$1, %xmm3, %ymm5, %ymm9
	vmovdqu	112(%rsp), %ymm3
	vpaddq	%ymm3, %ymm3, %ymm5
	vpmovsxwq	%xmm0, %ymm0
	vpaddq	%ymm5, %ymm7, %ymm5
	vpaddq	%ymm6, %ymm1, %ymm14
	vblendvpd	%ymm0, %ymm5, %ymm14, %ymm5
	movq	-48(%rsp), %rdi
	leaq	32(%rdi,%r15), %rax
	leaq	34(%rdi,%r15), %rsi
	vmovq	%rsi, %xmm14
	vmovq	%rax, %xmm7
	vpunpcklqdq	%xmm14, %xmm7, %xmm7
	vblendvpd	%ymm0, %ymm3, %ymm10, %ymm14
	vpshufd	$238, 384(%rsp), %xmm0
	vpmovsxwq	%xmm0, %ymm1
	vpaddq	%ymm6, %ymm8, %ymm0
	vblendvpd	%ymm1, %ymm0, %ymm5, %ymm5
	vpaddq	%ymm6, %ymm4, %ymm6
	leaq	28(%rdi,%r15), %rax
	leaq	30(%rdi,%r15), %rsi
	vpxor	%xmm0, %xmm0, %xmm0
	vpcmpeqb	48(%rsp), %xmm0, %xmm0
	vpaddq	%ymm14, %ymm14, %ymm11
	vpaddq	%ymm2, %ymm11, %ymm11
	vblendvpd	%ymm1, %ymm6, %ymm11, %ymm6
	vmovq	%rsi, %xmm1
	vmovq	%rax, %xmm11
	vpunpcklqdq	%xmm1, %xmm11, %xmm11
	vpmovsxbw	%xmm0, %ymm1
	vinserti128	$1, %xmm7, %ymm11, %ymm7
	vextracti128	$1, %ymm1, %xmm14
	vpshufd	$238, %xmm14, %xmm11
	vpmovsxwq	%xmm11, %ymm8
	vblendvpd	%ymm8, %ymm9, %ymm6, %ymm11
	leaq	18(%r12,%r15), %rax
	movq	80(%rsp), %r10
	leaq	(%r12,%r10,2), %rsi
	vblendvpd	%ymm8, %ymm7, %ymm5, %ymm2
	vmovq	%rax, %xmm5
	vmovq	%rsi, %xmm6
	vpunpcklqdq	%xmm5, %xmm6, %xmm6
	movq	-32(%rsp), %rsi
	leaq	(%rsi,%r9,2), %rax
	leaq	(%rsi,%rbp,2), %rcx
	vmovq	%rcx, %xmm5
	vmovq	%rax, %xmm7
	vpunpcklqdq	%xmm5, %xmm7, %xmm5
	leaq	(%rsi,%r8,2), %rax
	leaq	(%rsi,%rdx,2), %rcx
	vmovq	%rcx, %xmm7
	vmovq	%rax, %xmm8
	vpunpcklqdq	%xmm7, %xmm8, %xmm7
	vinserti128	$1, %xmm15, %ymm6, %ymm6
	leaq	24(%rdi,%r15), %rax
	leaq	26(%rdi,%r15), %rcx
	vmovq	%rcx, %xmm8
	vmovq	%rax, %xmm15
	vpunpcklqdq	%xmm8, %xmm15, %xmm8
	leaq	(%rsi,%r10,2), %rax
	leaq	22(%rdi,%r15), %rcx
	vmovq	%rcx, %xmm15
	vmovq	%rax, %xmm3
	vpunpcklqdq	%xmm15, %xmm3, %xmm3
	vinserti128	$1, %xmm8, %ymm3, %ymm3
	vpmovsxwq	%xmm14, %ymm8
	vmovupd	592(%rsp), %ymm4
	vblendvpd	%ymm8, %ymm6, %ymm4, %ymm9
	leaq	(%rsi,%r13,2), %rax
	movq	(%rsp), %rcx
	leaq	(%rsi,%rcx,2), %rcx
	vmovupd	432(%rsp), %ymm6
	vblendvpd	%ymm8, %ymm3, %ymm6, %ymm14
	vmovdqu	624(%rsp), %ymm8
	vmovq	%rax, %xmm3
	vmovq	%rcx, %xmm6
	vpunpcklqdq	%xmm3, %xmm6, %xmm3
	vinserti128	$1, %xmm7, %ymm3, %ymm3
	vpshufd	$238, %xmm1, %xmm1
	vpmovsxwq	%xmm1, %ymm1
	vblendvpd	%ymm1, 656(%rsp), %ymm12, %ymm6
	leaq	4(%rdi,%r15), %rax
	leaq	(%rsi,%rbx,2), %rcx
	vblendvpd	%ymm1, %ymm3, %ymm13, %ymm1
	vmovq	%rax, %xmm3
	vmovq	%rcx, %xmm7
	vpunpcklqdq	%xmm7, %xmm3, %xmm3
	vpmovsxbq	%xmm0, %ymm0
	vmovupd	400(%rsp), %ymm4
	vblendvpd	%ymm0, 16(%rsp), %ymm4, %ymm7
	vinserti128	$1, %xmm5, %ymm3, %ymm3
	vmovupd	688(%rsp), %ymm4
	vblendvpd	%ymm0, %ymm3, %ymm4, %ymm0
	vmovq	%xmm7, %r11
	vpextrq	$1, %xmm7, %r10
	vextracti128	$1, %ymm7, %xmm3
	vmovq	%xmm3, %rdx
	vpextrq	$1, %xmm3, %r8
	vpextrq	$1, %xmm6, 80(%rsp)
	vmovq	%xmm6, %r9
	vextracti128	$1, %ymm6, %xmm3
	vpextrq	$1, %xmm3, 112(%rsp)
	vmovq	%xmm3, %rbx
	vmovq	%xmm9, %r13
	vpextrq	$1, %xmm9, %rbp
	vextracti128	$1, %ymm9, %xmm3
	vmovdqu	272(%rsp), %ymm9
	vmovq	%xmm3, %rsi
	vpextrq	$1, %xmm3, %rax
	vmovq	%xmm11, %r14
	vpextrq	$1, %xmm11, %rdi
	vextracti128	$1, %ymm11, %xmm3
	vmovdqu	240(%rsp), %ymm11
	movzwl	(%r11), %r11d
	vmovd	%r11d, %xmm5
	vpinsrw	$1, (%r10), %xmm5, %xmm5
	vmovq	%xmm3, %rcx
	vpextrq	$1, %xmm3, %r11
	movzwl	(%r13), %r10d
	vmovd	%r10d, %xmm3
	vmovq	%xmm0, %r10
	vpinsrw	$1, (%rbp), %xmm3, %xmm3
	vpextrq	$1, %xmm0, 48(%rsp)
	vpinsrw	$2, (%rdx), %xmm5, %xmm5
	vextracti128	$1, %ymm0, %xmm0
	vmovq	%xmm0, %rbp
	vpinsrw	$2, (%rsi), %xmm3, %xmm3
	vpextrq	$1, %xmm0, 16(%rsp)
	vpinsrw	$3, (%rax), %xmm3, %xmm0
	vpinsrw	$3, (%r8), %xmm5, %xmm3
	vpinsrw	$4, (%r9), %xmm3, %xmm3
	vpextrq	$1, %xmm1, %r8
	vpinsrw	$4, (%r14), %xmm0, %xmm0
	vmovq	%xmm1, %r9
	vextracti128	$1, %ymm1, %xmm1
	movq	80(%rsp), %rax
	vpinsrw	$5, (%rax), %xmm3, %xmm3
	vpextrq	$1, %xmm1, %rsi
	vpinsrw	$5, (%rdi), %xmm0, %xmm0
	vmovq	%xmm1, %rdx
	vmovq	%xmm14, %rax
	vpinsrw	$6, (%rbx), %xmm3, %xmm1
	vpextrq	$1, %xmm14, %r14
	vpinsrw	$6, (%rcx), %xmm0, %xmm0
	vextracti128	$1, %ymm14, %xmm3
	vmovq	%xmm3, %rbx
	movq	112(%rsp), %rcx
	vpinsrw	$7, (%rcx), %xmm1, %xmm1
	vpextrq	$1, %xmm3, %r13
	vpinsrw	$7, (%r11), %xmm0, %xmm0
	vmovq	%xmm2, %r11
	vpextrq	$1, %xmm2, %rcx
	vextracti128	$1, %ymm2, %xmm2
	movzwl	(%rax), %eax
	vmovd	%eax, %xmm3
	movzwl	(%r10), %eax
	vmovq	%xmm2, %r10
	vmovd	%eax, %xmm4
	vpextrq	$1, %xmm2, %rax
	vinserti128	$1, %xmm0, %ymm1, %ymm0
	movq	48(%rsp), %rdi
	vpinsrw	$1, (%rdi), %xmm4, %xmm1
	vpinsrw	$1, (%r14), %xmm3, %xmm2
	vpinsrw	$2, (%rbp), %xmm1, %xmm1
	vpinsrw	$2, (%rbx), %xmm2, %xmm2
	movq	-24(%rsp), %rdi
	movq	16(%rsp), %rbx
	vpinsrw	$3, (%rbx), %xmm1, %xmm1
	vpinsrw	$3, (%r13), %xmm2, %xmm2
	vpinsrw	$4, (%r9), %xmm1, %xmm1
	movq	800(%rsp), %r9
	vpinsrw	$4, (%r11), %xmm2, %xmm2
	movq	-120(%rsp), %r11
	vpinsrw	$5, (%r8), %xmm1, %xmm1
	vpinsrw	$5, (%rcx), %xmm2, %xmm2
	vpinsrw	$6, (%rdx), %xmm1, %xmm1
	vpinsrw	$6, (%r10), %xmm2, %xmm2
	vpinsrw	$7, (%rsi), %xmm1, %xmm1
	movq	-40(%rsp), %rdx
	vpinsrw	$7, (%rax), %xmm2, %xmm2
	movq	-112(%rsp), %rax
	vinserti128	$1, %xmm2, %ymm1, %ymm1
	vpmaxuw	%ymm1, %ymm0, %ymm0
	movq	-8(%rsp), %rcx
	vmovdqu	(%rdx,%rcx,2), %ymm1
	vpminuw	%ymm0, %ymm1, %ymm0
	vpcmpeqw	%ymm0, %ymm1, %ymm0
	vpminuw	.LCPI0_8(%rip), %ymm1, %ymm1
	vpandn	%ymm1, %ymm0, %ymm0
	vextracti128	$1, %ymm0, %xmm1
	vpackuswb	%xmm1, %xmm0, %xmm0
	vmovdqu	%xmm0, (%r9,%rcx)
	vmovdqu	464(%rsp), %ymm0
	vpaddq	%ymm0, %ymm11, %ymm11
	vpaddq	%ymm0, %ymm9, %ymm9
	vpaddq	%ymm0, %ymm8, %ymm8
	vpaddq	%ymm0, %ymm10, %ymm10
	vmovdqu	%ymm10, 144(%rsp)
	addq	$32, %r15
	cmpq	%r11, %rax
	jne	.LBB0_6
	movq	-72(%rsp), %r10
	cmpq	%r11, %r10
	movq	-48(%rsp), %r8
	movq	-56(%rsp), %rsi
	movq	-64(%rsp), %r13
	vmovdqa	368(%rsp), %xmm2
	vmovdqa	352(%rsp), %xmm3
	vmovdqa	336(%rsp), %xmm4
	vmovdqa	320(%rsp), %xmm5
	vmovdqa	304(%rsp), %xmm6
	jne	.LBB0_8
.LBB0_23:
	addq	$728, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_24:
	vzeroupper
	retq
.LBB0_8:
	testb	$8, %r10b
	jne	.LBB0_9
.LBB0_12:
	subq	%r11, %rsi
	addq	$-2, %rsi
	leaq	(%rdx,%r11,2), %rax
	leaq	(%rdi,%r11), %rcx
	incq	%rcx
	leaq	(%r12,%r11,2), %rdx
	addq	$2, %rdx
	leaq	(%r9,%r11), %r14
	incq	%r14
	xorl	%r9d, %r9d
	movq	%rax, %rbx
	jmp	.LBB0_13
	.p2align	4
.LBB0_22:
	movb	%bpl, (%r14,%r9)
	incq	%r9
	addq	$2, %rbx
	addq	$2, %rdx
	movq	%r15, %r11
	cmpq	%r9, %rsi
	je	.LBB0_23
.LBB0_13:
	leaq	1(%r11), %r15
	movzbl	(%rcx,%r9), %edi
	testl	%edi, %edi
	je	.LBB0_18
	cmpl	$2, %edi
	je	.LBB0_17
	cmpl	$1, %edi
	jne	.LBB0_19
	leaq	(%r8,%r11,2), %r10
	movq	-16(%rsp), %rdi
	leaq	(%rdi,%r11,2), %rdi
	jmp	.LBB0_20
	.p2align	4
.LBB0_17:
	leaq	(,%r11,2), %rdi
	addq	%r13, %rdi
	movq	%rbx, %r10
	jmp	.LBB0_20
	.p2align	4
.LBB0_18:
	leaq	(%r12,%r11,2), %r10
	movq	-32(%rsp), %rdi
	leaq	(%rdi,%r11,2), %rdi
	jmp	.LBB0_20
	.p2align	4
.LBB0_19:
	leaq	(%r8,%r15,2), %r10
	movq	%rdx, %rdi
.LBB0_20:
	movzwl	(%r10), %r10d
	movzwl	(%rdi), %edi
	cmpw	%di, %r10w
	cmoval	%r10d, %edi
	movzwl	2(%rax,%r9,2), %r10d
	movzwl	%r10w, %r11d
	cmpl	$255, %r11d
	movl	$255, %ebp
	cmovbl	%r10d, %ebp
	cmpw	%di, %r11w
	ja	.LBB0_22
	xorl	%ebp, %ebp
	jmp	.LBB0_22
.Lfunc_end0:
	.size	ouro_non_maximum_avx2, .Lfunc_end0-ouro_non_maximum_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
