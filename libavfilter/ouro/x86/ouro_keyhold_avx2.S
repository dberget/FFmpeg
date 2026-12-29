/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
.LCPI0_1:
	.short	127
	.short	127
	.short	127
	.short	127
	.short	127
	.short	127
	.short	127
	.short	127
	.short	127
	.short	127
	.short	127
	.short	127
	.short	127
	.short	127
	.short	127
	.short	127
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_2:
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
	.short	21846
.LCPI0_3:
	.short	127
	.short	127
	.short	127
	.short	127
	.short	127
	.short	127
	.short	127
	.short	127
	.section	.rodata,"a",@progbits
	.p2align	1, 0x0
.LCPI0_4:
	.short	21846
.LCPI0_5:
	.short	127
	.text
	.globl	ouro_keyhold_avx2
	.p2align	4
	.type	ouro_keyhold_avx2,@function
ouro_keyhold_avx2:
	testq	%rsi, %rsi
	je	.LBB0_14
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	56(%rsp), %r13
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
	vpbroadcastw	.LCPI0_4(%rip), %ymm0
	vpbroadcastw	.LCPI0_5(%rip), %ymm1
	vpcmpeqd	%ymm2, %ymm2, %ymm2
	vpxor	%xmm3, %xmm3, %xmm3
	.p2align	4
.LBB0_7:
	vpmovzxbw	(%rdi,%r10), %ymm7
	vpmovzxbw	16(%rdi,%r10), %ymm8
	vpmovzxbw	(%rdx,%r10), %ymm6
	vmovdqu	(%r13,%r10), %ymm9
	vpmovzxbw	16(%rdx,%r10), %ymm10
	vpaddw	%ymm8, %ymm10, %ymm11
	vpmovzxbw	16(%r8,%r10), %ymm4
	vpmovzxbw	(%r8,%r10), %ymm5
	vpaddw	%ymm7, %ymm6, %ymm12
	vpaddw	%ymm5, %ymm12, %ymm12
	vpaddw	%ymm4, %ymm11, %ymm11
	vpmulhw	%ymm0, %ymm11, %ymm11
	vpmulhw	%ymm0, %ymm12, %ymm12
	vpmovzxbw	16(%r13,%r10), %ymm13
	vpmullw	%ymm13, %ymm11, %ymm11
	vpmovzxbw	%xmm9, %ymm13
	vpmullw	%ymm13, %ymm12, %ymm12
	vpaddw	%ymm1, %ymm11, %ymm11
	vpaddw	%ymm1, %ymm12, %ymm12
	vpxor	%ymm2, %ymm9, %ymm13
	vpcmpeqb	%ymm3, %ymm9, %ymm9
	vpmovzxbw	%xmm13, %ymm14
	vextracti128	$1, %ymm13, %xmm13
	vpmovzxbw	%xmm13, %ymm13
	vpmullw	%ymm8, %ymm13, %ymm8
	vpmullw	%ymm7, %ymm14, %ymm7
	vpaddw	%ymm7, %ymm12, %ymm7
	vpaddw	%ymm8, %ymm11, %ymm8
	vpsrlw	$8, %ymm8, %ymm8
	vpsrlw	$8, %ymm7, %ymm7
	vpackuswb	%ymm8, %ymm7, %ymm7
	vpermq	$216, %ymm7, %ymm7
	vpblendvb	%ymm9, (%rdi,%r10), %ymm7, %ymm7
	vpmullw	%ymm10, %ymm13, %ymm8
	vpmullw	%ymm6, %ymm14, %ymm6
	vpaddw	%ymm6, %ymm12, %ymm6
	vpaddw	%ymm8, %ymm11, %ymm8
	vpsrlw	$8, %ymm8, %ymm8
	vpsrlw	$8, %ymm6, %ymm6
	vpackuswb	%ymm8, %ymm6, %ymm6
	vpermq	$216, %ymm6, %ymm6
	vpblendvb	%ymm9, (%rdx,%r10), %ymm6, %ymm6
	vpmullw	%ymm4, %ymm13, %ymm4
	vpmullw	%ymm5, %ymm14, %ymm5
	vpaddw	%ymm5, %ymm12, %ymm5
	vpaddw	%ymm4, %ymm11, %ymm4
	vpsrlw	$8, %ymm4, %ymm4
	vpsrlw	$8, %ymm5, %ymm5
	vpackuswb	%ymm4, %ymm5, %ymm4
	vpermq	$216, %ymm4, %ymm4
	vpblendvb	%ymm9, (%r8,%r10), %ymm4, %ymm4
	vmovdqu	%ymm7, (%rdi,%r10)
	vmovdqu	%ymm6, (%rdx,%r10)
	vmovdqu	%ymm4, (%r8,%r10)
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
	vmovdqa	.LCPI0_2(%rip), %xmm0
	vmovdqa	.LCPI0_3(%rip), %xmm1
	vpcmpeqd	%xmm2, %xmm2, %xmm2
	vpxor	%xmm3, %xmm3, %xmm3
	.p2align	4
.LBB0_11:
	vmovq	(%rdi,%r10), %xmm4
	vmovq	(%rdx,%r10), %xmm5
	vmovq	(%r8,%r10), %xmm6
	vmovq	(%r13,%r10), %xmm7
	vpmovzxbw	%xmm4, %xmm8
	vpmovzxbw	%xmm5, %xmm9
	vpaddw	%xmm8, %xmm9, %xmm10
	vpmovzxbw	%xmm6, %xmm11
	vpaddw	%xmm11, %xmm10, %xmm10
	vpmulhw	%xmm0, %xmm10, %xmm10
	vpmovzxbw	%xmm7, %xmm12
	vpmullw	%xmm12, %xmm10, %xmm10
	vpaddw	%xmm1, %xmm10, %xmm10
	vpxor	%xmm2, %xmm7, %xmm12
	vpcmpeqb	%xmm3, %xmm7, %xmm7
	vpmovzxbw	%xmm12, %xmm12
	vpmullw	%xmm8, %xmm12, %xmm8
	vpaddw	%xmm8, %xmm10, %xmm8
	vpsrlw	$8, %xmm8, %xmm8
	vpackuswb	%xmm8, %xmm8, %xmm8
	vpblendvb	%xmm7, %xmm4, %xmm8, %xmm4
	vmovq	%xmm4, (%rdi,%r10)
	vpmullw	%xmm9, %xmm12, %xmm4
	vpaddw	%xmm4, %xmm10, %xmm4
	vpsrlw	$8, %xmm4, %xmm4
	vpackuswb	%xmm4, %xmm4, %xmm4
	vpblendvb	%xmm7, %xmm5, %xmm4, %xmm4
	vpmullw	%xmm11, %xmm12, %xmm5
	vpaddw	%xmm5, %xmm10, %xmm5
	vpsrlw	$8, %xmm5, %xmm5
	vpackuswb	%xmm5, %xmm5, %xmm5
	vpblendvb	%xmm7, %xmm6, %xmm5, %xmm5
	vmovq	%xmm4, (%rdx,%r10)
	vmovq	%xmm5, (%r8,%r10)
	addq	$8, %r10
	cmpq	%r10, %rcx
	jne	.LBB0_11
	jmp	.LBB0_12
.LBB0_3:
	movzbl	(%rdi,%rcx), %ebx
	movzbl	(%rdx,%rcx), %r10d
	movzbl	(%r8,%rcx), %r9d
	movzbl	(%r13,%rcx), %ebp
	leal	(%r10,%rbx), %r11d
	addl	%r9d, %r11d
	imull	$21846, %r11d, %r11d
	shrl	$16, %r11d
	imull	%ebp, %r11d
	movl	%ebp, %r14d
	xorl	$255, %r14d
	movl	%ebx, %r15d
	imull	%r14d, %r15d
	movl	%r10d, %r12d
	imull	%r14d, %r12d
	imull	%r9d, %r14d
	testw	%bp, %bp
	leal	127(%r11,%r15), %eax
	movzbl	%ah, %eax
	cmovew	%bx, %ax
	movb	%al, (%rdi,%rcx)
	leal	127(%r11,%r12), %eax
	movzbl	%ah, %eax
	cmovew	%r10w, %ax
	leal	127(%r11,%r14), %ebx
	movzbl	%bh, %ebx
	cmovew	%r9w, %bx
	movb	%al, (%rdx,%rcx)
	movb	%bl, (%r8,%rcx)
	incq	%rcx
.LBB0_12:
	cmpq	%rcx, %rsi
	jne	.LBB0_3
.LBB0_13:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_14:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_keyhold_avx2, .Lfunc_end0-ouro_keyhold_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
