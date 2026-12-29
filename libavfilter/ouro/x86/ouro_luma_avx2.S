/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.short	55
	.short	55
	.short	55
	.short	55
	.short	55
	.short	55
	.short	55
	.short	55
	.short	55
	.short	55
	.short	55
	.short	55
	.short	55
	.short	55
	.short	55
	.short	55
.LCPI0_1:
	.short	182
	.short	182
	.short	182
	.short	182
	.short	182
	.short	182
	.short	182
	.short	182
	.short	182
	.short	182
	.short	182
	.short	182
	.short	182
	.short	182
	.short	182
	.short	182
.LCPI0_2:
	.short	19
	.short	19
	.short	19
	.short	19
	.short	19
	.short	19
	.short	19
	.short	19
	.short	19
	.short	19
	.short	19
	.short	19
	.short	19
	.short	19
	.short	19
	.short	19
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_3:
	.short	55
	.short	55
	.short	55
	.short	55
	.short	55
	.short	55
	.short	55
	.short	55
.LCPI0_4:
	.short	182
	.short	182
	.short	182
	.short	182
	.short	182
	.short	182
	.short	182
	.short	182
.LCPI0_5:
	.short	19
	.short	19
	.short	19
	.short	19
	.short	19
	.short	19
	.short	19
	.short	19
	.section	.rodata,"a",@progbits
	.p2align	1, 0x0
.LCPI0_6:
	.short	55
.LCPI0_7:
	.short	182
.LCPI0_8:
	.short	19
	.text
	.globl	ouro_luma_avx2
	.p2align	4
	.type	ouro_luma_avx2,@function
ouro_luma_avx2:
	testq	%rsi, %rsi
	je	.LBB0_14
	pushq	%rbx
	movq	16(%rsp), %rax
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%ecx, %ecx
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710624, %r9
	cmpq	$32, %rsi
	jae	.LBB0_6
	xorl	%ecx, %ecx
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %rcx
	andq	%r9, %rcx
	xorl	%r10d, %r10d
	vpbroadcastw	.LCPI0_6(%rip), %ymm0
	vpbroadcastw	.LCPI0_7(%rip), %ymm1
	vpbroadcastw	.LCPI0_8(%rip), %ymm2
	.p2align	4
.LBB0_7:
	vpmovzxbw	16(%rdi,%r10), %ymm3
	vpmovzxbw	(%rdi,%r10), %ymm4
	vpmullw	%ymm0, %ymm4, %ymm4
	vpmovzxbw	16(%rdx,%r10), %ymm5
	vpmovzxbw	(%rdx,%r10), %ymm6
	vpmullw	%ymm0, %ymm3, %ymm3
	vpmullw	%ymm1, %ymm6, %ymm6
	vpaddw	%ymm4, %ymm6, %ymm4
	vpmullw	%ymm1, %ymm5, %ymm5
	vpmovzxbw	(%r8,%r10), %ymm6
	vpmovzxbw	16(%r8,%r10), %ymm7
	vpaddw	%ymm3, %ymm5, %ymm3
	vpmullw	%ymm2, %ymm7, %ymm5
	vpaddw	%ymm5, %ymm3, %ymm3
	vpmullw	%ymm2, %ymm6, %ymm5
	vpaddw	%ymm5, %ymm4, %ymm4
	vpsrlw	$8, %ymm3, %ymm3
	vpsrlw	$8, %ymm4, %ymm4
	vpackuswb	%ymm3, %ymm4, %ymm3
	vpermq	$216, %ymm3, %ymm3
	vmovdqu	%ymm3, (%rax,%r10)
	addq	$32, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_7
	cmpq	%rcx, %rsi
	je	.LBB0_13
	testb	$24, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%rcx, %r10
	addq	$24, %r9
	movq	%r9, %rcx
	andq	%rsi, %rcx
	vmovdqa	.LCPI0_3(%rip), %xmm0
	vmovdqa	.LCPI0_4(%rip), %xmm1
	vmovdqa	.LCPI0_5(%rip), %xmm2
	.p2align	4
.LBB0_11:
	vpmovzxbw	(%rdi,%r10), %xmm3
	vpmovzxbw	(%rdx,%r10), %xmm4
	vpmullw	%xmm0, %xmm3, %xmm3
	vpmullw	%xmm1, %xmm4, %xmm4
	vpmovzxbw	(%r8,%r10), %xmm5
	vpaddw	%xmm3, %xmm4, %xmm3
	vpmullw	%xmm2, %xmm5, %xmm4
	vpaddw	%xmm4, %xmm3, %xmm3
	vpsrlw	$8, %xmm3, %xmm3
	vpackuswb	%xmm3, %xmm3, %xmm3
	vmovq	%xmm3, (%rax,%r10)
	addq	$8, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzbl	(%rdi,%rcx), %r9d
	imull	$55, %r9d, %r9d
	movzbl	(%rdx,%rcx), %r10d
	imull	$182, %r10d, %r10d
	addl	%r9d, %r10d
	movzbl	(%r8,%rcx), %r9d
	leal	(%r9,%r9,8), %r11d
	leal	(%r9,%r11,2), %ebx
	addl	%r10d, %ebx
	movb	%bh, (%rax,%rcx)
	incq	%rcx
.LBB0_12:
	cmpq	%rcx, %rsi
	jne	.LBB0_3
.LBB0_13:
	popq	%rbx
.LBB0_14:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_luma_avx2, .Lfunc_end0-ouro_luma_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
