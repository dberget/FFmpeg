/* Machine code for x86-64 with AVX2, made by Ouro and clang. Nothing for any other. */
#include "config.h"
#if ARCH_X86_64 && defined(__linux__) && !defined(NO_OURO_LOOPS)
.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3, 0x0
.LCPI0_0:
	.quad	0x406fe00000000000
	.text
	.globl	ouro_miend_avx2
	.p2align	4
	.type	ouro_miend_avx2,@function
ouro_miend_avx2:
	testq	%rsi, %rsi
	je	.LBB0_7
	pushq	%rbp
	pushq	%r14
	pushq	%rbx
	movq	64(%rsp), %rax
	movq	32(%rsp), %rcx
	movq	48(%rsp), %r9
	movl	(%r9), %r9d
	movl	$1024, %r10d
	subl	%r9d, %r10d
	xorl	%r11d, %r11d
	vmovsd	.LCPI0_0(%rip), %xmm0
	vxorpd	%xmm1, %xmm1, %xmm1
	jmp	.LBB0_2
	.p2align	4
.LBB0_4:
	movl	(%rdi,%r11,4), %ebp
.LBB0_5:
	movzwl	%bx, %ebx
	vcvtsi2sd	%ebx, %xmm15, %xmm2
	shll	$9, %ebx
	addl	%ebp, %ebx
	shrl	$10, %ebx
	andl	$2097151, %ebx
	vcvtsi2sd	%ebx, %xmm15, %xmm3
	vdivsd	%xmm2, %xmm3, %xmm2
	vcvtsd2ss	%xmm2, %xmm2, %xmm2
	vcvtss2sd	%xmm2, %xmm2, %xmm2
	vminsd	%xmm0, %xmm2, %xmm2
	vmaxsd	%xmm1, %xmm2, %xmm2
	vroundsd	$9, %xmm2, %xmm2, %xmm2
	vcvttsd2si	%xmm2, %ebx
	movb	%bl, (%rax,%r11)
	incq	%r11
	cmpq	%r11, %rsi
	je	.LBB0_6
.LBB0_2:
	movzwl	(%rdx,%r11,2), %ebp
	cmpw	$1, %bp
	movl	%ebp, %ebx
	adcl	$0, %ebx
	testw	%bp, %bp
	jne	.LBB0_4
	movzbl	(%r8,%r11), %r14d
	imull	%r10d, %r14d
	movzbl	(%rcx,%r11), %ebp
	imull	%r9d, %ebp
	addl	%r14d, %ebp
	jmp	.LBB0_5
.LBB0_6:
	popq	%rbx
	popq	%r14
	popq	%rbp
.LBB0_7:
	retq
.Lfunc_end0:
	.size	ouro_miend_avx2, .Lfunc_end0-ouro_miend_avx2
#endif
#if defined(__linux__) && defined(__ELF__)
.section .note.GNU-stack,"",@progbits
#endif
