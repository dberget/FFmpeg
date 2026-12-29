/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_0:
	.quad	1
	.text
	.globl	purebitplanenoise_avx2
	.p2align	4
	.type	purebitplanenoise_avx2,@function
purebitplanenoise_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	88(%rsp), %r14
	testq	%rsi, %rsi
	je	.LBB0_1
	movq	56(%rsp), %rcx
	movq	72(%rsp), %r9
	movzbl	(%r9), %r15d
	cmpq	$8, %rsi
	jae	.LBB0_4
	xorl	%r11d, %r11d
	xorl	%r10d, %r10d
	jmp	.LBB0_7
.LBB0_1:
	xorl	%r11d, %r11d
	jmp	.LBB0_8
.LBB0_4:
	movabsq	$281474976710648, %r10
	andq	%rsi, %r10
	movl	%r15d, -4(%rsp)
	vmovd	%r15d, %xmm0
	vpbroadcastb	%xmm0, %xmm1
	vpxor	%xmm0, %xmm0, %xmm0
	xorl	%r11d, %r11d
	vpxor	%xmm2, %xmm2, %xmm2
	vpbroadcastq	.LCPI0_0(%rip), %ymm3
	vpxor	%xmm4, %xmm4, %xmm4
	.p2align	4
.LBB0_5:
	movl	(%rdi,%r11), %ebx
	movl	4(%rdi,%r11), %ebp
	movl	(%rdx,%r11), %r14d
	xorl	%ebx, %r14d
	movl	4(%rdx,%r11), %r15d
	xorl	%ebp, %r15d
	movl	(%r8,%r11), %r12d
	xorl	%ebx, %r12d
	movl	4(%r8,%r11), %r13d
	xorl	%ebp, %r13d
	xorl	(%rcx,%r11), %ebx
	xorl	4(%rcx,%r11), %ebp
	movl	%r12d, %eax
	andl	%r14d, %eax
	movl	%r13d, %r9d
	andl	%r15d, %r9d
	orl	%r14d, %r12d
	andl	%ebx, %r12d
	orl	%eax, %r12d
	orl	%r15d, %r13d
	andl	%ebp, %r13d
	orl	%r9d, %r13d
	vmovd	%r12d, %xmm5
	vmovd	%r13d, %xmm6
	vpand	%xmm1, %xmm5, %xmm5
	vpand	%xmm1, %xmm6, %xmm6
	vpcmpeqb	%xmm2, %xmm5, %xmm5
	vpmovzxbq	%xmm5, %ymm5
	vpand	%ymm3, %ymm5, %ymm5
	vpaddq	%ymm5, %ymm0, %ymm0
	vpcmpeqb	%xmm2, %xmm6, %xmm5
	vpmovzxbq	%xmm5, %ymm5
	vpand	%ymm3, %ymm5, %ymm5
	vpaddq	%ymm5, %ymm4, %ymm4
	addq	$8, %r11
	cmpq	%r11, %r10
	jne	.LBB0_5
	vpaddq	%ymm0, %ymm4, %ymm0
	vextracti128	$1, %ymm0, %xmm1
	vpaddq	%xmm1, %xmm0, %xmm0
	vpshufd	$238, %xmm0, %xmm1
	vpaddq	%xmm1, %xmm0, %xmm0
	vmovq	%xmm0, %r11
	cmpq	%r10, %rsi
	movq	88(%rsp), %r14
	movl	-4(%rsp), %r15d
	je	.LBB0_8
	.p2align	4
.LBB0_7:
	movzbl	(%rdi,%r10), %eax
	movzbl	(%rdx,%r10), %r9d
	xorb	%al, %r9b
	movzbl	(%r8,%r10), %ebx
	xorb	%al, %bl
	xorb	(%rcx,%r10), %al
	movl	%ebx, %ebp
	andb	%r9b, %bpl
	orb	%r9b, %bl
	andb	%al, %bl
	orb	%bpl, %bl
	andb	%r15b, %bl
	cmpb	$1, %bl
	adcq	$0, %r11
	incq	%r10
	cmpq	%r10, %rsi
	jne	.LBB0_7
.LBB0_8:
	movq	%r11, (%r14)
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.Lfunc_end0:
	.size	purebitplanenoise_avx2, .Lfunc_end0-purebitplanenoise_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
