/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.short	1785
	.short	0
.LCPI0_1:
	.short	8002
	.short	0
.LCPI0_2:
	.short	13193
	.short	0
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_3:
	.short	8002
	.short	1785
	.short	8002
	.short	1785
	.short	8002
	.short	1785
	.short	8002
	.short	1785
.LCPI0_4:
	.short	13193
	.short	0
	.short	13193
	.short	0
	.short	13193
	.short	0
	.short	13193
	.short	0
	.text
	.globl	ouro_vmaf_down_avx2
	.p2align	4
	.type	ouro_vmaf_down_avx2,@function
ouro_vmaf_down_avx2:
	testq	%rsi, %rsi
	je	.LBB0_14
	pushq	%rbp
	pushq	%rbx
	movq	56(%rsp), %rax
	movq	40(%rsp), %rcx
	movq	24(%rsp), %r9
	cmpq	$4, %rsi
	jae	.LBB0_4
	xorl	%r10d, %r10d
	jmp	.LBB0_3
.LBB0_4:
	movabsq	$281474976710640, %r11
	cmpq	$16, %rsi
	jae	.LBB0_6
	xorl	%r10d, %r10d
	jmp	.LBB0_10
.LBB0_6:
	movq	%rsi, %r10
	andq	%r11, %r10
	xorl	%ebx, %ebx
	vpbroadcastd	.LCPI0_0(%rip), %ymm0
	vpbroadcastd	.LCPI0_1(%rip), %ymm1
	vpbroadcastd	.LCPI0_2(%rip), %ymm2
	.p2align	4
.LBB0_7:
	vpmovzxbd	(%rdi,%rbx), %ymm3
	vpmovzxbd	8(%rdi,%rbx), %ymm4
	vpmovzxbd	(%rcx,%rbx), %ymm5
	vpaddd	%ymm3, %ymm5, %ymm3
	vpmovzxbd	8(%rcx,%rbx), %ymm5
	vpaddd	%ymm4, %ymm5, %ymm4
	vpmaddwd	%ymm0, %ymm3, %ymm3
	vpmovzxbd	(%rdx,%rbx), %ymm5
	vpmovzxbd	8(%rdx,%rbx), %ymm6
	vpmovzxbd	(%r9,%rbx), %ymm7
	vpmaddwd	%ymm0, %ymm4, %ymm4
	vpaddd	%ymm5, %ymm7, %ymm5
	vpmovzxbd	8(%r9,%rbx), %ymm7
	vpaddd	%ymm6, %ymm7, %ymm6
	vpmaddwd	%ymm1, %ymm5, %ymm5
	vpaddd	%ymm3, %ymm5, %ymm3
	vpmaddwd	%ymm1, %ymm6, %ymm5
	vpmovzxbd	(%r8,%rbx), %ymm6
	vpmovzxbd	8(%r8,%rbx), %ymm7
	vpaddd	%ymm4, %ymm5, %ymm4
	vpmaddwd	%ymm2, %ymm7, %ymm5
	vpaddd	%ymm5, %ymm4, %ymm4
	vpmaddwd	%ymm2, %ymm6, %ymm5
	vpaddd	%ymm5, %ymm3, %ymm3
	vpsrld	$8, %ymm4, %ymm4
	vpsrld	$8, %ymm3, %ymm3
	vpackusdw	%ymm4, %ymm3, %ymm3
	vpermq	$216, %ymm3, %ymm3
	vmovdqu	%ymm3, (%rax,%rbx,2)
	addq	$16, %rbx
	cmpq	%rbx, %r10
	jne	.LBB0_7
	cmpq	%r10, %rsi
	je	.LBB0_13
	testb	$12, %sil
	je	.LBB0_3
.LBB0_10:
	movq	%r10, %rbx
	addq	$12, %r11
	movq	%r11, %r10
	andq	%rsi, %r10
	vmovdqa	.LCPI0_3(%rip), %xmm0
	vmovdqa	.LCPI0_4(%rip), %xmm1
	.p2align	4
.LBB0_11:
	vpmovzxbd	(%rdi,%rbx), %xmm2
	vpmovzxbd	(%rcx,%rbx), %xmm3
	vpaddd	%xmm2, %xmm3, %xmm2
	vpmovzxbd	(%rdx,%rbx), %xmm3
	vpackusdw	%xmm2, %xmm2, %xmm2
	vpmovzxbd	(%r9,%rbx), %xmm4
	vpaddd	%xmm3, %xmm4, %xmm3
	vpackusdw	%xmm3, %xmm3, %xmm3
	vpunpcklwd	%xmm2, %xmm3, %xmm2
	vpmovzxbd	(%r8,%rbx), %xmm3
	vpmaddwd	%xmm0, %xmm2, %xmm2
	vpmaddwd	%xmm1, %xmm3, %xmm3
	vpaddd	%xmm3, %xmm2, %xmm2
	vpsrld	$8, %xmm2, %xmm2
	vpackusdw	%xmm2, %xmm2, %xmm2
	vmovq	%xmm2, (%rax,%rbx,2)
	addq	$4, %rbx
	cmpq	%rbx, %r10
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzbl	(%rdi,%r10), %r11d
	movzbl	(%rcx,%r10), %ebx
	addl	%r11d, %ebx
	imull	$1785, %ebx, %r11d
	movzbl	(%rdx,%r10), %ebx
	movzbl	(%r9,%r10), %ebp
	addl	%ebx, %ebp
	imull	$8002, %ebp, %ebx
	addl	%r11d, %ebx
	movzbl	(%r8,%r10), %r11d
	imull	$13193, %r11d, %r11d
	addl	%ebx, %r11d
	shrl	$8, %r11d
	movw	%r11w, (%rax,%r10,2)
	incq	%r10
.LBB0_12:
	cmpq	%r10, %rsi
	jne	.LBB0_3
.LBB0_13:
	popq	%rbx
	popq	%rbp
.LBB0_14:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_vmaf_down_avx2, .Lfunc_end0-ouro_vmaf_down_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
