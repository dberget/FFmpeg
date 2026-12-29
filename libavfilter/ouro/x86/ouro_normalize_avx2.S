/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.byte	0
	.byte	3
	.byte	6
	.byte	9
	.byte	12
	.byte	15
	.byte	2
	.byte	5
	.byte	8
	.byte	11
	.byte	14
	.byte	1
	.byte	4
	.byte	7
	.byte	10
	.byte	13
	.byte	0
	.byte	3
	.byte	6
	.byte	9
	.byte	12
	.byte	15
	.byte	2
	.byte	5
	.byte	8
	.byte	11
	.byte	14
	.byte	1
	.byte	4
	.byte	7
	.byte	10
	.byte	13
.LCPI0_1:
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	255
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_2:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	2
	.byte	5
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_3:
	.byte	0
	.byte	3
	.byte	6
	.byte	9
	.byte	12
	.byte	15
	.byte	128
	.byte	128
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_4:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	0
	.byte	3
	.byte	6
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_5:
	.byte	1
	.byte	4
	.byte	7
	.byte	10
	.byte	13
	.byte	128
	.byte	128
	.byte	128
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_6:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	1
	.byte	4
	.byte	7
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_7:
	.byte	2
	.byte	5
	.byte	8
	.byte	11
	.byte	14
	.byte	128
	.byte	128
	.byte	128
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
	.zero	1
.LCPI0_8:
	.byte	0
	.byte	3
	.byte	6
	.byte	9
	.byte	12
	.byte	15
	.byte	128
	.byte	128
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
.LCPI0_9:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	0
	.byte	3
	.byte	6
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
.LCPI0_10:
	.byte	1
	.byte	4
	.byte	7
	.byte	10
	.byte	13
	.byte	128
	.byte	128
	.byte	128
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
.LCPI0_11:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	1
	.byte	4
	.byte	7
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
.LCPI0_12:
	.byte	2
	.byte	5
	.byte	8
	.byte	11
	.byte	14
	.byte	128
	.byte	128
	.byte	128
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.text
	.globl	ouro_normalize_avx2
	.p2align	4
	.type	ouro_normalize_avx2,@function
ouro_normalize_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r12
	pushq	%rbx
	movq	%rdx, %rcx
	movabsq	$-6148914691236517205, %r10
	movq	%rsi, %rax
	mulq	%r10
	cmpq	$3, %rsi
	jae	.LBB0_2
	movb	$-1, %r10b
	xorl	%r14d, %r14d
	xorl	%r12d, %r12d
	movb	$-1, %sil
	xorl	%r15d, %r15d
	movb	$-1, %al
	jmp	.LBB0_16
.LBB0_2:
	shrq	%rdx
	cmpq	$24, %rsi
	jae	.LBB0_4
	movb	$-1, %al
	xorl	%r11d, %r11d
	movb	$-1, %sil
	xorl	%r9d, %r9d
	xorl	%ebx, %ebx
	movb	$-1, %r10b
	xorl	%ebp, %ebp
	jmp	.LBB0_14
.LBB0_4:
	movabsq	$140737488355296, %r14
	cmpq	$96, %rsi
	jae	.LBB0_6
	movb	$-1, %al
	xorl	%r9d, %r9d
	xorl	%r11d, %r11d
	movb	$-1, %sil
	xorl	%ebx, %ebx
	movb	$-1, %r10b
	xorl	%ebp, %ebp
	jmp	.LBB0_11
.LBB0_6:
	movq	%rdx, %r15
	movq	%rdx, %r9
	andq	%r14, %r9
	movq	%rsi, %rax
	mulq	%r10
	shrq	%rdx
	andq	%r14, %rdx
	leaq	(%rdx,%rdx,2), %rax
	vpxor	%xmm4, %xmm4, %xmm4
	vpcmpeqd	%ymm5, %ymm5, %ymm5
	xorl	%edx, %edx
	vmovdqa	.LCPI0_0(%rip), %ymm6
	vmovdqa	.LCPI0_1(%rip), %ymm7
	vpcmpeqd	%ymm3, %ymm3, %ymm3
	vpxor	%xmm2, %xmm2, %xmm2
	vpcmpeqd	%ymm1, %ymm1, %ymm1
	vpxor	%xmm0, %xmm0, %xmm0
	.p2align	4
.LBB0_7:
	vmovdqu	(%rdi,%rdx), %xmm8
	vmovdqu	16(%rdi,%rdx), %xmm9
	vmovdqu	32(%rdi,%rdx), %xmm10
	vinserti128	$1, 48(%rdi,%rdx), %ymm8, %ymm8
	vinserti128	$1, 64(%rdi,%rdx), %ymm9, %ymm9
	vinserti128	$1, 80(%rdi,%rdx), %ymm10, %ymm10
	vpshufb	%ymm6, %ymm8, %ymm8
	vpshufb	%ymm6, %ymm9, %ymm9
	vpshufb	%ymm6, %ymm10, %ymm10
	vpalignr	$11, %ymm10, %ymm8, %ymm11
	vpalignr	$11, %ymm8, %ymm9, %ymm8
	vpalignr	$11, %ymm9, %ymm10, %ymm9
	vpalignr	$11, %ymm11, %ymm9, %ymm10
	vpblendvb	%ymm7, %ymm8, %ymm9, %ymm9
	vpalignr	$11, %ymm8, %ymm11, %ymm8
	vpalignr	$10, %ymm8, %ymm8, %ymm8
	vpminub	%ymm5, %ymm8, %ymm5
	vpmaxub	%ymm4, %ymm8, %ymm4
	vpminub	%ymm3, %ymm9, %ymm3
	vpmaxub	%ymm0, %ymm9, %ymm0
	vpminub	%ymm1, %ymm10, %ymm1
	vpmaxub	%ymm2, %ymm10, %ymm2
	addq	$96, %rdx
	cmpq	%rdx, %rax
	jne	.LBB0_7
	vextracti128	$1, %ymm5, %xmm6
	vpminub	%xmm6, %xmm5, %xmm5
	vpsrlw	$8, %xmm5, %xmm6
	vpminub	%xmm6, %xmm5, %xmm5
	vphminposuw	%xmm5, %xmm5
	vmovd	%xmm5, %eax
	vextracti128	$1, %ymm4, %xmm5
	vpmaxub	%xmm5, %xmm4, %xmm5
	vpcmpeqd	%xmm4, %xmm4, %xmm4
	vpxor	%xmm4, %xmm5, %xmm5
	vpsrlw	$8, %xmm5, %xmm6
	vpminub	%xmm6, %xmm5, %xmm5
	vphminposuw	%xmm5, %xmm5
	vmovd	%xmm5, %r11d
	notb	%r11b
	vextracti128	$1, %ymm3, %xmm5
	vpminub	%xmm5, %xmm3, %xmm3
	vpsrlw	$8, %xmm3, %xmm5
	vpminub	%xmm5, %xmm3, %xmm3
	vphminposuw	%xmm3, %xmm3
	vmovd	%xmm3, %esi
	vextracti128	$1, %ymm2, %xmm3
	vpmaxub	%xmm3, %xmm2, %xmm2
	vpxor	%xmm4, %xmm2, %xmm2
	vpsrlw	$8, %xmm2, %xmm3
	vpminub	%xmm3, %xmm2, %xmm2
	vphminposuw	%xmm2, %xmm2
	vmovd	%xmm2, %ebx
	notb	%bl
	vextracti128	$1, %ymm1, %xmm2
	vpminub	%xmm2, %xmm1, %xmm1
	vpsrlw	$8, %xmm1, %xmm2
	vpminub	%xmm2, %xmm1, %xmm1
	vphminposuw	%xmm1, %xmm1
	vmovd	%xmm1, %r10d
	vextracti128	$1, %ymm0, %xmm1
	vpmaxub	%xmm1, %xmm0, %xmm0
	vpxor	%xmm4, %xmm0, %xmm0
	vpsrlw	$8, %xmm0, %xmm1
	vpminub	%xmm1, %xmm0, %xmm0
	vphminposuw	%xmm0, %xmm0
	vmovd	%xmm0, %ebp
	notb	%bpl
	cmpq	%r9, %r15
	jne	.LBB0_10
	movl	%ebp, %r14d
	movl	%ebx, %r12d
	movl	%r11d, %r15d
	jmp	.LBB0_16
.LBB0_10:
	movq	%r15, %rdx
	testb	$24, %dl
	je	.LBB0_14
.LBB0_11:
	movq	%r9, %r15
	addq	$24, %r14
	movq	%r14, %r9
	andq	%rdx, %r9
	vmovd	%eax, %xmm0
	vpbroadcastb	%xmm0, %xmm5
	vmovd	%r11d, %xmm0
	vpbroadcastb	%xmm0, %xmm4
	vmovd	%esi, %xmm0
	vpbroadcastb	%xmm0, %xmm3
	vmovd	%ebx, %xmm0
	vpbroadcastb	%xmm0, %xmm2
	vmovd	%r10d, %xmm0
	vpbroadcastb	%xmm0, %xmm1
	vmovd	%ebp, %xmm0
	vpbroadcastb	%xmm0, %xmm0
	leaq	(%r15,%r15,2), %rax
	subq	%r9, %r15
	addq	%rdi, %rax
	vmovq	.LCPI0_8(%rip), %xmm7
	vmovq	.LCPI0_9(%rip), %xmm8
	vmovq	.LCPI0_10(%rip), %xmm9
	vmovq	.LCPI0_11(%rip), %xmm10
	vmovq	.LCPI0_12(%rip), %xmm11
	.p2align	4
.LBB0_12:
	vmovdqu	(%rax), %xmm12
	vmovq	16(%rax), %xmm13
	vpshufb	.LCPI0_2(%rip), %xmm13, %xmm14
	vpshufb	%xmm7, %xmm12, %xmm15
	vpor	%xmm14, %xmm15, %xmm14
	vpshufb	%xmm8, %xmm13, %xmm15
	vpshufb	%xmm9, %xmm12, %xmm6
	vpor	%xmm6, %xmm15, %xmm6
	vpshufb	%xmm10, %xmm13, %xmm13
	vpshufb	%xmm11, %xmm12, %xmm12
	vpor	%xmm13, %xmm12, %xmm12
	vpminub	%xmm5, %xmm14, %xmm5
	vpmaxub	%xmm4, %xmm14, %xmm4
	vpminub	%xmm6, %xmm3, %xmm3
	vpmaxub	%xmm6, %xmm0, %xmm0
	vpminub	%xmm1, %xmm12, %xmm1
	vpmaxub	%xmm2, %xmm12, %xmm2
	addq	$24, %rax
	addq	$8, %r15
	jne	.LBB0_12
	vpshufd	$85, %xmm5, %xmm6
	vpminub	%xmm6, %xmm5, %xmm5
	vpsrld	$16, %xmm5, %xmm6
	vpminub	%xmm6, %xmm5, %xmm5
	vpsrlw	$8, %xmm5, %xmm6
	vpminub	%xmm6, %xmm5, %xmm5
	vmovd	%xmm5, %eax
	vpshufd	$85, %xmm4, %xmm5
	vpmaxub	%xmm5, %xmm4, %xmm4
	vpsrld	$16, %xmm4, %xmm5
	vpmaxub	%xmm5, %xmm4, %xmm4
	vpsrlw	$8, %xmm4, %xmm5
	vpmaxub	%xmm5, %xmm4, %xmm4
	vmovd	%xmm4, %r11d
	vpshufd	$85, %xmm3, %xmm4
	vpminub	%xmm4, %xmm3, %xmm3
	vpsrld	$16, %xmm3, %xmm4
	vpminub	%xmm4, %xmm3, %xmm3
	vpsrlw	$8, %xmm3, %xmm4
	vpminub	%xmm4, %xmm3, %xmm3
	vmovd	%xmm3, %esi
	vpshufd	$85, %xmm2, %xmm3
	vpmaxub	%xmm3, %xmm2, %xmm2
	vpsrld	$16, %xmm2, %xmm3
	vpmaxub	%xmm3, %xmm2, %xmm2
	vpsrlw	$8, %xmm2, %xmm3
	vpmaxub	%xmm3, %xmm2, %xmm2
	vmovd	%xmm2, %ebx
	vpshufd	$85, %xmm1, %xmm2
	vpminub	%xmm2, %xmm1, %xmm1
	vpsrld	$16, %xmm1, %xmm2
	vpminub	%xmm2, %xmm1, %xmm1
	vpsrlw	$8, %xmm1, %xmm2
	vpminub	%xmm2, %xmm1, %xmm1
	vmovd	%xmm1, %r10d
	vpshufd	$85, %xmm0, %xmm1
	vpmaxub	%xmm1, %xmm0, %xmm0
	vpsrld	$16, %xmm0, %xmm1
	vpmaxub	%xmm1, %xmm0, %xmm0
	vpsrlw	$8, %xmm0, %xmm1
	vpmaxub	%xmm1, %xmm0, %xmm0
	vmovd	%xmm0, %ebp
	movl	%ebp, %r14d
	movl	%ebx, %r12d
	movl	%r11d, %r15d
	cmpq	%r9, %rdx
	je	.LBB0_16
.LBB0_14:
	subq	%r9, %rdx
	leaq	(%r9,%r9,2), %r9
	addq	%r9, %rdi
	addq	$2, %rdi
	.p2align	4
.LBB0_15:
	movzbl	-2(%rdi), %r15d
	movzbl	%al, %eax
	cmpb	%r15b, %al
	cmovael	%r15d, %eax
	movzbl	%r11b, %r9d
	cmpb	%r15b, %r9b
	cmoval	%r9d, %r15d
	movzbl	-1(%rdi), %r14d
	movzbl	%sil, %esi
	cmpb	%r14b, %sil
	cmovael	%r14d, %esi
	movzbl	%bpl, %r9d
	cmpb	%r14b, %r9b
	cmoval	%r9d, %r14d
	movzbl	(%rdi), %r12d
	movzbl	%r10b, %r10d
	cmpb	%r12b, %r10b
	cmovael	%r12d, %r10d
	movzbl	%bl, %r9d
	cmpb	%r12b, %r9b
	cmoval	%r9d, %r12d
	addq	$3, %rdi
	movl	%r15d, %r11d
	movl	%r12d, %ebx
	movl	%r14d, %ebp
	decq	%rdx
	jne	.LBB0_15
.LBB0_16:
	movb	%al, (%rcx)
	movb	%r15b, (%r8)
	movb	%sil, 1(%rcx)
	movb	%r14b, 1(%r8)
	movb	%r10b, 2(%rcx)
	movb	%r12b, 2(%r8)
	popq	%rbx
	popq	%r12
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_normalize_avx2, .Lfunc_end0-ouro_normalize_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
