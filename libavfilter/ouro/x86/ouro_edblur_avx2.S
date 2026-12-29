/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.short	12
	.short	12
	.short	12
	.short	12
	.short	12
	.short	12
	.short	12
	.short	12
	.short	12
	.short	12
	.short	12
	.short	12
	.short	12
	.short	12
	.short	12
	.short	12
.LCPI0_1:
	.short	52759
	.short	52759
	.short	52759
	.short	52759
	.short	52759
	.short	52759
	.short	52759
	.short	52759
	.short	52759
	.short	52759
	.short	52759
	.short	52759
	.short	52759
	.short	52759
	.short	52759
	.short	52759
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_2:
	.short	9
	.short	5
	.short	15
	.short	12
	.zero	2
	.zero	2
	.zero	2
	.zero	2
.LCPI0_3:
	.short	9
	.short	5
	.short	15
	.short	12
	.short	0
	.short	0
	.short	0
	.short	0
	.text
	.globl	ouro_edblur_avx2
	.p2align	4
	.type	ouro_edblur_avx2,@function
ouro_edblur_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$120, %rsp
	movq	%rdx, -120(%rsp)
	testq	%rsi, %rsi
	je	.LBB0_9
	movq	%rsi, %rcx
	movq	224(%rsp), %r15
	movq	208(%rsp), %rax
	movq	192(%rsp), %rdx
	movq	176(%rsp), %rdi
	movq	-120(%rsp), %r10
	movzbl	(%r10), %esi
	movl	%esi, -48(%rsp)
	movzbl	1(%r10), %r11d
	movzbl	(%rax), %r9d
	movzbl	1(%rax), %esi
	movzbl	2(%r10), %r13d
	movzbl	2(%rax), %r12d
	movzbl	(%r8), %r10d
	movzbl	1(%r8), %eax
	movl	%eax, -64(%rsp)
	movzbl	(%rdx), %r14d
	movzbl	1(%rdx), %eax
	movl	%eax, (%rsp)
	movq	%r8, -104(%rsp)
	movzbl	3(%r8), %r8d
	movzbl	3(%rdx), %ebp
	movzbl	(%rdi), %edx
	movzbl	1(%rdi), %ebx
	movzbl	3(%rdi), %eax
	cmpq	$16, %rcx
	jae	.LBB0_3
	movl	%r8d, -112(%rsp)
	movl	%eax, -96(%rsp)
	movl	%r14d, 48(%rsp)
	movl	%r10d, 16(%rsp)
	movl	%edx, -80(%rsp)
	movl	%esi, -32(%rsp)
	movl	%r11d, -16(%rsp)
	xorl	%edx, %edx
	movl	-48(%rsp), %r14d
	jmp	.LBB0_7
.LBB0_3:
	vmovd	%eax, %xmm3
	vmovd	%ebx, %xmm1
	vmovd	%edx, %xmm2
	vmovd	%ebp, %xmm6
	vmovd	%r8d, %xmm5
	vmovd	(%rsp), %xmm8
	vmovd	-64(%rsp), %xmm9
	vmovd	%r14d, %xmm14
	vmovd	%r10d, %xmm11
	vmovd	%r12d, %xmm4
	vmovd	%r13d, %xmm13
	vmovd	%esi, %xmm15
	vmovd	%r11d, %xmm0
	vmovd	%r9d, %xmm10
	movabsq	$281474976710640, %rbx
	andq	%rcx, %rbx
	vpslldq	$15, %xmm3, %xmm3
	vmovdqa	%xmm3, -64(%rsp)
	vpslldq	$15, %xmm1, %xmm3
	vpslldq	$15, %xmm2, %xmm1
	vmovdqa	%xmm1, (%rsp)
	vpslldq	$15, %xmm6, %xmm7
	vpslldq	$15, %xmm5, %xmm12
	vpslldq	$15, %xmm8, %xmm1
	vmovdqa	%xmm1, -16(%rsp)
	vpslldq	$15, %xmm9, %xmm1
	vmovdqa	%xmm1, -32(%rsp)
	vpslldq	$15, %xmm14, %xmm14
	vpslldq	$15, %xmm11, %xmm9
	vpslldq	$15, %xmm4, %xmm5
	vpslldq	$15, %xmm13, %xmm1
	vpslldq	$15, %xmm15, %xmm8
	vpslldq	$15, %xmm0, %xmm15
	vpslldq	$15, %xmm10, %xmm13
	vmovd	-48(%rsp), %xmm0
	vpslldq	$15, %xmm0, %xmm10
	xorl	%eax, %eax
	movq	-104(%rsp), %rdi
	movq	208(%rsp), %r9
	movq	192(%rsp), %r8
	movq	176(%rsp), %r11
	movq	-120(%rsp), %rdx
	.p2align	4
.LBB0_4:
	vpmovzxbw	4(%rdx,%rax), %ymm0
	vpmovzxbw	4(%r9,%rax), %ymm11
	vpaddw	%ymm0, %ymm11, %ymm0
	vmovdqa	%xmm5, %xmm2
	vmovdqu	3(%rdx,%rax), %xmm6
	vpalignr	$15, %xmm1, %xmm6, %xmm11
	vmovdqa	%xmm6, -48(%rsp)
	vpalignr	$15, %xmm15, %xmm11, %xmm4
	vmovdqa	%xmm11, 16(%rsp)
	vpalignr	$15, %xmm10, %xmm4, %xmm1
	vmovdqa	%xmm4, -80(%rsp)
	vpmovzxbw	%xmm1, %ymm1
	vmovdqu	3(%r9,%rax), %xmm5
	vpalignr	$15, %xmm2, %xmm5, %xmm15
	vpalignr	$15, %xmm8, %xmm15, %xmm8
	vmovdqa	%xmm8, -96(%rsp)
	vpalignr	$15, %xmm13, %xmm8, %xmm2
	vpmovzxbw	%xmm2, %ymm2
	vpaddw	%ymm1, %ymm2, %ymm1
	vpaddw	%ymm0, %ymm1, %ymm0
	vmovdqu	%ymm0, 48(%rsp)
	vpmovzxbw	%xmm4, %ymm0
	vpmovzxbw	%xmm8, %ymm1
	vpaddw	%ymm0, %ymm1, %ymm0
	vpmovzxbw	%xmm6, %ymm1
	vpmovzxbw	%xmm5, %ymm2
	vpaddw	%ymm2, %ymm1, %ymm1
	vpmovzxbw	%xmm11, %ymm2
	vpmovzxbw	%xmm15, %ymm8
	vpaddw	%ymm2, %ymm8, %ymm2
	vmovdqu	%ymm2, 80(%rsp)
	vmovdqa	%xmm12, %xmm2
	vmovdqa	%xmm7, %xmm8
	vmovdqu	4(%rdi,%rax), %xmm12
	vpalignr	$15, %xmm2, %xmm12, %xmm2
	vmovdqu	4(%r8,%rax), %xmm7
	vpalignr	$15, %xmm8, %xmm7, %xmm8
	vpmovzxbw	%xmm2, %ymm2
	vpmovzxbw	%xmm8, %ymm8
	vpaddw	%ymm2, %ymm8, %ymm2
	vmovdqa	-32(%rsp), %xmm8
	vmovdqu	2(%rdi,%rax), %xmm11
	vmovdqa	%xmm11, -32(%rsp)
	vpalignr	$15, %xmm8, %xmm11, %xmm8
	vpalignr	$15, %xmm9, %xmm8, %xmm9
	vpmovzxbw	%xmm9, %ymm9
	vpaddw	%ymm1, %ymm9, %ymm1
	vpaddw	%ymm1, %ymm0, %ymm0
	vmovdqa	-16(%rsp), %xmm1
	vmovdqu	2(%r8,%rax), %xmm6
	vpalignr	$15, %xmm1, %xmm6, %xmm9
	vpalignr	$15, %xmm14, %xmm9, %xmm1
	vpmovzxbw	%xmm1, %ymm1
	vpmovzxbw	%xmm12, %ymm14
	vpaddw	%ymm1, %ymm14, %ymm1
	vpmovzxbw	%xmm7, %ymm14
	vpaddw	%ymm1, %ymm14, %ymm1
	vpaddw	%ymm1, %ymm0, %ymm10
	vpmovzxbw	%xmm8, %ymm1
	vpmovzxbw	%xmm9, %ymm14
	vpaddw	%ymm1, %ymm14, %ymm1
	vpaddw	%ymm2, %ymm1, %ymm1
	vpsllw	$3, %ymm1, %ymm2
	vpaddw	%ymm2, %ymm1, %ymm1
	vpmovzxbw	%xmm11, %ymm2
	vmovdqa	%xmm6, -16(%rsp)
	vpmovzxbw	%xmm6, %ymm14
	vpaddw	%ymm2, %ymm14, %ymm2
	vmovdqu	2(%r11,%rax), %xmm0
	vpalignr	$15, %xmm3, %xmm0, %xmm14
	vpalignr	$15, (%rsp), %xmm14, %xmm13
	vpmovzxbw	%xmm13, %ymm13
	vpaddw	80(%rsp), %ymm13, %ymm13
	vmovdqa	-64(%rsp), %xmm6
	vmovdqu	4(%r11,%rax), %xmm3
	vpmovzxbw	%xmm3, %ymm11
	vpaddw	%ymm11, %ymm13, %ymm11
	vpmovzxbw	%xmm14, %ymm13
	vpaddw	%ymm2, %ymm13, %ymm2
	vmovdqa	%xmm3, -64(%rsp)
	vpalignr	$15, %xmm6, %xmm3, %xmm6
	vmovdqa	%xmm0, %xmm3
	vpmovzxbw	%xmm6, %ymm6
	vpaddw	%ymm6, %ymm2, %ymm2
	vpmovzxbw	%xmm0, %ymm6
	vpsllw	$4, %ymm6, %ymm13
	vpsubw	%ymm6, %ymm13, %ymm6
	vpsllw	$2, %ymm11, %ymm13
	vpaddw	%ymm13, %ymm11, %ymm11
	vpaddw	%ymm1, %ymm11, %ymm1
	vmovdqu	48(%rsp), %ymm0
	vpaddw	%ymm0, %ymm0, %ymm11
	vpsllw	$2, %ymm10, %ymm0
	vpaddw	%ymm0, %ymm11, %ymm0
	vpaddw	%ymm1, %ymm0, %ymm0
	vpaddw	%ymm6, %ymm0, %ymm0
	vpmullw	.LCPI0_0(%rip), %ymm2, %ymm1
	vpaddw	%ymm1, %ymm0, %ymm0
	vpmulhuw	.LCPI0_1(%rip), %ymm0, %ymm0
	vpsrlw	$7, %ymm0, %ymm0
	vextracti128	$1, %ymm0, %xmm1
	vpackuswb	%xmm1, %xmm0, %xmm0
	vmovdqa	-48(%rsp), %xmm1
	vmovdqu	%xmm0, (%r15,%rax)
	addq	$16, %rax
	vmovdqa	%xmm14, (%rsp)
	vmovdqa	%xmm9, %xmm14
	vmovdqa	%xmm8, %xmm9
	vmovdqa	%xmm15, %xmm8
	vmovdqa	16(%rsp), %xmm15
	vmovdqa	-96(%rsp), %xmm13
	vmovdqa	-80(%rsp), %xmm10
	cmpq	%rax, %rbx
	jne	.LBB0_4
	vmovdqa	%xmm7, %xmm4
	vmovdqa	-64(%rsp), %xmm0
	vmovdqa	%xmm3, %xmm7
	vmovdqa	-16(%rsp), %xmm3
	cmpq	%rbx, %rcx
	je	.LBB0_9
	movq	%rbx, %rdx
	vpextrb	$15, %xmm0, %eax
	movl	%eax, -96(%rsp)
	vpextrb	$15, %xmm7, %ebx
	vpextrb	$14, %xmm7, %eax
	movl	%eax, -80(%rsp)
	vpextrb	$15, %xmm4, %ebp
	vpextrb	$15, %xmm12, %eax
	movl	%eax, -112(%rsp)
	vpextrb	$15, %xmm3, %esi
	movl	%esi, (%rsp)
	vmovdqa	-32(%rsp), %xmm0
	vpextrb	$15, %xmm0, %esi
	movl	%esi, -64(%rsp)
	vpextrb	$14, %xmm3, %eax
	movl	%eax, 48(%rsp)
	vpextrb	$14, %xmm0, %esi
	movl	%esi, 16(%rsp)
	vpextrb	$15, %xmm5, %r12d
	vpextrb	$15, %xmm1, %r13d
	vpextrb	$14, %xmm5, %esi
	movl	%esi, -32(%rsp)
	vpextrb	$14, %xmm1, %edi
	movl	%edi, -16(%rsp)
	vpextrb	$13, %xmm5, %r9d
	vpextrb	$13, %xmm1, %r14d
.LBB0_7:
	movl	%ebx, 80(%rsp)
	movq	176(%rsp), %r11
	addq	$4, %r11
	movq	%r11, -48(%rsp)
	movq	192(%rsp), %r8
	addq	$4, %r8
	movq	-104(%rsp), %rsi
	addq	$4, %rsi
	movq	208(%rsp), %rdi
	addq	$4, %rdi
	addq	$4, -120(%rsp)
	vmovq	.LCPI0_3(%rip), %xmm0
	movl	-80(%rsp), %r10d
	movl	-96(%rsp), %ebx
	movl	-112(%rsp), %eax
	.p2align	4
.LBB0_8:
	movl	%r10d, -80(%rsp)
	movl	%ebx, -96(%rsp)
	movq	%r15, -112(%rsp)
	movq	%rcx, -104(%rsp)
	movzbl	%r14b, %ecx
	movl	-16(%rsp), %r14d
	movb	%r14b, -121(%rsp)
	movzbl	%r9b, %r9d
	movq	%rsi, %r11
	movq	%r8, %rsi
	movl	-32(%rsp), %r8d
	movb	%r8b, -122(%rsp)
	movzbl	%r14b, %r15d
	movl	-64(%rsp), %r14d
	movl	%r14d, %ebx
	movb	%r14b, -123(%rsp)
	movl	(%rsp), %r14d
	movl	%r14d, %r10d
	movb	%r14b, -124(%rsp)
	movzbl	%r8b, %r14d
	movl	%r12d, %r8d
	addl	%ecx, %r9d
	movq	-120(%rsp), %rcx
	movzbl	(%rcx,%rdx), %r12d
	addl	%r9d, %r12d
	movq	%rdi, 40(%rsp)
	movzbl	(%rdi,%rdx), %ecx
	addl	%r12d, %ecx
	addl	%r15d, %r14d
	movl	%r13d, -16(%rsp)
	movzbl	%r13b, %r9d
	movl	%r8d, -32(%rsp)
	movzbl	%r8b, %r12d
	movq	%rsi, %r8
	movq	%r11, %rsi
	addl	%r9d, %r12d
	movzbl	%bl, %r9d
	movzbl	%r10b, %r13d
	addl	%r9d, %r13d
	movzbl	16(%rsp), %r15d
	movzbl	48(%rsp), %r9d
	movzbl	-80(%rsp), %r10d
	movl	80(%rsp), %edi
	movl	%edi, %ebx
	movb	%dil, -80(%rsp)
	movzbl	%al, %eax
	movzbl	%bpl, %ebp
	addl	%eax, %ebp
	addl	%r13d, %ebp
	movzbl	-2(%r11,%rdx), %edi
	movl	%edi, -64(%rsp)
	movzbl	-2(%r8,%rdx), %r11d
	movl	%r11d, (%rsp)
	addl	%r12d, %r10d
	movzbl	%bl, %eax
	movzbl	-96(%rsp), %ebx
	addl	%eax, %ebx
	movl	%r11d, %eax
	addl	%edi, %eax
	addl	%ebx, %eax
	movq	-48(%rsp), %r11
	movzbl	(%r11,%rdx), %ebx
	vmovd	%ebp, %xmm1
	movzbl	-2(%r11,%rdx), %edi
	addl	%ebx, %r10d
	vpinsrw	$1, %r10d, %xmm1, %xmm1
	movl	%edi, 80(%rsp)
	vpinsrw	$2, %edi, %xmm1, %xmm1
	movq	-120(%rsp), %r10
	movzbl	-1(%r10,%rdx), %r13d
	vpinsrw	$3, %eax, %xmm1, %xmm1
	movq	40(%rsp), %rbp
	movzbl	-1(%rbp,%rdx), %r12d
	addl	%r13d, %r14d
	addl	%r12d, %r15d
	addl	%r14d, %r15d
	movzbl	(%rsi,%rdx), %eax
	movl	%eax, -96(%rsp)
	addl	%eax, %r9d
	movzbl	(%r8,%rdx), %eax
	addl	%eax, %r9d
	addl	%r15d, %r9d
	vpmullw	%xmm0, %xmm1, %xmm1
	vpshufd	$85, %xmm1, %xmm2
	vpaddw	%xmm2, %xmm1, %xmm1
	vpsrld	$16, %xmm1, %xmm2
	vpaddw	%xmm2, %xmm1, %xmm1
	vmovd	%xmm1, %r10d
	leal	(%r10,%r9,4), %r9d
	movq	-112(%rsp), %r15
	movzbl	-80(%rsp), %edi
	movl	%edi, %r10d
	leal	(%r9,%rcx,2), %ecx
	movzbl	-124(%rsp), %edi
	movl	%edi, 48(%rsp)
	movzbl	-123(%rsp), %edi
	movl	%edi, 16(%rsp)
	movzwl	%cx, %ecx
	imull	$52759, %ecx, %ecx
	shrl	$23, %ecx
	movb	%cl, (%r15,%rdx)
	movq	-104(%rsp), %rcx
	movzbl	-122(%rsp), %edi
	movl	%edi, %r9d
	movzbl	-121(%rsp), %edi
	movl	%edi, %r14d
	incq	%r15
	incq	%r11
	movq	%r11, -48(%rsp)
	incq	%r8
	incq	%rsi
	movq	%rbp, %rdi
	incq	%rdi
	incq	-120(%rsp)
	decq	%rcx
	movl	%eax, %ebp
	movl	-96(%rsp), %eax
	cmpq	%rcx, %rdx
	jne	.LBB0_8
.LBB0_9:
	addq	$120, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_edblur_avx2, .Lfunc_end0-ouro_edblur_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
