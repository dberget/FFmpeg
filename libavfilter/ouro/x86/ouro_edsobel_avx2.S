/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.LCPI0_0:
	.long	27146
.LCPI0_2:
	.long	158218
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0
.LCPI0_1:
	.zero	16,1
.LCPI0_3:
	.zero	16,3
.LCPI0_4:
	.zero	16,2
	.text
	.globl	ouro_edsobel_avx2
	.p2align	4
	.type	ouro_edsobel_avx2,@function
ouro_edsobel_avx2:
	testq	%rsi, %rsi
	je	.LBB0_13
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	88(%rsp), %rax
	movq	72(%rsp), %rdi
	movq	56(%rsp), %rcx
	movzbl	(%rdx), %ebp
	movzbl	1(%rdx), %r11d
	movzbl	(%rcx), %r14d
	movzbl	1(%rcx), %ebx
	cmpq	$16, %rsi
	jae	.LBB0_3
	xorl	%r9d, %r9d
	jmp	.LBB0_7
.LBB0_3:
	movabsq	$281474976710640, %r9
	andq	%rsi, %r9
	vmovd	%ebx, %xmm0
	vpslldq	$15, %xmm0, %xmm1
	vmovd	%r14d, %xmm0
	vpslldq	$15, %xmm0, %xmm10
	vmovd	%r11d, %xmm0
	vpslldq	$15, %xmm0, %xmm0
	vmovd	%ebp, %xmm2
	vpslldq	$15, %xmm2, %xmm9
	xorl	%r10d, %r10d
	vpbroadcastd	.LCPI0_0(%rip), %ymm2
	vpcmpeqd	%ymm3, %ymm3, %ymm3
	vpbroadcastd	.LCPI0_2(%rip), %ymm5
	vmovdqa	.LCPI0_4(%rip), %xmm7
	.p2align	4
.LBB0_4:
	vmovdqa	%xmm0, %xmm8
	vmovdqa	%xmm1, %xmm11
	vmovdqu	2(%rdx,%r10), %xmm0
	vpalignr	$15, %xmm8, %xmm0, %xmm8
	vpalignr	$15, %xmm9, %xmm8, %xmm12
	vpmovzxbw	(%r8,%r10), %ymm1
	vpmovzxbw	2(%r8,%r10), %ymm9
	vpsubw	%ymm1, %ymm9, %ymm13
	vmovdqu	2(%rcx,%r10), %xmm1
	vpalignr	$15, %xmm11, %xmm1, %xmm9
	vpalignr	$15, %xmm10, %xmm9, %xmm10
	vpmovzxbw	%xmm0, %ymm11
	vpmovzxbw	%xmm1, %ymm14
	vpmovzxbw	%xmm12, %ymm12
	vpmovzxbw	%xmm10, %ymm10
	vpaddw	%ymm13, %ymm13, %ymm13
	vpaddw	%ymm10, %ymm12, %ymm15
	vpsubw	%ymm15, %ymm11, %ymm15
	vpaddw	%ymm14, %ymm13, %ymm13
	vpaddw	%ymm13, %ymm15, %ymm13
	vpmovzxbw	%xmm9, %ymm15
	vpmovzxbw	%xmm8, %ymm4
	vpsubw	%ymm4, %ymm15, %ymm4
	vpaddw	%ymm4, %ymm4, %ymm4
	vpaddw	%ymm12, %ymm11, %ymm11
	vpsubw	%ymm11, %ymm10, %ymm10
	vpaddw	%ymm4, %ymm14, %ymm4
	vpaddw	%ymm4, %ymm10, %ymm4
	vpabsw	%ymm13, %ymm10
	vpabsw	%ymm4, %ymm11
	vpaddw	%ymm10, %ymm11, %ymm12
	vmovdqu	%ymm12, (%rdi,%r10,2)
	vextracti128	$1, %ymm11, %xmm12
	vpmovzxwd	%xmm12, %ymm12
	vpmovzxwd	%xmm11, %ymm11
	vpslld	$16, %ymm11, %ymm11
	vpslld	$16, %ymm12, %ymm12
	vextracti128	$1, %ymm10, %xmm14
	vpmovzxwd	%xmm14, %ymm14
	vpmovzxwd	%xmm10, %ymm10
	vpmulld	%ymm2, %ymm10, %ymm15
	vpmulld	%ymm2, %ymm14, %ymm6
	vpcmpgtd	%ymm12, %ymm6, %ymm6
	vpcmpgtd	%ymm11, %ymm15, %ymm15
	vpackssdw	%ymm6, %ymm15, %ymm6
	vextracti128	$1, %ymm6, %xmm15
	vpacksswb	%xmm15, %xmm6, %xmm6
	vpxor	%ymm4, %ymm13, %ymm4
	vpcmpgtw	%ymm3, %ymm4, %ymm4
	vextracti128	$1, %ymm4, %xmm13
	vpacksswb	%xmm13, %xmm4, %xmm4
	vpmulld	%ymm5, %ymm14, %ymm13
	vpmaxud	%ymm13, %ymm12, %ymm13
	vpcmpeqd	%ymm13, %ymm12, %ymm12
	vpmulld	%ymm5, %ymm10, %ymm10
	vpmaxud	%ymm10, %ymm11, %ymm10
	vpcmpeqd	%ymm10, %ymm11, %ymm10
	vpackssdw	%ymm12, %ymm10, %ymm10
	vpxor	%ymm3, %ymm10, %ymm10
	vextracti128	$1, %ymm10, %xmm11
	vpacksswb	%xmm11, %xmm10, %xmm10
	vpand	.LCPI0_1(%rip), %xmm4, %xmm4
	vpshufd	$216, %xmm10, %xmm10
	vmovdqa	.LCPI0_3(%rip), %xmm11
	vpblendvb	%xmm10, %xmm4, %xmm11, %xmm4
	vpshufd	$216, %xmm6, %xmm6
	vpblendvb	%xmm6, %xmm7, %xmm4, %xmm4
	vmovdqu	%xmm4, (%rax,%r10)
	addq	$16, %r10
	vmovdqa	%xmm9, %xmm10
	vmovdqa	%xmm8, %xmm9
	cmpq	%r10, %r9
	jne	.LBB0_4
	cmpq	%r9, %rsi
	jne	.LBB0_6
.LBB0_12:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_13:
	vzeroupper
	retq
.LBB0_6:
	vpextrb	$15, %xmm1, %ebx
	vpextrb	$14, %xmm1, %r14d
	vpextrb	$15, %xmm0, %r11d
	vpextrb	$14, %xmm0, %ebp
.LBB0_7:
	movq	%rsi, -8(%rsp)
	movq	%rdx, -16(%rsp)
	jmp	.LBB0_8
	.p2align	4
.LBB0_10:
	movl	$3, %r13d
.LBB0_11:
	imull	$27146, %eax, %eax
	cmpl	%eax, %r12d
	movl	$2, %eax
	cmovbl	%eax, %r13d
	movq	88(%rsp), %rax
	movb	%r13b, (%rax,%r9)
	incq	%r9
	movq	-8(%rsp), %rsi
	cmpq	%r9, %rsi
	movq	%rdi, %rcx
	movq	-16(%rsp), %rdx
	movq	%r10, %r8
	je	.LBB0_12
.LBB0_8:
	movzbl	%bpl, %eax
	movl	%r11d, %ebp
	movzbl	%r14b, %r12d
	movl	%ebx, %esi
	movzbl	2(%rdx,%r9), %r11d
	movzbl	(%r8,%r9), %ebx
	movq	%r8, %r10
	movzbl	2(%r8,%r9), %r15d
	subl	%ebx, %r15d
	movq	%rcx, %rdi
	movzbl	2(%rcx,%r9), %ebx
	movl	%r11d, %ecx
	subl	%eax, %ecx
	subl	%r12d, %ecx
	leal	(%rcx,%r15,2), %r15d
	addl	%ebx, %r15d
	movl	%esi, %r14d
	movzbl	%sil, %ecx
	movzbl	%bpl, %r13d
	subl	%r13d, %ecx
	addl	%r11d, %eax
	subl	%eax, %r12d
	addl	%ebx, %r12d
	leal	(%r12,%rcx,2), %ecx
	movl	%r15d, %eax
	negw	%ax
	cmovsw	%r15w, %ax
	movl	%ecx, %r12d
	negw	%r12w
	cmovsw	%cx, %r12w
	leal	(%r12,%rax), %r13d
	movq	72(%rsp), %rdx
	movw	%r13w, (%rdx,%r9,2)
	shll	$16, %r12d
	movzwl	%ax, %eax
	xorl	%r13d, %r13d
	xorw	%r15w, %cx
	setns	%r15b
	imull	$158218, %eax, %ecx
	cmpl	%ecx, %r12d
	jae	.LBB0_10
	movb	%r15b, %r13b
	jmp	.LBB0_11
.Lfunc_end0:
	.size	ouro_edsobel_avx2, .Lfunc_end0-ouro_edsobel_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
