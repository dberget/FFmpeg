/* Machine code for x86-64, any chip, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.quad	0x3f70101020000000
	.quad	0x3f70101020000000
.LCPI0_1:
	.byte	153
	.byte	153
	.byte	153
	.byte	153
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
	.long	0x3f800000
	.long	0x3f800000
	.long	0x3f800000
	.long	0x3f800000
.LCPI0_3:
	.long	0x3ecccccc
	.long	0x3ecccccc
	.long	0x3ecccccc
	.long	0x3ecccccc
.LCPI0_4:
	.long	0x40400000
	.long	0x40400000
	.long	0x40400000
	.long	0x40400000
.LCPI0_5:
	.long	0x3f19999a
	.long	0x3f19999a
	.long	0x3f19999a
	.long	0x3f19999a
.LCPI0_6:
	.long	0xbf800000
	.long	0xbf800000
	.long	0xbf800000
	.long	0xbf800000
.LCPI0_7:
	.long	0x437f0000
	.long	0x437f0000
	.long	0x437f0000
	.long	0x437f0000
.LCPI0_8:
	.quad	0x406fe00000000000
	.quad	0x406fe00000000000
.LCPI0_9:
	.quad	0x4160000000000000
	.quad	0x4160000000000000
.LCPI0_10:
	.short	255
	.short	0
	.short	255
	.short	0
	.short	255
	.short	0
	.short	255
	.short	0
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_11:
	.quad	0x3f70101020000000
.LCPI0_18:
	.quad	0x406fe00000000000
.LCPI0_19:
	.quad	0x4160000000000000
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_12:
	.long	0x3f19999a
.LCPI0_13:
	.long	0xbf800000
.LCPI0_14:
	.long	0x3f800000
.LCPI0_15:
	.long	0x3ecccccc
.LCPI0_16:
	.long	0x40400000
.LCPI0_17:
	.long	0x437f0000
	.text
	.globl	ouro_mono_any
	.p2align	4
	.type	ouro_mono_any,@function
ouro_mono_any:
	testq	%rsi, %rsi
	je	.LBB0_11
	movss	(%r8), %xmm0
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%eax, %eax
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710652, %rax
	andq	%rsi, %rax
	movaps	%xmm0, %xmm1
	shufps	$0, %xmm0, %xmm1
	xorl	%ecx, %ecx
	pxor	%xmm2, %xmm2
	movapd	.LCPI0_0(%rip), %xmm3
	movaps	.LCPI0_2(%rip), %xmm5
	movaps	.LCPI0_4(%rip), %xmm7
	movaps	.LCPI0_6(%rip), %xmm9
	movaps	.LCPI0_7(%rip), %xmm10
	movapd	.LCPI0_8(%rip), %xmm11
	movapd	.LCPI0_9(%rip), %xmm12
	movapd	.LCPI0_10(%rip), %xmm13
	.p2align	4
.LBB0_4:
	movd	(%rdi,%rcx), %xmm4
	movdqa	%xmm4, %xmm15
	movdqa	%xmm4, %xmm14
	punpcklbw	%xmm2, %xmm14
	punpcklwd	%xmm2, %xmm14
	cvtdq2pd	%xmm14, %xmm6
	pshufd	$238, %xmm14, %xmm14
	cvtdq2pd	%xmm14, %xmm8
	pmaxub	.LCPI0_1(%rip), %xmm15
	pcmpeqb	%xmm4, %xmm15
	mulpd	%xmm3, %xmm6
	cvtpd2ps	%xmm6, %xmm14
	mulpd	%xmm3, %xmm8
	cvtpd2ps	%xmm8, %xmm4
	unpcklpd	%xmm4, %xmm14
	movaps	%xmm5, %xmm4
	subps	%xmm14, %xmm4
	divps	.LCPI0_3(%rip), %xmm4
	movaps	%xmm4, %xmm6
	mulps	%xmm4, %xmm6
	addps	%xmm4, %xmm4
	movaps	%xmm7, %xmm8
	subps	%xmm4, %xmm8
	mulps	%xmm6, %xmm8
	movaps	%xmm14, %xmm4
	divps	.LCPI0_5(%rip), %xmm4
	addps	%xmm9, %xmm4
	mulps	%xmm4, %xmm4
	movaps	%xmm5, %xmm6
	subps	%xmm4, %xmm6
	punpcklbw	%xmm15, %xmm15
	punpcklwd	%xmm15, %xmm15
	andps	%xmm15, %xmm8
	andnps	%xmm6, %xmm15
	orps	%xmm15, %xmm8
	movaps	%xmm5, %xmm4
	subps	%xmm8, %xmm4
	mulps	%xmm1, %xmm4
	addps	%xmm8, %xmm4
	movaps	%xmm5, %xmm6
	subps	%xmm4, %xmm6
	movups	(%rdx,%rcx,4), %xmm8
	mulps	%xmm4, %xmm8
	mulps	%xmm14, %xmm8
	mulps	%xmm14, %xmm6
	addps	%xmm8, %xmm6
	mulps	%xmm10, %xmm6
	cvtps2pd	%xmm6, %xmm4
	movhlps	%xmm6, %xmm6
	cvtps2pd	%xmm6, %xmm6
	xorps	%xmm8, %xmm8
	cmpltpd	%xmm6, %xmm8
	andpd	%xmm6, %xmm8
	xorpd	%xmm6, %xmm6
	cmpltpd	%xmm4, %xmm6
	andpd	%xmm4, %xmm6
	minpd	%xmm11, %xmm6
	minpd	%xmm11, %xmm8
	addpd	%xmm12, %xmm8
	addpd	%xmm12, %xmm6
	cvtpd2ps	%xmm6, %xmm4
	cvtpd2ps	%xmm8, %xmm6
	unpcklpd	%xmm6, %xmm4
	andpd	%xmm13, %xmm4
	packuswb	%xmm4, %xmm4
	packuswb	%xmm4, %xmm4
	movd	%xmm4, (%rdi,%rcx)
	addq	$4, %rcx
	cmpq	%rcx, %rax
	jne	.LBB0_4
	cmpq	%rax, %rsi
	jne	.LBB0_6
.LBB0_11:
	retq
.LBB0_6:
	movsd	.LCPI0_11(%rip), %xmm1
	movss	.LCPI0_12(%rip), %xmm2
	movss	.LCPI0_13(%rip), %xmm3
	movss	.LCPI0_14(%rip), %xmm4
	movss	.LCPI0_15(%rip), %xmm5
	movss	.LCPI0_16(%rip), %xmm6
	movss	.LCPI0_17(%rip), %xmm7
	xorpd	%xmm8, %xmm8
	movsd	.LCPI0_18(%rip), %xmm9
	movsd	.LCPI0_19(%rip), %xmm10
	jmp	.LBB0_7
	.p2align	4
.LBB0_9:
	movaps	%xmm14, %xmm13
	mulss	%xmm14, %xmm13
	addss	%xmm14, %xmm14
	movaps	%xmm6, %xmm12
	subss	%xmm14, %xmm12
	mulss	%xmm13, %xmm12
.LBB0_10:
	movaps	%xmm4, %xmm13
	subss	%xmm12, %xmm13
	mulss	%xmm0, %xmm13
	addss	%xmm12, %xmm13
	movaps	%xmm4, %xmm12
	subss	%xmm13, %xmm12
	mulss	(%rdx,%rax,4), %xmm13
	mulss	%xmm11, %xmm13
	mulss	%xmm11, %xmm12
	addss	%xmm13, %xmm12
	mulss	%xmm7, %xmm12
	xorps	%xmm11, %xmm11
	cvtss2sd	%xmm12, %xmm11
	maxsd	%xmm8, %xmm11
	minsd	%xmm9, %xmm11
	addsd	%xmm10, %xmm11
	cvtsd2ss	%xmm11, %xmm11
	movd	%xmm11, %ecx
	movb	%cl, (%rdi,%rax)
	incq	%rax
	cmpq	%rax, %rsi
	je	.LBB0_11
.LBB0_7:
	movzbl	(%rdi,%rax), %ecx
	xorps	%xmm11, %xmm11
	cvtsi2sd	%ecx, %xmm11
	mulsd	%xmm1, %xmm11
	cvtsd2ss	%xmm11, %xmm11
	movaps	%xmm11, %xmm13
	divss	%xmm2, %xmm13
	addss	%xmm3, %xmm13
	movaps	%xmm4, %xmm14
	subss	%xmm11, %xmm14
	divss	%xmm5, %xmm14
	cmpb	$-103, %cl
	jae	.LBB0_9
	mulss	%xmm13, %xmm13
	movaps	%xmm4, %xmm12
	subss	%xmm13, %xmm12
	jmp	.LBB0_10
.Lfunc_end0:
	.size	ouro_mono_any, .Lfunc_end0-ouro_mono_any
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
