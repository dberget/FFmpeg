/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_0:
	.short	1024
	.short	1024
	.short	1024
	.short	1024
	.short	1024
	.short	1024
	.short	1024
	.short	1024
	.text
	.globl	ouro_xbdiff_avx2
	.p2align	4
	.type	ouro_xbdiff_avx2,@function
ouro_xbdiff_avx2:
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	72(%rsp), %rcx
	movslq	4(%rcx), %rax
	testq	%rax, %rax
	jle	.LBB0_8
	movq	88(%rsp), %r9
	movq	56(%rsp), %r10
	movslq	(%rcx), %rcx
	leaq	(%rcx,%rcx), %rbx
	cmpl	$8, %eax
	jae	.LBB0_3
	xorl	%r14d, %r14d
	movq	%rbx, %r11
	jmp	.LBB0_6
.LBB0_3:
	movl	%eax, %r14d
	andl	$2147483640, %r14d
	leaq	(%rdx,%rbx), %r11
	movq	%rbx, %rsi
	addq	%rdi, %rbx
	leaq	(%rdx,%rcx), %r15
	leaq	(%rdi,%rcx), %r12
	xorl	%r13d, %r13d
	vmovdqa	.LCPI0_0(%rip), %xmm0
	.p2align	4
.LBB0_4:
	vmovq	(%rdi,%r13), %xmm1
	vmovq	(%rdx,%r13), %xmm2
	vpmaxub	%xmm2, %xmm1, %xmm3
	vpmovzxbw	%xmm3, %xmm3
	vpminub	%xmm2, %xmm1, %xmm1
	vpmovzxbw	%xmm1, %xmm1
	vmovq	(%r12,%r13), %xmm2
	vmovq	(%r15,%r13), %xmm4
	vpmaxub	%xmm4, %xmm2, %xmm5
	vpmovzxbw	%xmm5, %xmm5
	vpaddw	%xmm5, %xmm3, %xmm3
	vpminub	%xmm4, %xmm2, %xmm2
	vpmovzxbw	%xmm2, %xmm2
	vpaddw	%xmm2, %xmm1, %xmm1
	vmovq	(%rbx,%r13), %xmm2
	vmovq	(%r11,%r13), %xmm4
	vpmaxub	%xmm4, %xmm2, %xmm5
	vpmovzxbw	%xmm5, %xmm5
	vpminub	%xmm4, %xmm2, %xmm2
	vpmovzxbw	%xmm2, %xmm2
	vpaddw	%xmm2, %xmm1, %xmm1
	vpsubw	%xmm1, %xmm3, %xmm1
	vmovdqu	(%r8,%r13,4), %ymm2
	vpcmpeqd	(%r10,%r13,4), %ymm2, %ymm2
	vpaddw	%xmm5, %xmm1, %xmm1
	vextracti128	$1, %ymm2, %xmm3
	vpackssdw	%xmm3, %xmm2, %xmm2
	vpandn	%xmm0, %xmm2, %xmm2
	vpaddw	%xmm2, %xmm1, %xmm1
	vmovdqu	%xmm1, (%r9,%r13,2)
	addq	$8, %r13
	cmpq	%r13, %r14
	jne	.LBB0_4
	cmpq	%rax, %r14
	movq	%rsi, %r11
	je	.LBB0_8
.LBB0_6:
	subq	%r14, %rax
	leaq	(%r9,%r14,2), %rsi
	movq	%rsi, -8(%rsp)
	leaq	(%r10,%r14,4), %rsi
	movq	%rsi, -16(%rsp)
	leaq	(%r8,%r14,4), %rsi
	movq	%rsi, -24(%rsp)
	addq	%r14, %r11
	leaq	(%rdx,%r11), %rsi
	movq	%rsi, -32(%rsp)
	addq	%rdi, %r11
	addq	%r14, %rcx
	leaq	(%rdx,%rcx), %rsi
	movq	%rsi, -40(%rsp)
	addq	%rdi, %rcx
	addq	%r14, %rdx
	addq	%r14, %rdi
	xorl	%r14d, %r14d
	movq	-16(%rsp), %rbx
	.p2align	4
.LBB0_7:
	movzbl	(%rdi,%r14), %r12d
	movzbl	(%rdx,%r14), %r15d
	cmpb	%r15b, %r12b
	movl	%r15d, %ebp
	cmoval	%r12d, %ebp
	cmovbl	%r12d, %r15d
	movzbl	(%rcx,%r14), %esi
	movq	-40(%rsp), %r8
	movzbl	(%r8,%r14), %r13d
	cmpb	%r13b, %sil
	movl	%r13d, %r12d
	cmoval	%esi, %r12d
	cmovbl	%esi, %r13d
	movzbl	(%r11,%r14), %esi
	movq	%rax, %r10
	movq	-32(%rsp), %rax
	movzbl	(%rax,%r14), %eax
	cmpb	%al, %sil
	movq	%rcx, %r8
	movl	%eax, %ecx
	cmoval	%esi, %ecx
	cmovbl	%esi, %eax
	movq	-24(%rsp), %rsi
	movl	(%rsi,%r14,4), %esi
	xorl	%r9d, %r9d
	cmpl	(%rbx,%r14,4), %esi
	movzbl	%cl, %ecx
	setne	%r9b
	shll	$10, %r9d
	addl	%ecx, %r9d
	movzbl	%r15b, %ecx
	movzbl	%r13b, %esi
	addl	%ecx, %esi
	movzbl	%al, %eax
	addl	%eax, %esi
	movzbl	%bpl, %eax
	movzbl	%r12b, %ecx
	addl	%eax, %ecx
	movq	%r10, %rax
	subl	%esi, %ecx
	addl	%r9d, %ecx
	movq	-8(%rsp), %rsi
	movw	%cx, (%rsi,%r14,2)
	movq	%r8, %rcx
	incq	%r14
	cmpq	%r14, %r10
	jne	.LBB0_7
.LBB0_8:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_xbdiff_avx2, .Lfunc_end0-ouro_xbdiff_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
