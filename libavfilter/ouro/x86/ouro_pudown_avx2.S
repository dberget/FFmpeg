/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.zero	32,1
.LCPI0_1:
	.zero	32,127
.LCPI0_2:
	.zero	32,64
.LCPI0_3:
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
.LCPI0_4:
	.zero	32,128
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_5:
	.zero	16,1
.LCPI0_6:
	.zero	16,127
.LCPI0_7:
	.zero	16,64
.LCPI0_8:
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
	.short	255
.LCPI0_9:
	.byte	128
	.byte	128
	.byte	128
	.byte	128
	.byte	128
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
	.section	.rodata,"a",@progbits
	.p2align	1, 0x0
.LCPI0_10:
	.byte	1
.LCPI0_11:
	.byte	127
.LCPI0_12:
	.byte	64
	.zero	1
.LCPI0_13:
	.short	255
.LCPI0_14:
	.byte	128
	.text
	.globl	ouro_pudown_avx2
	.p2align	4
	.type	ouro_pudown_avx2,@function
ouro_pudown_avx2:
	testq	%rsi, %rsi
	je	.LBB0_21
	cmpq	$8, %rsi
	jae	.LBB0_3
	xorl	%eax, %eax
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710624, %rcx
	cmpq	$32, %rsi
	jae	.LBB0_5
	xorl	%eax, %eax
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %rax
	andq	%rcx, %rax
	xorl	%r9d, %r9d
	vpbroadcastb	.LCPI0_10(%rip), %ymm0
	vpbroadcastb	.LCPI0_11(%rip), %ymm1
	vpbroadcastb	.LCPI0_12(%rip), %ymm2
	vpxor	%xmm3, %xmm3, %xmm3
	vpbroadcastw	.LCPI0_13(%rip), %ymm4
	vpbroadcastb	.LCPI0_14(%rip), %ymm5
	.p2align	4
.LBB0_6:
	vmovdqu	4(%rdx,%r9), %ymm6
	vmovdqu	8(%rdx,%r9), %ymm7
	vpmovzxbw	16(%rdi,%r9), %ymm8
	vpmovzxbw	(%rdi,%r9), %ymm9
	vpsrlw	$7, %ymm6, %ymm10
	vpand	%ymm6, %ymm0, %ymm11
	vpand	%ymm11, %ymm10, %ymm10
	vpsrlw	$1, %ymm6, %ymm6
	vpand	%ymm1, %ymm6, %ymm6
	vpxor	%ymm2, %ymm6, %ymm6
	vpaddb	%ymm6, %ymm10, %ymm6
	vpsubb	%ymm2, %ymm6, %ymm6
	vextracti128	$1, %ymm6, %xmm10
	vpmovsxbw	%xmm10, %ymm10
	vpaddw	%ymm8, %ymm10, %ymm8
	vpmovsxbw	%xmm6, %ymm6
	vpaddw	%ymm6, %ymm9, %ymm6
	vpmaxsw	%ymm3, %ymm8, %ymm8
	vpmaxsw	%ymm3, %ymm6, %ymm6
	vpminsw	%ymm4, %ymm6, %ymm6
	vpminsw	%ymm4, %ymm8, %ymm8
	vpsrlw	$7, %ymm7, %ymm9
	vpand	%ymm7, %ymm0, %ymm10
	vpand	%ymm10, %ymm9, %ymm9
	vpsrlw	$1, %ymm7, %ymm7
	vpand	%ymm1, %ymm7, %ymm7
	vpxor	%ymm2, %ymm7, %ymm7
	vpaddb	%ymm7, %ymm9, %ymm7
	vpsubb	%ymm2, %ymm7, %ymm7
	vpmovsxbw	%xmm7, %ymm9
	vpaddw	%ymm6, %ymm9, %ymm6
	vextracti128	$1, %ymm7, %xmm7
	vpmovsxbw	%xmm7, %ymm7
	vpaddw	%ymm7, %ymm8, %ymm7
	vpackuswb	%ymm7, %ymm6, %ymm6
	vpermq	$216, %ymm6, %ymm6
	vpxor	%ymm5, %ymm6, %ymm6
	vmovdqu	%ymm6, (%r8,%r9)
	addq	$32, %r9
	cmpq	%r9, %rax
	jne	.LBB0_6
	cmpq	%rax, %rsi
	je	.LBB0_21
	testb	$24, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%rax, %r9
	addq	$24, %rcx
	movq	%rcx, %rax
	andq	%rsi, %rax
	vmovdqa	.LCPI0_5(%rip), %xmm0
	vmovdqa	.LCPI0_6(%rip), %xmm1
	vmovdqa	.LCPI0_7(%rip), %xmm2
	vpxor	%xmm3, %xmm3, %xmm3
	vmovdqa	.LCPI0_8(%rip), %xmm4
	vmovdqa	.LCPI0_9(%rip), %xmm5
	.p2align	4
.LBB0_10:
	vmovq	4(%rdx,%r9), %xmm6
	vpmovzxbw	(%rdi,%r9), %xmm7
	vmovq	8(%rdx,%r9), %xmm8
	vpsrlw	$7, %xmm6, %xmm9
	vpand	%xmm6, %xmm0, %xmm10
	vpand	%xmm10, %xmm9, %xmm9
	vpsrlw	$1, %xmm6, %xmm6
	vpand	%xmm1, %xmm6, %xmm6
	vpxor	%xmm2, %xmm6, %xmm6
	vpaddb	%xmm6, %xmm9, %xmm6
	vpsubb	%xmm2, %xmm6, %xmm6
	vpmovsxbw	%xmm6, %xmm6
	vpaddw	%xmm7, %xmm6, %xmm6
	vpmaxsw	%xmm3, %xmm6, %xmm6
	vpminsw	%xmm4, %xmm6, %xmm6
	vpsrlw	$7, %xmm8, %xmm7
	vpand	%xmm0, %xmm8, %xmm9
	vpand	%xmm7, %xmm9, %xmm7
	vpsrlw	$1, %xmm8, %xmm8
	vpand	%xmm1, %xmm8, %xmm8
	vpxor	%xmm2, %xmm8, %xmm8
	vpaddb	%xmm7, %xmm8, %xmm7
	vpsubb	%xmm2, %xmm7, %xmm7
	vpmovsxbw	%xmm7, %xmm7
	vpaddw	%xmm7, %xmm6, %xmm6
	vpackuswb	%xmm6, %xmm6, %xmm6
	vpxor	%xmm5, %xmm6, %xmm6
	vmovq	%xmm6, (%r8,%r9)
	addq	$8, %r9
	cmpq	%r9, %rax
	jne	.LBB0_10
.LBB0_11:
	cmpq	%rax, %rsi
	je	.LBB0_21
.LBB0_12:
	movzbl	4(%rdx,%rax), %ecx
	movzbl	(%rdi,%rax), %r9d
	movsbl	%cl, %r10d
	shrl	$7, %ecx
	addl	%ecx, %r10d
	shrl	%r10d
	movsbl	%r10b, %ecx
	addl	%r9d, %ecx
	testw	%cx, %cx
	jg	.LBB0_14
	xorl	%ecx, %ecx
.LBB0_14:
	movswl	%cx, %r9d
	cmpl	$255, %r9d
	jl	.LBB0_16
	movl	$255, %ecx
.LBB0_16:
	movzbl	8(%rdx,%rax), %r9d
	movsbl	%r9b, %r10d
	shrl	$7, %r9d
	addl	%r9d, %r10d
	shrl	%r10d
	movsbl	%r10b, %r9d
	addl	%ecx, %r9d
	testw	%r9w, %r9w
	jg	.LBB0_18
	xorl	%r9d, %r9d
.LBB0_18:
	movswl	%r9w, %ecx
	cmpl	$255, %ecx
	jl	.LBB0_20
	movl	$255, %r9d
.LBB0_20:
	addb	$-128, %r9b
	movb	%r9b, (%r8,%rax)
	incq	%rax
	jmp	.LBB0_11
.LBB0_21:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_pudown_avx2, .Lfunc_end0-ouro_pudown_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
