/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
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
.LCPI0_2:
	.byte	1
	.byte	5
	.byte	9
	.byte	13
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
	.byte	1
	.byte	5
	.byte	9
	.byte	13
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
.LCPI0_3:
	.byte	2
	.byte	6
	.byte	10
	.byte	14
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
	.byte	2
	.byte	6
	.byte	10
	.byte	14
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
.LCPI0_4:
	.byte	3
	.byte	7
	.byte	11
	.byte	15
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
	.byte	3
	.byte	7
	.byte	11
	.byte	15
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
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_1:
	.zero	4
	.zero	4
	.long	0
	.long	4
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
	.byte	1
	.byte	5
	.byte	9
	.byte	13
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
.LCPI0_7:
	.byte	2
	.byte	6
	.byte	10
	.byte	14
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
.LCPI0_8:
	.byte	3
	.byte	7
	.byte	11
	.byte	15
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
.LCPI0_13:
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
.LCPI0_14:
	.byte	1
	.byte	5
	.byte	9
	.byte	13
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
.LCPI0_15:
	.byte	2
	.byte	6
	.byte	10
	.byte	14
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
.LCPI0_16:
	.byte	3
	.byte	7
	.byte	11
	.byte	15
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
.LCPI0_9:
	.byte	0
	.byte	4
	.byte	8
	.byte	12
.LCPI0_10:
	.byte	1
	.byte	5
	.byte	9
	.byte	13
.LCPI0_11:
	.byte	2
	.byte	6
	.byte	10
	.byte	14
.LCPI0_12:
	.byte	3
	.byte	7
	.byte	11
	.byte	15
	.text
	.globl	ouro_split4_avx2
	.p2align	4
	.type	ouro_split4_avx2,@function
ouro_split4_avx2:
	cmpq	$4, %rsi
	jb	.LBB0_14
	pushq	%rbx
	movq	32(%rsp), %rax
	movq	16(%rsp), %rcx
	movq	%rsi, %r9
	shrq	$2, %r9
	cmpq	$16, %rsi
	jae	.LBB0_4
	xorl	%r10d, %r10d
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$70368744177648, %r11
	cmpq	$64, %rsi
	jae	.LBB0_6
	xorl	%r10d, %r10d
	jmp	.LBB0_10
.LBB0_6:
	movq	%r9, %r10
	andq	%r11, %r10
	xorl	%ebx, %ebx
	vpbroadcastd	.LCPI0_9(%rip), %ymm0
	vmovdqa	.LCPI0_1(%rip), %xmm1
	vpbroadcastd	.LCPI0_10(%rip), %ymm2
	vpbroadcastd	.LCPI0_11(%rip), %ymm3
	vpbroadcastd	.LCPI0_12(%rip), %ymm4
	.p2align	4
.LBB0_7:
	vmovdqu	(%rdi,%rbx,4), %ymm5
	vmovdqu	32(%rdi,%rbx,4), %ymm6
	vpshufb	%ymm0, %ymm5, %ymm7
	vextracti128	$1, %ymm7, %xmm8
	vpunpckldq	%xmm8, %xmm7, %xmm7
	vpshufb	%ymm0, %ymm6, %ymm8
	vpermd	%ymm8, %ymm1, %ymm8
	vpblendd	$12, %xmm8, %xmm7, %xmm7
	vpshufb	%ymm2, %ymm5, %ymm8
	vextracti128	$1, %ymm8, %xmm9
	vpunpckldq	%xmm9, %xmm8, %xmm8
	vpshufb	%ymm2, %ymm6, %ymm9
	vpermd	%ymm9, %ymm1, %ymm9
	vpblendd	$12, %xmm9, %xmm8, %xmm8
	vpshufb	%ymm3, %ymm5, %ymm9
	vextracti128	$1, %ymm9, %xmm10
	vpunpckldq	%xmm10, %xmm9, %xmm9
	vpshufb	%ymm3, %ymm6, %ymm10
	vpermd	%ymm10, %ymm1, %ymm10
	vpblendd	$12, %xmm10, %xmm9, %xmm9
	vpshufb	%ymm4, %ymm5, %ymm5
	vextracti128	$1, %ymm5, %xmm10
	vpunpckldq	%xmm10, %xmm5, %xmm5
	vpshufb	%ymm4, %ymm6, %ymm6
	vpermd	%ymm6, %ymm1, %ymm6
	vpblendd	$12, %xmm6, %xmm5, %xmm5
	vmovdqu	%xmm7, (%rdx,%rbx)
	vmovdqu	%xmm8, (%r8,%rbx)
	vmovdqu	%xmm9, (%rcx,%rbx)
	vmovdqu	%xmm5, (%rax,%rbx)
	addq	$16, %rbx
	cmpq	%rbx, %r10
	jne	.LBB0_7
	cmpq	%r10, %r9
	je	.LBB0_13
	testb	$48, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%r10, %rsi
	addq	$12, %r11
	movq	%r11, %r10
	andq	%r9, %r10
	vmovd	.LCPI0_13(%rip), %xmm0
	vmovd	.LCPI0_14(%rip), %xmm1
	vmovd	.LCPI0_15(%rip), %xmm2
	vmovd	.LCPI0_16(%rip), %xmm3
	.p2align	4
.LBB0_11:
	vmovdqu	(%rdi,%rsi,4), %xmm4
	vpshufb	%xmm0, %xmm4, %xmm5
	vpshufb	%xmm1, %xmm4, %xmm6
	vpshufb	%xmm2, %xmm4, %xmm7
	vpshufb	%xmm3, %xmm4, %xmm4
	vmovd	%xmm5, (%rdx,%rsi)
	vmovd	%xmm6, (%r8,%rsi)
	vmovd	%xmm7, (%rcx,%rsi)
	vmovd	%xmm4, (%rax,%rsi)
	addq	$4, %rsi
	cmpq	%rsi, %r10
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzbl	(%rdi,%r10,4), %esi
	movb	%sil, (%rdx,%r10)
	movzbl	1(%rdi,%r10,4), %esi
	movb	%sil, (%r8,%r10)
	movzbl	2(%rdi,%r10,4), %esi
	movb	%sil, (%rcx,%r10)
	movzbl	3(%rdi,%r10,4), %esi
	movb	%sil, (%rax,%r10)
	incq	%r10
.LBB0_12:
	cmpq	%r10, %r9
	jne	.LBB0_3
.LBB0_13:
	popq	%rbx
.LBB0_14:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_split4_avx2, .Lfunc_end0-ouro_split4_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
