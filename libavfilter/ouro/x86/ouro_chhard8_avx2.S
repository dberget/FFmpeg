/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_0:
	.quad	0x43dfffffffffffff
.LCPI0_1:
	.quad	0x7fffffffffffffff
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_2:
	.quad	0x7fffffffffffffff
	.quad	0x7fffffffffffffff
	.text
	.globl	ouro_chhard8_avx2
	.p2align	4
	.type	ouro_chhard8_avx2,@function
ouro_chhard8_avx2:
	vmovsd	32(%r8), %xmm0
	vroundsd	$9, %xmm0, %xmm0, %xmm0
	vcvttsd2si	%xmm0, %rax
	vucomisd	.LCPI0_0(%rip), %xmm0
	movabsq	$9223372036854775807, %r9
	cmovbeq	%rax, %r9
	xorl	%ecx, %ecx
	vucomisd	%xmm0, %xmm0
	cmovnpq	%r9, %rcx
	testq	%rsi, %rsi
	je	.LBB0_14
	vmovupd	(%r8), %xmm10
	vmovsd	16(%r8), %xmm11
	vmovsd	24(%r8), %xmm12
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%eax, %eax
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %r8
	vbroadcastsd	%xmm10, %ymm3
	cmpq	$16, %rsi
	jae	.LBB0_5
	xorl	%eax, %eax
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %rax
	andq	%r8, %rax
	vmovupd	%ymm10, -40(%rsp)
	vpermpd	$85, %ymm10, %ymm4
	vmovapd	%xmm11, -56(%rsp)
	vbroadcastsd	%xmm11, %ymm5
	vmovapd	%xmm12, -72(%rsp)
	vbroadcastsd	%xmm12, %ymm6
	vmovd	%ecx, %xmm7
	vpbroadcastb	%xmm7, %xmm7
	xorl	%r9d, %r9d
	vbroadcastsd	.LCPI0_1(%rip), %ymm8
	.p2align	4
.LBB0_6:
	vmovdqu	(%rdi,%r9), %xmm9
	vpmovzxbd	%xmm9, %ymm10
	vcvtdq2pd	%xmm10, %ymm11
	vextracti128	$1, %ymm10, %xmm10
	vcvtdq2pd	%xmm10, %ymm12
	vpbroadcastq	8(%rdi,%r9), %xmm10
	vpmovzxbd	%xmm10, %ymm10
	vcvtdq2pd	%xmm10, %ymm13
	vextracti128	$1, %ymm10, %xmm10
	vcvtdq2pd	%xmm10, %ymm14
	vmovdqu	(%rdx,%r9), %xmm10
	vpmovzxbd	%xmm10, %ymm15
	vcvtdq2pd	%xmm15, %ymm1
	vextracti128	$1, %ymm15, %xmm15
	vcvtdq2pd	%xmm15, %ymm15
	vpbroadcastq	8(%rdx,%r9), %xmm2
	vpmovzxbd	%xmm2, %ymm2
	vcvtdq2pd	%xmm2, %ymm0
	vextracti128	$1, %ymm2, %xmm2
	vcvtdq2pd	%xmm2, %ymm2
	vsubpd	%ymm3, %ymm14, %ymm14
	vsubpd	%ymm3, %ymm13, %ymm13
	vsubpd	%ymm3, %ymm12, %ymm12
	vsubpd	%ymm3, %ymm11, %ymm11
	vsubpd	%ymm4, %ymm2, %ymm2
	vsubpd	%ymm4, %ymm0, %ymm0
	vsubpd	%ymm4, %ymm15, %ymm15
	vsubpd	%ymm4, %ymm1, %ymm1
	vmulpd	%ymm11, %ymm11, %ymm11
	vmulpd	%ymm12, %ymm12, %ymm12
	vmulpd	%ymm13, %ymm13, %ymm13
	vmulpd	%ymm14, %ymm14, %ymm14
	vmulpd	%ymm1, %ymm1, %ymm1
	vaddpd	%ymm1, %ymm11, %ymm1
	vmulpd	%ymm15, %ymm15, %ymm11
	vaddpd	%ymm11, %ymm12, %ymm11
	vmulpd	%ymm0, %ymm0, %ymm0
	vdivpd	%ymm5, %ymm1, %ymm1
	vaddpd	%ymm0, %ymm13, %ymm0
	vdivpd	%ymm5, %ymm11, %ymm11
	vmulpd	%ymm2, %ymm2, %ymm2
	vdivpd	%ymm5, %ymm0, %ymm0
	vaddpd	%ymm2, %ymm14, %ymm2
	vdivpd	%ymm5, %ymm2, %ymm2
	vandpd	%ymm1, %ymm8, %ymm1
	vsqrtpd	%ymm1, %ymm1
	vandpd	%ymm8, %ymm11, %ymm11
	vsqrtpd	%ymm11, %ymm11
	vandpd	%ymm0, %ymm8, %ymm0
	vsqrtpd	%ymm0, %ymm0
	vandpd	%ymm2, %ymm8, %ymm2
	vsqrtpd	%ymm2, %ymm2
	vcmpltpd	%ymm2, %ymm6, %ymm2
	vcmpltpd	%ymm0, %ymm6, %ymm0
	vpackssdw	%ymm2, %ymm0, %ymm0
	vpermq	$216, %ymm0, %ymm0
	vcmpltpd	%ymm11, %ymm6, %ymm2
	vcmpltpd	%ymm1, %ymm6, %ymm1
	vpackssdw	%ymm2, %ymm1, %ymm1
	vpermq	$216, %ymm1, %ymm1
	vpackssdw	%ymm0, %ymm1, %ymm0
	vextracti128	$1, %ymm0, %xmm1
	vpacksswb	%xmm1, %xmm0, %xmm0
	vpshufd	$216, %xmm0, %xmm0
	vpblendvb	%xmm0, %xmm7, %xmm9, %xmm1
	vpblendvb	%xmm0, %xmm7, %xmm10, %xmm0
	vmovdqu	%xmm1, (%rdi,%r9)
	vmovdqu	%xmm0, (%rdx,%r9)
	addq	$16, %r9
	cmpq	%r9, %rax
	jne	.LBB0_6
	cmpq	%rax, %rsi
	vmovupd	-40(%rsp), %ymm10
	vmovapd	-56(%rsp), %xmm11
	vmovapd	-72(%rsp), %xmm12
	je	.LBB0_14
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%rax, %r9
	addq	$12, %r8
	movq	%r8, %rax
	andq	%rsi, %rax
	vpermpd	$85, %ymm10, %ymm4
	vbroadcastsd	%xmm11, %ymm5
	vbroadcastsd	%xmm12, %ymm6
	vmovd	%ecx, %xmm0
	vpbroadcastb	%xmm0, %xmm7
	vbroadcastsd	.LCPI0_1(%rip), %ymm8
	.p2align	4
.LBB0_10:
	vmovd	(%rdi,%r9), %xmm0
	vpmovzxbd	%xmm0, %xmm1
	vcvtdq2pd	%xmm1, %ymm1
	vmovd	(%rdx,%r9), %xmm2
	vpmovzxbd	%xmm2, %xmm9
	vcvtdq2pd	%xmm9, %ymm9
	vsubpd	%ymm4, %ymm9, %ymm9
	vsubpd	%ymm3, %ymm1, %ymm1
	vmulpd	%ymm1, %ymm1, %ymm1
	vmulpd	%ymm9, %ymm9, %ymm9
	vaddpd	%ymm1, %ymm9, %ymm1
	vdivpd	%ymm5, %ymm1, %ymm1
	vandpd	%ymm1, %ymm8, %ymm1
	vsqrtpd	%ymm1, %ymm1
	vcmpltpd	%ymm1, %ymm6, %ymm1
	vextractf128	$1, %ymm1, %xmm9
	vpackssdw	%xmm9, %xmm1, %xmm1
	vpackssdw	%xmm1, %xmm1, %xmm1
	vpacksswb	%xmm1, %xmm1, %xmm1
	vpblendvb	%xmm1, %xmm7, %xmm0, %xmm0
	vpblendvb	%xmm1, %xmm7, %xmm2, %xmm1
	vmovd	%xmm0, (%rdi,%r9)
	vmovd	%xmm1, (%rdx,%r9)
	addq	$4, %r9
	cmpq	%r9, %rax
	jne	.LBB0_10
	cmpq	%rax, %rsi
	je	.LBB0_14
.LBB0_12:
	vmovddup	.LCPI0_1(%rip), %xmm3
	movzbl	%cl, %ecx
	.p2align	4
.LBB0_13:
	movzbl	(%rdi,%rax), %r8d
	vmovd	%r8d, %xmm0
	movzbl	(%rdx,%rax), %r9d
	vpinsrb	$1, %r9d, %xmm0, %xmm0
	vpmovzxbd	%xmm0, %xmm0
	vcvtdq2pd	%xmm0, %xmm0
	vsubpd	%xmm10, %xmm0, %xmm0
	vmulpd	%xmm0, %xmm0, %xmm0
	vshufpd	$1, %xmm0, %xmm0, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	vdivsd	%xmm11, %xmm0, %xmm0
	vandpd	%xmm3, %xmm0, %xmm0
	vsqrtsd	%xmm0, %xmm0, %xmm0
	vucomisd	%xmm12, %xmm0
	cmoval	%ecx, %r8d
	cmoval	%ecx, %r9d
	movb	%r8b, (%rdi,%rax)
	movb	%r9b, (%rdx,%rax)
	incq	%rax
	cmpq	%rax, %rsi
	jne	.LBB0_13
.LBB0_14:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_chhard8_avx2, .Lfunc_end0-ouro_chhard8_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
