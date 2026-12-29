/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.zero	16,1
.LCPI0_4:
	.byte	1
	.byte	1
	.byte	1
	.byte	1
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
.LCPI0_6:
	.quad	0x406fe00000000000
	.quad	0x406fe00000000000
.LCPI0_7:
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
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_1:
	.long	255
.LCPI0_2:
	.long	0x3a83126f
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_3:
	.quad	0x406fe00000000000
	.text
	.globl	ouro_histeq_avx2
	.p2align	4
	.type	ouro_histeq_avx2,@function
ouro_histeq_avx2:
	testq	%rsi, %rsi
	je	.LBB0_27
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%rdx, %r15
	movq	136(%rsp), %r13
	movq	72(%rsp), %r9
	movq	56(%rsp), %rax
	movabsq	$281474976710640, %r14
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%r10d, %r10d
	jmp	.LBB0_12
.LBB0_3:
	cmpq	$16, %rsi
	jae	.LBB0_5
	xorl	%r10d, %r10d
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %r10
	andq	%r14, %r10
	xorl	%ecx, %ecx
	.p2align	4
.LBB0_6:
	movzbl	(%rax,%rcx), %edx
	movzwl	(%r9,%rdx,2), %edx
	vmovd	%edx, %xmm0
	movzbl	1(%rax,%rcx), %edx
	vpinsrw	$1, (%r9,%rdx,2), %xmm0, %xmm0
	movzbl	2(%rax,%rcx), %edx
	vpinsrw	$2, (%r9,%rdx,2), %xmm0, %xmm0
	movzbl	3(%rax,%rcx), %edx
	vpinsrw	$3, (%r9,%rdx,2), %xmm0, %xmm0
	movzbl	4(%rax,%rcx), %edx
	vpinsrw	$4, (%r9,%rdx,2), %xmm0, %xmm0
	movzbl	5(%rax,%rcx), %edx
	vpinsrw	$5, (%r9,%rdx,2), %xmm0, %xmm0
	movzbl	6(%rax,%rcx), %edx
	vpinsrw	$6, (%r9,%rdx,2), %xmm0, %xmm0
	movzbl	7(%rax,%rcx), %edx
	vpinsrw	$7, (%r9,%rdx,2), %xmm0, %xmm0
	movzbl	8(%rax,%rcx), %edx
	movzwl	(%r9,%rdx,2), %edx
	vmovd	%edx, %xmm1
	movzbl	9(%rax,%rcx), %edx
	vpinsrw	$1, (%r9,%rdx,2), %xmm1, %xmm1
	movzbl	10(%rax,%rcx), %edx
	vpinsrw	$2, (%r9,%rdx,2), %xmm1, %xmm1
	movzbl	11(%rax,%rcx), %edx
	vpinsrw	$3, (%r9,%rdx,2), %xmm1, %xmm1
	movzbl	12(%rax,%rcx), %edx
	vpinsrw	$4, (%r9,%rdx,2), %xmm1, %xmm1
	movzbl	13(%rax,%rcx), %edx
	vpinsrw	$5, (%r9,%rdx,2), %xmm1, %xmm1
	movzbl	14(%rax,%rcx), %edx
	vpinsrw	$6, (%r9,%rdx,2), %xmm1, %xmm1
	movzbl	15(%rax,%rcx), %edx
	vpinsrw	$7, (%r9,%rdx,2), %xmm1, %xmm1
	vmovdqu	%xmm1, 16(%r13,%rcx,2)
	vmovdqu	%xmm0, (%r13,%rcx,2)
	addq	$16, %rcx
	cmpq	%rcx, %r10
	jne	.LBB0_6
	cmpq	%r10, %rsi
	je	.LBB0_13
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%rdi, %r12
	movq	%r8, %rbx
	movq	%r10, %rcx
	leaq	12(%r14), %r10
	andq	%rsi, %r10
	.p2align	4
.LBB0_10:
	movzbl	(%rax,%rcx), %edx
	movzbl	1(%rax,%rcx), %edi
	movzbl	2(%rax,%rcx), %r8d
	movzbl	3(%rax,%rcx), %r11d
	movzwl	(%r9,%rdx,2), %edx
	vmovd	%edx, %xmm0
	vpinsrw	$1, (%r9,%rdi,2), %xmm0, %xmm0
	vpinsrw	$2, (%r9,%r8,2), %xmm0, %xmm0
	vpinsrw	$3, (%r9,%r11,2), %xmm0, %xmm0
	vmovq	%xmm0, (%r13,%rcx,2)
	addq	$4, %rcx
	cmpq	%rcx, %r10
	jne	.LBB0_10
	cmpq	%r10, %rsi
	movq	%rbx, %r8
	movq	%r12, %rdi
	je	.LBB0_13
	.p2align	4
.LBB0_12:
	movzbl	(%rax,%r10), %ecx
	movzwl	(%r9,%rcx,2), %ecx
	movw	%cx, (%r13,%r10,2)
	incq	%r10
	cmpq	%r10, %rsi
	jne	.LBB0_12
.LBB0_13:
	movq	120(%rsp), %rdx
	movq	104(%rsp), %r9
	movq	88(%rsp), %r10
	cmpq	$4, %rsi
	jae	.LBB0_15
	xorl	%ecx, %ecx
	movq	%rax, %r12
	jmp	.LBB0_24
.LBB0_15:
	cmpq	$16, %rsi
	jae	.LBB0_17
	xorl	%ecx, %ecx
	movq	%rax, %r12
	jmp	.LBB0_21
.LBB0_17:
	movq	%rsi, %rcx
	andq	%r14, %rcx
	xorl	%r12d, %r12d
	vbroadcastss	.LCPI0_1(%rip), %ymm0
	vbroadcastss	.LCPI0_2(%rip), %ymm1
	vmovdqa	.LCPI0_0(%rip), %xmm2
	vbroadcastsd	.LCPI0_3(%rip), %ymm3
	vxorpd	%xmm4, %xmm4, %xmm4
	.p2align	4
.LBB0_18:
	vmovdqu	(%rdi,%r12), %xmm11
	vmovdqu	(%r15,%r12), %xmm10
	vmovdqu	(%r8,%r12), %xmm5
	vpmaxub	%xmm5, %xmm10, %xmm6
	vpmaxub	%xmm6, %xmm11, %xmm6
	vmovdqu	(%rax,%r12), %xmm7
	vpmovzxwd	(%r13,%r12,2), %ymm8
	vpmaxub	%xmm2, %xmm7, %xmm9
	vpmovzxwd	16(%r13,%r12,2), %ymm12
	vpmovzxbd	%xmm6, %ymm13
	vpshufd	$238, %xmm6, %xmm14
	vpmovzxbd	%xmm14, %ymm14
	vpmulld	%ymm12, %ymm14, %ymm14
	vpmulld	%ymm8, %ymm13, %ymm13
	vpmovzxbd	%xmm9, %ymm15
	vpshufd	$238, %xmm9, %xmm9
	vpmovzxbd	%xmm9, %ymm9
	vpslld	$8, %ymm9, %ymm9
	vpcmpgtd	%ymm14, %ymm9, %ymm9
	vpslld	$8, %ymm15, %ymm14
	vpcmpgtd	%ymm13, %ymm14, %ymm13
	vpackssdw	%ymm9, %ymm13, %ymm14
	vextracti128	$1, %ymm14, %xmm15
	vpacksswb	%xmm15, %xmm14, %xmm14
	vblendvps	%ymm13, %ymm8, %ymm0, %ymm8
	vpshufd	$216, %xmm14, %xmm13
	vblendvps	%ymm9, %ymm12, %ymm0, %ymm9
	vextractf128	$1, %ymm9, %xmm12
	vcvtdq2pd	%xmm12, %ymm12
	vcvtdq2pd	%xmm9, %ymm9
	vpblendvb	%xmm13, %xmm7, %xmm6, %xmm6
	vpmaxub	%xmm2, %xmm6, %xmm6
	vpshufd	$238, %xmm6, %xmm7
	vpmovzxbd	%xmm7, %ymm7
	vextracti128	$1, %ymm7, %xmm13
	vcvtdq2pd	%xmm13, %ymm13
	vextractf128	$1, %ymm8, %xmm14
	vdivpd	%ymm13, %ymm12, %ymm12
	vcvtdq2pd	%xmm14, %ymm13
	vcvtdq2pd	%xmm7, %ymm7
	vdivpd	%ymm7, %ymm9, %ymm7
	vpmovzxbd	%xmm6, %ymm6
	vextracti128	$1, %ymm6, %xmm9
	vcvtdq2pd	%xmm9, %ymm9
	vdivpd	%ymm9, %ymm13, %ymm9
	vcvtdq2pd	%xmm8, %ymm8
	vcvtdq2pd	%xmm6, %ymm6
	vdivpd	%ymm6, %ymm8, %ymm6
	vcvtpd2ps	%ymm12, %xmm12
	vcvtpd2ps	%ymm7, %xmm8
	vcvtpd2ps	%ymm9, %xmm7
	vcvtpd2ps	%ymm6, %xmm6
	vcvtps2pd	%xmm6, %ymm6
	vcvtps2pd	%xmm7, %ymm7
	vcvtps2pd	%xmm8, %ymm8
	vcvtps2pd	%xmm12, %ymm9
	vpmovzxbd	%xmm11, %ymm11
	vcvtdq2pd	%xmm11, %ymm12
	vextracti128	$1, %ymm11, %xmm11
	vcvtdq2pd	%xmm11, %ymm11
	vpbroadcastq	8(%rdi,%r12), %xmm13
	vpmovzxbd	%xmm13, %ymm13
	vcvtdq2pd	%xmm13, %ymm14
	vextracti128	$1, %ymm13, %xmm13
	vcvtdq2pd	%xmm13, %ymm13
	vmulpd	%ymm9, %ymm13, %ymm13
	vmulpd	%ymm8, %ymm14, %ymm14
	vmulpd	%ymm7, %ymm11, %ymm11
	vmulpd	%ymm6, %ymm12, %ymm12
	vcvtpd2ps	%ymm12, %xmm12
	vcvtpd2ps	%ymm11, %xmm11
	vcvtpd2ps	%ymm14, %xmm14
	vcvtpd2ps	%ymm13, %xmm13
	vinsertf128	$1, %xmm11, %ymm12, %ymm11
	vinsertf128	$1, %xmm13, %ymm14, %ymm12
	vaddps	%ymm1, %ymm11, %ymm11
	vextractf128	$1, %ymm11, %xmm13
	vcvtps2pd	%xmm13, %ymm13
	vcvtps2pd	%xmm11, %ymm11
	vaddps	%ymm1, %ymm12, %ymm12
	vextractf128	$1, %ymm12, %xmm14
	vcvtps2pd	%xmm14, %ymm14
	vcvtps2pd	%xmm12, %ymm12
	vminpd	%ymm3, %ymm12, %ymm12
	vminpd	%ymm3, %ymm14, %ymm14
	vminpd	%ymm3, %ymm11, %ymm11
	vminpd	%ymm3, %ymm13, %ymm13
	vcmpltpd	%ymm12, %ymm4, %ymm15
	vandpd	%ymm12, %ymm15, %ymm12
	vcmpltpd	%ymm14, %ymm4, %ymm15
	vandpd	%ymm14, %ymm15, %ymm14
	vcmpltpd	%ymm11, %ymm4, %ymm15
	vandpd	%ymm11, %ymm15, %ymm11
	vcmpltpd	%ymm13, %ymm4, %ymm15
	vandpd	%ymm13, %ymm15, %ymm13
	vroundpd	$9, %ymm13, %ymm13
	vroundpd	$9, %ymm11, %ymm11
	vroundpd	$9, %ymm12, %ymm12
	vcvttpd2dq	%ymm12, %xmm12
	vroundpd	$9, %ymm14, %ymm14
	vcvttpd2dq	%ymm14, %xmm14
	vinsertf128	$1, %xmm14, %ymm12, %ymm12
	vcvttpd2dq	%ymm11, %xmm11
	vcvttpd2dq	%ymm13, %xmm13
	vinsertf128	$1, %xmm13, %ymm11, %ymm11
	vandpd	%ymm0, %ymm11, %ymm11
	vandpd	%ymm0, %ymm12, %ymm12
	vpackusdw	%ymm12, %ymm11, %ymm11
	vextracti128	$1, %ymm11, %xmm12
	vpackuswb	%xmm12, %xmm11, %xmm11
	vpbroadcastq	8(%r15,%r12), %xmm12
	vpshufd	$216, %xmm11, %xmm11
	vpmovzxbd	%xmm10, %ymm10
	vcvtdq2pd	%xmm10, %ymm13
	vmovdqu	%xmm11, (%r10,%r12)
	vextracti128	$1, %ymm10, %xmm10
	vcvtdq2pd	%xmm10, %ymm10
	vpmovzxbd	%xmm12, %ymm11
	vcvtdq2pd	%xmm11, %ymm12
	vextracti128	$1, %ymm11, %xmm11
	vcvtdq2pd	%xmm11, %ymm11
	vmulpd	%ymm9, %ymm11, %ymm11
	vmulpd	%ymm8, %ymm12, %ymm12
	vmulpd	%ymm7, %ymm10, %ymm10
	vmulpd	%ymm6, %ymm13, %ymm13
	vcvtpd2ps	%ymm13, %xmm13
	vcvtpd2ps	%ymm10, %xmm10
	vcvtpd2ps	%ymm12, %xmm12
	vinsertf128	$1, %xmm10, %ymm13, %ymm10
	vcvtpd2ps	%ymm11, %xmm11
	vinsertf128	$1, %xmm11, %ymm12, %ymm11
	vaddps	%ymm1, %ymm10, %ymm10
	vextractf128	$1, %ymm10, %xmm12
	vcvtps2pd	%xmm12, %ymm12
	vaddps	%ymm1, %ymm11, %ymm11
	vcvtps2pd	%xmm10, %ymm10
	vextractf128	$1, %ymm11, %xmm13
	vcvtps2pd	%xmm13, %ymm13
	vcvtps2pd	%xmm11, %ymm11
	vminpd	%ymm3, %ymm11, %ymm11
	vminpd	%ymm3, %ymm13, %ymm13
	vminpd	%ymm3, %ymm10, %ymm10
	vminpd	%ymm3, %ymm12, %ymm12
	vcmpltpd	%ymm11, %ymm4, %ymm14
	vandpd	%ymm11, %ymm14, %ymm11
	vcmpltpd	%ymm13, %ymm4, %ymm14
	vandpd	%ymm13, %ymm14, %ymm13
	vcmpltpd	%ymm10, %ymm4, %ymm14
	vandpd	%ymm10, %ymm14, %ymm10
	vcmpltpd	%ymm12, %ymm4, %ymm14
	vandpd	%ymm12, %ymm14, %ymm12
	vroundpd	$9, %ymm12, %ymm12
	vroundpd	$9, %ymm10, %ymm10
	vroundpd	$9, %ymm13, %ymm13
	vroundpd	$9, %ymm11, %ymm11
	vcvttpd2dq	%ymm11, %xmm11
	vcvttpd2dq	%ymm13, %xmm13
	vcvttpd2dq	%ymm10, %xmm10
	vcvttpd2dq	%ymm12, %xmm12
	vinsertf128	$1, %xmm13, %ymm11, %ymm11
	vinsertf128	$1, %xmm12, %ymm10, %ymm10
	vpbroadcastq	8(%r8,%r12), %xmm12
	vandpd	%ymm0, %ymm10, %ymm10
	vandpd	%ymm0, %ymm11, %ymm11
	vpackusdw	%ymm11, %ymm10, %ymm10
	vextracti128	$1, %ymm10, %xmm11
	vpackuswb	%xmm11, %xmm10, %xmm10
	vpmovzxbd	%xmm5, %ymm5
	vpmovzxbd	%xmm12, %ymm11
	vextracti128	$1, %ymm11, %xmm12
	vcvtdq2pd	%xmm12, %ymm12
	vmulpd	%ymm9, %ymm12, %ymm9
	vextracti128	$1, %ymm5, %xmm12
	vcvtdq2pd	%xmm12, %ymm12
	vcvtdq2pd	%xmm11, %ymm11
	vmulpd	%ymm8, %ymm11, %ymm8
	vmulpd	%ymm7, %ymm12, %ymm7
	vcvtdq2pd	%xmm5, %ymm5
	vmulpd	%ymm6, %ymm5, %ymm5
	vpshufd	$216, %xmm10, %xmm6
	vcvtpd2ps	%ymm5, %xmm5
	vcvtpd2ps	%ymm7, %xmm7
	vcvtpd2ps	%ymm8, %xmm8
	vinsertf128	$1, %xmm7, %ymm5, %ymm5
	vcvtpd2ps	%ymm9, %xmm7
	vinsertf128	$1, %xmm7, %ymm8, %ymm7
	vaddps	%ymm1, %ymm5, %ymm5
	vextractf128	$1, %ymm5, %xmm8
	vcvtps2pd	%xmm8, %ymm8
	vaddps	%ymm1, %ymm7, %ymm7
	vcvtps2pd	%xmm5, %ymm5
	vextractf128	$1, %ymm7, %xmm9
	vcvtps2pd	%xmm9, %ymm9
	vcvtps2pd	%xmm7, %ymm7
	vmovdqu	%xmm6, (%r9,%r12)
	vminpd	%ymm3, %ymm7, %ymm6
	vminpd	%ymm3, %ymm9, %ymm7
	vminpd	%ymm3, %ymm5, %ymm5
	vminpd	%ymm3, %ymm8, %ymm8
	vcmpltpd	%ymm6, %ymm4, %ymm9
	vandpd	%ymm6, %ymm9, %ymm6
	vcmpltpd	%ymm7, %ymm4, %ymm9
	vandpd	%ymm7, %ymm9, %ymm7
	vcmpltpd	%ymm5, %ymm4, %ymm9
	vandpd	%ymm5, %ymm9, %ymm5
	vcmpltpd	%ymm8, %ymm4, %ymm9
	vandpd	%ymm8, %ymm9, %ymm8
	vroundpd	$9, %ymm6, %ymm6
	vcvttpd2dq	%ymm6, %xmm6
	vroundpd	$9, %ymm7, %ymm7
	vcvttpd2dq	%ymm7, %xmm7
	vinsertf128	$1, %xmm7, %ymm6, %ymm6
	vroundpd	$9, %ymm8, %ymm7
	vroundpd	$9, %ymm5, %ymm5
	vcvttpd2dq	%ymm5, %xmm5
	vcvttpd2dq	%ymm7, %xmm7
	vinsertf128	$1, %xmm7, %ymm5, %ymm5
	vandpd	%ymm0, %ymm5, %ymm5
	vandpd	%ymm0, %ymm6, %ymm6
	vpackusdw	%ymm6, %ymm5, %ymm5
	vextracti128	$1, %ymm5, %xmm6
	vpackuswb	%xmm6, %xmm5, %xmm5
	vpshufd	$216, %xmm5, %xmm5
	vmovdqu	%xmm5, (%rdx,%r12)
	addq	$16, %r12
	cmpq	%r12, %rcx
	jne	.LBB0_18
	cmpq	%rcx, %rsi
	je	.LBB0_26
	movq	%rax, %r12
	testb	$12, %sil
	je	.LBB0_24
.LBB0_21:
	movq	%r12, %r11
	movq	%rcx, %r12
	addq	$12, %r14
	movq	%rsi, -16(%rsp)
	andq	%rsi, %r14
	movq	%r14, -24(%rsp)
	subq	%rcx, %r14
	movq	%r13, %rcx
	leaq	(%rdx,%r12), %r13
	leaq	(%r9,%r12), %rbp
	movq	%r15, %rdx
	leaq	(%r10,%r12), %r15
	leaq	(%rcx,%r12,2), %rbx
	movq	%r11, %rax
	leaq	(%r11,%r12), %rcx
	movq	%r8, %r11
	leaq	(%r8,%r12), %r9
	movq	%rdx, %r10
	leaq	(%rdx,%r12), %r8
	addq	%rdi, %r12
	xorl	%edx, %edx
	vmovdqa	.LCPI0_4(%rip), %xmm0
	vbroadcastss	.LCPI0_1(%rip), %xmm1
	vbroadcastss	.LCPI0_2(%rip), %xmm2
	vbroadcastsd	.LCPI0_3(%rip), %ymm3
	vxorpd	%xmm4, %xmm4, %xmm4
	vmovd	.LCPI0_7(%rip), %xmm5
	.p2align	4
.LBB0_22:
	vmovd	(%r12,%rdx), %xmm8
	vmovd	(%r8,%rdx), %xmm7
	vmovd	(%r9,%rdx), %xmm6
	vpmaxub	%xmm6, %xmm7, %xmm9
	vpmaxub	%xmm9, %xmm8, %xmm9
	vmovd	(%rcx,%rdx), %xmm10
	vpmaxub	%xmm0, %xmm10, %xmm11
	vpmovzxwd	(%rbx,%rdx,2), %xmm12
	vpmovzxbd	%xmm9, %xmm13
	vpmulld	%xmm12, %xmm13, %xmm13
	vpmovzxbd	%xmm11, %xmm11
	vpslld	$8, %xmm11, %xmm11
	vpcmpgtd	%xmm13, %xmm11, %xmm11
	vpackssdw	%xmm11, %xmm11, %xmm13
	vpacksswb	%xmm13, %xmm13, %xmm13
	vblendvps	%xmm11, %xmm12, %xmm1, %xmm11
	vcvtdq2pd	%xmm11, %ymm11
	vpblendvb	%xmm13, %xmm10, %xmm9, %xmm9
	vpmaxub	%xmm0, %xmm9, %xmm9
	vpmovzxbd	%xmm9, %xmm9
	vcvtdq2pd	%xmm9, %ymm9
	vdivpd	%ymm9, %ymm11, %ymm9
	vcvtpd2ps	%ymm9, %xmm9
	vcvtps2pd	%xmm9, %ymm9
	vpmovzxbd	%xmm8, %xmm8
	vcvtdq2pd	%xmm8, %ymm8
	vmulpd	%ymm9, %ymm8, %ymm8
	vcvtpd2ps	%ymm8, %xmm8
	vaddps	%xmm2, %xmm8, %xmm8
	vcvtps2pd	%xmm8, %ymm8
	vminpd	%ymm3, %ymm8, %ymm8
	vmaxpd	%ymm4, %ymm8, %ymm8
	vroundpd	$9, %ymm8, %ymm8
	vcvttpd2dq	%ymm8, %xmm8
	vpshufb	%xmm5, %xmm8, %xmm8
	vpmovzxbd	%xmm7, %xmm7
	vcvtdq2pd	%xmm7, %ymm7
	vmovd	%xmm8, (%r15,%rdx)
	vmulpd	%ymm7, %ymm9, %ymm7
	vcvtpd2ps	%ymm7, %xmm7
	vaddps	%xmm2, %xmm7, %xmm7
	vcvtps2pd	%xmm7, %ymm7
	vminpd	%ymm3, %ymm7, %ymm7
	vmaxpd	%ymm4, %ymm7, %ymm7
	vroundpd	$9, %ymm7, %ymm7
	vcvttpd2dq	%ymm7, %xmm7
	vpshufb	%xmm5, %xmm7, %xmm7
	vpmovzxbd	%xmm6, %xmm6
	vcvtdq2pd	%xmm6, %ymm6
	vmovd	%xmm7, (%rbp,%rdx)
	vmulpd	%ymm6, %ymm9, %ymm6
	vcvtpd2ps	%ymm6, %xmm6
	vaddps	%xmm2, %xmm6, %xmm6
	vcvtps2pd	%xmm6, %ymm6
	vminpd	%ymm3, %ymm6, %ymm6
	vmaxpd	%ymm4, %ymm6, %ymm6
	vroundpd	$9, %ymm6, %ymm6
	vcvttpd2dq	%ymm6, %xmm6
	vpshufb	%xmm5, %xmm6, %xmm6
	vmovd	%xmm6, (%r13,%rdx)
	addq	$4, %rdx
	cmpq	%rdx, %r14
	jne	.LBB0_22
	movq	-16(%rsp), %rsi
	movq	-24(%rsp), %rcx
	cmpq	%rcx, %rsi
	movq	%r11, %r8
	movq	%r10, %r15
	movq	136(%rsp), %r13
	movq	120(%rsp), %rdx
	movq	104(%rsp), %r9
	movq	%rax, %r12
	movq	88(%rsp), %r10
	je	.LBB0_26
.LBB0_24:
	subq	%rcx, %rsi
	addq	%rcx, %rdx
	addq	%rcx, %r9
	addq	%rcx, %r10
	leaq	(,%rcx,2), %rax
	addq	%r13, %rax
	movq	%rax, -8(%rsp)
	addq	%rcx, %r12
	addq	%rcx, %r8
	addq	%rcx, %r15
	addq	%rcx, %rdi
	vmovss	.LCPI0_2(%rip), %xmm0
	vmovsd	.LCPI0_3(%rip), %xmm1
	vpxor	%xmm2, %xmm2, %xmm2
	vbroadcastss	.LCPI0_2(%rip), %xmm3
	vmovddup	.LCPI0_3(%rip), %xmm4
	vpxor	%xmm5, %xmm5, %xmm5
	xorl	%r14d, %r14d
	movq	%r10, -16(%rsp)
	movq	%r9, -24(%rsp)
	.p2align	4
.LBB0_25:
	movzbl	(%rdi,%r14), %r9d
	movq	%rdx, %rcx
	movzbl	(%r15,%r14), %edx
	movq	%r8, %r10
	movzbl	(%r8,%r14), %r8d
	cmpb	%r8b, %dl
	movl	%r8d, %ebx
	cmoval	%edx, %ebx
	cmpb	%bl, %r9b
	cmoval	%r9d, %ebx
	movq	%rdi, %rbp
	movq	%r15, %r11
	movzbl	(%r12,%r14), %r15d
	cmpb	$1, %r15b
	movq	%r12, %rax
	movl	%r15d, %r12d
	adcl	$0, %r12d
	movq	-8(%rsp), %rdi
	movzwl	(%rdi,%r14,2), %r13d
	movzbl	%bl, %edi
	imull	%r13d, %edi
	movzbl	%r12b, %r12d
	shll	$8, %r12d
	cmpl	%r12d, %edi
	movq	%rax, %r12
	movl	$255, %eax
	cmovael	%eax, %r13d
	vcvtsi2sd	%r13d, %xmm15, %xmm6
	cmovbl	%r15d, %ebx
	movq	%r11, %r15
	movq	%rbp, %rdi
	cmpb	$1, %bl
	adcl	$0, %ebx
	movzbl	%bl, %r11d
	vcvtsi2sd	%r11d, %xmm15, %xmm7
	xorl	%r11d, %r11d
	vcvtsi2sd	%r9d, %xmm15, %xmm8
	vdivsd	%xmm7, %xmm6, %xmm6
	vcvtsd2ss	%xmm6, %xmm6, %xmm6
	vcvtss2sd	%xmm6, %xmm6, %xmm6
	vmovd	%r8d, %xmm7
	movq	%r10, %r8
	movq	-16(%rsp), %r10
	vmulsd	%xmm6, %xmm8, %xmm8
	vcvtsd2ss	%xmm8, %xmm8, %xmm8
	vaddss	%xmm0, %xmm8, %xmm8
	vcvtss2sd	%xmm8, %xmm8, %xmm8
	vminsd	%xmm1, %xmm8, %xmm8
	vmaxsd	%xmm2, %xmm8, %xmm8
	vroundsd	$9, %xmm8, %xmm8, %xmm8
	vcvttsd2si	%xmm8, %r9d
	vpinsrb	$4, %edx, %xmm7, %xmm7
	vcvtdq2pd	%xmm7, %xmm7
	vmovddup	%xmm6, %xmm6
	vmulpd	%xmm7, %xmm6, %xmm6
	vcvtpd2ps	%xmm6, %xmm6
	movb	%r9b, (%r10,%r14)
	vaddps	%xmm3, %xmm6, %xmm6
	vcvtps2pd	%xmm6, %xmm6
	vminpd	%xmm4, %xmm6, %xmm6
	vcmpltpd	%xmm6, %xmm5, %xmm7
	vmovmskpd	%xmm7, %edx
	vshufpd	$1, %xmm6, %xmm6, %xmm7
	vroundsd	$9, %xmm7, %xmm7, %xmm7
	vcvttsd2si	%xmm7, %r9d
	testb	$2, %dl
	cmovel	%r11d, %r9d
	vroundsd	$9, %xmm6, %xmm6, %xmm6
	testb	$1, %dl
	vcvttsd2si	%xmm6, %edx
	cmovel	%r11d, %edx
	movq	-24(%rsp), %rax
	movb	%r9b, (%rax,%r14)
	movb	%dl, (%rcx,%r14)
	movq	%rcx, %rdx
	incq	%r14
	cmpq	%r14, %rsi
	jne	.LBB0_25
.LBB0_26:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_27:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_histeq_avx2, .Lfunc_end0-ouro_histeq_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
