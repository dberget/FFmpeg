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
	.globl	ouro_chhard16_avx2
	.p2align	4
	.type	ouro_chhard16_avx2,@function
ouro_chhard16_avx2:
	vmovsd	32(%r8), %xmm0
	vroundsd	$9, %xmm0, %xmm0, %xmm0
	vcvttsd2si	%xmm0, %rax
	vucomisd	.LCPI0_0(%rip), %xmm0
	movabsq	$9223372036854775807, %rcx
	cmovbeq	%rax, %rcx
	xorl	%eax, %eax
	vucomisd	%xmm0, %xmm0
	cmovnpq	%rcx, %rax
	testq	%rsi, %rsi
	je	.LBB0_14
	vmovupd	(%r8), %xmm0
	vmovsd	16(%r8), %xmm12
	vmovsd	24(%r8), %xmm2
	cmpq	$4, %rsi
	jae	.LBB0_3
	xorl	%ecx, %ecx
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %r8
	vbroadcastsd	%xmm0, %ymm3
	cmpq	$16, %rsi
	jae	.LBB0_5
	xorl	%ecx, %ecx
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %rcx
	andq	%r8, %rcx
	vpermpd	$85, %ymm0, %ymm4
	vmovapd	%xmm12, -24(%rsp)
	vbroadcastsd	%xmm12, %ymm5
	vbroadcastsd	%xmm2, %ymm6
	vmovd	%eax, %xmm7
	vpbroadcastw	%xmm7, %ymm7
	leaq	(%rsi,%rsi), %r10
	movabsq	$562949953421280, %r9
	andq	%r10, %r9
	xorl	%r10d, %r10d
	vbroadcastsd	.LCPI0_1(%rip), %ymm8
	.p2align	4
.LBB0_6:
	vpmovzxwd	(%rdi,%r10), %ymm9
	vcvtdq2pd	%xmm9, %ymm10
	vextracti128	$1, %ymm9, %xmm9
	vcvtdq2pd	%xmm9, %ymm9
	vpmovzxwd	16(%rdi,%r10), %ymm11
	vcvtdq2pd	%xmm11, %ymm12
	vextracti128	$1, %ymm11, %xmm11
	vcvtdq2pd	%xmm11, %ymm11
	vpmovzxwd	(%rdx,%r10), %ymm13
	vcvtdq2pd	%xmm13, %ymm14
	vextracti128	$1, %ymm13, %xmm13
	vcvtdq2pd	%xmm13, %ymm13
	vpmovzxwd	16(%rdx,%r10), %ymm15
	vcvtdq2pd	%xmm15, %ymm1
	vextracti128	$1, %ymm15, %xmm15
	vcvtdq2pd	%xmm15, %ymm15
	vsubpd	%ymm3, %ymm11, %ymm11
	vsubpd	%ymm3, %ymm12, %ymm12
	vsubpd	%ymm3, %ymm9, %ymm9
	vsubpd	%ymm3, %ymm10, %ymm10
	vsubpd	%ymm4, %ymm15, %ymm15
	vsubpd	%ymm4, %ymm1, %ymm1
	vsubpd	%ymm4, %ymm13, %ymm13
	vsubpd	%ymm4, %ymm14, %ymm14
	vmulpd	%ymm10, %ymm10, %ymm10
	vmulpd	%ymm9, %ymm9, %ymm9
	vmulpd	%ymm12, %ymm12, %ymm12
	vmulpd	%ymm11, %ymm11, %ymm11
	vmulpd	%ymm14, %ymm14, %ymm14
	vaddpd	%ymm14, %ymm10, %ymm10
	vmulpd	%ymm13, %ymm13, %ymm13
	vaddpd	%ymm13, %ymm9, %ymm9
	vmulpd	%ymm1, %ymm1, %ymm1
	vdivpd	%ymm5, %ymm10, %ymm10
	vaddpd	%ymm1, %ymm12, %ymm1
	vdivpd	%ymm5, %ymm9, %ymm9
	vmulpd	%ymm15, %ymm15, %ymm12
	vdivpd	%ymm5, %ymm1, %ymm1
	vaddpd	%ymm12, %ymm11, %ymm11
	vdivpd	%ymm5, %ymm11, %ymm11
	vandpd	%ymm8, %ymm10, %ymm10
	vsqrtpd	%ymm10, %ymm10
	vandpd	%ymm8, %ymm9, %ymm9
	vsqrtpd	%ymm9, %ymm9
	vandpd	%ymm1, %ymm8, %ymm1
	vsqrtpd	%ymm1, %ymm1
	vandpd	%ymm8, %ymm11, %ymm11
	vsqrtpd	%ymm11, %ymm11
	vmovdqu	(%rdi,%r10), %ymm12
	vmovdqu	(%rdx,%r10), %ymm13
	vcmpltpd	%ymm11, %ymm6, %ymm11
	vcmpltpd	%ymm1, %ymm6, %ymm1
	vpackssdw	%ymm11, %ymm1, %ymm1
	vpermq	$216, %ymm1, %ymm1
	vcmpltpd	%ymm9, %ymm6, %ymm9
	vcmpltpd	%ymm10, %ymm6, %ymm10
	vpackssdw	%ymm9, %ymm10, %ymm9
	vpermq	$216, %ymm9, %ymm9
	vpackssdw	%ymm1, %ymm9, %ymm1
	vpermq	$216, %ymm1, %ymm1
	vpblendvb	%ymm1, %ymm7, %ymm12, %ymm9
	vpblendvb	%ymm1, %ymm7, %ymm13, %ymm1
	vmovdqu	%ymm9, (%rdi,%r10)
	vmovdqu	%ymm1, (%rdx,%r10)
	addq	$32, %r10
	cmpq	%r10, %r9
	jne	.LBB0_6
	cmpq	%rcx, %rsi
	vmovapd	-24(%rsp), %xmm12
	je	.LBB0_14
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%rcx, %r9
	addq	$12, %r8
	movq	%r8, %rcx
	andq	%rsi, %rcx
	vpermpd	$85, %ymm0, %ymm4
	vbroadcastsd	%xmm12, %ymm5
	vbroadcastsd	%xmm2, %ymm6
	vmovd	%eax, %xmm1
	vpbroadcastw	%xmm1, %xmm7
	vbroadcastsd	.LCPI0_1(%rip), %ymm8
	.p2align	4
.LBB0_10:
	vmovq	(%rdi,%r9,2), %xmm1
	vpmovzxwd	%xmm1, %xmm9
	vcvtdq2pd	%xmm9, %ymm9
	vmovq	(%rdx,%r9,2), %xmm10
	vpmovzxwd	%xmm10, %xmm11
	vcvtdq2pd	%xmm11, %ymm11
	vsubpd	%ymm4, %ymm11, %ymm11
	vsubpd	%ymm3, %ymm9, %ymm9
	vmulpd	%ymm9, %ymm9, %ymm9
	vmulpd	%ymm11, %ymm11, %ymm11
	vaddpd	%ymm11, %ymm9, %ymm9
	vdivpd	%ymm5, %ymm9, %ymm9
	vandpd	%ymm8, %ymm9, %ymm9
	vsqrtpd	%ymm9, %ymm9
	vcmpltpd	%ymm9, %ymm6, %ymm9
	vextractf128	$1, %ymm9, %xmm11
	vpackssdw	%xmm11, %xmm9, %xmm9
	vpackssdw	%xmm9, %xmm9, %xmm9
	vpblendvb	%xmm9, %xmm7, %xmm1, %xmm1
	vpblendvb	%xmm9, %xmm7, %xmm10, %xmm9
	vmovq	%xmm1, (%rdi,%r9,2)
	vmovq	%xmm9, (%rdx,%r9,2)
	addq	$4, %r9
	cmpq	%r9, %rcx
	jne	.LBB0_10
	cmpq	%rcx, %rsi
	je	.LBB0_14
.LBB0_12:
	vmovddup	.LCPI0_1(%rip), %xmm3
	.p2align	4
.LBB0_13:
	movzwl	(%rdi,%rcx,2), %r8d
	vmovd	%r8d, %xmm1
	movzwl	(%rdx,%rcx,2), %r9d
	vpinsrw	$1, %r9d, %xmm1, %xmm1
	vpmovzxwd	%xmm1, %xmm1
	vcvtdq2pd	%xmm1, %xmm1
	vsubpd	%xmm0, %xmm1, %xmm1
	vmulpd	%xmm1, %xmm1, %xmm1
	vshufpd	$1, %xmm1, %xmm1, %xmm4
	vaddsd	%xmm4, %xmm1, %xmm1
	vdivsd	%xmm12, %xmm1, %xmm1
	vandpd	%xmm3, %xmm1, %xmm1
	vsqrtsd	%xmm1, %xmm1, %xmm1
	vucomisd	%xmm2, %xmm1
	cmoval	%eax, %r8d
	cmoval	%eax, %r9d
	movw	%r8w, (%rdi,%rcx,2)
	movw	%r9w, (%rdx,%rcx,2)
	incq	%rcx
	cmpq	%rcx, %rsi
	jne	.LBB0_13
.LBB0_14:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_chhard16_avx2, .Lfunc_end0-ouro_chhard16_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
