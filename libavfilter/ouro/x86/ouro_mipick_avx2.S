/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.text
	.globl	ouro_mipick_avx2
	.p2align	4
	.type	ouro_mipick_avx2,@function
ouro_mipick_avx2:
	testq	%rsi, %rsi
	je	.LBB0_11
	cmpq	$9, %rsi
	jae	.LBB0_3
	xorl	%eax, %eax
	jmp	.LBB0_10
.LBB0_3:
	cmpq	$65, %rsi
	jae	.LBB0_5
	xorl	%eax, %eax
	jmp	.LBB0_8
.LBB0_5:
	movl	%esi, %eax
	andl	$63, %eax
	movl	$64, %ecx
	cmovneq	%rax, %rcx
	movq	%rsi, %rax
	subq	%rcx, %rax
	xorl	%r8d, %r8d
	.p2align	4
.LBB0_6:
	vpshuflw	$232, 32(%rdx,%r8,4), %ymm0
	vpshufhw	$232, %ymm0, %ymm0
	vpshuflw	$232, (%rdx,%r8,4), %ymm1
	vpshufhw	$232, %ymm1, %ymm1
	vshufps	$136, %ymm0, %ymm1, %ymm0
	vpermpd	$216, %ymm0, %ymm0
	vpshuflw	$232, 96(%rdx,%r8,4), %ymm1
	vpshufhw	$232, %ymm1, %ymm1
	vpshuflw	$232, 64(%rdx,%r8,4), %ymm2
	vpshufhw	$232, %ymm2, %ymm2
	vshufps	$136, %ymm1, %ymm2, %ymm1
	vpermpd	$216, %ymm1, %ymm1
	vpshuflw	$232, 160(%rdx,%r8,4), %ymm2
	vpshufhw	$232, %ymm2, %ymm2
	vpshuflw	$232, 128(%rdx,%r8,4), %ymm3
	vpshufhw	$232, %ymm3, %ymm3
	vshufps	$136, %ymm2, %ymm3, %ymm2
	vpermpd	$216, %ymm2, %ymm2
	vpshuflw	$232, 224(%rdx,%r8,4), %ymm3
	vpshufhw	$232, %ymm3, %ymm3
	vpshuflw	$232, 192(%rdx,%r8,4), %ymm4
	vpshufhw	$232, %ymm4, %ymm4
	vshufps	$136, %ymm3, %ymm4, %ymm3
	vpermpd	$216, %ymm3, %ymm3
	vmovups	%ymm0, (%rdi,%r8,2)
	vmovups	%ymm1, 32(%rdi,%r8,2)
	vmovups	%ymm2, 64(%rdi,%r8,2)
	vmovups	%ymm3, 96(%rdi,%r8,2)
	addq	$64, %r8
	cmpq	%r8, %rax
	jne	.LBB0_6
	cmpl	$9, %ecx
	jb	.LBB0_10
.LBB0_8:
	movl	%esi, %ecx
	andl	$7, %ecx
	movl	$8, %r8d
	cmovneq	%rcx, %r8
	movq	%rax, %rcx
	movq	%rsi, %rax
	subq	%r8, %rax
	vxorps	%xmm0, %xmm0, %xmm0
	.p2align	4
.LBB0_9:
	vpblendw	$85, 16(%rdx,%rcx,4), %xmm0, %xmm1
	vpblendw	$85, (%rdx,%rcx,4), %xmm0, %xmm2
	vpackusdw	%xmm1, %xmm2, %xmm1
	vmovdqu	%xmm1, (%rdi,%rcx,2)
	addq	$8, %rcx
	cmpq	%rcx, %rax
	jne	.LBB0_9
	.p2align	4
.LBB0_10:
	movzwl	(%rdx,%rax,4), %ecx
	movw	%cx, (%rdi,%rax,2)
	incq	%rax
	cmpq	%rax, %rsi
	jne	.LBB0_10
.LBB0_11:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_mipick_avx2, .Lfunc_end0-ouro_mipick_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
