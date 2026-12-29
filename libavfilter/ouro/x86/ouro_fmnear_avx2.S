/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.zero	32,4
.LCPI0_1:
	.zero	32,20
.LCPI0_2:
	.zero	32,16
.LCPI0_3:
	.zero	32,32
.LCPI0_4:
	.zero	32,64
	.section	.rodata,"a",@progbits
.LCPI0_5:
	.byte	4
.LCPI0_6:
	.byte	20
.LCPI0_7:
	.byte	16
.LCPI0_8:
	.byte	32
.LCPI0_9:
	.byte	64
	.text
	.globl	ouro_fmnear_avx2
	.p2align	4
	.type	ouro_fmnear_avx2,@function
ouro_fmnear_avx2:
	testq	%rsi, %rsi
	je	.LBB0_9
	pushq	%rbp
	pushq	%r14
	pushq	%rbx
	movzbl	(%rdx), %edi
	cmpq	$32, %rsi
	jae	.LBB0_3
	xorl	%eax, %eax
	jmp	.LBB0_7
.LBB0_3:
	movabsq	$281474976710624, %rax
	andq	%rsi, %rax
	vmovd	%edi, %xmm0
	vpslldq	$15, %xmm0, %xmm0
	vinserti128	$1, %xmm0, %ymm0, %ymm0
	xorl	%ecx, %ecx
	vpbroadcastb	.LCPI0_5(%rip), %ymm1
	vpbroadcastb	.LCPI0_6(%rip), %ymm2
	vpbroadcastb	.LCPI0_7(%rip), %ymm3
	vpbroadcastb	.LCPI0_8(%rip), %ymm4
	vpbroadcastb	.LCPI0_9(%rip), %ymm5
	.p2align	4
.LBB0_4:
	vmovdqa	%ymm0, %ymm6
	vmovdqu	1(%rdx,%rcx), %ymm0
	vmovdqu	3(%rdx,%rcx), %ymm7
	vmovdqu	4(%rdx,%rcx), %ymm8
	vmovdqu	5(%rdx,%rcx), %ymm9
	vperm2i128	$33, %ymm0, %ymm6, %ymm6
	vpalignr	$15, %ymm6, %ymm0, %ymm6
	vpmaxub	2(%rdx,%rcx), %ymm7, %ymm10
	vpmaxub	%ymm0, %ymm10, %ymm10
	vpmaxub	%ymm6, %ymm10, %ymm6
	vmovdqu	6(%rdx,%rcx), %ymm10
	vpmaxub	7(%rdx,%rcx), %ymm10, %ymm10
	vpmaxub	%ymm9, %ymm8, %ymm11
	vpmaxub	8(%rdx,%rcx), %ymm10, %ymm10
	vpmaxub	%ymm10, %ymm11, %ymm10
	vpmaxub	%ymm6, %ymm10, %ymm6
	vpmaxub	%ymm1, %ymm7, %ymm10
	vpcmpeqb	%ymm7, %ymm10, %ymm10
	vpmaxub	%ymm1, %ymm8, %ymm11
	vpcmpeqb	%ymm11, %ymm8, %ymm11
	vpmaxub	%ymm1, %ymm9, %ymm12
	vpcmpeqb	%ymm12, %ymm9, %ymm12
	vpmaxub	%ymm2, %ymm7, %ymm13
	vpcmpeqb	%ymm7, %ymm13, %ymm7
	vpand	%ymm1, %ymm7, %ymm7
	vpsubb	%ymm10, %ymm7, %ymm7
	vpmaxub	%ymm2, %ymm8, %ymm10
	vpcmpeqb	%ymm10, %ymm8, %ymm8
	vpand	%ymm1, %ymm8, %ymm10
	vpmaxub	%ymm2, %ymm9, %ymm13
	vpcmpeqb	%ymm13, %ymm9, %ymm9
	vpand	%ymm1, %ymm9, %ymm9
	vpmaxub	%ymm2, %ymm6, %ymm13
	vpcmpeqb	%ymm6, %ymm13, %ymm6
	vpand	%ymm3, %ymm6, %ymm6
	vpand	%ymm4, %ymm11, %ymm13
	vpand	%ymm5, %ymm8, %ymm8
	vpsubb	%ymm11, %ymm7, %ymm7
	vpaddb	%ymm7, %ymm10, %ymm7
	vpor	%ymm7, %ymm13, %ymm7
	vpor	%ymm7, %ymm8, %ymm7
	vpsubb	%ymm12, %ymm7, %ymm7
	vpaddb	%ymm7, %ymm9, %ymm7
	vpaddb	%ymm6, %ymm7, %ymm6
	vmovdqu	%ymm6, (%r8,%rcx)
	addq	$32, %rcx
	cmpq	%rcx, %rax
	jne	.LBB0_4
	cmpq	%rax, %rsi
	je	.LBB0_8
	vextracti128	$1, %ymm0, %xmm0
	vpextrb	$15, %xmm0, %edi
	.p2align	4
.LBB0_7:
	movq	1(%rdx,%rax), %rcx
	vmovq	%rcx, %xmm0
	movzbl	3(%rdx,%rax), %ebx
	vpshufd	$85, %xmm0, %xmm1
	vpmaxub	%xmm1, %xmm0, %xmm0
	vpsrld	$16, %xmm0, %xmm1
	vpmaxub	%xmm1, %xmm0, %xmm0
	vpsrlw	$8, %xmm0, %xmm1
	vpmaxub	%xmm1, %xmm0, %xmm0
	vmovd	%xmm0, %r9d
	movzbl	%dil, %r10d
	cmpb	%r10b, %r9b
	cmoval	%r9d, %r10d
	cmpb	$4, %bl
	setae	%r11b
	movl	%ecx, %ebp
	shrl	$24, %ebp
	cmpb	$4, %bpl
	setae	%r9b
	shrq	$32, %rcx
	cmpb	$20, %bl
	setae	%dil
	shlb	$2, %dil
	cmpb	$20, %bpl
	setae	%bl
	leal	(,%rbx,4), %ebp
	cmpb	$20, %cl
	setae	%r14b
	shlb	$2, %r14b
	cmpb	$20, %r10b
	setae	%r10b
	shlb	$4, %r10b
	shlb	$6, %bl
	orb	%r11b, %dil
	addb	%r9b, %dil
	shlb	$5, %r9b
	addb	%bpl, %dil
	orb	%r9b, %dil
	orb	%bl, %dil
	cmpb	$4, %cl
	sbbb	$-1, %dil
	movzbl	1(%rdx,%rax), %ecx
	addb	%r14b, %dil
	addb	%r10b, %dil
	movb	%dil, (%r8,%rax)
	incq	%rax
	movl	%ecx, %edi
	cmpq	%rax, %rsi
	jne	.LBB0_7
.LBB0_8:
	popq	%rbx
	popq	%r14
	popq	%rbp
.LBB0_9:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_fmnear_avx2, .Lfunc_end0-ouro_fmnear_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
