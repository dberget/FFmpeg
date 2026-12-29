/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst32,"aM",@progbits,32
	.p2align	5, 0x0
.LCPI0_0:
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
	.short	1023
.LCPI0_1:
	.short	4092
	.short	4092
	.short	4092
	.short	4092
	.short	4092
	.short	4092
	.short	4092
	.short	4092
	.short	4092
	.short	4092
	.short	4092
	.short	4092
	.short	4092
	.short	4092
	.short	4092
	.short	4092
	.section	.rodata,"a",@progbits
	.p2align	1, 0x0
.LCPI0_2:
	.short	1023
.LCPI0_3:
	.short	4092
	.text
	.globl	ouro_xbcell_avx2
	.p2align	4
	.type	ouro_xbcell_avx2,@function
ouro_xbcell_avx2:
	cmpq	$3, %rsi
	jb	.LBB0_10
	pushq	%rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	movq	120(%rsp), %rbx
	movq	104(%rsp), %r11
	movq	88(%rsp), %r10
	movq	72(%rsp), %r9
	movq	56(%rsp), %r14
	movzwl	2(%rdi), %eax
	movzwl	2(%r14), %ecx
	leaq	-2(%rsi), %r12
	cmpq	$16, %r12
	jae	.LBB0_3
	xorl	%r15d, %r15d
	jmp	.LBB0_7
.LBB0_3:
	movq	%r12, %r15
	andq	$-16, %r15
	vmovd	%ecx, %xmm0
	vpslldq	$14, %xmm0, %xmm0
	vinserti128	$1, %xmm0, %ymm0, %ymm3
	vmovd	%eax, %xmm0
	vpslldq	$14, %xmm0, %xmm0
	vinserti128	$1, %xmm0, %ymm0, %ymm0
	xorl	%eax, %eax
	vpbroadcastw	.LCPI0_2(%rip), %ymm1
	vpbroadcastw	.LCPI0_3(%rip), %ymm2
	.p2align	4
.LBB0_4:
	vmovdqa	%ymm0, %ymm4
	vmovdqa	%ymm3, %ymm5
	vpand	(%rdi,%rax,2), %ymm1, %ymm3
	vmovdqu	4(%rdi,%rax,2), %ymm0
	vperm2i128	$33, %ymm0, %ymm4, %ymm4
	vpalignr	$14, %ymm4, %ymm0, %ymm4
	vpsllw	$2, %ymm4, %ymm4
	vpand	%ymm2, %ymm4, %ymm4
	vpand	%ymm1, %ymm0, %ymm6
	vpand	2(%rdx,%rax,2), %ymm1, %ymm7
	vpaddw	%ymm6, %ymm3, %ymm3
	vpaddw	%ymm7, %ymm3, %ymm3
	vpand	2(%r8,%rax,2), %ymm1, %ymm6
	vpaddw	%ymm6, %ymm3, %ymm3
	vpaddw	%ymm3, %ymm4, %ymm4
	vpand	(%r14,%rax,2), %ymm1, %ymm6
	vmovdqu	4(%r14,%rax,2), %ymm3
	vperm2i128	$33, %ymm3, %ymm5, %ymm5
	vpalignr	$14, %ymm5, %ymm3, %ymm5
	vpsllw	$2, %ymm5, %ymm5
	vpand	%ymm1, %ymm3, %ymm7
	vpaddw	%ymm7, %ymm6, %ymm6
	vpand	2(%r9,%rax,2), %ymm1, %ymm7
	vpand	%ymm2, %ymm5, %ymm5
	vpaddw	%ymm7, %ymm6, %ymm6
	vpand	2(%r10,%rax,2), %ymm1, %ymm7
	vpaddw	%ymm7, %ymm6, %ymm6
	vpaddw	%ymm6, %ymm5, %ymm5
	vpsubw	%ymm5, %ymm4, %ymm6
	vmovdqu	%ymm6, (%r11,%rax,2)
	vpsubw	%ymm4, %ymm5, %ymm4
	vmovdqu	%ymm4, (%rbx,%rax,2)
	addq	$16, %rax
	cmpq	%rax, %r15
	jne	.LBB0_4
	cmpq	%r15, %r12
	je	.LBB0_9
	vextracti128	$1, %ymm3, %xmm1
	vpextrw	$7, %xmm1, %ecx
	vextracti128	$1, %ymm0, %xmm0
	vpextrw	$7, %xmm0, %eax
.LBB0_7:
	subq	%r15, %rsi
	addq	$-2, %rsi
	leaq	(%rbx,%r15,2), %rbx
	movq	%rbx, -8(%rsp)
	leaq	(%r11,%r15,2), %r11
	leaq	(%r14,%r15,2), %r14
	addq	$4, %r14
	leaq	4(%rdi,%r15,2), %rdi
	leaq	2(%r10,%r15,2), %r10
	leaq	(%r9,%r15,2), %r9
	addq	$2, %r9
	leaq	(%r8,%r15,2), %r8
	addq	$2, %r8
	leaq	(%rdx,%r15,2), %rdx
	addq	$2, %rdx
	xorl	%r15d, %r15d
	.p2align	4
.LBB0_8:
	andl	$1023, %eax
	movzwl	-4(%rdi,%r15,2), %r12d
	andl	$1023, %r12d
	leal	(%r12,%rax,4), %ebp
	movzwl	(%rdi,%r15,2), %eax
	movl	%eax, %r12d
	andl	$1023, %r12d
	movzwl	(%rdx,%r15,2), %r13d
	andl	$1023, %r13d
	addl	%r12d, %r13d
	addl	%ebp, %r13d
	movzwl	(%r8,%r15,2), %ebp
	andl	$1023, %ebp
	addl	%r13d, %ebp
	andl	$1023, %ecx
	movzwl	-4(%r14,%r15,2), %r12d
	andl	$1023, %r12d
	leal	(%r12,%rcx,4), %r12d
	movzwl	(%r14,%r15,2), %ecx
	movl	%ecx, %r13d
	andl	$1023, %r13d
	movzwl	(%r9,%r15,2), %ebx
	andl	$1023, %ebx
	addl	%r13d, %ebx
	addl	%r12d, %ebx
	movzwl	(%r10,%r15,2), %r12d
	andl	$1023, %r12d
	addl	%ebx, %r12d
	movl	%ebp, %ebx
	subl	%r12d, %ebx
	movw	%bx, (%r11,%r15,2)
	subl	%ebp, %r12d
	movq	-8(%rsp), %rbx
	movw	%r12w, (%rbx,%r15,2)
	incq	%r15
	cmpq	%r15, %rsi
	jne	.LBB0_8
.LBB0_9:
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
.LBB0_10:
	vzeroupper
	retq
.Lfunc_end0:
	.size	ouro_xbcell_avx2, .Lfunc_end0-ouro_xbcell_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
