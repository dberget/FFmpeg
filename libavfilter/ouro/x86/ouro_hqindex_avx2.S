/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.zero	16,252
.LCPI0_1:
	.zero	16,248
.LCPI0_2:
	.short	2
	.short	4
	.short	8
	.short	16
	.short	32
	.short	64
	.short	128
	.short	256
	.text
	.globl	ouro_hqindex_avx2
	.p2align	4
	.type	ouro_hqindex_avx2,@function
ouro_hqindex_avx2:
	testq	%rsi, %rsi
	je	.LBB0_15
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	%r8, %r13
	movq	%rdi, -72(%rsp)
	movq	%rdx, -64(%rsp)
	movq	200(%rsp), %rdx
	movq	184(%rsp), %rbp
	movq	168(%rsp), %r10
	movq	152(%rsp), %r11
	movq	136(%rsp), %rbx
	movq	120(%rsp), %r15
	movq	104(%rsp), %r12
	movq	88(%rsp), %rdi
	movq	72(%rsp), %r8
	movq	56(%rsp), %rcx
	cmpq	$4, %rsi
	movq	%r13, -56(%rsp)
	jae	.LBB0_3
	xorl	%r9d, %r9d
	jmp	.LBB0_12
.LBB0_3:
	movabsq	$281474976710640, %rax
	cmpq	$16, %rsi
	jae	.LBB0_5
	xorl	%r9d, %r9d
	jmp	.LBB0_9
.LBB0_5:
	movq	%rsi, %r9
	andq	%rax, %r9
	xorl	%eax, %eax
	vmovdqa	.LCPI0_0(%rip), %xmm0
	vmovdqa	.LCPI0_1(%rip), %xmm1
	movq	-64(%rsp), %rcx
	movq	%rdi, %r14
	movq	-72(%rsp), %rdi
	.p2align	4
.LBB0_6:
	vpmovzxbw	(%rdi,%rax), %ymm2
	vpmovzxbw	(%rcx,%rax), %ymm3
	vpaddw	%ymm3, %ymm3, %ymm3
	vpaddw	%ymm2, %ymm3, %ymm2
	vpmovzxbw	(%r13,%rax), %ymm3
	vpsllw	$2, %ymm3, %ymm3
	movq	56(%rsp), %rdx
	vpmovzxbw	(%rdx,%rax), %ymm4
	vpsllw	$3, %ymm4, %ymm4
	vpaddw	%ymm4, %ymm3, %ymm3
	vpaddw	%ymm3, %ymm2, %ymm2
	vpmovzxbw	(%r8,%rax), %ymm3
	vpsllw	$4, %ymm3, %ymm3
	vpmovzxbw	(%r14,%rax), %ymm4
	vpsllw	$5, %ymm4, %ymm4
	vpaddw	%ymm4, %ymm3, %ymm3
	vpmovzxbw	(%r12,%rax), %ymm4
	vpsllw	$6, %ymm4, %ymm4
	vpaddw	%ymm4, %ymm3, %ymm3
	vpaddw	%ymm3, %ymm2, %ymm2
	vpmovzxbw	(%r15,%rax), %ymm3
	vpsllw	$7, %ymm3, %ymm3
	vpaddw	%ymm3, %ymm2, %ymm2
	vmovdqu	(%r11,%rax), %xmm3
	vpaddb	%xmm3, %xmm3, %xmm3
	vpaddb	(%rbx,%rax), %xmm3, %xmm3
	vmovdqu	(%r10,%rax), %xmm4
	vpsllw	$2, %xmm4, %xmm4
	vpand	%xmm0, %xmm4, %xmm4
	vpaddb	%xmm4, %xmm3, %xmm3
	vmovdqu	(%rbp,%rax), %xmm4
	vpsllw	$3, %xmm4, %xmm4
	vpand	%xmm1, %xmm4, %xmm4
	vpaddb	%xmm4, %xmm3, %xmm3
	vpmovzxbw	%xmm3, %ymm3
	vpsllw	$8, %ymm3, %ymm3
	vpaddw	%ymm3, %ymm2, %ymm2
	movq	200(%rsp), %rdx
	vmovdqu	%ymm2, (%rdx,%rax,2)
	addq	$16, %rax
	cmpq	%rax, %r9
	jne	.LBB0_6
	cmpq	%r9, %rsi
	movq	56(%rsp), %rcx
	movabsq	$281474976710640, %rax
	je	.LBB0_14
	movq	%r14, %rdi
	testb	$12, %sil
	je	.LBB0_12
.LBB0_9:
	movq	%r9, %r13
	addq	$12, %rax
	movq	%rsi, -48(%rsp)
	andq	%rsi, %rax
	movq	%rax, %r9
	subq	%r13, %rax
	leaq	(%rdx,%r13,2), %rdx
	movq	%rbp, %rsi
	addq	%r13, %rsi
	leaq	(%r10,%r13), %r14
	leaq	(%r11,%r13), %rbp
	movq	%rbp, -8(%rsp)
	leaq	(%rbx,%r13), %rbp
	movq	%rbp, -16(%rsp)
	leaq	(%r15,%r13), %r15
	movq	%r15, -24(%rsp)
	movq	%rsi, %r15
	leaq	(%r12,%r13), %rsi
	movq	%rsi, -32(%rsp)
	movq	%r14, %r12
	leaq	(%rdi,%r13), %rsi
	movq	%rsi, -40(%rsp)
	movq	%rax, %rdi
	leaq	(%r8,%r13), %rbp
	movq	%rdx, %r8
	leaq	(%rcx,%r13), %rsi
	movq	-56(%rsp), %rax
	addq	%r13, %rax
	movq	-64(%rsp), %rcx
	addq	%r13, %rcx
	addq	-72(%rsp), %r13
	vmovdqa	.LCPI0_0(%rip), %xmm0
	vmovdqa	.LCPI0_1(%rip), %xmm1
	vpxor	%xmm2, %xmm2, %xmm2
	xorl	%edx, %edx
	.p2align	4
.LBB0_10:
	vmovd	(%r13,%rdx), %xmm3
	vpmovzxbw	%xmm3, %xmm3
	vmovd	(%rcx,%rdx), %xmm4
	vpmovzxbw	%xmm4, %xmm4
	vpaddw	%xmm4, %xmm4, %xmm4
	vpaddw	%xmm3, %xmm4, %xmm3
	vmovd	(%rax,%rdx), %xmm4
	vpmovzxbw	%xmm4, %xmm4
	vpsllw	$2, %xmm4, %xmm4
	vmovd	(%rsi,%rdx), %xmm5
	vpmovzxbw	%xmm5, %xmm5
	vpsllw	$3, %xmm5, %xmm5
	vpaddw	%xmm5, %xmm4, %xmm4
	vpaddw	%xmm4, %xmm3, %xmm3
	vmovd	(%rbp,%rdx), %xmm4
	vpmovzxbw	%xmm4, %xmm4
	vpsllw	$4, %xmm4, %xmm4
	movq	-40(%rsp), %r14
	vmovd	(%r14,%rdx), %xmm5
	vpmovzxbw	%xmm5, %xmm5
	vpsllw	$5, %xmm5, %xmm5
	vpaddw	%xmm5, %xmm4, %xmm4
	movq	-32(%rsp), %r14
	vmovd	(%r14,%rdx), %xmm5
	vpmovzxbw	%xmm5, %xmm5
	vpsllw	$6, %xmm5, %xmm5
	vpaddw	%xmm5, %xmm4, %xmm4
	vpaddw	%xmm4, %xmm3, %xmm3
	movq	-24(%rsp), %r14
	vmovd	(%r14,%rdx), %xmm4
	vpmovzxbw	%xmm4, %xmm4
	vpsllw	$7, %xmm4, %xmm4
	vpaddw	%xmm4, %xmm3, %xmm3
	movq	-16(%rsp), %r14
	vmovd	(%r14,%rdx), %xmm4
	movq	-8(%rsp), %r14
	vmovd	(%r14,%rdx), %xmm5
	vpaddb	%xmm5, %xmm5, %xmm5
	vpaddb	%xmm4, %xmm5, %xmm4
	vmovd	(%r12,%rdx), %xmm5
	vpsllw	$2, %xmm5, %xmm5
	vpand	%xmm0, %xmm5, %xmm5
	vpaddb	%xmm5, %xmm4, %xmm4
	vmovd	(%r15,%rdx), %xmm5
	vpsllw	$3, %xmm5, %xmm5
	vpand	%xmm1, %xmm5, %xmm5
	vpaddb	%xmm5, %xmm4, %xmm4
	vpunpcklbw	%xmm4, %xmm2, %xmm4
	vpaddw	%xmm4, %xmm3, %xmm3
	vmovq	%xmm3, (%r8,%rdx,2)
	addq	$4, %rdx
	cmpq	%rdx, %rdi
	jne	.LBB0_10
	movq	-48(%rsp), %rsi
	cmpq	%r9, %rsi
	movq	184(%rsp), %rbp
	movq	120(%rsp), %r15
	movq	104(%rsp), %r12
	movq	88(%rsp), %rdi
	movq	72(%rsp), %r8
	movq	56(%rsp), %rcx
	movq	200(%rsp), %rdx
	je	.LBB0_14
.LBB0_12:
	subq	%r9, %rsi
	leaq	(%rdx,%r9,2), %r13
	addq	%r9, %rbp
	addq	%r9, %r10
	addq	%r9, %r11
	addq	%r9, %rbx
	addq	%r9, %r15
	addq	%r9, %r12
	addq	%r9, %rdi
	addq	%r9, %r8
	addq	%r9, %rcx
	addq	%r9, -56(%rsp)
	addq	%r9, -64(%rsp)
	addq	%r9, -72(%rsp)
	xorl	%eax, %eax
	vmovdqa	.LCPI0_2(%rip), %xmm0
	.p2align	4
.LBB0_13:
	movzbl	(%r11,%rax), %edx
	addb	%dl, %dl
	addb	(%rbx,%rax), %dl
	movq	%rsi, %r9
	movzbl	(%r10,%rax), %esi
	shlb	$2, %sil
	movq	%rbx, %r14
	movq	%r11, %rbx
	movq	%r10, %r11
	movq	%rbp, %r10
	movzbl	(%rbp,%rax), %ebp
	shlb	$3, %bpl
	addb	%sil, %bpl
	addb	%dl, %bpl
	movq	-64(%rsp), %rdx
	movzbl	(%rdx,%rax), %edx
	vmovd	%edx, %xmm1
	movq	-72(%rsp), %rdx
	movzbl	(%rdx,%rax), %edx
	movq	-56(%rsp), %rsi
	vpinsrb	$2, (%rsi,%rax), %xmm1, %xmm1
	vpinsrb	$4, (%rcx,%rax), %xmm1, %xmm1
	vpinsrb	$6, (%r8,%rax), %xmm1, %xmm1
	vpinsrb	$8, (%rdi,%rax), %xmm1, %xmm1
	vpinsrb	$10, (%r12,%rax), %xmm1, %xmm1
	vpinsrb	$12, (%r15,%rax), %xmm1, %xmm1
	vpinsrb	$14, %ebp, %xmm1, %xmm1
	movq	%r10, %rbp
	movq	%r11, %r10
	movq	%rbx, %r11
	movq	%r14, %rbx
	vpmullw	%xmm0, %xmm1, %xmm1
	vpshufd	$238, %xmm1, %xmm2
	vpaddw	%xmm2, %xmm1, %xmm1
	vpshufd	$85, %xmm1, %xmm2
	vpaddw	%xmm2, %xmm1, %xmm1
	vpsrld	$16, %xmm1, %xmm2
	vpaddw	%xmm2, %xmm1, %xmm1
	vmovd	%xmm1, %esi
	addl	%edx, %esi
	movw	%si, (%r13,%rax,2)
	movq	%r9, %rsi
	incq	%rax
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
	.size	ouro_hqindex_avx2, .Lfunc_end0-ouro_hqindex_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
