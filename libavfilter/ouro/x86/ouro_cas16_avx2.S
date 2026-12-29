/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	1
.LCPI0_1:
	.long	0x7fffffff
.LCPI0_2:
	.long	0x40800000
.LCPI0_3:
	.long	0x3f800000
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_4:
	.quad	0x40efffe000000000
	.text
	.globl	ouro_cas16_avx2
	.p2align	4
	.type	ouro_cas16_avx2,@function
ouro_cas16_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$104, %rsp
	movq	%rdx, %r13
	movq	176(%rsp), %rax
	movl	4(%rax), %ecx
	xorl	%edx, %edx
	testl	%ecx, %ecx
	cmovgl	%ecx, %edx
	cmpl	$65535, %edx
	movl	$65535, %ecx
	cmovll	%edx, %ecx
	cmpq	$3, %rsi
	jb	.LBB0_9
	movq	%rsi, %r9
	movq	192(%rsp), %rbx
	movq	160(%rsp), %rdx
	vmovss	(%rdx), %xmm8
	movl	(%rax), %r12d
	vcvtsi2sd	%ecx, %xmm15, %xmm9
	movzwl	(%rdi), %r15d
	movzwl	2(%rdi), %r11d
	movzwl	(%r13), %edx
	movzwl	2(%r13), %r10d
	movzwl	(%r8), %r14d
	movzwl	2(%r8), %eax
	addq	$-2, %r9
	movq	%r9, %rcx
	cmpq	$16, %r9
	jae	.LBB0_3
	xorl	%esi, %esi
	jmp	.LBB0_7
.LBB0_3:
	movq	%rcx, %rsi
	andq	$-16, %rsi
	vmovd	%r12d, %xmm0
	vpbroadcastd	%xmm0, %ymm0
	vmovdqu	%ymm0, 64(%rsp)
	vmovapd	%xmm8, -80(%rsp)
	vbroadcastss	%xmm8, %ymm0
	vmovupd	%ymm0, 32(%rsp)
	vmovapd	%xmm9, -96(%rsp)
	vbroadcastsd	%xmm9, %ymm0
	vmovupd	%ymm0, (%rsp)
	vmovd	%eax, %xmm0
	vpslldq	$14, %xmm0, %xmm0
	vinserti128	$1, %xmm0, %ymm0, %ymm5
	vmovd	%r14d, %xmm0
	vpslldq	$14, %xmm0, %xmm0
	vinserti128	$1, %xmm0, %ymm0, %ymm10
	vmovd	%r10d, %xmm0
	vpslldq	$14, %xmm0, %xmm0
	vinserti128	$1, %xmm0, %ymm0, %ymm6
	vmovd	%edx, %xmm0
	vpslldq	$14, %xmm0, %xmm0
	vinserti128	$1, %xmm0, %ymm0, %ymm0
	vmovd	%r11d, %xmm1
	vpslldq	$14, %xmm1, %xmm1
	vinserti128	$1, %xmm1, %ymm0, %ymm7
	vmovd	%r15d, %xmm1
	vpslldq	$14, %xmm1, %xmm1
	vinserti128	$1, %xmm1, %ymm0, %ymm1
	vbroadcastss	.LCPI0_0(%rip), %ymm2
	vmovups	%ymm2, -32(%rsp)
	vpbroadcastd	.LCPI0_1(%rip), %ymm2
	vmovdqu	%ymm2, -64(%rsp)
	xorl	%r10d, %r10d
	.p2align	4
.LBB0_4:
	vmovdqa	%ymm7, %ymm2
	vmovdqa	%ymm6, %ymm3
	vmovdqa	%ymm5, %ymm8
	vmovdqu	4(%rdi,%r10,2), %ymm7
	vperm2i128	$33, %ymm7, %ymm2, %ymm2
	vpalignr	$14, %ymm2, %ymm7, %ymm14
	vperm2i128	$33, %ymm14, %ymm1, %ymm1
	vpalignr	$14, %ymm1, %ymm14, %ymm2
	vmovdqu	4(%r13,%r10,2), %ymm6
	vperm2i128	$33, %ymm6, %ymm3, %ymm1
	vpalignr	$14, %ymm1, %ymm6, %ymm15
	vperm2i128	$33, %ymm15, %ymm0, %ymm0
	vpalignr	$14, %ymm0, %ymm15, %ymm1
	vmovdqu	4(%r8,%r10,2), %ymm5
	vperm2i128	$33, %ymm5, %ymm8, %ymm0
	vpalignr	$14, %ymm0, %ymm5, %ymm0
	vperm2i128	$33, %ymm0, %ymm10, %ymm3
	vpalignr	$14, %ymm3, %ymm0, %ymm3
	vpminuw	%ymm6, %ymm15, %ymm8
	vpminuw	%ymm14, %ymm8, %ymm8
	vpminuw	%ymm8, %ymm1, %ymm8
	vpminuw	%ymm0, %ymm8, %ymm8
	vpmaxuw	%ymm6, %ymm15, %ymm9
	vpmaxuw	%ymm14, %ymm9, %ymm9
	vpmaxuw	%ymm9, %ymm1, %ymm9
	vpmaxuw	%ymm0, %ymm9, %ymm9
	vextracti128	$1, %ymm8, %xmm10
	vpmovzxwd	%xmm10, %ymm10
	vpmovzxwd	%xmm8, %ymm11
	vpminuw	%ymm7, %ymm2, %ymm12
	vpminuw	%ymm3, %ymm12, %ymm12
	vpminuw	%ymm12, %ymm8, %ymm8
	vpminuw	%ymm5, %ymm8, %ymm8
	vextracti128	$1, %ymm8, %xmm12
	vpmovzxwd	%xmm12, %ymm12
	vpaddd	%ymm10, %ymm12, %ymm10
	vpmovzxwd	%xmm8, %ymm8
	vpaddd	%ymm11, %ymm8, %ymm8
	vextracti128	$1, %ymm9, %xmm11
	vpmovzxwd	%xmm11, %ymm11
	vpmovzxwd	%xmm9, %ymm12
	vpmaxuw	%ymm7, %ymm2, %ymm2
	vpmaxuw	%ymm3, %ymm2, %ymm2
	vpmaxuw	%ymm2, %ymm9, %ymm2
	vpmaxuw	%ymm5, %ymm2, %ymm2
	vextracti128	$1, %ymm2, %xmm3
	vpmovzxwd	%xmm3, %ymm3
	vpaddd	%ymm3, %ymm11, %ymm3
	vpmovzxwd	%xmm2, %ymm2
	vpaddd	%ymm2, %ymm12, %ymm2
	vpaddd	%ymm3, %ymm10, %ymm9
	vpaddd	%ymm2, %ymm8, %ymm8
	vmovdqu	64(%rsp), %ymm4
	vpminsd	%ymm4, %ymm8, %ymm8
	vpminsd	%ymm4, %ymm9, %ymm9
	vpmaxsd	%ymm9, %ymm3, %ymm9
	vpmaxsd	%ymm8, %ymm2, %ymm8
	vpsubd	%ymm2, %ymm8, %ymm8
	vpsubd	%ymm3, %ymm9, %ymm9
	vcvtdq2pd	%xmm9, %ymm10
	vextracti128	$1, %ymm9, %xmm9
	vcvtdq2pd	%xmm9, %ymm9
	vcvtdq2pd	%xmm8, %ymm11
	vextracti128	$1, %ymm8, %xmm8
	vcvtdq2pd	%xmm8, %ymm8
	vmovdqu	-32(%rsp), %ymm4
	vpmaxud	%ymm4, %ymm3, %ymm3
	vcvtdq2pd	%xmm3, %ymm12
	vdivpd	%ymm12, %ymm10, %ymm10
	vextracti128	$1, %ymm3, %xmm3
	vcvtdq2pd	%xmm3, %ymm3
	vdivpd	%ymm3, %ymm9, %ymm3
	vpmaxud	%ymm4, %ymm2, %ymm2
	vcvtdq2pd	%xmm2, %ymm9
	vdivpd	%ymm9, %ymm11, %ymm9
	vextracti128	$1, %ymm2, %xmm2
	vcvtdq2pd	%xmm2, %ymm2
	vdivpd	%ymm2, %ymm8, %ymm2
	vcvtpd2ps	%ymm10, %xmm8
	vcvtpd2ps	%ymm3, %xmm3
	vcvtpd2ps	%ymm9, %xmm9
	vinsertf128	$1, %xmm3, %ymm8, %ymm3
	vcvtpd2ps	%ymm2, %xmm2
	vinsertf128	$1, %xmm2, %ymm9, %ymm2
	vmovupd	-64(%rsp), %ymm4
	vandpd	%ymm4, %ymm3, %ymm3
	vsqrtps	%ymm3, %ymm3
	vandpd	%ymm4, %ymm2, %ymm2
	vsqrtps	%ymm2, %ymm2
	vmovups	32(%rsp), %ymm4
	vdivps	%ymm4, %ymm2, %ymm10
	vdivps	%ymm4, %ymm3, %ymm11
	vextractf128	$1, %ymm11, %xmm2
	vcvtps2pd	%xmm2, %ymm9
	vcvtps2pd	%xmm11, %ymm8
	vextractf128	$1, %ymm10, %xmm2
	vcvtps2pd	%xmm2, %ymm2
	vcvtps2pd	%xmm10, %ymm3
	vextracti128	$1, %ymm14, %xmm12
	vpmovzxwd	%xmm12, %ymm12
	vpmovzxwd	%xmm14, %ymm13
	vpmovzxwd	%xmm6, %ymm4
	vpaddd	%ymm4, %ymm13, %ymm4
	vpmovzxwd	20(%r13,%r10,2), %ymm13
	vpaddd	%ymm13, %ymm12, %ymm12
	vextracti128	$1, %ymm0, %xmm13
	vpmovzxwd	%xmm13, %ymm13
	vpaddd	%ymm13, %ymm12, %ymm12
	vextracti128	$1, %ymm1, %xmm13
	vpmovzxwd	%xmm13, %ymm13
	vpmovzxwd	%xmm1, %ymm1
	vpaddd	%ymm12, %ymm13, %ymm12
	vpmovzxwd	%xmm0, %ymm13
	vpaddd	%ymm4, %ymm13, %ymm4
	vpaddd	%ymm4, %ymm1, %ymm4
	vextracti128	$1, %ymm12, %xmm1
	vcvtdq2pd	%xmm1, %ymm1
	vmulpd	%ymm1, %ymm9, %ymm1
	vcvtdq2pd	%xmm12, %ymm9
	vextracti128	$1, %ymm4, %xmm12
	vcvtdq2pd	%xmm12, %ymm12
	vcvtdq2pd	%xmm4, %ymm4
	vmulpd	%ymm8, %ymm9, %ymm8
	vpmovzxwd	%xmm15, %ymm9
	vcvtdq2pd	%xmm9, %ymm13
	vmulpd	%ymm3, %ymm4, %ymm3
	vextracti128	$1, %ymm9, %xmm4
	vcvtdq2pd	%xmm4, %ymm4
	vcvtpd2ps	%ymm3, %xmm3
	vcvtps2pd	%xmm3, %ymm3
	vmulpd	%ymm2, %ymm12, %ymm2
	vaddpd	%ymm3, %ymm13, %ymm3
	vextracti128	$1, %ymm15, %xmm9
	vpmovzxwd	%xmm9, %ymm9
	vcvtpd2ps	%ymm2, %xmm2
	vcvtps2pd	%xmm2, %ymm2
	vaddpd	%ymm2, %ymm4, %ymm2
	vcvtdq2pd	%xmm9, %ymm4
	vextracti128	$1, %ymm9, %xmm9
	vcvtdq2pd	%xmm9, %ymm9
	vcvtpd2ps	%ymm1, %xmm1
	vcvtpd2ps	%ymm8, %xmm8
	vcvtps2pd	%xmm8, %ymm8
	vaddpd	%ymm4, %ymm8, %ymm4
	vcvtps2pd	%xmm1, %ymm1
	vaddpd	%ymm1, %ymm9, %ymm1
	vcvtpd2ps	%ymm3, %xmm3
	vcvtpd2ps	%ymm2, %xmm2
	vcvtpd2ps	%ymm4, %xmm4
	vcvtpd2ps	%ymm1, %xmm1
	vinsertf128	$1, %xmm2, %ymm3, %ymm2
	vinsertf128	$1, %xmm1, %ymm4, %ymm1
	vbroadcastss	.LCPI0_2(%rip), %ymm4
	vmulps	%ymm4, %ymm11, %ymm3
	vmulps	%ymm4, %ymm10, %ymm4
	vbroadcastss	.LCPI0_3(%rip), %ymm8
	vaddps	%ymm4, %ymm8, %ymm4
	vdivps	%ymm4, %ymm2, %ymm2
	vaddps	%ymm3, %ymm8, %ymm3
	vdivps	%ymm3, %ymm1, %ymm1
	vcvtps2pd	%xmm2, %ymm3
	vextractf128	$1, %ymm2, %xmm2
	vcvtps2pd	%xmm2, %ymm2
	vcvtps2pd	%xmm1, %ymm4
	vextractf128	$1, %ymm1, %xmm1
	vcvtps2pd	%xmm1, %ymm1
	vmovupd	(%rsp), %ymm8
	vminpd	%ymm8, %ymm1, %ymm1
	vminpd	%ymm8, %ymm4, %ymm4
	vminpd	%ymm8, %ymm2, %ymm2
	vminpd	%ymm8, %ymm3, %ymm3
	vbroadcastsd	.LCPI0_4(%rip), %ymm8
	vminpd	%ymm8, %ymm3, %ymm3
	vminpd	%ymm8, %ymm2, %ymm2
	vminpd	%ymm8, %ymm4, %ymm4
	vminpd	%ymm8, %ymm1, %ymm1
	vxorpd	%xmm9, %xmm9, %xmm9
	vcmpltpd	%ymm3, %ymm9, %ymm8
	vandpd	%ymm3, %ymm8, %ymm3
	vcmpltpd	%ymm2, %ymm9, %ymm8
	vandpd	%ymm2, %ymm8, %ymm2
	vcmpltpd	%ymm4, %ymm9, %ymm8
	vandpd	%ymm4, %ymm8, %ymm4
	vcmpltpd	%ymm1, %ymm9, %ymm8
	vandpd	%ymm1, %ymm8, %ymm1
	vroundpd	$9, %ymm1, %ymm1
	vroundpd	$9, %ymm4, %ymm4
	vroundpd	$9, %ymm2, %ymm2
	vroundpd	$9, %ymm3, %ymm3
	vcvttpd2dq	%ymm3, %xmm3
	vcvttpd2dq	%ymm2, %xmm2
	vcvttpd2dq	%ymm4, %xmm4
	vcvttpd2dq	%ymm1, %xmm1
	vinsertf128	$1, %xmm2, %ymm3, %ymm2
	vinsertf128	$1, %xmm1, %ymm4, %ymm1
	vpblendw	$170, %ymm9, %ymm1, %ymm1
	vpblendw	$170, %ymm9, %ymm2, %ymm2
	vpackusdw	%ymm1, %ymm2, %ymm1
	vpermq	$216, %ymm1, %ymm1
	vmovdqu	%ymm1, (%rbx,%r10,2)
	addq	$16, %r10
	vmovdqa	%ymm0, %ymm10
	vmovdqa	%ymm15, %ymm0
	vmovdqa	%ymm14, %ymm1
	cmpq	%r10, %rsi
	jne	.LBB0_4
	cmpq	%rsi, %rcx
	vmovapd	-80(%rsp), %xmm8
	vmovapd	-96(%rsp), %xmm9
	je	.LBB0_9
	vextracti128	$1, %ymm5, %xmm0
	vpextrw	$7, %xmm0, %eax
	vpextrw	$6, %xmm0, %r14d
	vextracti128	$1, %ymm6, %xmm0
	vpextrw	$7, %xmm0, %r10d
	vpextrw	$6, %xmm0, %edx
	vextracti128	$1, %ymm7, %xmm0
	vpextrw	$7, %xmm0, %r11d
	vpextrw	$6, %xmm0, %r15d
.LBB0_7:
	movq	%rdi, -128(%rsp)
	movq	%r8, -120(%rsp)
	vbroadcastss	.LCPI0_1(%rip), %xmm0
	vmovss	.LCPI0_2(%rip), %xmm2
	vmovss	.LCPI0_3(%rip), %xmm3
	vmovsd	.LCPI0_4(%rip), %xmm4
	vpxor	%xmm5, %xmm5, %xmm5
	movq	%r13, -104(%rsp)
	movq	%rcx, -112(%rsp)
	.p2align	4
.LBB0_8:
	movl	%r10d, %ecx
	cmpw	%r10w, %dx
	movq	%rbx, %rdi
	movl	%ecx, %ebx
	cmovbl	%edx, %ebx
	movl	%r12d, %r9d
	movl	%ecx, %r12d
	cmoval	%edx, %r12d
	movzwl	4(%r13,%rsi,2), %r10d
	cmpw	%r10w, %bx
	cmovael	%r10d, %ebx
	movl	%r11d, %r13d
	cmpw	%r11w, %bx
	cmovael	%r13d, %ebx
	movl	%eax, %ebp
	cmpw	%ax, %bx
	cmovael	%ebp, %ebx
	cmpw	%r10w, %r12w
	cmovbel	%r10d, %r12d
	cmpw	%r11w, %r12w
	cmovbel	%r13d, %r12d
	cmpw	%ax, %r12w
	cmovbel	%ebp, %r12d
	movzwl	%bx, %r8d
	cmpw	%r15w, %r8w
	cmovael	%r15d, %ebx
	movq	-128(%rsp), %rax
	movzwl	4(%rax,%rsi,2), %r11d
	cmpw	%r11w, %bx
	cmovael	%r11d, %ebx
	cmpw	%r14w, %bx
	cmovael	%r14d, %ebx
	movq	-120(%rsp), %rax
	movzwl	4(%rax,%rsi,2), %eax
	cmpw	%ax, %bx
	cmovael	%eax, %ebx
	movzwl	%bx, %ebx
	addl	%r8d, %ebx
	movzwl	%r12w, %r8d
	cmpw	%r15w, %r8w
	cmovbel	%r15d, %r12d
	cmpw	%r11w, %r12w
	cmovbel	%r11d, %r12d
	cmpw	%r14w, %r12w
	cmovbel	%r14d, %r12d
	cmpw	%ax, %r12w
	cmovbel	%eax, %r12d
	movzwl	%r12w, %r14d
	movl	%r9d, %r12d
	leal	(%r14,%r8), %r15d
	addl	%r15d, %ebx
	cmpl	%r9d, %ebx
	cmovgel	%r9d, %ebx
	cmpl	%ebx, %r15d
	cmovgl	%r15d, %ebx
	subl	%r15d, %ebx
	vcvtsi2sd	%ebx, %xmm15, %xmm1
	movq	%rdi, %rbx
	movq	-112(%rsp), %rdi
	cmpl	$1, %r15d
	adcl	%r8d, %r14d
	vcvtsi2sd	%r14d, %xmm15, %xmm6
	vdivsd	%xmm6, %xmm1, %xmm1
	vcvtsd2ss	%xmm1, %xmm1, %xmm1
	vandps	%xmm0, %xmm1, %xmm1
	vsqrtss	%xmm1, %xmm1, %xmm1
	vdivss	%xmm8, %xmm1, %xmm1
	vcvtss2sd	%xmm1, %xmm1, %xmm6
	movzwl	%r13w, %r8d
	movzwl	%dx, %edx
	addl	%r8d, %edx
	movzwl	%bp, %r8d
	addl	%edx, %r8d
	addl	%r10d, %r8d
	vcvtsi2sd	%r8d, %xmm15, %xmm7
	movzwl	%cx, %edx
	vmulsd	%xmm6, %xmm7, %xmm6
	vcvtsi2sd	%edx, %xmm15, %xmm7
	vcvtsd2ss	%xmm6, %xmm6, %xmm6
	vcvtss2sd	%xmm6, %xmm6, %xmm6
	vaddsd	%xmm6, %xmm7, %xmm6
	vcvtsd2ss	%xmm6, %xmm6, %xmm6
	vmulss	%xmm2, %xmm1, %xmm1
	vaddss	%xmm3, %xmm1, %xmm1
	vdivss	%xmm1, %xmm6, %xmm1
	vcvtss2sd	%xmm1, %xmm1, %xmm1
	vminsd	%xmm9, %xmm1, %xmm1
	vminsd	%xmm4, %xmm1, %xmm1
	vmaxsd	%xmm5, %xmm1, %xmm1
	vroundsd	$9, %xmm1, %xmm1, %xmm1
	vcvttsd2si	%xmm1, %edx
	movw	%dx, (%rbx,%rsi,2)
	movl	%ecx, %edx
	incq	%rsi
	movl	%ebp, %r14d
	movl	%r13d, %r15d
	movq	-104(%rsp), %r13
	cmpq	%rsi, %rdi
	jne	.LBB0_8
.LBB0_9:
	addq	$104, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_cas16_avx2, .Lfunc_end0-ouro_cas16_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
