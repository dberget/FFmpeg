/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	0x358637bd
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_1:
	.quad	0x3ff0000000000000
	.text
	.globl	ouro_tmclip_avx2
	.p2align	4
	.type	ouro_tmclip_avx2,@function
ouro_tmclip_avx2:
	testq	%rsi, %rsi
	je	.LBB0_9
	pushq	%rbx
	movq	64(%rsp), %r9
	movq	48(%rsp), %rcx
	movq	32(%rsp), %rax
	movq	16(%rsp), %r10
	vmovss	(%r10), %xmm0
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%r10d, %r10d
	jmp	.LBB0_6
.LBB0_3:
	movabsq	$281474976710648, %r10
	andq	%rsi, %r10
	vbroadcastss	%xmm0, %ymm1
	leaq	(,%rsi,4), %rbx
	movabsq	$1125899906842592, %r11
	andq	%rbx, %r11
	vbroadcastss	.LCPI0_0(%rip), %ymm2
	xorl	%ebx, %ebx
	vbroadcastsd	.LCPI0_1(%rip), %ymm3
	vxorpd	%xmm4, %xmm4, %xmm4
	.p2align	4
.LBB0_4:
	vmovups	(%rdi,%rbx), %ymm5
	vmovups	(%rdx,%rbx), %ymm6
	vmaxps	%ymm5, %ymm6, %ymm7
	vmovups	(%r8,%rbx), %ymm8
	vmaxps	%ymm7, %ymm8, %ymm7
	vmaxps	%ymm2, %ymm7, %ymm7
	vmulps	%ymm7, %ymm1, %ymm9
	vcvtps2pd	%xmm9, %ymm10
	vextractf128	$1, %ymm9, %xmm9
	vcvtps2pd	%xmm9, %ymm9
	vminpd	%ymm3, %ymm9, %ymm9
	vminpd	%ymm3, %ymm10, %ymm10
	vcmpltpd	%ymm10, %ymm4, %ymm11
	vcmpltpd	%ymm9, %ymm4, %ymm12
	vandpd	%ymm9, %ymm12, %ymm9
	vandpd	%ymm10, %ymm11, %ymm10
	vcvtpd2ps	%ymm10, %xmm10
	vcvtpd2ps	%ymm9, %xmm9
	vinsertf128	$1, %xmm9, %ymm10, %ymm9
	vdivps	%ymm7, %ymm9, %ymm7
	vmulps	%ymm7, %ymm5, %ymm5
	vmovups	%ymm5, (%rax,%rbx)
	vmulps	%ymm7, %ymm6, %ymm5
	vmovups	%ymm5, (%rcx,%rbx)
	vmulps	%ymm7, %ymm8, %ymm5
	vmovups	%ymm5, (%r9,%rbx)
	addq	$32, %rbx
	cmpq	%rbx, %r11
	jne	.LBB0_4
	cmpq	%r10, %rsi
	je	.LBB0_8
.LBB0_6:
	subq	%r10, %rsi
	leaq	(%r9,%r10,4), %r9
	leaq	(%rcx,%r10,4), %rcx
	leaq	(%rax,%r10,4), %rax
	leaq	(%r8,%r10,4), %r8
	leaq	(%rdx,%r10,4), %rdx
	leaq	(%rdi,%r10,4), %rdi
	xorl	%r10d, %r10d
	vmovss	.LCPI0_0(%rip), %xmm1
	vmovsd	.LCPI0_1(%rip), %xmm2
	vxorpd	%xmm3, %xmm3, %xmm3
	.p2align	4
.LBB0_7:
	vmovss	(%rdi,%r10,4), %xmm4
	vmovss	(%rdx,%r10,4), %xmm5
	vmaxss	%xmm4, %xmm5, %xmm6
	vmovss	(%r8,%r10,4), %xmm7
	vmaxss	%xmm6, %xmm7, %xmm6
	vmaxss	%xmm1, %xmm6, %xmm6
	vmulss	%xmm6, %xmm0, %xmm8
	vcvtss2sd	%xmm8, %xmm8, %xmm8
	vminsd	%xmm2, %xmm8, %xmm8
	vmaxsd	%xmm3, %xmm8, %xmm8
	vcvtsd2ss	%xmm8, %xmm8, %xmm8
	vdivss	%xmm6, %xmm8, %xmm6
	vmulss	%xmm6, %xmm4, %xmm4
	vmovss	%xmm4, (%rax,%r10,4)
	vmulss	%xmm6, %xmm5, %xmm4
	vmovss	%xmm4, (%rcx,%r10,4)
	vmulss	%xmm6, %xmm7, %xmm4
	vmovss	%xmm4, (%r9,%r10,4)
	incq	%r10
	cmpq	%r10, %rsi
	jne	.LBB0_7
.LBB0_8:
	popq	%rbx
.LBB0_9:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_tmclip_avx2, .Lfunc_end0-ouro_tmclip_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
