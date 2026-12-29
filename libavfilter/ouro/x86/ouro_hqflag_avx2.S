/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.short	48
	.short	48
	.short	48
	.short	48
	.short	48
	.short	48
	.short	48
	.short	48
	.short	48
	.short	48
	.short	48
	.short	48
	.short	48
	.short	48
	.short	48
	.short	48
.LCPI0_1:
	.short	7
	.short	7
	.short	7
	.short	7
	.short	7
	.short	7
	.short	7
	.short	7
	.short	7
	.short	7
	.short	7
	.short	7
	.short	7
	.short	7
	.short	7
	.short	7
.LCPI0_2:
	.short	6
	.short	6
	.short	6
	.short	6
	.short	6
	.short	6
	.short	6
	.short	6
	.short	6
	.short	6
	.short	6
	.short	6
	.short	6
	.short	6
	.short	6
	.short	6
.LCPI0_3:
	.zero	32,1
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_4:
	.short	48
	.short	48
	.short	48
	.short	48
	.zero	2
	.zero	2
	.zero	2
	.zero	2
.LCPI0_5:
	.short	7
	.short	7
	.short	7
	.short	7
	.zero	2
	.zero	2
	.zero	2
	.zero	2
.LCPI0_6:
	.short	6
	.short	6
	.short	6
	.short	6
	.zero	2
	.zero	2
	.zero	2
	.zero	2
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_7:
	.long	1
	.section	.rodata,"a",@progbits
	.p2align	1, 0x0
.LCPI0_8:
	.short	48
.LCPI0_9:
	.short	7
.LCPI0_10:
	.short	6
.LCPI0_11:
	.byte	1
	.text
	.globl	ouro_hqflag_avx2
	.p2align	4
	.type	ouro_hqflag_avx2,@function
ouro_hqflag_avx2:
	movslq	4(%r8), %rax
	testq	%rax, %rax
	jle	.LBB0_15
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	56(%rsp), %rcx
	movslq	(%r8), %rsi
	leaq	(%rsi,%rsi), %r8
	cmpl	$4, %eax
	jae	.LBB0_3
	xorl	%r9d, %r9d
	jmp	.LBB0_12
.LBB0_3:
	cmpl	$32, %eax
	jae	.LBB0_5
	xorl	%r9d, %r9d
	jmp	.LBB0_9
.LBB0_5:
	movl	%eax, %r9d
	andl	$2147483616, %r9d
	leaq	(%rdx,%r8), %r10
	leaq	(%rdi,%r8), %r11
	leaq	(%rdx,%rsi), %rbx
	leaq	(%rdi,%rsi), %r14
	xorl	%r15d, %r15d
	vpbroadcastw	.LCPI0_8(%rip), %ymm0
	vpbroadcastw	.LCPI0_9(%rip), %ymm1
	vpbroadcastw	.LCPI0_10(%rip), %ymm2
	vpbroadcastb	.LCPI0_11(%rip), %ymm3
	.p2align	4
.LBB0_6:
	vmovdqu	(%rdi,%r15), %ymm4
	vmovdqu	(%rdx,%r15), %ymm5
	vpmaxub	%ymm5, %ymm4, %ymm6
	vextracti128	$1, %ymm6, %xmm7
	vpmovzxbw	%xmm7, %ymm7
	vpmovzxbw	%xmm6, %ymm6
	vpminub	%ymm5, %ymm4, %ymm4
	vextracti128	$1, %ymm4, %xmm5
	vpmovzxbw	%xmm5, %ymm5
	vpsubw	%ymm5, %ymm7, %ymm5
	vpmovzxbw	%xmm4, %ymm4
	vpsubw	%ymm4, %ymm6, %ymm4
	vpcmpgtw	%ymm0, %ymm5, %ymm5
	vpcmpgtw	%ymm0, %ymm4, %ymm4
	vmovdqu	(%r14,%r15), %ymm6
	vmovdqu	(%rbx,%r15), %ymm7
	vpmaxub	%ymm7, %ymm6, %ymm8
	vextracti128	$1, %ymm8, %xmm9
	vpmovzxbw	%xmm9, %ymm9
	vpmovzxbw	%xmm8, %ymm8
	vpminub	%ymm7, %ymm6, %ymm6
	vextracti128	$1, %ymm6, %xmm7
	vpmovzxbw	%xmm7, %ymm7
	vpsubw	%ymm7, %ymm9, %ymm7
	vpmovzxbw	%xmm6, %ymm6
	vpsubw	%ymm6, %ymm8, %ymm6
	vpcmpgtw	%ymm1, %ymm7, %ymm7
	vpor	%ymm7, %ymm5, %ymm5
	vpcmpgtw	%ymm1, %ymm6, %ymm6
	vpor	%ymm6, %ymm4, %ymm4
	vmovdqu	(%r11,%r15), %ymm6
	vmovdqu	(%r10,%r15), %ymm7
	vpmaxub	%ymm7, %ymm6, %ymm8
	vpmovzxbw	%xmm8, %ymm9
	vextracti128	$1, %ymm8, %xmm8
	vpmovzxbw	%xmm8, %ymm8
	vpminub	%ymm7, %ymm6, %ymm6
	vpmovzxbw	%xmm6, %ymm7
	vpsubw	%ymm7, %ymm9, %ymm7
	vextracti128	$1, %ymm6, %xmm6
	vpmovzxbw	%xmm6, %ymm6
	vpsubw	%ymm6, %ymm8, %ymm6
	vpcmpgtw	%ymm2, %ymm7, %ymm7
	vpor	%ymm7, %ymm4, %ymm4
	vpcmpgtw	%ymm2, %ymm6, %ymm6
	vpor	%ymm6, %ymm5, %ymm5
	vpacksswb	%ymm5, %ymm4, %ymm4
	vpermq	$216, %ymm4, %ymm4
	vpand	%ymm3, %ymm4, %ymm4
	vmovdqu	%ymm4, (%rcx,%r15)
	addq	$32, %r15
	cmpq	%r15, %r9
	jne	.LBB0_6
	cmpq	%rax, %r9
	je	.LBB0_14
	testb	$28, %al
	je	.LBB0_12
.LBB0_9:
	movl	%eax, %r10d
	andl	$2147483644, %r10d
	leaq	(%rdx,%r8), %r11
	leaq	(%rdi,%r8), %rbx
	leaq	(%rdx,%rsi), %r14
	leaq	(%rdi,%rsi), %r15
	vmovdqa	.LCPI0_4(%rip), %xmm0
	vmovdqa	.LCPI0_5(%rip), %xmm1
	vmovdqa	.LCPI0_6(%rip), %xmm2
	vpbroadcastd	.LCPI0_7(%rip), %xmm3
	movq	%rdi, %r12
	movq	%rdx, %r13
	movq	%rcx, %rbp
	movq	%r10, -8(%rsp)
	.p2align	4
.LBB0_10:
	vmovd	(%r12,%r9), %xmm4
	vmovd	(%r13,%r9), %xmm5
	vpmaxub	%xmm5, %xmm4, %xmm6
	vpmovzxbw	%xmm6, %xmm6
	vpminub	%xmm5, %xmm4, %xmm4
	vpmovzxbw	%xmm4, %xmm4
	vpsubw	%xmm4, %xmm6, %xmm4
	vpcmpgtw	%xmm0, %xmm4, %xmm4
	vmovd	(%r15,%r9), %xmm5
	vmovd	(%r14,%r9), %xmm6
	vpmaxub	%xmm6, %xmm5, %xmm7
	vpmovzxbw	%xmm7, %xmm7
	vpminub	%xmm6, %xmm5, %xmm5
	vpmovzxbw	%xmm5, %xmm5
	vpsubw	%xmm5, %xmm7, %xmm5
	vpcmpgtw	%xmm1, %xmm5, %xmm5
	vpor	%xmm5, %xmm4, %xmm4
	vpmovzxwd	%xmm4, %xmm4
	vmovd	(%rbx,%r9), %xmm5
	vmovd	(%r11,%r9), %xmm6
	vpmaxub	%xmm6, %xmm5, %xmm7
	vpmovzxbw	%xmm7, %xmm7
	vpminub	%xmm6, %xmm5, %xmm5
	vpmovzxbw	%xmm5, %xmm5
	vpsubw	%xmm5, %xmm7, %xmm5
	vpcmpgtw	%xmm2, %xmm5, %xmm5
	vpmovsxwd	%xmm5, %xmm5
	vpor	%xmm5, %xmm4, %xmm4
	vpand	%xmm3, %xmm4, %xmm4
	vpackusdw	%xmm4, %xmm4, %xmm4
	vpackuswb	%xmm4, %xmm4, %xmm4
	vmovd	%xmm4, (%rbp,%r9)
	addq	$-4, %r10
	addq	$4, %rbp
	addq	$4, %r11
	addq	$4, %rbx
	addq	$4, %r14
	addq	$4, %r15
	addq	$4, %r13
	addq	$4, %r12
	cmpq	%r10, %r9
	jne	.LBB0_10
	movq	-8(%rsp), %r10
	movq	%r10, %r9
	cmpq	%rax, %r10
	je	.LBB0_14
.LBB0_12:
	leaq	(%rdx,%r8), %r10
	addq	%rdi, %r8
	leaq	(%rdx,%rsi), %r11
	addq	%rdi, %rsi
	.p2align	4
.LBB0_13:
	movzbl	(%rdi,%r9), %ebx
	movzbl	(%rdx,%r9), %ebp
	cmpb	%bpl, %bl
	movl	%ebp, %r14d
	cmoval	%ebx, %r14d
	cmovbl	%ebx, %ebp
	movzbl	%r14b, %ebx
	movzbl	%bpl, %ebp
	subl	%ebp, %ebx
	cmpw	$49, %bx
	setge	%bl
	movzbl	(%rsi,%r9), %ebp
	movzbl	(%r11,%r9), %r14d
	cmpb	%r14b, %bpl
	movl	%r14d, %r15d
	cmoval	%ebp, %r15d
	movzbl	%r15b, %r15d
	cmovbl	%ebp, %r14d
	movzbl	%r14b, %ebp
	subl	%ebp, %r15d
	cmpw	$8, %r15w
	setge	%bpl
	orb	%bl, %bpl
	movzbl	(%r8,%r9), %ebx
	movzbl	(%r10,%r9), %r14d
	cmpb	%r14b, %bl
	movl	%r14d, %r15d
	cmoval	%ebx, %r15d
	cmovbl	%ebx, %r14d
	movzbl	%r15b, %ebx
	movzbl	%r14b, %r14d
	subl	%r14d, %ebx
	cmpw	$7, %bx
	setge	%bl
	orb	%bpl, %bl
	movb	%bl, (%rcx,%r9)
	decq	%rax
	incq	%rcx
	incq	%r10
	incq	%r8
	incq	%r11
	incq	%rsi
	incq	%rdx
	incq	%rdi
	cmpq	%rax, %r9
	jne	.LBB0_13
.LBB0_14:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_15:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_hqflag_avx2, .Lfunc_end0-ouro_hqflag_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
